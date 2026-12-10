const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TBool = @import("../base/ftypes.zig").TBool;
const FIDString = @import("../base/ftypes.zig").FIDString;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const KeyModifier = @import("../base/keycodes.zig").KeyModifier;

pub const ViewRect = extern struct {
    left: i32,
    top: i32,
    right: i32,
    bottom: i32,
};

pub const platform_type = struct {
    pub const hwnd = "HWND";
    pub const hi_view = "HIView";
    pub const ns_view = "NSView";
    pub const ui_view = "UIView";
    pub const x11_embed_window_id = "X11EmbedWindowID";
    pub const wayland_surface_id = "WaylandSurfaceID";
};

pub const IPlugView = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        isPlatformTypeSupported: *const fn (this_interface: *anyopaque, @"type": ?FIDString) callconv(plugin_api) TResult,
        attached: *const fn (this_interface: *anyopaque, parent: ?*anyopaque, @"type": ?FIDString) callconv(plugin_api) TResult,
        removed: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
        onWheel: *const fn (this_interface: *anyopaque, distance: f32) callconv(plugin_api) TResult,
        onKeyDown: *const fn (this_interface: *anyopaque, key: u16, key_code: i16, modifiers: KeyModifier) callconv(plugin_api) TResult,
        onKeyUp: *const fn (this_interface: *anyopaque, key: u16, key_code: i16, modifiers: KeyModifier) callconv(plugin_api) TResult,
        getSize: *const fn (this_interface: *anyopaque, size: *ViewRect) callconv(plugin_api) TResult,
        onSize: *const fn (this_interface: *anyopaque, new_size: ?*ViewRect) callconv(plugin_api) TResult,
        onFocus: *const fn (this_interface: *anyopaque, state: TBool) callconv(plugin_api) TResult,
        setFrame: *const fn (this_interface: *anyopaque, frame: ?*IPlugFrame) callconv(plugin_api) TResult,
        canResize: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
        checkSizeConstraint: *const fn (this_interface: *anyopaque, rect: *ViewRect) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x5BC32507, 0xD06049EA, 0xA6151B52, 0x2B755B29);
};

pub const IPlugFrame = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        resizeView: *const fn (this_interface: *anyopaque, view: ?*IPlugView, new_size: ?*ViewRect) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x367FAF01, 0xAFA94693, 0x8D4DA2A0, 0xED0882A3);
};

pub const linux = struct {
    pub const TimerInterval = u64;
    pub const FileDescriptor = c_int;

    pub const IEventHandler = extern struct {
        vtable: *const VTable,

        pub const VTable = extern struct {
            queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
            addRef: @FieldType(FUnknown.VTable, "addRef"),
            release: @FieldType(FUnknown.VTable, "release"),

            onFDIsSet: *const fn (this_interface: *anyopaque, fd: FileDescriptor) callconv(plugin_api) void,
        };

        pub const iid = inlineUid(0x561E65C9, 0x13A0496F, 0x813A2C35, 0x654D7983);
    };

    pub const ITimerHandler = extern struct {
        vtable: *const VTable,

        pub const VTable = extern struct {
            queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
            addRef: @FieldType(FUnknown.VTable, "addRef"),
            release: @FieldType(FUnknown.VTable, "release"),

            onTimer: *const fn (this_interface: *anyopaque) callconv(plugin_api) void,
        };

        pub const iid = inlineUid(0x10BDD94F, 0x41424774, 0x821FAD8F, 0xECA72CA9);
    };

    pub const IRunLoop = extern struct {
        vtable: *const VTable,

        pub const VTable = extern struct {
            queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
            addRef: @FieldType(FUnknown.VTable, "addRef"),
            release: @FieldType(FUnknown.VTable, "release"),

            registerEventHandler: *const fn (this_interface: *anyopaque, handler: ?*IEventHandler, fd: FileDescriptor) callconv(plugin_api) TResult,
            unregisterEventHandler: *const fn (this_interface: *anyopaque, handler: ?*IEventHandler) callconv(plugin_api) TResult,
            registerTimer: *const fn (this_interface: *anyopaque, handler: ?*ITimerHandler, milliseconds: TimerInterval) callconv(plugin_api) TResult,
            unregisterTimer: *const fn (this_interface: *anyopaque, handler: ?*ITimerHandler) callconv(plugin_api) TResult,
        };

        pub const iid = inlineUid(0x18C35366, 0x97764F1A, 0x9C5B8385, 0x7A871389);
    };
};
