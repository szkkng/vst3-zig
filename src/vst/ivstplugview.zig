const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const ParamID = @import("vsttypes.zig").ParamID;

pub const IParameterFinder = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        findParameter: *const fn (this_interface: *anyopaque, x_pos: i32, y_pos: i32, result_tag: *ParamID) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x0F618302, 0x215D4587, 0xA512073C, 0x77B9D383);
};
