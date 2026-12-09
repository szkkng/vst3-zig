const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_Vst_IInterAppAudioHost, c.Steinberg_Vst_IInterAppAudioHost_iid, vst3.IInterAppAudioHost);
    abi.assertInterface(c.Steinberg_Vst_IInterAppAudioConnectionNotification, c.Steinberg_Vst_IInterAppAudioConnectionNotification_iid, vst3.IInterAppAudioConnectionNotification);
    abi.assertInterface(c.Steinberg_Vst_IInterAppAudioPresetManager, c.Steinberg_Vst_IInterAppAudioPresetManager_iid, vst3.IInterAppAudioPresetManager);
}
