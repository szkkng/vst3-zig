const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertCompatible(c.Steinberg_Vst_ParameterInfo, vst3.ParameterInfo);
    const Flags = vst3.ParameterInfo.Flags;
    abi.assertEqual(c.Steinberg_Vst_ParameterInfo_ParameterFlags_kNoFlags, @backingInt(Flags.no_flags));
    abi.assertEqual(c.Steinberg_Vst_ParameterInfo_ParameterFlags_kCanAutomate, @backingInt(Flags{ .can_automate = true }));
    abi.assertEqual(c.Steinberg_Vst_ParameterInfo_ParameterFlags_kIsReadOnly, @backingInt(Flags{ .is_read_only = true }));
    abi.assertEqual(c.Steinberg_Vst_ParameterInfo_ParameterFlags_kIsWrapAround, @backingInt(Flags{ .is_wrap_around = true }));
    abi.assertEqual(c.Steinberg_Vst_ParameterInfo_ParameterFlags_kIsList, @backingInt(Flags{ .is_list = true }));
    abi.assertEqual(c.Steinberg_Vst_ParameterInfo_ParameterFlags_kIsHidden, @backingInt(Flags{ .is_hidden = true }));
    abi.assertEqual(c.Steinberg_Vst_ParameterInfo_ParameterFlags_kIsProgramChange, @backingInt(Flags{ .is_program_change = true }));
    abi.assertEqual(c.Steinberg_Vst_ParameterInfo_ParameterFlags_kIsBypass, @backingInt(Flags{ .is_bypass = true }));

    abi.assertEqualStrings(c.Steinberg_Vst_ViewType_kEditor, vst3.view_type.editor);
    abi.assertEqual(c.Steinberg_Vst_RestartFlags_kReloadComponent, @backingInt(vst3.RestartFlags{ .reload_component = true }));
    abi.assertEqual(c.Steinberg_Vst_RestartFlags_kIoChanged, @backingInt(vst3.RestartFlags{ .io_changed = true }));
    abi.assertEqual(c.Steinberg_Vst_RestartFlags_kParamValuesChanged, @backingInt(vst3.RestartFlags{ .param_values_changed = true }));
    abi.assertEqual(c.Steinberg_Vst_RestartFlags_kLatencyChanged, @backingInt(vst3.RestartFlags{ .latency_changed = true }));
    abi.assertEqual(c.Steinberg_Vst_RestartFlags_kParamTitlesChanged, @backingInt(vst3.RestartFlags{ .param_titles_changed = true }));
    abi.assertEqual(c.Steinberg_Vst_RestartFlags_kMidiCCAssignmentChanged, @backingInt(vst3.RestartFlags{ .midi_cc_assignment_changed = true }));
    abi.assertEqual(c.Steinberg_Vst_RestartFlags_kNoteExpressionChanged, @backingInt(vst3.RestartFlags{ .note_expression_changed = true }));
    abi.assertEqual(c.Steinberg_Vst_RestartFlags_kIoTitlesChanged, @backingInt(vst3.RestartFlags{ .io_titles_changed = true }));
    abi.assertEqual(c.Steinberg_Vst_RestartFlags_kPrefetchableSupportChanged, @backingInt(vst3.RestartFlags{ .prefetchable_support_changed = true }));
    abi.assertEqual(c.Steinberg_Vst_RestartFlags_kRoutingInfoChanged, @backingInt(vst3.RestartFlags{ .routing_info_changed = true }));
    abi.assertEqual(c.Steinberg_Vst_RestartFlags_kKeyswitchChanged, @backingInt(vst3.RestartFlags{ .keyswitch_changed = true }));
    abi.assertEqual(c.Steinberg_Vst_RestartFlags_kParamIDMappingChanged, @backingInt(vst3.RestartFlags{ .param_id_mapping_changed = true }));
    abi.assertInterface(c.Steinberg_Vst_IComponentHandler, c.Steinberg_Vst_IComponentHandler_iid, vst3.IComponentHandler);
    abi.assertInterface(c.Steinberg_Vst_IComponentHandler2, c.Steinberg_Vst_IComponentHandler2_iid, vst3.IComponentHandler2);
    abi.assertInterface(c.Steinberg_Vst_IComponentHandlerBusActivation, c.Steinberg_Vst_IComponentHandlerBusActivation_iid, vst3.IComponentHandlerBusActivation);

    abi.assertInterface(c.Steinberg_Vst_IProgress, c.Steinberg_Vst_IProgress_iid, vst3.IProgress);
    abi.assertEnum(c.Steinberg_uint32, vst3.IProgress.Type, .{
        .async_state_restoration = c.Steinberg_Vst_IProgress_ProgressType_AsyncStateRestoration,
        .ui_background_task = c.Steinberg_Vst_IProgress_ProgressType_UIBackgroundTask,
    });
    abi.assertCompatible(c.Steinberg_Vst_IProgress_ID, vst3.IProgress.ID);

    abi.assertInterface(c.Steinberg_Vst_IEditController, c.Steinberg_Vst_IEditController_iid, vst3.IEditController);
    abi.assertEnum(c.Steinberg_Vst_KnobMode, vst3.KnobMode, .{
        .circular = c.Steinberg_Vst_KnobModes_kCircularMode,
        .relativ_circular = c.Steinberg_Vst_KnobModes_kRelativCircularMode,
        .linear = c.Steinberg_Vst_KnobModes_kLinearMode,
    });
    abi.assertInterface(c.Steinberg_Vst_IEditController2, c.Steinberg_Vst_IEditController2_iid, vst3.IEditController2);
    abi.assertInterface(c.Steinberg_Vst_IMidiMapping, c.Steinberg_Vst_IMidiMapping_iid, vst3.IMidiMapping);
    abi.assertInterface(c.Steinberg_Vst_IEditControllerHostEditing, c.Steinberg_Vst_IEditControllerHostEditing_iid, vst3.IEditControllerHostEditing);
    abi.assertInterface(c.Steinberg_Vst_IComponentHandlerSystemTime, c.Steinberg_Vst_IComponentHandlerSystemTime_iid, vst3.IComponentHandlerSystemTime);
}
