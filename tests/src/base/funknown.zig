const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_FUnknown, c.Steinberg_FUnknown_iid, vst3.FUnknown);
    abi.assertCompatible(c.Steinberg_TUID, vst3.TUID);
    abi.assertEnum(c.Steinberg_tresult, vst3.TResult, .{
        .no_interface = c.Steinberg_kNoInterface,
        .result_ok = c.Steinberg_kResultOk,
        .result_true = c.Steinberg_kResultTrue,
        .result_false = c.Steinberg_kResultFalse,
        .invalid_argument = c.Steinberg_kInvalidArgument,
        .not_implemented = c.Steinberg_kNotImplemented,
        .internal_error = c.Steinberg_kInternalError,
        .not_initialized = c.Steinberg_kNotInitialized,
        .out_of_memory = c.Steinberg_kOutOfMemory,
    });
}
