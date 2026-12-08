const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFx, vst3.plug_type.fx);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxAnalyzer, vst3.plug_type.fx_analyzer);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxBass, vst3.plug_type.fx_bass);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxChannelStrip, vst3.plug_type.fx_channel_strip);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxDelay, vst3.plug_type.fx_delay);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxDistortion, vst3.plug_type.fx_distortion);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxDrums, vst3.plug_type.fx_drums);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxDynamics, vst3.plug_type.fx_dynamics);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxEQ, vst3.plug_type.fx_eq);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxFilter, vst3.plug_type.fx_filter);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxGenerator, vst3.plug_type.fx_generator);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxGuitar, vst3.plug_type.fx_guitar);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxInstrument, vst3.plug_type.fx_instrument);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxInstrumentExternal, vst3.plug_type.fx_instrument_external);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxMastering, vst3.plug_type.fx_mastering);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxMicrophone, vst3.plug_type.fx_microphone);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxModulation, vst3.plug_type.fx_modulation);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxNetwork, vst3.plug_type.fx_network);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxPitchShift, vst3.plug_type.fx_pitch_shift);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxRestoration, vst3.plug_type.fx_restoration);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxReverb, vst3.plug_type.fx_reverb);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxSpatial, vst3.plug_type.fx_spatial);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxSurround, vst3.plug_type.fx_surround);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxTools, vst3.plug_type.fx_tools);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kFxVocals, vst3.plug_type.fx_vocals);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kInstrument, vst3.plug_type.instrument);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kInstrumentDrum, vst3.plug_type.instrument_drum);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kInstrumentExternal, vst3.plug_type.instrument_external);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kInstrumentPiano, vst3.plug_type.instrument_piano);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kInstrumentSampler, vst3.plug_type.instrument_sampler);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kInstrumentSynth, vst3.plug_type.instrument_synth);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kInstrumentSynthSampler, vst3.plug_type.instrument_synth_sampler);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kAmbisonics, vst3.plug_type.ambisonics);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kAnalyzer, vst3.plug_type.analyzer);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kNoOfflineProcess, vst3.plug_type.no_offline_process);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kOnlyARA, vst3.plug_type.only_ara);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kOnlyOfflineProcess, vst3.plug_type.only_offline_process);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kOnlyRealTime, vst3.plug_type.only_real_time);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kSpatial, vst3.plug_type.spatial);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kSpatialFx, vst3.plug_type.spatial_fx);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kUpDownMix, vst3.plug_type.up_down_mix);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kMono, vst3.plug_type.mono);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kStereo, vst3.plug_type.stereo);
    abi.assertEqualStrings(c.Steinberg_Vst_PlugType_kSurround, vst3.plug_type.surround);
    abi.assertEqual(c.Steinberg_Vst_ComponentFlags_kDistributable, @backingInt(vst3.ComponentFlags{ .distributable = true }));
    abi.assertEqual(c.Steinberg_Vst_ComponentFlags_kSimpleModeSupported, @backingInt(vst3.ComponentFlags{ .simple_mode_supported = true }));
    abi.assertEnum(c.Steinberg_int32, vst3.SymbolicSampleSizes, .{
        .sample32 = c.Steinberg_Vst_SymbolicSampleSizes_kSample32,
        .sample64 = c.Steinberg_Vst_SymbolicSampleSizes_kSample64,
    });
    abi.assertEnum(c.Steinberg_int32, vst3.ProcessModes, .{
        .realtime = c.Steinberg_Vst_ProcessModes_kRealtime,
        .prefetch = c.Steinberg_Vst_ProcessModes_kPrefetch,
        .offline = c.Steinberg_Vst_ProcessModes_kOffline,
    });
    abi.assertEqual(c.Steinberg_Vst_kNoTail, vst3.no_tail);
    abi.assertEqual(c.Steinberg_Vst_kInfiniteTail, vst3.infinite_tail);
    abi.assertCompatible(c.Steinberg_Vst_ProcessSetup, vst3.ProcessSetup);
    abi.assertCompatible(c.Steinberg_Vst_AudioBusBuffers, vst3.AudioBusBuffers);
    abi.assertCompatible(c.Steinberg_Vst_ProcessData, vst3.ProcessData);
    abi.assertInterface(c.Steinberg_Vst_IAudioProcessor, c.Steinberg_Vst_IAudioProcessor_iid, vst3.IAudioProcessor);
    abi.assertInterface(c.Steinberg_Vst_IAudioPresentationLatency, c.Steinberg_Vst_IAudioPresentationLatency_iid, vst3.IAudioPresentationLatency);

    abi.assertInterface(c.Steinberg_Vst_IProcessContextRequirements, c.Steinberg_Vst_IProcessContextRequirements_iid, vst3.IProcessContextRequirements);
    const Flags = vst3.IProcessContextRequirements.Flags;
    abi.assertEqual(c.Steinberg_Vst_IProcessContextRequirements_Flags_kNeedSystemTime, @backingInt(Flags{ .need_system_time = true }));
    abi.assertEqual(c.Steinberg_Vst_IProcessContextRequirements_Flags_kNeedContinousTimeSamples, @backingInt(Flags{ .need_continous_time_samples = true }));
    abi.assertEqual(c.Steinberg_Vst_IProcessContextRequirements_Flags_kNeedProjectTimeMusic, @backingInt(Flags{ .need_project_time_music = true }));
    abi.assertEqual(c.Steinberg_Vst_IProcessContextRequirements_Flags_kNeedBarPositionMusic, @backingInt(Flags{ .need_bar_position_music = true }));
    abi.assertEqual(c.Steinberg_Vst_IProcessContextRequirements_Flags_kNeedCycleMusic, @backingInt(Flags{ .need_cycle_music = true }));
    abi.assertEqual(c.Steinberg_Vst_IProcessContextRequirements_Flags_kNeedSamplesToNextClock, @backingInt(Flags{ .need_samples_to_next_clock = true }));
    abi.assertEqual(c.Steinberg_Vst_IProcessContextRequirements_Flags_kNeedTempo, @backingInt(Flags{ .need_tempo = true }));
    abi.assertEqual(c.Steinberg_Vst_IProcessContextRequirements_Flags_kNeedTimeSignature, @backingInt(Flags{ .need_time_signature = true }));
    abi.assertEqual(c.Steinberg_Vst_IProcessContextRequirements_Flags_kNeedChord, @backingInt(Flags{ .need_chord = true }));
    abi.assertEqual(c.Steinberg_Vst_IProcessContextRequirements_Flags_kNeedFrameRate, @backingInt(Flags{ .need_frame_rate = true }));
    abi.assertEqual(c.Steinberg_Vst_IProcessContextRequirements_Flags_kNeedTransportState, @backingInt(Flags{ .need_transport_state = true }));
}
