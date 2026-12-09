const plugin_api = @import("../base/fplatform.zig").plugin_api;
const FIDString = @import("../base/ftypes.zig").FIDString;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const IAttributeList = @import("ivstattributes.zig").IAttributeList;

pub const IMessage = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getMessageID: *const fn (this_interface: *anyopaque) callconv(plugin_api) ?FIDString,
        setMessageID: *const fn (this_interface: *anyopaque, id: ?FIDString) callconv(plugin_api) void,
        getAttributes: *const fn (this_interface: *anyopaque) callconv(plugin_api) ?*IAttributeList,
    };

    pub const iid = inlineUid(0x936F033B, 0xC6C047DB, 0xBB0882F8, 0x13C1E613);
};

pub const IConnectionPoint = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        connect: *const fn (this_interface: *anyopaque, other: ?*IConnectionPoint) callconv(plugin_api) TResult,
        disconnect: *const fn (this_interface: *anyopaque, other: ?*IConnectionPoint) callconv(plugin_api) TResult,
        notify: *const fn (this_interface: *anyopaque, message: ?*IMessage) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x70A4156F, 0x6E6E4026, 0x989148BF, 0xAA60D8D1);
};
