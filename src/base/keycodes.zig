pub const virtual_key_codes = struct {
    pub const key_back = 1;
    pub const key_tab = 2;
    pub const key_clear = 3;
    pub const key_return = 4;
    pub const key_pause = 5;
    pub const key_escape = 6;
    pub const key_space = 7;
    pub const key_next = 8;
    pub const key_end = 9;
    pub const key_home = 10;

    pub const key_left = 11;
    pub const key_up = 12;
    pub const key_right = 13;
    pub const key_down = 14;
    pub const key_pageup = 15;
    pub const key_pagedown = 16;

    pub const key_select = 17;
    pub const key_print = 18;
    pub const key_enter = 19;
    pub const key_snapshot = 20;
    pub const key_insert = 21;
    pub const key_delete = 22;
    pub const key_help = 23;
    pub const key_numpad0 = 24;
    pub const key_numpad1 = 25;
    pub const key_numpad2 = 26;
    pub const key_numpad3 = 27;
    pub const key_numpad4 = 28;
    pub const key_numpad5 = 29;
    pub const key_numpad6 = 30;
    pub const key_numpad7 = 31;
    pub const key_numpad8 = 32;
    pub const key_numpad9 = 33;
    pub const key_multiply = 34;
    pub const key_add = 35;
    pub const key_separator = 36;
    pub const key_subtract = 37;
    pub const key_decimal = 38;
    pub const key_divide = 39;
    pub const key_f1 = 40;
    pub const key_f2 = 41;
    pub const key_f3 = 42;
    pub const key_f4 = 43;
    pub const key_f5 = 44;
    pub const key_f6 = 45;
    pub const key_f7 = 46;
    pub const key_f8 = 47;
    pub const key_f9 = 48;
    pub const key_f10 = 49;
    pub const key_f11 = 50;
    pub const key_f12 = 51;
    pub const key_numlock = 52;
    pub const key_scroll = 53;

    pub const key_shift = 54;
    pub const key_control = 55;
    pub const key_alt = 56;

    pub const key_equals = 57;
    pub const key_contextmenu = 58;

    pub const key_media_play = 59;
    pub const key_media_stop = 60;
    pub const key_media_prev = 61;
    pub const key_media_next = 62;
    pub const key_volume_up = 63;
    pub const key_volume_down = 64;

    pub const key_f13 = 65;
    pub const key_f14 = 66;
    pub const key_f15 = 67;
    pub const key_f16 = 68;
    pub const key_f17 = 69;
    pub const key_f18 = 70;
    pub const key_f19 = 71;
    pub const key_f20 = 72;
    pub const key_f21 = 73;
    pub const key_f22 = 74;
    pub const key_f23 = 75;
    pub const key_f24 = 76;

    pub const key_super = 77;

    pub const vkey_first_code = key_back;
    pub const vkey_last_code = key_super;

    pub const vkey_first_ascii = 128;
};

pub const KeyModifier = bitpack struct(i16) {
    shift_key: bool = false,
    alternate_key: bool = false,
    command_key: bool = false,
    control_key: bool = false,
    _: u12 = 0,
};
