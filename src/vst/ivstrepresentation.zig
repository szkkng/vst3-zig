const plugin_api = @import("../base/fplatform.zig").plugin_api;
const FIDString = @import("../base/ftypes.zig").FIDString;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const IBStream = @import("../base/ibstream.zig").IBStream;

pub const RepresentationInfo = extern struct {
    vendor: [name_size]u8,
    name: [name_size]u8,
    version: [name_size]u8,
    host: [name_size]u8,

    pub const name_size = 64;
};

pub const IXmlRepresentationController = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getXmlRepresentationStream: *const fn (this_interface: *anyopaque, info: *RepresentationInfo, stream: ?*IBStream) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xA81A0471, 0x48C34DC4, 0xAC30C9E1, 0x3C8393D5);
};

pub const layer_type = struct {
    pub const knob = 0;
    pub const pressed_knob = 1;
    pub const switch_knob = 2;
    pub const @"switch" = 3;
    pub const led = 4;
    pub const link = 5;
    pub const display = 6;
    pub const fader = 7;
    pub const end_of_layer_type = 8;

    pub const fid_string = [_]?FIDString{
        "knob",
        "pressedKnob",
        "switchKnob",
        "switch",
        "LED",
        "link",
        "display",
        "fader",
        null,
    };
};

pub const curve_type = struct {
    pub const segment = "segment";
    pub const value_list = "valueList";
};

pub const attributes = struct {
    pub const style = "style";
    pub const led_style = "ledStyle";
    pub const switch_style = "switchStyle";
    pub const knob_turns_per_full_range = "turnsPerFullRange";
    pub const function = "function";
    pub const flags = "flags";
};

pub const attributes_function = struct {
    pub const pan_pos_center_x = "PanPosCenterX";
    pub const pan_pos_center_y = "PanPosCenterY";
    pub const pan_pos_front_left_x = "PanPosFrontLeftX";
    pub const pan_pos_front_left_y = "PanPosFrontLeftY";
    pub const pan_pos_front_right_x = "PanPosFrontRightX";
    pub const pan_pos_front_right_y = "PanPosFrontRightY";
    pub const pan_rotation = "PanRotation";
    pub const pan_law = "PanLaw";
    pub const pan_mirror_mode = "PanMirrorMode";
    pub const pan_lfe_gain = "PanLfeGain";
    pub const gain_reduction = "GainReduction";
    pub const solo = "Solo";
    pub const mute = "Mute";
    pub const volume = "Volume";
};

pub const attributes_style = struct {
    pub const inverse = "inverse";

    pub const led_wrap_left = "wrapLeft";
    pub const led_wrap_right = "wrapRight";
    pub const led_spread = "spread";
    pub const led_boost_cut = "boostCut";
    pub const led_single_dot = "singleDot";

    pub const switch_push = "push";
    pub const switch_push_inc_looped = "pushIncLooped";
    pub const switch_push_dec_looped = "pushDecLooped";
    pub const switch_push_inc = "pushInc";
    pub const switch_push_dec = "pushDec";
    pub const switch_latch = "latch";
};

pub const attributes_flags = struct {
    pub const hideable = "hideable";
};
