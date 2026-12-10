const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;

pub const note_on_orchestral_articulation = struct {
    pub const Variations = extern struct {
        variation: [num_sub_classes]u8,

        pub const num_sub_classes = 16;
    };

    pub const ClassificationVariations = extern struct {
        classification: [num_classifications]Variations,

        pub const num_classifications = 17;
    };

    pub const IInfo = extern struct {
        vtable: *const VTable,

        pub const Classification = enum(u32) {
            core_sound_sustain_and_strikes = 0,
            staccatos_and_shorts = 1,
            same_note_trills_repeats = 2,
            intervallic_trills = 3,
            additional_colors = 4,
            pitch_and_dynamic_gestures = 5,
            scales_runs_and_arpeggios = 6,
            effects_and_noises = 7,

            reserved1 = 8,
            reserved2 = 9,

            custom_note_on1 = 10,
            custom_note_on2 = 11,
            custom_note_on3 = 12,
            custom_note_on4 = 13,
            custom_note_on5 = 14,
            custom_note_on6 = 15,

            reserved3 = 16,
            _,
        };

        pub const VTable = extern struct {
            queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
            addRef: @FieldType(FUnknown.VTable, "addRef"),
            release: @FieldType(FUnknown.VTable, "release"),

            getVariationsInfo: *const fn (this_interface: *anyopaque, bus_index: i32, channel: i16, info: *ClassificationVariations) callconv(plugin_api) TResult,
        };

        pub const iid = inlineUid(0x7D34A9B4, 0x89CA45F4, 0x9284A9FD, 0x4DD9C906);
    };
};
