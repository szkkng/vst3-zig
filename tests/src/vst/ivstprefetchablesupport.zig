const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertEnum(c.Steinberg_Vst_PrefetchableSupport, vst3.PrefetchableSupport, .{
        .is_never_prefetchable = c.Steinberg_Vst_ePrefetchableSupport_kIsNeverPrefetchable,
        .is_yet_prefetchable = c.Steinberg_Vst_ePrefetchableSupport_kIsYetPrefetchable,
        .is_not_yet_prefetchable = c.Steinberg_Vst_ePrefetchableSupport_kIsNotYetPrefetchable,
    });
    abi.assertEqual(c.Steinberg_Vst_ePrefetchableSupport_kNumPrefetchableSupport, vst3.PrefetchableSupport.num_prefetchable_support);
    abi.assertInterface(c.Steinberg_Vst_IPrefetchableSupport, c.Steinberg_Vst_IPrefetchableSupport_iid, vst3.IPrefetchableSupport);
}
