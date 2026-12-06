const std = @import("std");
const com_compatible = @import("fplatform.zig").com_compatible;
const plugin_api = @import("fplatform.zig").plugin_api;

pub const FUnknown = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: *const fn (this_interface: *anyopaque, iid: *const TUID, obj: *?*anyopaque) callconv(plugin_api) TResult,
        addRef: *const fn (this_interface: *anyopaque) callconv(plugin_api) u32,
        release: *const fn (this_interface: *anyopaque) callconv(plugin_api) u32,
    };

    pub const iid = inlineUid(0x00000000, 0x00000000, 0xC0000000, 0x00000046);
};

pub const TResult = enum(i32) {
    no_interface = resultCode(0x80004002, -1),
    result_ok = 0,
    result_false = 1,
    invalid_argument = resultCode(0x80070057, 2),
    not_implemented = resultCode(0x80004001, 3),
    internal_error = resultCode(0x80004005, 4),
    not_initialized = resultCode(0x8000FFFF, 5),
    out_of_memory = resultCode(0x8007000E, 6),
    _,

    pub const result_true: @This() = .result_ok;
};

fn resultCode(com: u32, non_com: i32) i32 {
    return if (com_compatible) @bitCast(com) else non_com;
}

pub const TUID = [16]u8;

pub fn inlineUid(l1: u32, l2: u32, l3: u32, l4: u32) TUID {
    var uid: TUID = undefined;
    if (com_compatible) {
        std.mem.writeInt(u32, uid[0..4], l1, .little);
        std.mem.writeInt(u16, uid[4..6], @truncate(l2 >> 16), .little);
        std.mem.writeInt(u16, uid[6..8], @truncate(l2), .little);
    } else {
        std.mem.writeInt(u32, uid[0..4], l1, .big);
        std.mem.writeInt(u32, uid[4..8], l2, .big);
    }
    std.mem.writeInt(u32, uid[8..12], l3, .big);
    std.mem.writeInt(u32, uid[12..16], l4, .big);
    return uid;
}
