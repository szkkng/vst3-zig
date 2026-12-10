const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertEnum(c.Steinberg_int32, vst3.TransportPositionType, .{
        .samples = c.Steinberg_Vst_TransportPositionType_Samples,
        .quarter_notes = c.Steinberg_Vst_TransportPositionType_QuarterNotes,
    });
    abi.assertCompatible(c.Steinberg_Vst_TransportPosition, vst3.TransportPosition);
    abi.assertInterface(c.Steinberg_Vst_ITransportControl, c.Steinberg_Vst_ITransportControl_iid, vst3.ITransportControl);
    abi.assertEnum(c.Steinberg_int32, vst3.ITransportControl.Action, .{
        .locate = c.Steinberg_Vst_ITransportControl_Action_Locate,
        .playback_start = c.Steinberg_Vst_ITransportControl_Action_PlaybackStart,
        .playback_stop = c.Steinberg_Vst_ITransportControl_Action_PlaybackStop,
        .locate_and_playback_start = c.Steinberg_Vst_ITransportControl_Action_LocateAndPlaybackStart,
        .playback_stop_and_locate = c.Steinberg_Vst_ITransportControl_Action_PlaybackStopAndLocate,
        .record_on_playback_start = c.Steinberg_Vst_ITransportControl_Action_RecordOnPlaybackStart,
        .locate_and_record_on_playback_start = c.Steinberg_Vst_ITransportControl_Action_LocateAndRecordOnPlaybackStart,
        .record_off = c.Steinberg_Vst_ITransportControl_Action_RecordOff,
        .record_off_playback_stop = c.Steinberg_Vst_ITransportControl_Action_RecordOffPlaybackStop,
        .record_off_playback_stop_and_locate = c.Steinberg_Vst_ITransportControl_Action_RecordOffPlaybackStopAndLocate,
        .set_cycle_start = c.Steinberg_Vst_ITransportControl_Action_SetCycleStart,
        .set_cycle_end = c.Steinberg_Vst_ITransportControl_Action_SetCycleEnd,
        .cycle_on = c.Steinberg_Vst_ITransportControl_Action_CycleOn,
        .cycle_off = c.Steinberg_Vst_ITransportControl_Action_CycleOff,
    });
}
