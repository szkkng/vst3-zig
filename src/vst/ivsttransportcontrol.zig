const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const TQuarterNotes = @import("vsttypes.zig").TQuarterNotes;
const TSamples = @import("vsttypes.zig").TSamples;

pub const TransportPositionType = enum(i32) {
    samples,
    quarter_notes,
    _,
};

pub const TransportPosition = extern struct {
    type: TransportPositionType,
    specific: extern union {
        samples: TSamples,
        quarter_notes: TQuarterNotes,
    },
};

pub const ITransportControl = extern struct {
    vtable: *const VTable,

    pub const Action = enum(i32) {
        locate = 0,

        playback_start,
        playback_stop,
        locate_and_playback_start,
        playback_stop_and_locate,

        record_on_playback_start,
        locate_and_record_on_playback_start,
        record_off,
        record_off_playback_stop,
        record_off_playback_stop_and_locate,

        set_cycle_start,
        set_cycle_end,
        cycle_on,
        cycle_off,
        _,
    };

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        requestAction: *const fn (this_interface: *anyopaque, action: Action, position: ?*TransportPosition) callconv(plugin_api) TResult,
        isActionSupported: *const fn (this_interface: *anyopaque, action: Action) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xD752F52D, 0x004348A0, 0xB431B045, 0xF0DCA49C);
};
