const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertCompatible(c.Steinberg_Vst_DataExchangeQueueID, vst3.DataExchangeQueueID);
    abi.assertCompatible(c.Steinberg_Vst_DataExchangeBlockID, vst3.DataExchangeBlockID);
    abi.assertCompatible(c.Steinberg_Vst_DataExchangeUserContextID, vst3.DataExchangeUserContextID);
    abi.assertEqual(c.Steinberg_Vst_InvalidDataExchangeQueueID, vst3.invalid_data_exchange_queue_id);
    abi.assertEqual(c.Steinberg_Vst_InvalidDataExchangeBlockID, vst3.invalid_data_exchange_block_id);
    abi.assertCompatible(c.Steinberg_Vst_DataExchangeBlock, vst3.DataExchangeBlock);
    abi.assertInterface(c.Steinberg_Vst_IDataExchangeHandler, c.Steinberg_Vst_IDataExchangeHandler_iid, vst3.IDataExchangeHandler);
    abi.assertInterface(c.Steinberg_Vst_IDataExchangeReceiver, c.Steinberg_Vst_IDataExchangeReceiver_iid, vst3.IDataExchangeReceiver);
}
