const builtin = @import("builtin");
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

    if (builtin.os.tag == .windows and @bitSizeOf(usize) != 64) {
        abi.assertEqual(40, @sizeOf(vst3.Event));
    } else {
        abi.assertCompatible(c.Steinberg_Vst_Event, vst3.Event);
    }
    const Flags = vst3.Event.Flags;
    abi.assertEqual(c.Steinberg_Vst_Event_EventFlags_kIsLive, @backingInt(Flags{ .is_live = true }));
    abi.assertEqual(c.Steinberg_Vst_Event_EventFlags_kUserReserved1, @backingInt(Flags{ .user_reserved1 = true }));
    abi.assertEqual(c.Steinberg_Vst_Event_EventFlags_kUserReserved2, @backingInt(Flags{ .user_reserved2 = true }));
    abi.assertEnum(c.Steinberg_uint16, vst3.Event.Types, .{
        .note_on = c.Steinberg_Vst_Event_EventTypes_kNoteOnEvent,
        .note_off = c.Steinberg_Vst_Event_EventTypes_kNoteOffEvent,
        .data = c.Steinberg_Vst_Event_EventTypes_kDataEvent,
        .poly_pressure = c.Steinberg_Vst_Event_EventTypes_kPolyPressureEvent,
        .note_expression_value = c.Steinberg_Vst_Event_EventTypes_kNoteExpressionValueEvent,
        .note_expression_text = c.Steinberg_Vst_Event_EventTypes_kNoteExpressionTextEvent,
        .chord = c.Steinberg_Vst_Event_EventTypes_kChordEvent,
        .scale = c.Steinberg_Vst_Event_EventTypes_kScaleEvent,
        .note_expression_int_value = c.Steinberg_Vst_Event_EventTypes_kNoteExpressionIntValueEvent,
        .legacy_midi_cc_out = c.Steinberg_Vst_Event_EventTypes_kLegacyMIDICCOutEvent,
    });

    abi.assertInterface(c.Steinberg_Vst_IEventList, c.Steinberg_Vst_IEventList_iid, vst3.IEventList);
}
