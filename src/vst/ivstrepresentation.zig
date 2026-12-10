const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const IBStream = @import("../base/ibstream.zig").IBStream;

pub const RepresentationInfo = extern struct {
    vendor: [name_size]u8,
    name: [name_size]u8,
    version: [name_size]u8,
    host: [name_size]u8,

    pub const name_size = 64;
};

pub const IXmlRepresentationController = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getXmlRepresentationStream: *const fn (this_interface: *anyopaque, info: *RepresentationInfo, stream: ?*IBStream) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xA81A0471, 0x48C34DC4, 0xAC30C9E1, 0x3C8393D5);
};
