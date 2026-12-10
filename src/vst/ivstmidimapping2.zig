const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const BusDirection = @import("ivstcomponent.zig").BusDirection;
const ParamID = @import("vsttypes.zig").ParamID;
const CtrlNumber = @import("vsttypes.zig").CtrlNumber;

pub const MidiGroup = u8;
pub const MidiChannel = u8;
pub const BusIndex = i32;

pub const Midi2Controller = extern struct {
    byte1: u8,
    byte2: u8,
};

pub const Midi2ControllerParamIDAssignment = extern struct {
    p_id: ParamID,
    bus_index: BusIndex,
    channel: MidiChannel,
    controller: Midi2Controller,
};

pub const Midi2ControllerParamIDAssignmentList = extern struct {
    count: u32,
    map: ?[*]Midi2ControllerParamIDAssignment,
};

pub const Midi1ControllerParamIDAssignment = extern struct {
    p_id: ParamID,
    bus_index: BusIndex,
    channel: MidiChannel,
    controller: CtrlNumber,
};

pub const Midi1ControllerParamIDAssignmentList = extern struct {
    count: u32,
    map: ?[*]Midi1ControllerParamIDAssignment,
};

pub const IMidiMapping2 = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getNumMidi2ControllerAssignments: *const fn (this_interface: *anyopaque, direction: BusDirection) callconv(plugin_api) u32,
        getMidi2ControllerAssignments: *const fn (this_interface: *anyopaque, direction: BusDirection, list: *const Midi2ControllerParamIDAssignmentList) callconv(plugin_api) TResult,
        getNumMidi1ControllerAssignments: *const fn (this_interface: *anyopaque, direction: BusDirection) callconv(plugin_api) u32,
        getMidi1ControllerAssignments: *const fn (this_interface: *anyopaque, direction: BusDirection, list: *const Midi1ControllerParamIDAssignmentList) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x6DE14B88, 0x03F94F09, 0xA2552F0F, 0x9326593E);
};

pub const IMidiLearn2 = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        onLiveMidi2ControllerInput: *const fn (this_interface: *anyopaque, index: BusIndex, channel: MidiChannel, midi_cc: Midi2Controller) callconv(plugin_api) TResult,
        onLiveMidi1ControllerInput: *const fn (this_interface: *anyopaque, index: BusIndex, channel: MidiChannel, midi_cc: CtrlNumber) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xF07E498A, 0x78864327, 0x8B431CED, 0xA3C553FC);
};
