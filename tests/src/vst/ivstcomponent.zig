const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertEqual(c.Steinberg_Vst_kDefaultFactoryFlags, @backingInt(vst3.default_factory_flags));

    abi.assertEnum(c.Steinberg_Vst_MediaType, vst3.MediaType, .{
        .audio = c.Steinberg_Vst_MediaTypes_kAudio,
        .event = c.Steinberg_Vst_MediaTypes_kEvent,
    });
    abi.assertEqual(c.Steinberg_Vst_MediaTypes_kNumMediaTypes, vst3.MediaType.num_media_types);

    abi.assertEnum(c.Steinberg_Vst_BusDirection, vst3.BusDirection, .{
        .input = c.Steinberg_Vst_BusDirections_kInput,
        .output = c.Steinberg_Vst_BusDirections_kOutput,
    });

    abi.assertEnum(c.Steinberg_Vst_BusType, vst3.BusType, .{
        .main = c.Steinberg_Vst_BusTypes_kMain,
        .aux = c.Steinberg_Vst_BusTypes_kAux,
    });

    abi.assertCompatible(c.Steinberg_Vst_BusInfo, vst3.BusInfo);
    const Flags = vst3.BusInfo.Flags;
    abi.assertEqual(c.Steinberg_Vst_BusInfo_BusFlags_kDefaultActive, @backingInt(Flags{ .default_active = true }));
    abi.assertEqual(c.Steinberg_Vst_BusInfo_BusFlags_kIsControlVoltage, @backingInt(Flags{ .is_control_voltage = true }));

    abi.assertEnum(c.Steinberg_Vst_IoMode, vst3.IoMode, .{
        .simple = c.Steinberg_Vst_IoModes_kSimple,
        .advanced = c.Steinberg_Vst_IoModes_kAdvanced,
        .offline_processing = c.Steinberg_Vst_IoModes_kOfflineProcessing,
    });

    abi.assertCompatible(c.Steinberg_Vst_RoutingInfo, vst3.RoutingInfo);

    abi.assertInterface(c.Steinberg_Vst_IComponent, c.Steinberg_Vst_IComponent_iid, vst3.IComponent);
}
