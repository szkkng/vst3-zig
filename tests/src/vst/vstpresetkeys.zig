const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertEqualStrings(c.Steinberg_Vst_PresetAttributes_kPlugInName, vst3.preset_attributes.plug_in_name);
    abi.assertEqualStrings(c.Steinberg_Vst_PresetAttributes_kPlugInCategory, vst3.preset_attributes.plug_in_category);
    abi.assertEqualStrings(c.Steinberg_Vst_PresetAttributes_kInstrument, vst3.preset_attributes.instrument);
    abi.assertEqualStrings(c.Steinberg_Vst_PresetAttributes_kStyle, vst3.preset_attributes.style);
    abi.assertEqualStrings(c.Steinberg_Vst_PresetAttributes_kCharacter, vst3.preset_attributes.character);
    abi.assertEqualStrings(c.Steinberg_Vst_PresetAttributes_kStateType, vst3.preset_attributes.state_type);
    abi.assertEqualStrings(c.Steinberg_Vst_PresetAttributes_kFilePathStringType, vst3.preset_attributes.file_path_string_type);
    abi.assertEqualStrings(c.Steinberg_Vst_PresetAttributes_kName, vst3.preset_attributes.name);
    abi.assertEqualStrings(c.Steinberg_Vst_PresetAttributes_kFileName, vst3.preset_attributes.file_name);
    abi.assertEqualStrings(c.Steinberg_Vst_StateType_kProject, vst3.state_type.project);
    abi.assertEqualStrings(c.Steinberg_Vst_StateType_kDefault, vst3.state_type.default);
    abi.assertEqualStrings(c.Steinberg_Vst_StateType_kTrackPreset, vst3.state_type.track_preset);
}
