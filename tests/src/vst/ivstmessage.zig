const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_Vst_IMessage, c.Steinberg_Vst_IMessage_iid, vst3.IMessage);
    abi.assertInterface(c.Steinberg_Vst_IConnectionPoint, c.Steinberg_Vst_IConnectionPoint_iid, vst3.IConnectionPoint);
}
