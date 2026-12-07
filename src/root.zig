pub const plugin_api = @import("base/fplatform.zig").plugin_api;

pub const TBool = @import("base/ftypes.zig").TBool;
pub const FIDString = @import("base/ftypes.zig").FIDString;
pub const UCoord = @import("base/ftypes.zig").UCoord;

pub const TResult = @import("base/funknown.zig").TResult;
pub const TUID = @import("base/funknown.zig").TUID;
pub const inlineUid = @import("base/funknown.zig").inlineUid;
pub const FUnknown = @import("base/funknown.zig").FUnknown;

pub const IBStream = @import("base/ibstream.zig").IBStream;
pub const ISizeableStream = @import("base/ibstream.zig").ISizeableStream;

pub const IPluginBase = @import("base/ipluginbase.zig").IPluginBase;
pub const PFactoryInfo = @import("base/ipluginbase.zig").PFactoryInfo;
pub const PClassInfo = @import("base/ipluginbase.zig").PClassInfo;
pub const IPluginFactory = @import("base/ipluginbase.zig").IPluginFactory;
pub const PClassInfo2 = @import("base/ipluginbase.zig").PClassInfo2;
pub const IPluginFactory2 = @import("base/ipluginbase.zig").IPluginFactory2;
pub const PClassInfoW = @import("base/ipluginbase.zig").PClassInfoW;
pub const IPluginFactory3 = @import("base/ipluginbase.zig").IPluginFactory3;
