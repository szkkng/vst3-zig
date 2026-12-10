const plugin_api = @import("fplatform.zig").plugin_api;
const TResult = @import("funknown.zig").TResult;
const inlineUid = @import("funknown.zig").inlineUid;
const FUnknown = @import("funknown.zig").FUnknown;
const IBStream = @import("ibstream.zig").IBStream;

pub const plugin_compatibility_class = "Plugin Compatibility Class";

pub const IPluginCompatibility = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getCompatibilityJSON: *const fn (this_interface: *anyopaque, stream: ?*IBStream) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x4AFD4B6A, 0x35D7C240, 0xA5C31414, 0xFB7D15E6);
};
