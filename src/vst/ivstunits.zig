const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const IBStream = @import("../base/ibstream.zig").IBStream;
const MediaType = @import("ivstcomponent.zig").MediaType;
const BusDirection = @import("ivstcomponent.zig").BusDirection;
const String128 = @import("vsttypes.zig").String128;
const CString = @import("vsttypes.zig").CString;
const UnitID = @import("vsttypes.zig").UnitID;
const ProgramListID = @import("vsttypes.zig").ProgramListID;

pub const root_unit_id: UnitID = 0;
pub const no_parent_unit_id: UnitID = -1;

pub const no_program_list_id: ProgramListID = -1;

pub const UnitInfo = extern struct {
    id: UnitID,
    parent_unit_id: UnitID,
    name: String128,
    program_list_id: ProgramListID,
};

pub const ProgramListInfo = extern struct {
    id: ProgramListID,
    name: String128,
    program_count: i32,
};

pub const all_program_invalid: i32 = -1;

pub const IUnitHandler = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        notifyUnitSelection: *const fn (this_interface: *anyopaque, unit_id: UnitID) callconv(plugin_api) TResult,
        notifyProgramListChange: *const fn (this_interface: *anyopaque, list_id: ProgramListID, program_index: i32) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x4B5147F8, 0x4654486B, 0x8DAB30BA, 0x163A3C56);
};

pub const IUnitHandler2 = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        notifyUnitByBusChange: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xF89F8CDF, 0x699E4BA5, 0x96AAC9A4, 0x81452B01);
};

pub const IUnitInfo = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getUnitCount: *const fn (this_interface: *anyopaque) callconv(plugin_api) i32,
        getUnitInfo: *const fn (this_interface: *anyopaque, unit_index: i32, info: *UnitInfo) callconv(plugin_api) TResult,
        getProgramListCount: *const fn (this_interface: *anyopaque) callconv(plugin_api) i32,
        getProgramListInfo: *const fn (this_interface: *anyopaque, list_index: i32, info: *ProgramListInfo) callconv(plugin_api) TResult,
        getProgramName: *const fn (this_interface: *anyopaque, list_id: ProgramListID, program_index: i32, name: *String128) callconv(plugin_api) TResult,
        getProgramInfo: *const fn (this_interface: *anyopaque, list_id: ProgramListID, program_index: i32, attribute_id: ?CString, attribute_value: *String128) callconv(plugin_api) TResult,
        hasProgramPitchNames: *const fn (this_interface: *anyopaque, list_id: ProgramListID, program_index: i32) callconv(plugin_api) TResult,
        getProgramPitchName: *const fn (this_interface: *anyopaque, list_id: ProgramListID, program_index: i32, midi_pitch: i16, name: *String128) callconv(plugin_api) TResult,
        getSelectedUnit: *const fn (this_interface: *anyopaque) callconv(plugin_api) UnitID,
        selectUnit: *const fn (this_interface: *anyopaque, unit_id: UnitID) callconv(plugin_api) TResult,
        getUnitByBus: *const fn (this_interface: *anyopaque, @"type": MediaType, dir: BusDirection, bus_index: i32, channel: i32, unit_id: *UnitID) callconv(plugin_api) TResult,
        setUnitProgramData: *const fn (this_interface: *anyopaque, list_or_unit_id: i32, program_index: i32, data: ?*IBStream) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x3D4BD6B5, 0x913A4FD2, 0xA886E768, 0xA5EB92C1);
};

pub const IProgramListData = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        programDataSupported: *const fn (this_interface: *anyopaque, list_id: ProgramListID) callconv(plugin_api) TResult,
        getProgramData: *const fn (this_interface: *anyopaque, list_id: ProgramListID, program_index: i32, data: ?*IBStream) callconv(plugin_api) TResult,
        setProgramData: *const fn (this_interface: *anyopaque, list_id: ProgramListID, program_index: i32, data: ?*IBStream) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x8683B01F, 0x7B354F70, 0xA2651DEC, 0x353AF4FF);
};

pub const IUnitData = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        unitDataSupported: *const fn (this_interface: *anyopaque, unit_id: UnitID) callconv(plugin_api) TResult,
        getUnitData: *const fn (this_interface: *anyopaque, unit_id: UnitID, data: ?*IBStream) callconv(plugin_api) TResult,
        setUnitData: *const fn (this_interface: *anyopaque, unit_id: UnitID, data: ?*IBStream) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x6C389611, 0xD391455D, 0xB870B833, 0x94A0EFDD);
};
