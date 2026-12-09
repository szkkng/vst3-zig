const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const TChar = @import("vsttypes.zig").TChar;
const String128 = @import("vsttypes.zig").String128;

pub const IAttributeList = extern struct {
    vtable: *const VTable,

    pub const AttrID = [*:0]const u8;

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        setInt: *const fn (this_interface: *anyopaque, id: ?AttrID, value: i64) callconv(plugin_api) TResult,
        getInt: *const fn (this_interface: *anyopaque, id: ?AttrID, value: *i64) callconv(plugin_api) TResult,
        setFloat: *const fn (this_interface: *anyopaque, id: ?AttrID, value: f64) callconv(plugin_api) TResult,
        getFloat: *const fn (this_interface: *anyopaque, id: ?AttrID, value: *f64) callconv(plugin_api) TResult,
        setString: *const fn (this_interface: *anyopaque, id: ?AttrID, string: ?[*:0]const TChar) callconv(plugin_api) TResult,
        getString: *const fn (this_interface: *anyopaque, id: ?AttrID, string: [*]TChar, size_in_bytes: u32) callconv(plugin_api) TResult,
        setBinary: *const fn (this_interface: *anyopaque, id: ?AttrID, data: ?*const anyopaque, size_in_bytes: u32) callconv(plugin_api) TResult,
        getBinary: *const fn (this_interface: *anyopaque, id: ?AttrID, data: *?*const anyopaque, size_in_bytes: *u32) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x1E5F0AEB, 0xCC7F4533, 0xA2544011, 0x38AD5EE4);
};

pub const IStreamAttributes = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getFileName: *const fn (this_interface: *anyopaque, name: *String128) callconv(plugin_api) TResult,
        getAttributes: *const fn (this_interface: *anyopaque) callconv(plugin_api) ?*IAttributeList,
    };

    pub const iid = inlineUid(0xD6CE2FFC, 0xEFAF4B8C, 0x9E74F1BB, 0x12DA44B4);
};
