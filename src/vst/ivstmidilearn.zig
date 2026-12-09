const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const CtrlNumber = @import("vsttypes.zig").CtrlNumber;

pub const IMidiLearn = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        onLiveMIDIControllerInput: *const fn (this_interface: *anyopaque, bus_index: i32, channel: i16, midi_cc: CtrlNumber) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x6B2449CC, 0x419740B5, 0xAB3C79DA, 0xC5FE5C86);
};
