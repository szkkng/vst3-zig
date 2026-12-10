const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertEqual(c.Steinberg_Vst_kRootUnitId, vst3.root_unit_id);
    abi.assertEqual(c.Steinberg_Vst_kNoParentUnitId, vst3.no_parent_unit_id);
    abi.assertEqual(c.Steinberg_Vst_kNoProgramListId, vst3.no_program_list_id);
    abi.assertCompatible(c.Steinberg_Vst_UnitInfo, vst3.UnitInfo);
    abi.assertCompatible(c.Steinberg_Vst_ProgramListInfo, vst3.ProgramListInfo);
    abi.assertEqual(c.Steinberg_Vst_kAllProgramInvalid, vst3.all_program_invalid);
    abi.assertInterface(c.Steinberg_Vst_IUnitHandler, c.Steinberg_Vst_IUnitHandler_iid, vst3.IUnitHandler);
    abi.assertInterface(c.Steinberg_Vst_IUnitHandler2, c.Steinberg_Vst_IUnitHandler2_iid, vst3.IUnitHandler2);
    abi.assertInterface(c.Steinberg_Vst_IUnitInfo, c.Steinberg_Vst_IUnitInfo_iid, vst3.IUnitInfo);
    abi.assertInterface(c.Steinberg_Vst_IProgramListData, c.Steinberg_Vst_IProgramListData_iid, vst3.IProgramListData);
    abi.assertInterface(c.Steinberg_Vst_IUnitData, c.Steinberg_Vst_IUnitData_iid, vst3.IUnitData);
}
