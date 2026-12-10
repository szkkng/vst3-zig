const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const TUID = @import("../base/funknown.zig").TUID;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const ParamID = @import("vsttypes.zig").ParamID;

pub const IRemapParamID = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getCompatibleParamID: *const fn (this_interface: *anyopaque, plugin_to_replace_uid: *const TUID, old_param_id: ParamID, new_param_id: *ParamID) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x2B88021E, 0x6286B646, 0xB49DF76A, 0x5663061C);
};
