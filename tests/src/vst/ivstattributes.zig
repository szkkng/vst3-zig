const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_Vst_IAttributeList, c.Steinberg_Vst_IAttributeList_iid, vst3.IAttributeList);
    abi.assertCompatible(c.Steinberg_Vst_IAttributeList_AttrID, vst3.IAttributeList.AttrID);

    abi.assertInterface(c.Steinberg_Vst_IStreamAttributes, c.Steinberg_Vst_IStreamAttributes_iid, vst3.IStreamAttributes);
}
