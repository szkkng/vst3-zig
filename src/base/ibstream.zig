const plugin_api = @import("fplatform.zig").plugin_api;
const TResult = @import("funknown.zig").TResult;
const inlineUid = @import("funknown.zig").inlineUid;
const FUnknown = @import("funknown.zig").FUnknown;

pub const IBStream = extern struct {
    vtable: *const VTable,

    pub const SeekMode = enum(i32) {
        set = 0,
        cur,
        end,
        _,
    };

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        read: *const fn (this_interface: *anyopaque, buffer: *anyopaque, num_bytes: i32, num_bytes_read: ?*i32) callconv(plugin_api) TResult,
        write: *const fn (this_interface: *anyopaque, buffer: *anyopaque, num_bytes: i32, num_bytes_written: ?*i32) callconv(plugin_api) TResult,
        seek: *const fn (this_interface: *anyopaque, pos: i64, mode: SeekMode, result: ?*i64) callconv(plugin_api) TResult,
        tell: *const fn (this_interface: *anyopaque, pos: *i64) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xC3BF6EA2, 0x30994752, 0x9B6BF990, 0x1EE33E9B);
};

pub const ISizeableStream = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getStreamSize: *const fn (this_interface: *anyopaque, size: *i64) callconv(plugin_api) TResult,
        setStreamSize: *const fn (this_interface: *anyopaque, size: i64) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x04F9549E, 0xE02F4E6E, 0x87E86A87, 0x47F4E17F);
};
