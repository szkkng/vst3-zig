const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_Vst_IParamValueQueue, c.Steinberg_Vst_IParamValueQueue_iid, vst3.IParamValueQueue);

    abi.assertInterface(c.Steinberg_Vst_IParameterChanges, c.Steinberg_Vst_IParameterChanges_iid, vst3.IParameterChanges);
}
