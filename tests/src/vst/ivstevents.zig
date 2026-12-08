const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertEqual(c.Steinberg_Vst_NoteIDUserRange_kNoteIDUserRangeLowerBound, vst3.note_id_user_range.lower_bound);
    abi.assertEqual(c.Steinberg_Vst_NoteIDUserRange_kNoteIDUserRangeUpperBound, vst3.note_id_user_range.upper_bound);

    abi.assertCompatible(c.Steinberg_Vst_NoteOnEvent, vst3.NoteOnEvent);

    abi.assertCompatible(c.Steinberg_Vst_NoteOffEvent, vst3.NoteOffEvent);

    abi.assertCompatible(c.Steinberg_Vst_DataEvent, vst3.DataEvent);
    abi.assertEnum(c.Steinberg_uint32, vst3.DataEvent.Types, .{
        .midi_sys_ex = c.Steinberg_Vst_DataEvent_DataTypes_kMidiSysEx,
    });

    abi.assertCompatible(c.Steinberg_Vst_PolyPressureEvent, vst3.PolyPressureEvent);

    abi.assertCompatible(c.Steinberg_Vst_ChordEvent, vst3.ChordEvent);

    abi.assertCompatible(c.Steinberg_Vst_ScaleEvent, vst3.ScaleEvent);

    abi.assertCompatible(c.Steinberg_Vst_LegacyMIDICCOutEvent, vst3.LegacyMIDICCOutEvent);
}
