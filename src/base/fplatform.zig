const is_windows = @import("builtin").os.tag == .windows;

pub const com_compatible = is_windows;
pub const plugin_api: @import("std").lang.CallingConvention = if (is_windows) .winapi else .c;
