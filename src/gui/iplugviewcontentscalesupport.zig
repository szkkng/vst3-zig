const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;

pub const IPlugViewContentScaleSupport = extern struct {
    vtable: *const VTable,

    pub const ScaleFactor = f32;

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        setContentScaleFactor: *const fn (this_interface: *anyopaque, factor: ScaleFactor) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x65ED9690, 0x8AC44525, 0x8AADEF7A, 0x72EA703F);
};
