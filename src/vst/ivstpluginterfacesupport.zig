const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const TUID = @import("../base/funknown.zig").TUID;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;

pub const IPlugInterfaceSupport = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        isPlugInterfaceSupported: *const fn (this_interface: *anyopaque, iid: *const TUID) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x4FB58B9E, 0x9EAA4E0F, 0xAB361C1C, 0xCCB56FEA);
};
