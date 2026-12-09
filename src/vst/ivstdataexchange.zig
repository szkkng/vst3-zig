const std = @import("std");
const plugin_api = @import("../base/fplatform.zig").plugin_api;
const TBool = @import("../base/ftypes.zig").TBool;
const TResult = @import("../base/funknown.zig").TResult;
const inlineUid = @import("../base/funknown.zig").inlineUid;
const FUnknown = @import("../base/funknown.zig").FUnknown;
const IAudioProcessor = @import("ivstaudioprocessor.zig").IAudioProcessor;

pub const DataExchangeQueueID = u32;
pub const DataExchangeBlockID = u32;
pub const DataExchangeUserContextID = u32;

pub const invalid_data_exchange_queue_id: DataExchangeQueueID = std.math.maxInt(i32);
pub const invalid_data_exchange_block_id: DataExchangeBlockID = std.math.maxInt(i32);

pub const DataExchangeBlock = extern struct {
    data: ?*anyopaque,
    size: u32,
    block_id: DataExchangeBlockID,
};

pub const IDataExchangeHandler = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        openQueue: *const fn (this_interface: *anyopaque, processor: ?*IAudioProcessor, block_size: u32, num_blocks: u32, alignment: u32, user_context_id: DataExchangeUserContextID, out_id: *DataExchangeQueueID) callconv(plugin_api) TResult,
        closeQueue: *const fn (this_interface: *anyopaque, queue_id: DataExchangeQueueID) callconv(plugin_api) TResult,
        lockBlock: *const fn (this_interface: *anyopaque, queue_id: DataExchangeQueueID, block: *DataExchangeBlock) callconv(plugin_api) TResult,
        freeBlock: *const fn (this_interface: *anyopaque, queue_id: DataExchangeQueueID, block_id: DataExchangeBlockID, send_to_controller: TBool) callconv(plugin_api) TResult,
    };

    pub const iid = inlineUid(0x36D551BD, 0x6FF54F08, 0xB48E830D, 0x8BD5A03B);
};

pub const IDataExchangeReceiver = extern struct {
    vtable: *const VTable,

    pub const VTable = extern struct {
        queryInterface: @FieldType(FUnknown.VTable, "queryInterface"),
        addRef: @FieldType(FUnknown.VTable, "addRef"),
        release: @FieldType(FUnknown.VTable, "release"),

        queueOpened: *const fn (this_interface: *anyopaque, user_context_id: DataExchangeUserContextID, block_size: u32, dispatch_on_background_thread: *TBool) callconv(plugin_api) void,
        queueClosed: *const fn (this_interface: *anyopaque, user_context_id: DataExchangeUserContextID) callconv(plugin_api) void,
        onDataExchangeBlocksReceived: *const fn (this_interface: *anyopaque, user_context_id: DataExchangeUserContextID, num_blocks: u32, blocks: [*]DataExchangeBlock, on_background_thread: TBool) callconv(plugin_api) void,
    };

    pub const iid = inlineUid(0x45A759DC, 0x84FA4907, 0xABCB6175, 0x2FC786B6);
};
