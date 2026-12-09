const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertInterface(c.Steinberg_Vst_IComponentHandler3, c.Steinberg_Vst_IComponentHandler3_iid, vst3.IComponentHandler3);
    abi.assertInterface(c.Steinberg_Vst_IContextMenuTarget, c.Steinberg_Vst_IContextMenuTarget_iid, vst3.IContextMenuTarget);

    abi.assertCompatible(c.Steinberg_Vst_IContextMenuItem, vst3.IContextMenuItem);
    const Flags = vst3.IContextMenuItem.Flags;
    abi.assertEqual(c.Steinberg_Vst_IContextMenuItem_Flags_kIsSeparator, @backingInt(Flags{ .is_separator = true }));
    abi.assertEqual(c.Steinberg_Vst_IContextMenuItem_Flags_kIsDisabled, @backingInt(Flags{ .is_disabled = true }));
    abi.assertEqual(c.Steinberg_Vst_IContextMenuItem_Flags_kIsChecked, @backingInt(Flags{ .is_checked = true }));
    abi.assertEqual(c.Steinberg_Vst_IContextMenuItem_Flags_kIsGroupStart, @backingInt(Flags.is_group_start));
    abi.assertEqual(c.Steinberg_Vst_IContextMenuItem_Flags_kIsGroupEnd, @backingInt(Flags.is_group_end));

    abi.assertInterface(c.Steinberg_Vst_IContextMenu, c.Steinberg_Vst_IContextMenu_iid, vst3.IContextMenu);
    abi.assertCompatible(c.Steinberg_Vst_IContextMenu_Item, vst3.IContextMenu.Item);
}
