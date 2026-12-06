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

    abi.assertCompatible(c.Steinberg_PClassInfo, vst3.PClassInfo);
    abi.assertEnum(c.Steinberg_int32, vst3.PClassInfo.ClassCardinality, .{
        .many_instances = c.Steinberg_PClassInfo_ClassCardinality_kManyInstances,
    });

    abi.assertInterface(c.Steinberg_IPluginFactory, c.Steinberg_IPluginFactory_iid, vst3.IPluginFactory);

    abi.assertCompatible(c.Steinberg_PClassInfo2, vst3.PClassInfo2);

    abi.assertInterface(c.Steinberg_IPluginFactory2, c.Steinberg_IPluginFactory2_iid, vst3.IPluginFactory2);

    abi.assertCompatible(c.Steinberg_PClassInfoW, vst3.PClassInfoW);

    abi.assertInterface(c.Steinberg_IPluginFactory3, c.Steinberg_IPluginFactory3_iid, vst3.IPluginFactory3);
}
