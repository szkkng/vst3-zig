const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const NoteExpressionTypeID = @import("ivstnoteexpression.zig").NoteExpressionTypeID;

pub const PhysicalUITypeID = enum(u32) {
    pui_x_movement = 0,
    pui_y_movement,
    pui_pressure,

    invalid_pui_type_id = 0xFFFFFFFF,
    _,

    pub const pui_type_count = 3;
};

pub const PhysicalUIMap = extern struct {
    physical_ui_type_id: PhysicalUITypeID,
    note_expression_type_id: NoteExpressionTypeID,
};

pub const PhysicalUIMapList = extern struct {
    count: u32,
    map: ?[*]PhysicalUIMap,
};

pub const INoteExpressionPhysicalUIMapping = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getPhysicalUIMapping: *const fn (this_interface: *anyopaque, bus_index: i32, channel: i16, list: *PhysicalUIMapList) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xB03078FF, 0x94D24AC8, 0x90CCD303, 0xD4133324);
};
