const plugin_api = @import("../base/fplatform.zig").plugin_api;
const UCoord = @import("../base/ftypes.zig").UCoord;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const IPlugView = @import("../gui/iplugview.zig").IPlugView;
const String128 = @import("vsttypes.zig").String128;
const ParamID = @import("vsttypes.zig").ParamID;

pub const IComponentHandler3 = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        createContextMenu: *const fn (this_interface: *anyopaque, plug_view: *IPlugView, param_id: ?*const ParamID) callconv(plugin_api) ?*IContextMenu,
    };

    pub const iid = inlineUid(0x69F11617, 0xD26B400D, 0xA4B6B964, 0x7B6EBBAB);
};

pub const IContextMenuTarget = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        executeMenuItem: *const fn (this_interface: *anyopaque, tag: i32) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x3CDF2E75, 0x85D34144, 0xBF86D36B, 0xD7C4894D);
};

pub const IContextMenuItem = extern struct {
    name: String128,
    tag: i32,
    flags: Flags,

    pub const Flags = bitpack struct(i32) {
        is_separator: bool = false,
        is_disabled: bool = false,
        is_checked: bool = false,
        _3: bool = false,
        _4: bool = false,
        _: u27 = 0,

        pub const is_group_start: @This() = .{ ._3 = true, .is_disabled = true };
        pub const is_group_end: @This() = .{ ._4 = true, .is_separator = true };
    };
};

pub const IContextMenu = extern struct {
    vtable: *const VTable,

    pub const Item = IContextMenuItem;

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getItemCount: *const fn (this_interface: *anyopaque) callconv(plugin_api) i32,
        getItem: *const fn (this_interface: *anyopaque, index: i32, item: *Item, target: *?*IContextMenuTarget) callconv(plugin_api) TResult,
        addItem: *const fn (this_interface: *anyopaque, item: *const Item, target: ?*IContextMenuTarget) callconv(plugin_api) TResult,
        removeItem: *const fn (this_interface: *anyopaque, item: *const Item, target: ?*IContextMenuTarget) callconv(plugin_api) TResult,
        popup: *const fn (this_interface: *anyopaque, x: UCoord, y: UCoord) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x2E93C863, 0x0C9C4588, 0x97DBECF5, 0xAD17817D);
};
