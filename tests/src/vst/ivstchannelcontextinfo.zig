const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_Vst_ChannelContext_IInfoListener, c.Steinberg_Vst_ChannelContext_IInfoListener_iid, vst3.channel_context.IInfoListener);
    abi.assertEqual(c.Steinberg_Vst_ChannelContext_ChannelPluginLocation_kPreVolumeFader, vst3.channel_context.plugin_location.pre_volume_fader);
    abi.assertEqual(c.Steinberg_Vst_ChannelContext_ChannelPluginLocation_kPostVolumeFader, vst3.channel_context.plugin_location.post_volume_fader);
    abi.assertEqual(c.Steinberg_Vst_ChannelContext_ChannelPluginLocation_kUsedAsPanner, vst3.channel_context.plugin_location.used_as_panner);
    abi.assertCompatible(c.Steinberg_Vst_ChannelContext_ColorSpec, vst3.channel_context.ColorSpec);
    abi.assertCompatible(c.Steinberg_Vst_ChannelContext_ColorComponent, vst3.channel_context.ColorComponent);
    abi.assertEqualStrings(c.Steinberg_Vst_ChannelContext_kChannelUIDKey, vst3.channel_context.uid_key);
    abi.assertEqualStrings(c.Steinberg_Vst_ChannelContext_kChannelUIDLengthKey, vst3.channel_context.uid_length_key);
    abi.assertEqualStrings(c.Steinberg_Vst_ChannelContext_kChannelRuntimeIDKey, vst3.channel_context.runtime_id_key);
    abi.assertEqualStrings(c.Steinberg_Vst_ChannelContext_kChannelNameKey, vst3.channel_context.name_key);
    abi.assertEqualStrings(c.Steinberg_Vst_ChannelContext_kChannelNameLengthKey, vst3.channel_context.name_length_key);
    abi.assertEqualStrings(c.Steinberg_Vst_ChannelContext_kChannelColorKey, vst3.channel_context.color_key);
    abi.assertEqualStrings(c.Steinberg_Vst_ChannelContext_kChannelIndexKey, vst3.channel_context.index_key);
    abi.assertEqualStrings(c.Steinberg_Vst_ChannelContext_kChannelIndexNamespaceOrderKey, vst3.channel_context.index_namespace_order_key);
    abi.assertEqualStrings(c.Steinberg_Vst_ChannelContext_kChannelIndexNamespaceKey, vst3.channel_context.index_namespace_key);
    abi.assertEqualStrings(c.Steinberg_Vst_ChannelContext_kChannelIndexNamespaceLengthKey, vst3.channel_context.index_namespace_length_key);
    abi.assertEqualStrings(c.Steinberg_Vst_ChannelContext_kChannelImageKey, vst3.channel_context.image_key);
    abi.assertEqualStrings(c.Steinberg_Vst_ChannelContext_kChannelPluginLocationKey, vst3.channel_context.plugin_location_key);
}
