const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TBool = @import("../base/ftypes.zig").TBool;
const TResult = @import("../base/funknown.zig").TResult;
const TUID = @import("../base/funknown.zig").TUID;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const ViewRect = @import("../gui/iplugview.zig").ViewRect;
const Event = @import("ivstevents.zig").Event;

pub const IInterAppAudioHost = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getScreenSize: *const fn (this_interface: *anyopaque, size: *ViewRect, scale: *f32) callconv(plugin_api) TResult,
        connectedToHost: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
        switchToHost: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
        sendRemoteControlEvent: *const fn (this_interface: *anyopaque, event: u32) callconv(plugin_api) TResult,
        getHostIcon: *const fn (this_interface: *anyopaque, icon: *?*anyopaque) callconv(plugin_api) TResult,
        scheduleEventFromUI: *const fn (this_interface: *anyopaque, event: *Event) callconv(plugin_api) TResult,
        createPresetManager: *const fn (this_interface: *anyopaque, cid: *const TUID) callconv(plugin_api) ?*IInterAppAudioPresetManager,
        showSettingsView: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x0CE5743D, 0x68DF415E, 0xAE285BD4, 0xE2CDC8FD);
};

pub const IInterAppAudioConnectionNotification = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        onInterAppAudioConnectionStateChange: *const fn (this_interface: *anyopaque, new_state: TBool) callconv(plugin_api) void,
    };

    pub const iid = inlineUid(0x6020C72D, 0x5FC24AA1, 0xB0950DB5, 0xD7D6D5CF);
};

pub const IInterAppAudioPresetManager = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        runLoadPresetBrowser: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
        runSavePresetBrowser: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
        loadNextPreset: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
        loadPreviousPreset: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xADE6FCC4, 0x46C94E1D, 0xB3B49A80, 0xC93FEFDD);
};
