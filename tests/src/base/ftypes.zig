const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertCompatible(c.Steinberg_TBool, vst3.TBool);
    abi.assertCompatible(c.Steinberg_FIDString, vst3.FIDString);
    abi.assertCompatible(c.Steinberg_UCoord, vst3.UCoord);
}
