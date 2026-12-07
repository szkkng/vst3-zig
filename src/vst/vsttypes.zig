pub const TChar = u16;
pub const String128 = [128]TChar;
pub const CString = [*:0]const u8;

pub const MediaType = i32;
pub const BusDirection = i32;
pub const BusType = i32;
pub const IoMode = i32;
pub const UnitID = i32;

pub const ParamValue = f64;
pub const ParamID = u32;

pub const ProgramListID = i32;
pub const CtrlNumber = i16;

pub const TQuarterNotes = f64;
pub const TSamples = i64;

pub const ColorSpec = u32;

pub const no_param_id: ParamID = 0xFFFFFFFF;
pub const min_param_id: ParamID = 0;
pub const max_param_id: ParamID = 0x7FFFFFFF;

pub const step_count = struct {
    pub const continuous: i32 = 0;
    pub const toggle: i32 = 1;
};

pub const Sample32 = f32;
pub const Sample64 = f64;
pub const SampleRate = f64;

pub const SpeakerArrangement = u64;
pub const Speaker = u64;

pub const sdk_version = struct {
    pub const string = "VST 3.8.1";

    pub const major: u32 = 3;
    pub const minor: u32 = 8;
    pub const sub: u32 = 1;

    pub const current: u32 = (major << 16) | (minor << 8) | sub;

    pub const @"3_8_0": u32 = 0x030800;
    pub const @"3_7_14": u32 = 0x03070E;
    pub const @"3_7_13": u32 = 0x03070D;
    pub const @"3_7_12": u32 = 0x03070C;
    pub const @"3_7_11": u32 = 0x03070B;
    pub const @"3_7_10": u32 = 0x03070A;
    pub const @"3_7_9": u32 = 0x030709;
    pub const @"3_7_8": u32 = 0x030708;
    pub const @"3_7_7": u32 = 0x030707;
    pub const @"3_7_6": u32 = 0x030706;
    pub const @"3_7_5": u32 = 0x030705;
    pub const @"3_7_4": u32 = 0x030704;
    pub const @"3_7_3": u32 = 0x030703;
    pub const @"3_7_2": u32 = 0x030702;
    pub const @"3_7_1": u32 = 0x030701;
    pub const @"3_7_0": u32 = 0x030700;
    pub const @"3_6_14": u32 = 0x03060E;
    pub const @"3_6_13": u32 = 0x03060D;
    pub const @"3_6_12": u32 = 0x03060C;
    pub const @"3_6_11": u32 = 0x03060B;
    pub const @"3_6_10": u32 = 0x03060A;
    pub const @"3_6_9": u32 = 0x030609;
    pub const @"3_6_8": u32 = 0x030608;
    pub const @"3_6_7": u32 = 0x030607;
    pub const @"3_6_6": u32 = 0x030606;
    pub const @"3_6_5": u32 = 0x030605;
    pub const @"3_6_0": u32 = 0x030600;
    pub const @"3_5_0": u32 = 0x030500;
    pub const @"3_1_0": u32 = 0x030100;
    pub const @"3_0_0": u32 = 0x030000;
};
