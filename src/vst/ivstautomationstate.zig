const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;

pub const IAutomationState = extern struct {
    vtable: *const VTable,

    pub const States = bitpack struct(i32) {
        read_state: bool = false,
        write_state: bool = false,
        _: u30 = 0,

        pub const no_automation: @This() = .{};
        pub const read_write_state: @This() = .{ .read_state = true, .write_state = true };
    };

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        setAutomationState: *const fn (this_interface: *anyopaque, state: States) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xB4E8287F, 0x1BB346AA, 0x83A46667, 0x68937BAB);
};
