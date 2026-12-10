const builtin = @import("builtin");
const std = @import("std");
const vst3_c_api = @import("vst3_c_api");

pub fn assertInterface(comptime CInterface: type, comptime c_iid: [16]c_char, comptime ZigInterface: type) void {
    assertCompatible(CInterface, ZigInterface);

    const CVTable = std.meta.Child(@FieldType(CInterface, "lpVtbl"));
    const ZigVTable = std.meta.Child(@FieldType(ZigInterface, "vtable"));
    assertEqual(*const ZigVTable, @FieldType(ZigInterface, "vtable"));
    for (std.meta.fieldNames(CVTable)) |name| {
        const Method = std.meta.Child(@FieldType(ZigVTable, name));
        assertEqual(*const Method, @FieldType(ZigVTable, name));
        assertEqual(*anyopaque, @typeInfo(Method).@"fn".param_types[0].?);
    }

    assertUid(c_iid, ZigInterface.iid);
}

fn assertUid(comptime c_uid: [16]c_char, comptime uid: [16]u8) void {
    const expected: [16]u8 = @bitCast(c_uid);
    if (!std.mem.eql(u8, &expected, &uid)) {
        @compileError(std.fmt.comptimePrint("expected {x}, found {x}", .{ expected, uid }));
    }
}

pub fn assertEqual(comptime expected: anytype, comptime actual: anytype) void {
    if (expected != actual) {
        @compileError(std.fmt.comptimePrint("expected {any}, found {any}", .{ expected, actual }));
    }
}

pub fn assertEqualStrings(comptime expected: [*c]const c_char, comptime actual: [:0]const u8) void {
    @setEvalBranchQuota(100_000);
    const c_string = std.mem.span(expected);
    const string: [c_string.len:0]u8 = @bitCast(c_string[0..c_string.len].*);
    if (!std.mem.eql(u8, &string, actual)) {
        @compileError(std.fmt.comptimePrint("expected \"{s}\", found \"{s}\"", .{ &string, actual }));
    }
}

pub fn assertCompatible(comptime CType: type, comptime ZigType: type) void {
    comptime {
        @setEvalBranchQuota(100_000);
        compare(CType, ZigType, &.{});
    }
}

const TypePair = struct { c: type, zig: type };

fn compare(comptime CType: type, comptime ZigType: type, comptime parents: []const TypePair) void {
    if (CType == ZigType) return;

    // The binding follows the C++ SDK. These differences come from the C side:
    // `char8` and `int8` are both `char`, which has no fixed sign.
    if (CType == c_char and (ZigType == u8 or ZigType == i8)) return;
    // `char16_t` is defined as `int16_t`, but it is unsigned in C++.
    // TODO: remove when fixed (https://github.com/steinbergmedia/vst3_c_api/issues/6).
    if (CType == i16 and ZigType == u16) return;
    // Enums have no fixed underlying type, so the compiler may pick `unsigned int`.
    if (CType == c_uint and ZigType == i32) return;
    // 32-bit Windows is not supported, so 4-byte packing is missing (https://github.com/steinbergmedia/vst3_c_api/issues/5).
    if (CType == vst3_c_api.Steinberg_Vst_Event and builtin.os.tag == .windows and @bitSizeOf(usize) != 64) return;

    const c = @typeInfo(CType);
    const zig = @typeInfo(ZigType);
    switch (zig) {
        .@"enum" => |e| return compare(CType, e.tag_type, parents),
        .@"struct" => |s| if (s.backing_integer) |Int| return compare(CType, Int, parents),
        .optional => |o| if (@typeInfo(o.child) == .pointer) return compare(CType, o.child, parents),
        else => {},
    }
    if (c == .optional) return compare(c.optional.child, ZigType, parents);
    if (std.meta.activeTag(c) != std.meta.activeTag(zig)) incompatible(CType, ZigType);
    if (c != .@"fn") {
        assertEqual(@sizeOf(CType), @sizeOf(ZigType));
        assertEqual(@alignOf(CType), @alignOf(ZigType));
    }

    for (parents) |pair| {
        if (pair.c == CType and pair.zig == ZigType) return;
    }

    const path = parents ++ [_]TypePair{.{ .c = CType, .zig = ZigType }};
    switch (c) {
        .pointer => |c_ptr| {
            const zig_ptr = zig.pointer;
            if (c_ptr.attrs.@"const" and !zig_ptr.attrs.@"const") incompatible(CType, ZigType);

            const decayed_array = @typeInfo(c_ptr.child) != .array and @typeInfo(zig_ptr.child) == .array;
            compare(c_ptr.child, if (decayed_array) std.meta.Child(zig_ptr.child) else zig_ptr.child, path);
        },
        .@"fn" => |c_fn| {
            const zig_fn = zig.@"fn";
            if (!std.meta.eql(c_fn.attrs, zig_fn.attrs)) incompatible(CType, ZigType);

            for (c_fn.param_types, zig_fn.param_types) |c_param, zig_param| {
                compare(c_param.?, zig_param.?, path);
            }
            compare(c_fn.return_type.?, zig_fn.return_type.?, path);
        },
        .@"struct", .@"union" => {
            if (std.meta.containerLayout(ZigType) != .@"extern") incompatible(CType, ZigType);

            for (std.meta.fieldNames(CType), std.meta.fieldNames(ZigType)) |c_name, zig_name| {
                if (c == .@"struct" and @hasField(ZigType, c_name)) {
                    assertEqual(@offsetOf(CType, c_name), @offsetOf(ZigType, c_name));
                }
                compare(@FieldType(CType, c_name), @FieldType(ZigType, zig_name), path);
            }
        },
        .array => |array| compare(array.child, zig.array.child, path),
        .int => |int| if (!std.meta.eql(int, zig.int)) incompatible(CType, ZigType),
        .float => |float| assertEqual(float.bits, zig.float.bits),
        else => incompatible(CType, ZigType),
    }
}

fn incompatible(comptime CType: type, comptime ZigType: type) noreturn {
    @compileError("incompatible ABI: " ++ @typeName(CType) ++ " and " ++ @typeName(ZigType));
}

pub fn assertEnum(comptime CInt: type, comptime ZigEnum: type, comptime values: anytype) void {
    assertEqual(CInt, @typeInfo(ZigEnum).@"enum".tag_type);
    assertEqual(.nonexhaustive, @typeInfo(ZigEnum).@"enum".mode);
    for (std.meta.fieldNames(@TypeOf(values))) |name| {
        assertEqual(@field(values, name), @backingInt(@field(ZigEnum, name)));
    }
    for (std.meta.fieldNames(ZigEnum)) |name| {
        if (!@hasField(@TypeOf(values), name)) @compileError("not compared: " ++ name);
    }
}
