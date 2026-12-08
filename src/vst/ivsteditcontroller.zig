const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TBool = @import("../base/ftypes.zig").TBool;
const FIDString = @import("../base/ftypes.zig").FIDString;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const IBStream = @import("../base/ibstream.zig").IBStream;
const IPluginBase = @import("../base/ipluginbase.zig").IPluginBase;
const IPlugView = @import("../gui/iplugview.zig").IPlugView;
const MediaType = @import("ivstcomponent.zig").MediaType;
const BusDirection = @import("ivstcomponent.zig").BusDirection;
const TChar = @import("vsttypes.zig").TChar;
const String128 = @import("vsttypes.zig").String128;
const UnitID = @import("vsttypes.zig").UnitID;
const ParamValue = @import("vsttypes.zig").ParamValue;
const ParamID = @import("vsttypes.zig").ParamID;
const CtrlNumber = @import("vsttypes.zig").CtrlNumber;

pub const component_controller_class = "Component Controller Class";

pub const ParameterInfo = extern struct {
    id: ParamID,
    title: String128,
    short_title: String128,
    units: String128,
    step_count: i32,
    default_normalized_value: ParamValue,
    unit_id: UnitID,
    flags: Flags,

    pub const Flags = bitpack struct(i32) {
        can_automate: bool = false,
        is_read_only: bool = false,
        is_wrap_around: bool = false,
        is_list: bool = false,
        is_hidden: bool = false,
        _5: u10 = 0,
        is_program_change: bool = false,
        is_bypass: bool = false,
        _: u15 = 0,

        pub const no_flags: @This() = .{};
    };
};

pub const view_type = struct {
    pub const editor = "editor";
};

pub const RestartFlags = bitpack struct(i32) {
    reload_component: bool = false,
    io_changed: bool = false,
    param_values_changed: bool = false,
    latency_changed: bool = false,
    param_titles_changed: bool = false,
    midi_cc_assignment_changed: bool = false,
    note_expression_changed: bool = false,
    io_titles_changed: bool = false,
    prefetchable_support_changed: bool = false,
    routing_info_changed: bool = false,
    keyswitch_changed: bool = false,
    param_id_mapping_changed: bool = false,
    _: u20 = 0,
};

pub const IComponentHandler = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        beginEdit: *const fn (this_interface: *anyopaque, id: ParamID) callconv(plugin_api) TResult,
        performEdit: *const fn (this_interface: *anyopaque, id: ParamID, value_normalized: ParamValue) callconv(plugin_api) TResult,
        endEdit: *const fn (this_interface: *anyopaque, id: ParamID) callconv(plugin_api) TResult,
        restartComponent: *const fn (this_interface: *anyopaque, flags: RestartFlags) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x93A0BEA3, 0x0BD045DB, 0x8E890B0C, 0xC1E46AC6);
};

pub const IComponentHandler2 = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        setDirty: *const fn (this_interface: *anyopaque, state: TBool) callconv(plugin_api) TResult,
        requestOpenEditor: *const fn (this_interface: *anyopaque, name: ?FIDString) callconv(plugin_api) TResult,
        startGroupEdit: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
        finishGroupEdit: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xF040B4B3, 0xA36045EC, 0xABCDC045, 0xB4D5A2CC);
};

pub const IComponentHandlerBusActivation = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        requestBusActivation: *const fn (this_interface: *anyopaque, @"type": MediaType, dir: BusDirection, index: i32, state: TBool) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x067D02C1, 0x5B4E274D, 0xA92D90FD, 0x6EAF7240);
};

pub const IProgress = extern struct {
    vtable: *const VTable,

    pub const Type = enum(u32) {
        async_state_restoration = 0,
        ui_background_task,
        _,
    };

    pub const ID = u64;

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        start: *const fn (this_interface: *anyopaque, @"type": Type, optional_description: ?[*:0]const u16, out_id: *ID) callconv(plugin_api) TResult,
        update: *const fn (this_interface: *anyopaque, id: ID, norm_value: ParamValue) callconv(plugin_api) TResult,
        finish: *const fn (this_interface: *anyopaque, id: ID) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x00C9DC5B, 0x9D904254, 0x91A388C8, 0xB4E91B69);
};

pub const IEditController = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        initialize: @FieldType(IPluginBase.VTable, "initialize"),
        terminate: @FieldType(IPluginBase.VTable, "terminate"),

        setComponentState: *const fn (this_interface: *anyopaque, state: ?*IBStream) callconv(plugin_api) TResult,
        setState: *const fn (this_interface: *anyopaque, state: ?*IBStream) callconv(plugin_api) TResult,
        getState: *const fn (this_interface: *anyopaque, state: ?*IBStream) callconv(plugin_api) TResult,
        getParameterCount: *const fn (this_interface: *anyopaque) callconv(plugin_api) i32,
        getParameterInfo: *const fn (this_interface: *anyopaque, param_index: i32, info: *ParameterInfo) callconv(plugin_api) TResult,
        getParamStringByValue: *const fn (this_interface: *anyopaque, id: ParamID, value_normalized: ParamValue, string: *String128) callconv(plugin_api) TResult,
        getParamValueByString: *const fn (this_interface: *anyopaque, id: ParamID, string: ?[*:0]TChar, value_normalized: *ParamValue) callconv(plugin_api) TResult,
        normalizedParamToPlain: *const fn (this_interface: *anyopaque, id: ParamID, value_normalized: ParamValue) callconv(plugin_api) ParamValue,
        plainParamToNormalized: *const fn (this_interface: *anyopaque, id: ParamID, plain_value: ParamValue) callconv(plugin_api) ParamValue,
        getParamNormalized: *const fn (this_interface: *anyopaque, id: ParamID) callconv(plugin_api) ParamValue,
        setParamNormalized: *const fn (this_interface: *anyopaque, id: ParamID, value: ParamValue) callconv(plugin_api) TResult,
        setComponentHandler: *const fn (this_interface: *anyopaque, handler: ?*IComponentHandler) callconv(plugin_api) TResult,
        createView: *const fn (this_interface: *anyopaque, name: ?FIDString) callconv(plugin_api) ?*IPlugView,
    };

    pub const iid = inlineUid(0xDCD7BBE3, 0x7742448D, 0xA874AACC, 0x979C759E);
};

pub const KnobMode = enum(i32) {
    circular = 0,
    relativ_circular,
    linear,
    _,
};

pub const IEditController2 = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        setKnobMode: *const fn (this_interface: *anyopaque, mode: KnobMode) callconv(plugin_api) TResult,
        openHelp: *const fn (this_interface: *anyopaque, only_check: TBool) callconv(plugin_api) TResult,
        openAboutBox: *const fn (this_interface: *anyopaque, only_check: TBool) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x7F4EFE59, 0xF3204967, 0xAC27A3AE, 0xAFB63038);
};

pub const IMidiMapping = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getMidiControllerAssignment: *const fn (this_interface: *anyopaque, bus_index: i32, channel: i16, midi_controller_number: CtrlNumber, id: *ParamID) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xDF0FF9F7, 0x49B74669, 0xB63AB732, 0x7ADBF5E5);
};

pub const IEditControllerHostEditing = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        beginEditFromHost: *const fn (this_interface: *anyopaque, param_id: ParamID) callconv(plugin_api) TResult,
        endEditFromHost: *const fn (this_interface: *anyopaque, param_id: ParamID) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xC1271208, 0x70594098, 0xB9DD34B3, 0x6BB0195E);
};

pub const IComponentHandlerSystemTime = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getSystemTime: *const fn (this_interface: *anyopaque, system_time: *i64) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xF9E53056, 0xD1554CD5, 0xB7695E1B, 0x7B0F7745);
};
