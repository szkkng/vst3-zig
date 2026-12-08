const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const NoteExpressionValueEvent = @import("ivstnoteexpression.zig").NoteExpressionValueEvent;
const NoteExpressionIntValueEvent = @import("ivstnoteexpression.zig").NoteExpressionIntValueEvent;
const NoteExpressionTextEvent = @import("ivstnoteexpression.zig").NoteExpressionTextEvent;
const TChar = @import("vsttypes.zig").TChar;
const TQuarterNotes = @import("vsttypes.zig").TQuarterNotes;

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

pub const Event = extern struct {
    bus_index: i32,
    sample_offset: i32,
    ppq_position: TQuarterNotes,
    flags: Flags,
    type: Types,
    specific: extern union {
        note_on: NoteOnEvent,
        note_off: NoteOffEvent,
        data: DataEvent,
        poly_pressure: PolyPressureEvent,
        note_expression_value: NoteExpressionValueEvent,
        note_expression_text: NoteExpressionTextEvent,
        note_expression_int_value: NoteExpressionIntValueEvent,
        chord: ChordEvent,
        scale: ScaleEvent,
        midi_cc_out: LegacyMIDICCOutEvent,
    },

    pub const Flags = bitpack struct(u16) {
        is_live: bool = false,
        _1: u13 = 0,
        user_reserved1: bool = false,
        user_reserved2: bool = false,
    };

    pub const Types = enum(u16) {
        note_on = 0,
        note_off = 1,
        data = 2,
        poly_pressure = 3,
        note_expression_value = 4,
        note_expression_text = 5,
        chord = 6,
        scale = 7,
        note_expression_int_value = 8,
        legacy_midi_cc_out = 65535,
        _,
    };
};

pub const IEventList = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getEventCount: *const fn (this_interface: *anyopaque) callconv(plugin_api) i32,
        getEvent: *const fn (this_interface: *anyopaque, index: i32, e: *Event) callconv(plugin_api) TResult,
        addEvent: *const fn (this_interface: *anyopaque, e: *Event) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x3A2C4214, 0x346349FE, 0xB2C4F397, 0xB9695A44);
};
