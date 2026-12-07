const builtin = @import("builtin");
const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const TChar = @import("vsttypes.zig").TChar;
const String128 = @import("vsttypes.zig").String128;
const ParamID = @import("vsttypes.zig").ParamID;

pub const NoteExpressionTypeID = enum(u32) {
    volume_type_id = 0,
    pan_type_id,
    tuning_type_id,
    vibrato_type_id,
    expression_type_id,
    brightness_type_id,
    text_type_id,
    phoneme_type_id,

    custom_start = 100000,
    custom_end = 200000,

    midi2_assignable_per_note_controller_start = 201000,
    midi2_assignable_per_note_controller_end = 201255,
    midi2_registered_per_note_controller_start = 202000,
    midi2_registered_per_note_controller_playing_position = 202000 + 0x0C,
    midi2_registered_per_note_controller_end = 202255,
    midi2_note_on_attribute_start = 203000,
    midi2_note_on_orchestral_articulation_start = 203000 + 0x10,
    midi2_note_on_orchestral_articulation_end = 203000 + 0x1F,
    midi2_note_on_attribute_end = 203255,
    midi2_note_off_attribute_start = 204000,
    midi2_note_off_orchestral_articulation = 204000 + 0x10,
    midi2_note_off_attribute_end = 204255,

    invalid_type_id = 0xFFFFFFFF,
    _,
};

pub const NoteExpressionValue = f64;

pub const NoteExpressionValueDescription = extern struct {
    default_value: NoteExpressionValue,
    minimum: NoteExpressionValue,
    maximum: NoteExpressionValue,
    step_count: i32,
};

const pack_4 = builtin.os.tag == .windows and @bitSizeOf(usize) != 64;

pub const NoteExpressionValueEvent = extern struct {
    type_id: NoteExpressionTypeID,
    note_id: i32,
    value: NoteExpressionValue align(if (pack_4) 4 else @alignOf(NoteExpressionValue)),
};

pub const NoteExpressionIntValueEvent = extern struct {
    type_id: NoteExpressionTypeID,
    note_id: i32,
    value: u64 align(if (pack_4) 4 else @alignOf(u64)),
};

pub const NoteExpressionTextEvent = extern struct {
    type_id: NoteExpressionTypeID,
    note_id: i32,
    text_len: u32,
    text: ?[*:0]const TChar,
};

pub const NoteExpressionTypeInfo = extern struct {
    type_id: NoteExpressionTypeID,
    title: String128,
    short_title: String128,
    units: String128,
    unit_id: i32,
    value_desc: NoteExpressionValueDescription,
    associated_parameter_id: ParamID,
    flags: Flags,

    pub const Flags = bitpack struct(i32) {
        is_bipolar: bool = false,
        is_one_shot: bool = false,
        is_absolute: bool = false,
        associated_parameter_id_valid: bool = false,
        _: u28 = 0,
    };
};

pub const INoteExpressionController = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getNoteExpressionCount: *const fn (this_interface: *anyopaque, bus_index: i32, channel: i16) callconv(plugin_api) i32,
        getNoteExpressionInfo: *const fn (this_interface: *anyopaque, bus_index: i32, channel: i16, note_expression_index: i32, info: *NoteExpressionTypeInfo) callconv(plugin_api) TResult,
        getNoteExpressionStringByValue: *const fn (this_interface: *anyopaque, bus_index: i32, channel: i16, id: NoteExpressionTypeID, value_normalized: NoteExpressionValue, string: *String128) callconv(plugin_api) TResult,
        getNoteExpressionValueByString: *const fn (this_interface: *anyopaque, bus_index: i32, channel: i16, id: NoteExpressionTypeID, string: ?[*:0]const TChar, value_normalized: *NoteExpressionValue) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xB7F8F859, 0x41234872, 0x91169581, 0x4F3721A3);
};

pub const KeyswitchTypeID = enum(u32) {
    note_on_keyswitch = 0,
    on_the_fly_keyswitch,
    on_release_keyswitch,
    key_range,
    _,
};

pub const KeyswitchInfo = extern struct {
    type_id: KeyswitchTypeID,
    title: String128,
    short_title: String128,
    keyswitch_min: i32,
    keyswitch_max: i32,
    key_remapped: i32,
    unit_id: i32,
    flags: i32,
};

pub const IKeyswitchController = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getKeyswitchCount: *const fn (this_interface: *anyopaque, bus_index: i32, channel: i16) callconv(plugin_api) i32,
        getKeyswitchInfo: *const fn (this_interface: *anyopaque, bus_index: i32, channel: i16, key_switch_index: i32, info: *KeyswitchInfo) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x1F2F76D3, 0xBFFB4B96, 0xB99527A5, 0x5EBCCEF4);
};
