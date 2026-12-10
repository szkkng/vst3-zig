const plugin_api = @import("fplatform.zig").plugin_api;
const TResult = @import("funknown.zig").TResult;
const TUID = @import("funknown.zig").TUID;
const inlineUid = @import("funknown.zig").inlineUid;
const FUnknown = @import("funknown.zig").FUnknown;

pub const IPluginBase = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        initialize: *const fn (this_interface: *anyopaque, context: *FUnknown) callconv(plugin_api) TResult,
        terminate: *const fn (this_interface: *anyopaque) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x22888DDB, 0x156E45AE, 0x8358B348, 0x08190625);
};

pub const PFactoryInfo = extern struct {
    vendor: [name_size]u8,
    url: [url_size]u8,
    email: [email_size]u8,
    flags: Flags,

    pub const Flags = bitpack struct(i32) {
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
    cardinality: Cardinality,
    category: [category_size]u8,
    name: [name_size]u8,

    pub const Cardinality = enum(i32) {
        many_instances = 0x7FFFFFFF,
        _,
    };

    pub const category_size = 32;
    pub const name_size = 64;
};

pub const IPluginFactory = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getFactoryInfo: *const fn (this_interface: *anyopaque, info: *PFactoryInfo) callconv(plugin_api) TResult,
        countClasses: *const fn (this_interface: *anyopaque) callconv(plugin_api) i32,
        getClassInfo: *const fn (this_interface: *anyopaque, index: i32, info: *PClassInfo) callconv(plugin_api) TResult,
        createInstance: *const fn (this_interface: *anyopaque, cid: *const TUID, iid: *const TUID, obj: *?*anyopaque) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x7A4D811C, 0x52114A1F, 0xAED9D2EE, 0x0B43BF9F);
};

pub const PClassInfo2 = extern struct {
    cid: TUID,
    cardinality: PClassInfo.Cardinality,
    category: [PClassInfo.category_size]u8,
    name: [PClassInfo.name_size]u8,
    class_flags: u32,
    sub_categories: [sub_categories_size]u8,
    vendor: [vendor_size]u8,
    version: [version_size]u8,
    sdk_version: [version_size]u8,

    pub const vendor_size = 64;
    pub const version_size = 64;
    pub const sub_categories_size = 128;
};

pub const IPluginFactory2 = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getFactoryInfo: @FieldType(IPluginFactory.VTable, "getFactoryInfo"),
        countClasses: @FieldType(IPluginFactory.VTable, "countClasses"),
        getClassInfo: @FieldType(IPluginFactory.VTable, "getClassInfo"),
        createInstance: @FieldType(IPluginFactory.VTable, "createInstance"),

        getClassInfo2: *const fn (this_interface: *anyopaque, index: i32, info: *PClassInfo2) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x0007B650, 0xF24B4C0B, 0xA464EDB9, 0xF00B2ABB);
};

pub const PClassInfoW = extern struct {
    cid: TUID,
    cardinality: PClassInfo.Cardinality,
    category: [PClassInfo.category_size]u8,
    name: [PClassInfo.name_size]u16,
    class_flags: u32,
    sub_categories: [sub_categories_size]u8,
    vendor: [vendor_size]u16,
    version: [version_size]u16,
    sdk_version: [version_size]u16,

    pub const vendor_size = 64;
    pub const version_size = 64;
    pub const sub_categories_size = 128;
};

pub const IPluginFactory3 = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getFactoryInfo: @FieldType(IPluginFactory.VTable, "getFactoryInfo"),
        countClasses: @FieldType(IPluginFactory.VTable, "countClasses"),
        getClassInfo: @FieldType(IPluginFactory.VTable, "getClassInfo"),
        createInstance: @FieldType(IPluginFactory.VTable, "createInstance"),

        getClassInfo2: @FieldType(IPluginFactory2.VTable, "getClassInfo2"),

        getClassInfoUnicode: *const fn (this_interface: *anyopaque, index: i32, info: *PClassInfoW) callconv(plugin_api) TResult,
        setHostContext: *const fn (this_interface: *anyopaque, context: ?*FUnknown) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x4555A2AB, 0xC1234E57, 0x9B122910, 0x36878931);
};

pub const GetFactoryProc = *const fn () callconv(plugin_api) ?*IPluginFactory;
