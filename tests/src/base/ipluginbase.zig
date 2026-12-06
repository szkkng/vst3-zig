const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_IPluginBase, c.Steinberg_IPluginBase_iid, vst3.IPluginBase);

    abi.assertCompatible(c.Steinberg_PFactoryInfo, vst3.PFactoryInfo);
    const FactoryFlags = vst3.PFactoryInfo.FactoryFlags;
    abi.assertEqual(c.Steinberg_PFactoryInfo_FactoryFlags_kNoFlags, @backingInt(FactoryFlags.no_flags));
    abi.assertEqual(c.Steinberg_PFactoryInfo_FactoryFlags_kClassesDiscardable, @backingInt(FactoryFlags{ .classes_discardable = true }));
    abi.assertEqual(c.Steinberg_PFactoryInfo_FactoryFlags_kLicenseCheck, @backingInt(FactoryFlags{ .license_check = true }));
    abi.assertEqual(c.Steinberg_PFactoryInfo_FactoryFlags_kComponentNonDiscardable, @backingInt(FactoryFlags{ .component_non_discardable = true }));
    abi.assertEqual(c.Steinberg_PFactoryInfo_FactoryFlags_kUnicode, @backingInt(FactoryFlags{ .unicode = true }));
}
