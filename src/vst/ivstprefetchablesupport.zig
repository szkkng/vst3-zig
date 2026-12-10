const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;

pub const PrefetchableSupport = enum(u32) {
    is_never_prefetchable = 0,
    is_yet_prefetchable,
    is_not_yet_prefetchable,
    _,

    pub const num_prefetchable_support = 3;
};

pub const IPrefetchableSupport = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        getPrefetchableSupport: *const fn (this_interface: *anyopaque, prefetchable: *PrefetchableSupport) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x8AE54FDA, 0xE93046B9, 0xA28555BC, 0xDC98E21E);
};
