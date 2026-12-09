const std = @import("std");
const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TBool = @import("../base/ftypes.zig").TBool;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const BusDirection = @import("ivstcomponent.zig").BusDirection;
const IEventList = @import("ivstevents.zig").IEventList;
const IParameterChanges = @import("ivstparameterchanges.zig").IParameterChanges;
const ProcessContext = @import("ivstprocesscontext.zig").ProcessContext;
const SpeakerArrangement = @import("vstspeaker.zig").SpeakerArrangement;
const Sample32 = @import("vsttypes.zig").Sample32;
const Sample64 = @import("vsttypes.zig").Sample64;
const SampleRate = @import("vsttypes.zig").SampleRate;

pub const audio_effect_class = "Audio Module Class";

pub const plug_type = struct {
    pub const fx = "Fx";
    pub const fx_analyzer = "Fx|Analyzer";
    pub const fx_bass = "Fx|Bass";
    pub const fx_channel_strip = "Fx|Channel Strip";
    pub const fx_delay = "Fx|Delay";
    pub const fx_distortion = "Fx|Distortion";
    pub const fx_drums = "Fx|Drums";
    pub const fx_dynamics = "Fx|Dynamics";
    pub const fx_eq = "Fx|EQ";
    pub const fx_filter = "Fx|Filter";
    pub const fx_generator = "Fx|Generator";
    pub const fx_guitar = "Fx|Guitar";
    pub const fx_instrument = "Fx|Instrument";
    pub const fx_instrument_external = "Fx|Instrument|External";
    pub const fx_mastering = "Fx|Mastering";
    pub const fx_microphone = "Fx|Microphone";
    pub const fx_modulation = "Fx|Modulation";
    pub const fx_network = "Fx|Network";
    pub const fx_pitch_shift = "Fx|Pitch Shift";
    pub const fx_restoration = "Fx|Restoration";
    pub const fx_reverb = "Fx|Reverb";
    pub const fx_spatial = "Fx|Spatial";
    pub const fx_surround = "Fx|Surround";
    pub const fx_tools = "Fx|Tools";
    pub const fx_vocals = "Fx|Vocals";

    pub const instrument = "Instrument";
    pub const instrument_drum = "Instrument|Drum";
    pub const instrument_external = "Instrument|External";
    pub const instrument_piano = "Instrument|Piano";
    pub const instrument_sampler = "Instrument|Sampler";
    pub const instrument_synth = "Instrument|Synth";
    pub const instrument_synth_sampler = "Instrument|Synth|Sampler";

    pub const ambisonics = "Ambisonics";
    pub const analyzer = "Analyzer";
    pub const no_offline_process = "NoOfflineProcess";
    pub const only_ara = "OnlyARA";
    pub const only_offline_process = "OnlyOfflineProcess";
    pub const only_real_time = "OnlyRT";
    pub const spatial = "Spatial";
    pub const spatial_fx = "Spatial|Fx";
    pub const up_down_mix = "Up-Downmix";

    pub const mono = "Mono";
    pub const stereo = "Stereo";
    pub const surround = "Surround";
};

pub const ComponentFlags = bitpack struct(u32) {
    distributable: bool = false,
    simple_mode_supported: bool = false,
    _: u30 = 0,
};

pub const SymbolicSampleSizes = enum(i32) {
    sample32,
    sample64,
    _,
};

pub const ProcessModes = enum(i32) {
    realtime,
    prefetch,
    offline,
    _,
};

pub const no_tail: u32 = 0;
pub const infinite_tail: u32 = std.math.maxInt(u32);

pub const ProcessSetup = extern struct {
    process_mode: ProcessModes,
    symbolic_sample_size: SymbolicSampleSizes,
    max_samples_per_block: i32,
    sample_rate: SampleRate,
};

pub const AudioBusBuffers = extern struct {
    num_channels: i32,
    silence_flags: u64,
    channel_buffers: extern union {
        @"32": ?[*]?[*]Sample32,
        @"64": ?[*]?[*]Sample64,
    },
};

pub const ProcessData = extern struct {
    process_mode: ProcessModes,
    symbolic_sample_size: SymbolicSampleSizes,
    num_samples: i32,
    num_inputs: i32,
    num_outputs: i32,
    inputs: ?[*]AudioBusBuffers,
    outputs: ?[*]AudioBusBuffers,

    input_parameter_changes: ?*IParameterChanges,
    output_parameter_changes: ?*IParameterChanges,
    input_events: ?*IEventList,
    output_events: ?*IEventList,
    process_context: ?*ProcessContext,
};

pub const IAudioProcessor = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        setBusArrangements: *const fn (this_interface: *anyopaque, inputs: ?[*]SpeakerArrangement, num_ins: i32, outputs: ?[*]SpeakerArrangement, num_outs: i32) callconv(plugin_api) TResult,
        getBusArrangement: *const fn (this_interface: *anyopaque, dir: BusDirection, index: i32, arr: *SpeakerArrangement) callconv(plugin_api) TResult,
        canProcessSampleSize: *const fn (this_interface: *anyopaque, symbolic_sample_size: SymbolicSampleSizes) callconv(plugin_api) TResult,
        getLatencySamples: *const fn (this_interface: *anyopaque) callconv(plugin_api) u32,
        setupProcessing: *const fn (this_interface: *anyopaque, setup: *ProcessSetup) callconv(plugin_api) TResult,
        setProcessing: *const fn (this_interface: *anyopaque, state: TBool) callconv(plugin_api) TResult,
        process: *const fn (this_interface: *anyopaque, data: *ProcessData) callconv(plugin_api) TResult,
        getTailSamples: *const fn (this_interface: *anyopaque) callconv(plugin_api) u32,
    };

    pub const iid = inlineUid(0x42043F99, 0xB7DA453C, 0xA569E79D, 0x9AAEC33D);
};

pub const IAudioPresentationLatency = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        setAudioPresentationLatencySamples: *const fn (this_interface: *anyopaque, dir: BusDirection, bus_index: i32, latency_in_samples: u32) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x309ECE78, 0xEB7D4FAE, 0x8B2225D9, 0x09FD08B6);
};

pub const IProcessContextRequirements = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getProcessContextRequirements: *const fn (this_interface: *anyopaque) callconv(plugin_api) Flags,
    };

    pub const Flags = bitpack struct(u32) {
        need_system_time: bool = false,
        need_continous_time_samples: bool = false,
        need_project_time_music: bool = false,
        need_bar_position_music: bool = false,
        need_cycle_music: bool = false,
        need_samples_to_next_clock: bool = false,
        need_tempo: bool = false,
        need_time_signature: bool = false,
        need_chord: bool = false,
        need_frame_rate: bool = false,
        need_transport_state: bool = false,
        _: u21 = 0,
    };

    pub const iid = inlineUid(0x2A654303, 0xEF764E3D, 0x95B5FE83, 0x730EF6D0);
};
