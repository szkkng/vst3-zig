const TChar = @import("vsttypes.zig").TChar;

pub const note_id_user_range = struct {
    pub const lower_bound = -10000;
    pub const upper_bound = -1000;
};

pub const NoteOnEvent = extern struct {
    channel: i16,
    pitch: i16,
    tuning: f32,
    velocity: f32,
    length: i32,
    note_id: i32,
};

pub const NoteOffEvent = extern struct {
    channel: i16,
    pitch: i16,
    velocity: f32,
    note_id: i32,
    tuning: f32,
};

pub const DataEvent = extern struct {
    size: u32,
    type: Types,
    bytes: ?[*]const u8,

    pub const Types = enum(u32) {
        midi_sys_ex = 0,
        _,
    };
};

pub const PolyPressureEvent = extern struct {
    channel: i16,
    pitch: i16,
    pressure: f32,
    note_id: i32,
};

pub const ChordEvent = extern struct {
    root: i16,
    bass_note: i16,
    mask: i16,
    text_len: u16,
    text: ?[*:0]const TChar,
};

pub const ScaleEvent = extern struct {
    root: i16,
    mask: i16,
    text_len: u16,
    text: ?[*:0]const TChar,
};

pub const LegacyMIDICCOutEvent = extern struct {
    control_number: u8,
    channel: i8,
    value: i8,
    value2: i8,
};
