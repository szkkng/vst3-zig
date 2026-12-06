const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_IBStream, c.Steinberg_IBStream_iid, vst3.IBStream);
    abi.assertEnum(c.Steinberg_int32, vst3.IBStream.IStreamSeekMode, .{
        .ib_seek_set = c.Steinberg_IBStream_IStreamSeekMode_kIBSeekSet,
        .ib_seek_cur = c.Steinberg_IBStream_IStreamSeekMode_kIBSeekCur,
        .ib_seek_end = c.Steinberg_IBStream_IStreamSeekMode_kIBSeekEnd,
    });
}
