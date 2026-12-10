const plugin_api = @import("../base/fplatform.zig").plugin_api;
const FIDString = @import("../base/ftypes.zig").FIDString;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const UnitID = @import("vsttypes.zig").UnitID;
const ParamID = @import("vsttypes.zig").ParamID;

pub const function_name_type = struct {
    pub const comp_gain_reduction = "Comp:GainReduction";
    pub const comp_gain_reduction_max = "Comp:GainReductionMax";
    pub const comp_gain_reduction_peak_hold = "Comp:GainReductionPeakHold";
    pub const comp_reset_gain_reduction_max = "Comp:ResetGainReductionMax";

    pub const low_latency_mode = "LowLatencyMode";

    pub const dry_wet_mix = "DryWetMix";

    pub const randomize = "Randomize";
    pub const randomize_around_current = "RandomizeAroundCurrent";

    pub const pan_pos_center_x = "PanPosCenterX";
    pub const pan_pos_center_y = "PanPosCenterY";
    pub const pan_pos_center_z = "PanPosCenterZ";
};

pub const IParameterFunctionName = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getParameterIDFromFunctionName: *const fn (this_interface: *anyopaque, unit_id: UnitID, function_name: ?FIDString, param_id: *ParamID) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x6D21E1DC, 0x91199D4B, 0xA2A02FEF, 0x6C1AE55C);
};
