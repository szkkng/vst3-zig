const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_Vst_IAutomationState, c.Steinberg_Vst_IAutomationState_iid, vst3.IAutomationState);
    const States = vst3.IAutomationState.States;
    abi.assertEqual(c.Steinberg_Vst_IAutomationState_AutomationStates_kNoAutomation, @backingInt(States.no_automation));
    abi.assertEqual(c.Steinberg_Vst_IAutomationState_AutomationStates_kReadState, @backingInt(States{ .read_state = true }));
    abi.assertEqual(c.Steinberg_Vst_IAutomationState_AutomationStates_kWriteState, @backingInt(States{ .write_state = true }));
    abi.assertEqual(c.Steinberg_Vst_IAutomationState_AutomationStates_kReadWriteState, @backingInt(States.read_write_state));
}
