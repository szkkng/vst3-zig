const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertEqualStrings(c.Steinberg_Vst_FunctionNameType_kCompGainReduction, vst3.function_name_type.comp_gain_reduction);
    abi.assertEqualStrings(c.Steinberg_Vst_FunctionNameType_kCompGainReductionMax, vst3.function_name_type.comp_gain_reduction_max);
    abi.assertEqualStrings(c.Steinberg_Vst_FunctionNameType_kCompGainReductionPeakHold, vst3.function_name_type.comp_gain_reduction_peak_hold);
    abi.assertEqualStrings(c.Steinberg_Vst_FunctionNameType_kCompResetGainReductionMax, vst3.function_name_type.comp_reset_gain_reduction_max);
    abi.assertEqualStrings(c.Steinberg_Vst_FunctionNameType_kLowLatencyMode, vst3.function_name_type.low_latency_mode);
    abi.assertEqualStrings(c.Steinberg_Vst_FunctionNameType_kDryWetMix, vst3.function_name_type.dry_wet_mix);
    abi.assertEqualStrings(c.Steinberg_Vst_FunctionNameType_kRandomize, vst3.function_name_type.randomize);
    abi.assertEqualStrings(c.Steinberg_Vst_FunctionNameType_kRandomizeAroundCurrent, vst3.function_name_type.randomize_around_current);
    abi.assertEqualStrings(c.Steinberg_Vst_FunctionNameType_kPanPosCenterX, vst3.function_name_type.pan_pos_center_x);
    abi.assertEqualStrings(c.Steinberg_Vst_FunctionNameType_kPanPosCenterY, vst3.function_name_type.pan_pos_center_y);
    abi.assertEqualStrings(c.Steinberg_Vst_FunctionNameType_kPanPosCenterZ, vst3.function_name_type.pan_pos_center_z);
    abi.assertInterface(c.Steinberg_Vst_IParameterFunctionName, c.Steinberg_Vst_IParameterFunctionName_iid, vst3.IParameterFunctionName);
}
