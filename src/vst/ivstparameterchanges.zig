const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const ParamValue = @import("vsttypes.zig").ParamValue;
const ParamID = @import("vsttypes.zig").ParamID;

pub const IParamValueQueue = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getParameterId: *const fn (this_interface: *anyopaque) callconv(plugin_api) ParamID,
        getPointCount: *const fn (this_interface: *anyopaque) callconv(plugin_api) i32,
        getPoint: *const fn (this_interface: *anyopaque, index: i32, sample_offset: *i32, value: *ParamValue) callconv(plugin_api) TResult,
        addPoint: *const fn (this_interface: *anyopaque, sample_offset: i32, value: ParamValue, index: *i32) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x01263A18, 0xED074F6F, 0x98C9D356, 0x4686F9BA);
};

pub const IParameterChanges = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getParameterCount: *const fn (this_interface: *anyopaque) callconv(plugin_api) i32,
        getParameterData: *const fn (this_interface: *anyopaque, index: i32) callconv(plugin_api) ?*IParamValueQueue,
        addParameterData: *const fn (this_interface: *anyopaque, id: *const ParamID, index: *i32) callconv(plugin_api) ?*IParamValueQueue,
    };

    pub const iid = inlineUid(0xA4779663, 0x0BB64A56, 0xB44384A8, 0x466FEB9D);
};
