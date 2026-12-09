const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_Vst_IHostApplication, c.Steinberg_Vst_IHostApplication_iid, vst3.IHostApplication);
    abi.assertInterface(c.Steinberg_Vst_IVst3ToVst2Wrapper, c.Steinberg_Vst_IVst3ToVst2Wrapper_iid, vst3.IVst3ToVst2Wrapper);
    abi.assertInterface(c.Steinberg_Vst_IVst3ToAUWrapper, c.Steinberg_Vst_IVst3ToAUWrapper_iid, vst3.IVst3ToAUWrapper);
    abi.assertInterface(c.Steinberg_Vst_IVst3ToAAXWrapper, c.Steinberg_Vst_IVst3ToAAXWrapper_iid, vst3.IVst3ToAAXWrapper);
    abi.assertInterface(c.Steinberg_Vst_IVst3WrapperMPESupport, c.Steinberg_Vst_IVst3WrapperMPESupport_iid, vst3.IVst3WrapperMPESupport);
}
