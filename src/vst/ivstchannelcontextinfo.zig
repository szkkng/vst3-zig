const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const IAttributeList = @import("ivstattributes.zig").IAttributeList;

pub const channel_context = struct {
    pub const IInfoListener = extern struct {
        vtable: *const VTable,

        pub const VTable = extern struct {
            queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
            addRef: @FieldType(FUnknown.VTable, "addRef"),
            release: @FieldType(FUnknown.VTable, "release"),

            setChannelContextInfos: *const fn (this_interface: *anyopaque, list: ?*IAttributeList) callconv(plugin_api) TResult,
        };

        pub const iid = inlineUid(0x0F194781, 0x8D984ADA, 0xBBA0C1EF, 0xC011D8D0);
    };

    pub const plugin_location = struct {
        pub const pre_volume_fader = 0;
        pub const post_volume_fader = 1;
        pub const used_as_panner = 2;
    };

    pub const ColorSpec = u32;
    pub const ColorComponent = u8;

    pub const uid_key = "channel uid";
    pub const uid_length_key = "channel uid length";
    pub const runtime_id_key = "channel runtime id";
    pub const name_key = "channel name";
    pub const name_length_key = "channel name length";
    pub const color_key = "channel color";
    pub const index_key = "channel index";
    pub const index_namespace_order_key = "channel index namespace order";
    pub const index_namespace_key = "channel index namespace";
    pub const index_namespace_length_key = "channel index namespace length";
    pub const image_key = "channel image";
    pub const plugin_location_key = "channel plugin location";
};
