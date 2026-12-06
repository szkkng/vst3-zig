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

pub const PFactoryInfo = extern struct {
    vendor: [name_size]u8,
    url: [url_size]u8,
    email: [email_size]u8,
    flags: FactoryFlags,

    pub const FactoryFlags = bitpack struct(i32) {
        classes_discardable: bool = false,
        license_check: bool = false,
        _2: u1 = 0,
        component_non_discardable: bool = false,
        unicode: bool = false,
        _: u27 = 0,

        pub const no_flags: @This() = .{};
    };

    pub const url_size = 256;
    pub const email_size = 128;
    pub const name_size = 64;
};

pub const PClassInfo = extern struct {
    cid: TUID,
    cardinality: ClassCardinality,
    category: [category_size]u8,
    name: [name_size]u8,

    pub const ClassCardinality = enum(i32) {
        many_instances = 0x7FFFFFFF,
        _,
    };

    pub const category_size = 32;
    pub const name_size = 64;
};
