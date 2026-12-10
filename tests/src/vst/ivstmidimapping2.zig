const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertCompatible(c.Steinberg_Vst_MidiGroup, vst3.MidiGroup);
    abi.assertCompatible(c.Steinberg_Vst_MidiChannel, vst3.MidiChannel);
    abi.assertCompatible(c.Steinberg_Vst_BusIndex, vst3.BusIndex);
    abi.assertCompatible(c.Steinberg_Vst_Midi2Controller, vst3.Midi2Controller);
    abi.assertCompatible(c.Steinberg_Vst_Midi2ControllerParamIDAssignment, vst3.Midi2ControllerParamIDAssignment);
    abi.assertCompatible(c.Steinberg_Vst_Midi2ControllerParamIDAssignmentList, vst3.Midi2ControllerParamIDAssignmentList);
    abi.assertCompatible(c.Steinberg_Vst_Midi1ControllerParamIDAssignment, vst3.Midi1ControllerParamIDAssignment);
    abi.assertCompatible(c.Steinberg_Vst_Midi1ControllerParamIDAssignmentList, vst3.Midi1ControllerParamIDAssignmentList);
    abi.assertInterface(c.Steinberg_Vst_IMidiMapping2, c.Steinberg_Vst_IMidiMapping2_iid, vst3.IMidiMapping2);
    abi.assertInterface(c.Steinberg_Vst_IMidiLearn2, c.Steinberg_Vst_IMidiLearn2_iid, vst3.IMidiLearn2);
}
