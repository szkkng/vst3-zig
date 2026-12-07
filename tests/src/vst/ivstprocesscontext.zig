const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertCompatible(c.Steinberg_Vst_FrameRate, vst3.FrameRate);
    const Flags = vst3.FrameRate.Flags;
    abi.assertEqual(c.Steinberg_Vst_FrameRate_FrameRateFlags_kPullDownRate, @backingInt(Flags{ .pull_down_rate = true }));
    abi.assertEqual(c.Steinberg_Vst_FrameRate_FrameRateFlags_kDropRate, @backingInt(Flags{ .drop_rate = true }));

    abi.assertCompatible(c.Steinberg_Vst_Chord, vst3.Chord);
    abi.assertEqual(c.Steinberg_Vst_Chord_Masks_kChordMask, vst3.Chord.masks.chord);
    abi.assertEqual(c.Steinberg_Vst_Chord_Masks_kReservedMask, vst3.Chord.masks.reserved);

    abi.assertCompatible(c.Steinberg_Vst_ProcessContext, vst3.ProcessContext);
    const StatesAndFlags = vst3.ProcessContext.StatesAndFlags;
    abi.assertEqual(c.Steinberg_Vst_ProcessContext_StatesAndFlags_kPlaying, @backingInt(StatesAndFlags{ .playing = true }));
    abi.assertEqual(c.Steinberg_Vst_ProcessContext_StatesAndFlags_kCycleActive, @backingInt(StatesAndFlags{ .cycle_active = true }));
    abi.assertEqual(c.Steinberg_Vst_ProcessContext_StatesAndFlags_kRecording, @backingInt(StatesAndFlags{ .recording = true }));
    abi.assertEqual(c.Steinberg_Vst_ProcessContext_StatesAndFlags_kSystemTimeValid, @backingInt(StatesAndFlags{ .system_time_valid = true }));
    abi.assertEqual(c.Steinberg_Vst_ProcessContext_StatesAndFlags_kContTimeValid, @backingInt(StatesAndFlags{ .cont_time_valid = true }));
    abi.assertEqual(c.Steinberg_Vst_ProcessContext_StatesAndFlags_kProjectTimeMusicValid, @backingInt(StatesAndFlags{ .project_time_music_valid = true }));
    abi.assertEqual(c.Steinberg_Vst_ProcessContext_StatesAndFlags_kBarPositionValid, @backingInt(StatesAndFlags{ .bar_position_valid = true }));
    abi.assertEqual(c.Steinberg_Vst_ProcessContext_StatesAndFlags_kCycleValid, @backingInt(StatesAndFlags{ .cycle_valid = true }));
    abi.assertEqual(c.Steinberg_Vst_ProcessContext_StatesAndFlags_kTempoValid, @backingInt(StatesAndFlags{ .tempo_valid = true }));
    abi.assertEqual(c.Steinberg_Vst_ProcessContext_StatesAndFlags_kTimeSigValid, @backingInt(StatesAndFlags{ .time_sig_valid = true }));
    abi.assertEqual(c.Steinberg_Vst_ProcessContext_StatesAndFlags_kChordValid, @backingInt(StatesAndFlags{ .chord_valid = true }));
    abi.assertEqual(c.Steinberg_Vst_ProcessContext_StatesAndFlags_kSmpteValid, @backingInt(StatesAndFlags{ .smpte_valid = true }));
    abi.assertEqual(c.Steinberg_Vst_ProcessContext_StatesAndFlags_kClockValid, @backingInt(StatesAndFlags{ .clock_valid = true }));
}
