const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_IPlugViewContentScaleSupport, c.Steinberg_IPlugViewContentScaleSupport_iid, vst3.IPlugViewContentScaleSupport);
    abi.assertCompatible(c.Steinberg_IPlugViewContentScaleSupport_ScaleFactor, vst3.IPlugViewContentScaleSupport.ScaleFactor);
}
