const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TBool = @import("../base/ftypes.zig").TBool;
const TResult = @import("../base/funknown.zig").TResult;
const TUID = @import("../base/funknown.zig").TUID;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const String128 = @import("vsttypes.zig").String128;

pub const IHostApplication = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getName: *const fn (this_interface: *anyopaque, name: *String128) callconv(plugin_api) TResult,
        createInstance: *const fn (this_interface: *anyopaque, cid: *TUID, iid: *TUID, obj: *?*anyopaque) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x58E595CC, 0xDB2D4969, 0x8B6AAF8C, 0x36A664E5);
};

pub const IVst3ToVst2Wrapper = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),
    };

    pub const iid = inlineUid(0x29633AEC, 0x1D1C47E2, 0xBB85B97B, 0xD36EAC61);
};

pub const IVst3ToAUWrapper = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),
    };

    pub const iid = inlineUid(0xA3B8C6C5, 0xC0954688, 0xB0916F0B, 0xB697AA44);
};

pub const IVst3ToAAXWrapper = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),
    };

    pub const iid = inlineUid(0x6D319DC6, 0x60C56242, 0xB32C951B, 0x93BEF4C6);
};

pub const IVst3WrapperMPESupport = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        enableMPEInputProcessing: *const fn (this_interface: *anyopaque, state: TBool) callconv(plugin_api) TResult,
        setMPEInputDeviceSettings: *const fn (this_interface: *anyopaque, master_channel: i32, member_begin_channel: i32, member_end_channel: i32) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x44149067, 0x42CF4BF9, 0x8800B750, 0xF7359FE3);
};
