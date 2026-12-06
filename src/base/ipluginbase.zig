const plugin_api = @import("fplatform.zig").plugin_api;
const TResult = @import("funknown.zig").TResult;
const TUID = @import("funknown.zig").TUID;
const inlineUid = @import("funknown.zig").inlineUid;
const FUnknown = @import("funknown.zig").FUnknown;

pub const IPluginBase = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        // FUnknown
        queryInterface: *const fn (this_interface: *anyopaque, iid: *const TUID, obj: *?*anyopaque) callconv(plugin_api) TResult,
        addRef: *const fn (this_interface: *anyopaque) callconv(plugin_api) u32,
        release: *const fn (this_interface: *anyopaque) callconv(plugin_api) u32,

        // IPluginBase
        initialize: *const fn (this_interface: *anyopaque, context: *FUnknown) callconv(plugin_api) TResult,
        terminate: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x22888DDB, 0x156E45AE, 0x8358B348, 0x08190625);
};
