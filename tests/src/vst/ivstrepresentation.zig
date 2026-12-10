const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertCompatible(c.Steinberg_Vst_RepresentationInfo, vst3.RepresentationInfo);
    abi.assertInterface(c.Steinberg_Vst_IXmlRepresentationController, c.Steinberg_Vst_IXmlRepresentationController_iid, vst3.IXmlRepresentationController);
}
