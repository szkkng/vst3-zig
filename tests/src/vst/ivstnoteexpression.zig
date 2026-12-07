const builtin = @import("builtin");
const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertEnum(c.Steinberg_Vst_NoteExpressionTypeID, vst3.NoteExpressionTypeID, .{
        .volume_type_id = c.Steinberg_Vst_NoteExpressionTypeIDs_kVolumeTypeID,
        .pan_type_id = c.Steinberg_Vst_NoteExpressionTypeIDs_kPanTypeID,
        .tuning_type_id = c.Steinberg_Vst_NoteExpressionTypeIDs_kTuningTypeID,
        .vibrato_type_id = c.Steinberg_Vst_NoteExpressionTypeIDs_kVibratoTypeID,
        .expression_type_id = c.Steinberg_Vst_NoteExpressionTypeIDs_kExpressionTypeID,
        .brightness_type_id = c.Steinberg_Vst_NoteExpressionTypeIDs_kBrightnessTypeID,
        .text_type_id = c.Steinberg_Vst_NoteExpressionTypeIDs_kTextTypeID,
        .phoneme_type_id = c.Steinberg_Vst_NoteExpressionTypeIDs_kPhonemeTypeID,
        .custom_start = c.Steinberg_Vst_NoteExpressionTypeIDs_kCustomStart,
        .custom_end = c.Steinberg_Vst_NoteExpressionTypeIDs_kCustomEnd,
        .midi2_assignable_per_note_controller_start = c.Steinberg_Vst_NoteExpressionTypeIDs_kMidi2AssignablePerNoteControllerStart,
        .midi2_assignable_per_note_controller_end = c.Steinberg_Vst_NoteExpressionTypeIDs_kMidi2AssignablePerNoteControllerEnd,
        .midi2_registered_per_note_controller_start = c.Steinberg_Vst_NoteExpressionTypeIDs_kMidi2RegisteredPerNoteControllerStart,
        .midi2_registered_per_note_controller_playing_position = c.Steinberg_Vst_NoteExpressionTypeIDs_kMidi2RegisteredPerNoteControllerPlayingPosition,
        .midi2_registered_per_note_controller_end = c.Steinberg_Vst_NoteExpressionTypeIDs_kMidi2RegisteredPerNoteControllerEnd,
        .midi2_note_on_attribute_start = c.Steinberg_Vst_NoteExpressionTypeIDs_kMidi2NoteOnAttributeStart,
        .midi2_note_on_orchestral_articulation_start = c.Steinberg_Vst_NoteExpressionTypeIDs_kMidi2NoteOnOrchestralArticulationStart,
        .midi2_note_on_orchestral_articulation_end = c.Steinberg_Vst_NoteExpressionTypeIDs_kMidi2NoteOnOrchestralArticulationEnd,
        .midi2_note_on_attribute_end = c.Steinberg_Vst_NoteExpressionTypeIDs_kMidi2NoteOnAttributeEnd,
        .midi2_note_off_attribute_start = c.Steinberg_Vst_NoteExpressionTypeIDs_kMidi2NoteOffAttributeStart,
        .midi2_note_off_orchestral_articulation = c.Steinberg_Vst_NoteExpressionTypeIDs_kMidi2NoteOffOrchestralArticulation,
        .midi2_note_off_attribute_end = c.Steinberg_Vst_NoteExpressionTypeIDs_kMidi2NoteOffAttributeEnd,
        .invalid_type_id = c.Steinberg_Vst_NoteExpressionTypeIDs_kInvalidTypeID,
    });

    abi.assertCompatible(c.Steinberg_Vst_NoteExpressionValue, vst3.NoteExpressionValue);

    abi.assertCompatible(c.Steinberg_Vst_NoteExpressionValueDescription, vst3.NoteExpressionValueDescription);

    if (builtin.os.tag == .windows and @bitSizeOf(usize) != 64) {
        abi.assertEqual(4, @alignOf(vst3.NoteExpressionValueEvent));
        abi.assertEqual(4, @alignOf(vst3.NoteExpressionIntValueEvent));
    } else {
        abi.assertCompatible(c.Steinberg_Vst_NoteExpressionValueEvent, vst3.NoteExpressionValueEvent);
        abi.assertCompatible(c.Steinberg_Vst_NoteExpressionIntValueEvent, vst3.NoteExpressionIntValueEvent);
    }

    abi.assertCompatible(c.Steinberg_Vst_NoteExpressionTextEvent, vst3.NoteExpressionTextEvent);

    abi.assertCompatible(c.Steinberg_Vst_NoteExpressionTypeInfo, vst3.NoteExpressionTypeInfo);
    const Flags = vst3.NoteExpressionTypeInfo.Flags;
    abi.assertEqual(c.Steinberg_Vst_NoteExpressionTypeInfo_NoteExpressionTypeFlags_kIsBipolar, @backingInt(Flags{ .is_bipolar = true }));
    abi.assertEqual(c.Steinberg_Vst_NoteExpressionTypeInfo_NoteExpressionTypeFlags_kIsOneShot, @backingInt(Flags{ .is_one_shot = true }));
    abi.assertEqual(c.Steinberg_Vst_NoteExpressionTypeInfo_NoteExpressionTypeFlags_kIsAbsolute, @backingInt(Flags{ .is_absolute = true }));
    abi.assertEqual(c.Steinberg_Vst_NoteExpressionTypeInfo_NoteExpressionTypeFlags_kAssociatedParameterIDValid, @backingInt(Flags{ .associated_parameter_id_valid = true }));

    abi.assertInterface(c.Steinberg_Vst_INoteExpressionController, c.Steinberg_Vst_INoteExpressionController_iid, vst3.INoteExpressionController);

    abi.assertEnum(c.Steinberg_Vst_KeyswitchTypeID, vst3.KeyswitchTypeID, .{
        .note_on_keyswitch = c.Steinberg_Vst_KeyswitchTypeIDs_kNoteOnKeyswitchTypeID,
        .on_the_fly_keyswitch = c.Steinberg_Vst_KeyswitchTypeIDs_kOnTheFlyKeyswitchTypeID,
        .on_release_keyswitch = c.Steinberg_Vst_KeyswitchTypeIDs_kOnReleaseKeyswitchTypeID,
        .key_range = c.Steinberg_Vst_KeyswitchTypeIDs_kKeyRangeTypeID,
    });

    abi.assertCompatible(c.Steinberg_Vst_KeyswitchInfo, vst3.KeyswitchInfo);

    abi.assertInterface(c.Steinberg_Vst_IKeyswitchController, c.Steinberg_Vst_IKeyswitchController_iid, vst3.IKeyswitchController);
}
