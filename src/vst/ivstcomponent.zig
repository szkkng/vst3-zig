const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TBool = @import("../base/ftypes.zig").TBool;
const TResult = @import("../base/funknown.zig").TResult;
const TUID = @import("../base/funknown.zig").TUID;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const IBStream = @import("../base/ibstream.zig").IBStream;
const IPluginBase = @import("../base/ipluginbase.zig").IPluginBase;
const PFactoryInfo = @import("../base/ipluginbase.zig").PFactoryInfo;
const String128 = @import("vsttypes.zig").String128;

pub const default_factory_flags: PFactoryInfo.Flags = .{ .unicode = true };

pub const MediaType = enum(i32) {
    audio = 0,
    event,
    _,

    pub const num_media_types = 2;
};

pub const BusDirection = enum(i32) {
    input = 0,
    output,
    _,
};

pub const BusType = enum(i32) {
    main = 0,
    aux,
    _,
};

pub const BusInfo = extern struct {
    media_type: MediaType,
    direction: BusDirection,
    channel_count: i32,
    name: String128,
    bus_type: BusType,
    flags: Flags,

    pub const Flags = bitpack struct(u32) {
        default_active: bool = false,
        is_control_voltage: bool = false,
        _: u30 = 0,
    };
};

pub const IoMode = enum(i32) {
    simple = 0,
    advanced,
    offline_processing,
    _,
};

pub const RoutingInfo = extern struct {
    media_type: MediaType,
    bus_index: i32,
    channel: i32,
};

pub const IComponent = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        initialize: @FieldType(IPluginBase.VTable, "initialize"),
        terminate: @FieldType(IPluginBase.VTable, "terminate"),

        getControllerClassId: *const fn (this_interface: *anyopaque, class_id: *TUID) callconv(plugin_api) TResult,
        setIoMode: *const fn (this_interface: *anyopaque, mode: IoMode) callconv(plugin_api) TResult,
        getBusCount: *const fn (this_interface: *anyopaque, @"type": MediaType, dir: BusDirection) callconv(plugin_api) i32,
        getBusInfo: *const fn (this_interface: *anyopaque, @"type": MediaType, dir: BusDirection, index: i32, bus: *BusInfo) callconv(plugin_api) TResult,
        getRoutingInfo: *const fn (this_interface: *anyopaque, in_info: *RoutingInfo, out_info: *RoutingInfo) callconv(plugin_api) TResult,
        activateBus: *const fn (this_interface: *anyopaque, @"type": MediaType, dir: BusDirection, index: i32, state: TBool) callconv(plugin_api) TResult,
        setActive: *const fn (this_interface: *anyopaque, state: TBool) callconv(plugin_api) TResult,
        setState: *const fn (this_interface: *anyopaque, state: ?*IBStream) callconv(plugin_api) TResult,
        getState: *const fn (this_interface: *anyopaque, state: ?*IBStream) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0xE831FF31, 0xF2D54301, 0x928EBBEE, 0x25697802);
};
