const TQuarterNotes = @import("vsttypes.zig").TQuarterNotes;
const TSamples = @import("vsttypes.zig").TSamples;

pub const FrameRate = extern struct {
    frames_per_second: u32,
    flags: Flags,

    pub const Flags = bitpack struct(u32) {
        pull_down_rate: bool = false,
        drop_rate: bool = false,
        _: u30 = 0,
    };
};

pub const Chord = extern struct {
    key_note: u8,
    root_note: u8,
    chord_mask: i16,

    pub const masks = struct {
        pub const chord = 0x0FFF;
        pub const reserved = 0xF000;
    };
};

pub const ProcessContext = extern struct {
    state: StatesAndFlags,

    sample_rate: f64,
    project_time_samples: TSamples,

    system_time: i64,
    continous_time_samples: TSamples,

    project_time_music: TQuarterNotes,
    bar_position_music: TQuarterNotes,
    cycle_start_music: TQuarterNotes,
    cycle_end_music: TQuarterNotes,

    tempo: f64,
    time_sig_numerator: i32,
    time_sig_denominator: i32,

    chord: Chord,

    smpte_offset_subframes: i32,
    frame_rate: FrameRate,

    samples_to_next_clock: i32,

    pub const StatesAndFlags = bitpack struct(u32) {
        _0: u1 = 0,
        playing: bool = false,
        cycle_active: bool = false,
        recording: bool = false,
        _4: u4 = 0,
        system_time_valid: bool = false,
        project_time_music_valid: bool = false,
        tempo_valid: bool = false,
        bar_position_valid: bool = false,
        cycle_valid: bool = false,
        time_sig_valid: bool = false,
        smpte_valid: bool = false,
        clock_valid: bool = false,
        _16: u1 = 0,
        cont_time_valid: bool = false,
        chord_valid: bool = false,
        _: u13 = 0,
    };
};
