const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertEnum(c.Steinberg_Vst_PhysicalUITypeID, vst3.PhysicalUITypeID, .{
        .pui_x_movement = c.Steinberg_Vst_PhysicalUITypeIDs_kPUIXMovement,
        .pui_y_movement = c.Steinberg_Vst_PhysicalUITypeIDs_kPUIYMovement,
        .pui_pressure = c.Steinberg_Vst_PhysicalUITypeIDs_kPUIPressure,
        .invalid_pui_type_id = c.Steinberg_Vst_PhysicalUITypeIDs_kInvalidPUITypeID,
    });
    abi.assertEqual(c.Steinberg_Vst_PhysicalUITypeIDs_kPUITypeCount, vst3.PhysicalUITypeID.pui_type_count);
    abi.assertCompatible(c.Steinberg_Vst_PhysicalUIMap, vst3.PhysicalUIMap);
    abi.assertCompatible(c.Steinberg_Vst_PhysicalUIMapList, vst3.PhysicalUIMapList);
    abi.assertInterface(c.Steinberg_Vst_INoteExpressionPhysicalUIMapping, c.Steinberg_Vst_INoteExpressionPhysicalUIMapping_iid, vst3.INoteExpressionPhysicalUIMapping);
}
