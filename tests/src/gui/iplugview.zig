const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertCompatible(c.Steinberg_ViewRect, vst3.ViewRect);
    abi.assertEqualStrings(c.Steinberg_kPlatformTypeHWND, vst3.platform_type.hwnd);
    abi.assertEqualStrings(c.Steinberg_kPlatformTypeHIView, vst3.platform_type.hi_view);
    abi.assertEqualStrings(c.Steinberg_kPlatformTypeNSView, vst3.platform_type.ns_view);
    abi.assertEqualStrings(c.Steinberg_kPlatformTypeUIView, vst3.platform_type.ui_view);
    abi.assertEqualStrings(c.Steinberg_kPlatformTypeX11EmbedWindowID, vst3.platform_type.x11_embed_window_id);
    abi.assertEqualStrings(c.Steinberg_kPlatformTypeWaylandSurfaceID, vst3.platform_type.wayland_surface_id);
    abi.assertInterface(c.Steinberg_IPlugView, c.Steinberg_IPlugView_iid, vst3.IPlugView);
    abi.assertInterface(c.Steinberg_IPlugFrame, c.Steinberg_IPlugFrame_iid, vst3.IPlugFrame);
    abi.assertCompatible(c.Steinberg_Linux_TimerInterval, vst3.linux.TimerInterval);
    abi.assertCompatible(c.Steinberg_Linux_FileDescriptor, vst3.linux.FileDescriptor);
    abi.assertInterface(c.Steinberg_Linux_IEventHandler, c.Steinberg_Linux_IEventHandler_iid, vst3.linux.IEventHandler);
    abi.assertInterface(c.Steinberg_Linux_ITimerHandler, c.Steinberg_Linux_ITimerHandler_iid, vst3.linux.ITimerHandler);
    abi.assertInterface(c.Steinberg_Linux_IRunLoop, c.Steinberg_Linux_IRunLoop_iid, vst3.linux.IRunLoop);
}
