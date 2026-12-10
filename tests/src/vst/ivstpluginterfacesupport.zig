const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_Vst_IPlugInterfaceSupport, c.Steinberg_Vst_IPlugInterfaceSupport_iid, vst3.IPlugInterfaceSupport);
}
