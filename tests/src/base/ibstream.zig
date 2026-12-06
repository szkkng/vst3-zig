const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_IBStream, c.Steinberg_IBStream_iid, vst3.IBStream);
    abi.assertEnum(c.Steinberg_int32, vst3.IBStream.SeekMode, .{
        .set = c.Steinberg_IBStream_IStreamSeekMode_kIBSeekSet,
        .cur = c.Steinberg_IBStream_IStreamSeekMode_kIBSeekCur,
        .end = c.Steinberg_IBStream_IStreamSeekMode_kIBSeekEnd,
    });

    abi.assertInterface(c.Steinberg_ISizeableStream, c.Steinberg_ISizeableStream_iid, vst3.ISizeableStream);
}
