const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertCompatible(c.Steinberg_Vst_TChar, vst3.TChar);
    abi.assertCompatible(c.Steinberg_Vst_String128, vst3.String128);
    abi.assertCompatible(c.Steinberg_Vst_CString, vst3.CString);

    abi.assertCompatible(c.Steinberg_Vst_MediaType, vst3.MediaType);
    abi.assertCompatible(c.Steinberg_Vst_BusDirection, vst3.BusDirection);
    abi.assertCompatible(c.Steinberg_Vst_BusType, vst3.BusType);
    abi.assertCompatible(c.Steinberg_Vst_IoMode, vst3.IoMode);
    abi.assertCompatible(c.Steinberg_Vst_UnitID, vst3.UnitID);

    abi.assertCompatible(c.Steinberg_Vst_ParamValue, vst3.ParamValue);
    abi.assertCompatible(c.Steinberg_Vst_ParamID, vst3.ParamID);

    abi.assertCompatible(c.Steinberg_Vst_ProgramListID, vst3.ProgramListID);
    abi.assertCompatible(c.Steinberg_Vst_CtrlNumber, vst3.CtrlNumber);

    abi.assertCompatible(c.Steinberg_Vst_TQuarterNotes, vst3.TQuarterNotes);
    abi.assertCompatible(c.Steinberg_Vst_TSamples, vst3.TSamples);

    abi.assertCompatible(c.Steinberg_Vst_ColorSpec, vst3.ColorSpec);

    abi.assertEqual(c.Steinberg_Vst_kNoParamId, vst3.no_param_id);
    abi.assertEqual(c.Steinberg_Vst_kMinParamId, vst3.min_param_id);
    abi.assertEqual(c.Steinberg_Vst_kMaxParamId, vst3.max_param_id);
    abi.assertEqual(c.Steinberg_Vst_kStepCountContinuous, vst3.step_count.continuous);
    abi.assertEqual(c.Steinberg_Vst_kStepCountToggle, vst3.step_count.toggle);

    abi.assertCompatible(c.Steinberg_Vst_Sample32, vst3.Sample32);
    abi.assertCompatible(c.Steinberg_Vst_Sample64, vst3.Sample64);
    abi.assertCompatible(c.Steinberg_Vst_SampleRate, vst3.SampleRate);

    abi.assertCompatible(c.Steinberg_Vst_SpeakerArrangement, vst3.SpeakerArrangement);
    abi.assertCompatible(c.Steinberg_Vst_Speaker, vst3.Speaker);

    abi.assertEqualStrings(c.Steinberg_Vst_SDKVersionString, vst3.sdk_version.string);

    abi.assertEqual(c.Steinberg_Vst_SDKVersionMajor, vst3.sdk_version.major);
    abi.assertEqual(c.Steinberg_Vst_SDKVersionMinor, vst3.sdk_version.minor);
    abi.assertEqual(c.Steinberg_Vst_SDKVersionSub, vst3.sdk_version.sub);

    abi.assertEqual(c.Steinberg_Vst_SDKVersion, vst3.sdk_version.current);

    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_8_0, vst3.sdk_version.@"3_8_0");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_14, vst3.sdk_version.@"3_7_14");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_13, vst3.sdk_version.@"3_7_13");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_12, vst3.sdk_version.@"3_7_12");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_11, vst3.sdk_version.@"3_7_11");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_10, vst3.sdk_version.@"3_7_10");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_9, vst3.sdk_version.@"3_7_9");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_8, vst3.sdk_version.@"3_7_8");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_7, vst3.sdk_version.@"3_7_7");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_6, vst3.sdk_version.@"3_7_6");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_5, vst3.sdk_version.@"3_7_5");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_4, vst3.sdk_version.@"3_7_4");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_3, vst3.sdk_version.@"3_7_3");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_2, vst3.sdk_version.@"3_7_2");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_1, vst3.sdk_version.@"3_7_1");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_7_0, vst3.sdk_version.@"3_7_0");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_6_14, vst3.sdk_version.@"3_6_14");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_6_13, vst3.sdk_version.@"3_6_13");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_6_12, vst3.sdk_version.@"3_6_12");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_6_11, vst3.sdk_version.@"3_6_11");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_6_10, vst3.sdk_version.@"3_6_10");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_6_9, vst3.sdk_version.@"3_6_9");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_6_8, vst3.sdk_version.@"3_6_8");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_6_7, vst3.sdk_version.@"3_6_7");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_6_6, vst3.sdk_version.@"3_6_6");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_6_5, vst3.sdk_version.@"3_6_5");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_6_0, vst3.sdk_version.@"3_6_0");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_5_0, vst3.sdk_version.@"3_5_0");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_1_0, vst3.sdk_version.@"3_1_0");
    abi.assertEqual(c.Steinberg_Vst_SDKVersion_3_0_0, vst3.sdk_version.@"3_0_0");
}
