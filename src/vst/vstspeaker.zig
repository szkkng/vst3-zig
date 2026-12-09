pub const SpeakerArrangement = bitpack struct(u64) {
    l: bool = false,
    r: bool = false,
    c: bool = false,
    lfe: bool = false,
    ls: bool = false,
    rs: bool = false,
    lc: bool = false,
    rc: bool = false,
    s: bool = false,
    sl: bool = false,
    sr: bool = false,
    tc: bool = false,
    tfl: bool = false,
    tfc: bool = false,
    tfr: bool = false,
    trl: bool = false,
    trc: bool = false,
    trr: bool = false,
    lfe2: bool = false,
    m: bool = false,
    acn0: bool = false,
    acn1: bool = false,
    acn2: bool = false,
    acn3: bool = false,
    tsl: bool = false,
    tsr: bool = false,
    lcs: bool = false,
    rcs: bool = false,
    bfl: bool = false,
    bfc: bool = false,
    bfr: bool = false,
    pl: bool = false,
    pr: bool = false,
    bsl: bool = false,
    bsr: bool = false,
    brl: bool = false,
    brc: bool = false,
    brr: bool = false,
    acn4: bool = false,
    acn5: bool = false,
    acn6: bool = false,
    acn7: bool = false,
    acn8: bool = false,
    acn9: bool = false,
    acn10: bool = false,
    acn11: bool = false,
    acn12: bool = false,
    acn13: bool = false,
    acn14: bool = false,
    acn15: bool = false,
    acn16: bool = false,
    acn17: bool = false,
    acn18: bool = false,
    acn19: bool = false,
    acn20: bool = false,
    acn21: bool = false,
    acn22: bool = false,
    acn23: bool = false,
    acn24: bool = false,
    lw: bool = false,
    rw: bool = false,
    _: u3 = 0,

    pub const cs: @This() = .{ .s = true };
};

pub const Speaker = SpeakerArrangement;

pub const speaker_arr = struct {
    pub const empty: SpeakerArrangement = .{};
    pub const mono: SpeakerArrangement = .{ .m = true };
    pub const stereo: SpeakerArrangement = .{ .l = true, .r = true };
    pub const stereo_wide: SpeakerArrangement = .{ .lw = true, .rw = true };
    pub const stereo_surround: SpeakerArrangement = .{ .ls = true, .rs = true };
    pub const stereo_center: SpeakerArrangement = .{ .lc = true, .rc = true };
    pub const stereo_side: SpeakerArrangement = .{ .sl = true, .sr = true };
    pub const stereo_c_lfe: SpeakerArrangement = .{ .c = true, .lfe = true };
    pub const stereo_tf: SpeakerArrangement = .{ .tfl = true, .tfr = true };
    pub const stereo_ts: SpeakerArrangement = .{ .tsl = true, .tsr = true };
    pub const stereo_tr: SpeakerArrangement = .{ .trl = true, .trr = true };
    pub const stereo_bf: SpeakerArrangement = .{ .bfl = true, .bfr = true };
    pub const cine_front: SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lc = true, .rc = true };
    pub const @"30_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true };
    pub const @"31_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true };
    pub const @"30_music": SpeakerArrangement = .{ .l = true, .r = true, .s = true };
    pub const @"31_music": SpeakerArrangement = .{ .l = true, .r = true, .lfe = true, .s = true };
    pub const @"40_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .s = true };
    pub const @"41_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .s = true };
    pub const @"40_music": SpeakerArrangement = .{ .l = true, .r = true, .ls = true, .rs = true };
    pub const @"41_music": SpeakerArrangement = .{ .l = true, .r = true, .lfe = true, .ls = true, .rs = true };
    pub const @"50": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true };
    pub const @"51": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true };
    pub const @"60_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .s = true };
    pub const @"61_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .s = true };
    pub const @"60_music": SpeakerArrangement = .{ .l = true, .r = true, .ls = true, .rs = true, .sl = true, .sr = true };
    pub const @"61_music": SpeakerArrangement = .{ .l = true, .r = true, .lfe = true, .ls = true, .rs = true, .sl = true, .sr = true };
    pub const @"70_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .lc = true, .rc = true };
    pub const @"71_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .lc = true, .rc = true };
    pub const @"71_cine_full_front": SpeakerArrangement = @"71_cine";
    pub const @"70_music": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .sl = true, .sr = true };
    pub const @"71_music": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .sl = true, .sr = true };
    pub const @"71_cine_full_rear": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .lcs = true, .rcs = true };
    pub const @"71_cine_side_fill": SpeakerArrangement = @"71_music";
    pub const @"71_proximity": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .pl = true, .pr = true };
    pub const @"80_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .lc = true, .rc = true, .s = true };
    pub const @"81_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .lc = true, .rc = true, .s = true };
    pub const @"80_music": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .s = true, .sl = true, .sr = true };
    pub const @"81_music": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .s = true, .sl = true, .sr = true };
    pub const @"90_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .lc = true, .rc = true, .sl = true, .sr = true };
    pub const @"91_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .lc = true, .rc = true, .sl = true, .sr = true };
    pub const @"100_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .lc = true, .rc = true, .s = true, .sl = true, .sr = true };
    pub const @"101_cine": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .lc = true, .rc = true, .s = true, .sl = true, .sr = true };
    pub const ambi_1st_order_acn: SpeakerArrangement = .{ .acn0 = true, .acn1 = true, .acn2 = true, .acn3 = true };
    pub const ambi_2cd_order_acn: SpeakerArrangement = .{ .acn0 = true, .acn1 = true, .acn2 = true, .acn3 = true, .acn4 = true, .acn5 = true, .acn6 = true, .acn7 = true, .acn8 = true };
    pub const ambi_3rd_order_acn: SpeakerArrangement = .{ .acn0 = true, .acn1 = true, .acn2 = true, .acn3 = true, .acn4 = true, .acn5 = true, .acn6 = true, .acn7 = true, .acn8 = true, .acn9 = true, .acn10 = true, .acn11 = true, .acn12 = true, .acn13 = true, .acn14 = true, .acn15 = true };
    pub const ambi_4th_order_acn: SpeakerArrangement = .{ .acn0 = true, .acn1 = true, .acn2 = true, .acn3 = true, .acn4 = true, .acn5 = true, .acn6 = true, .acn7 = true, .acn8 = true, .acn9 = true, .acn10 = true, .acn11 = true, .acn12 = true, .acn13 = true, .acn14 = true, .acn15 = true, .acn16 = true, .acn17 = true, .acn18 = true, .acn19 = true, .acn20 = true, .acn21 = true, .acn22 = true, .acn23 = true, .acn24 = true };
    pub const ambi_5th_order_acn: SpeakerArrangement = @bitCast(@as(u64, 0x000FFFFFFFFF));
    pub const ambi_6th_order_acn: SpeakerArrangement = @bitCast(@as(u64, 0x0001FFFFFFFFFFFF));
    pub const ambi_7th_order_acn: SpeakerArrangement = @bitCast(@as(u64, 0xFFFFFFFFFFFFFFFF));
    pub const @"80_cube": SpeakerArrangement = .{ .l = true, .r = true, .ls = true, .rs = true, .tfl = true, .tfr = true, .trl = true, .trr = true };
    pub const @"40_4": SpeakerArrangement = @"80_cube";
    pub const @"71_cine_top_center": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .s = true, .tc = true };
    pub const @"71_cine_center_high": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .s = true, .tfc = true };
    pub const @"70_cine_front_high": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .tfl = true, .tfr = true };
    pub const @"70_mpeg_3d": SpeakerArrangement = @"70_cine_front_high";
    pub const @"50_2": SpeakerArrangement = @"70_cine_front_high";
    pub const @"71_cine_front_high": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .tfl = true, .tfr = true };
    pub const @"71_mpeg_3d": SpeakerArrangement = @"71_cine_front_high";
    pub const @"51_2": SpeakerArrangement = @"71_cine_front_high";
    pub const @"70_cine_side_high": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .tsl = true, .tsr = true };
    pub const @"50_2_ts": SpeakerArrangement = @"70_cine_side_high";
    pub const @"71_cine_side_high": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .tsl = true, .tsr = true };
    pub const @"51_2_ts": SpeakerArrangement = @"71_cine_side_high";
    pub const @"81_mpeg_3d": SpeakerArrangement = .{ .l = true, .r = true, .lfe = true, .ls = true, .rs = true, .tfl = true, .tfc = true, .tfr = true, .bfc = true };
    pub const @"41_4_1": SpeakerArrangement = @"81_mpeg_3d";
    pub const @"90": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .tfl = true, .tfr = true, .trl = true, .trr = true };
    pub const @"50_4": SpeakerArrangement = @"90";
    pub const @"91": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .tfl = true, .tfr = true, .trl = true, .trr = true };
    pub const @"51_4": SpeakerArrangement = @"91";
    pub const @"50_4_1": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .bfc = true };
    pub const @"51_4_1": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .bfc = true };
    pub const @"70_2": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .sl = true, .sr = true, .tsl = true, .tsr = true };
    pub const @"71_2": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .sl = true, .sr = true, .tsl = true, .tsr = true };
    pub const @"91_atmos": SpeakerArrangement = @"71_2";
    pub const @"70_2_tf": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true };
    pub const @"71_2_tf": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true };
    pub const @"70_3": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trc = true };
    pub const @"72_3": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trc = true, .lfe2 = true };
    pub const @"70_4": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true };
    pub const @"71_4": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true };
    pub const @"111_mpeg_3d": SpeakerArrangement = @"71_4";
    pub const @"70_6": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .tsl = true, .tsr = true };
    pub const @"71_6": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .tsl = true, .tsr = true };
    pub const @"90_4": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .lc = true, .rc = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true };
    pub const @"91_4": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .lc = true, .rc = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true };
    pub const @"90_6": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .lc = true, .rc = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .tsl = true, .tsr = true };
    pub const @"91_6": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .lc = true, .rc = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .tsl = true, .tsr = true };
    pub const @"90_4_w": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .lw = true, .rw = true };
    pub const @"91_4_w": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .lw = true, .rw = true };
    pub const @"90_6_w": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .tsl = true, .tsr = true, .lw = true, .rw = true };
    pub const @"91_6_w": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .tsl = true, .tsr = true, .lw = true, .rw = true };
    pub const @"100": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .tc = true, .tfl = true, .tfr = true, .trl = true, .trr = true };
    pub const @"50_5": SpeakerArrangement = @"100";
    pub const @"101": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .tc = true, .tfl = true, .tfr = true, .trl = true, .trr = true };
    pub const @"101_mpeg_3d": SpeakerArrangement = @"101";
    pub const @"51_5": SpeakerArrangement = @"101";
    pub const @"102": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .tfl = true, .tfc = true, .tfr = true, .trl = true, .trr = true, .lfe2 = true };
    pub const @"52_5": SpeakerArrangement = @"102";
    pub const @"110": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .tc = true, .tfl = true, .tfc = true, .tfr = true, .trl = true, .trr = true };
    pub const @"50_6": SpeakerArrangement = @"110";
    pub const @"111": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .tc = true, .tfl = true, .tfc = true, .tfr = true, .trl = true, .trr = true };
    pub const @"51_6": SpeakerArrangement = @"111";
    pub const @"122": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .lc = true, .rc = true, .tfl = true, .tfc = true, .tfr = true, .trl = true, .trr = true, .lfe2 = true };
    pub const @"72_5": SpeakerArrangement = @"122";
    pub const @"130": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .sl = true, .sr = true, .tc = true, .tfl = true, .tfc = true, .tfr = true, .trl = true, .trr = true };
    pub const @"131": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .sl = true, .sr = true, .tc = true, .tfl = true, .tfc = true, .tfr = true, .trl = true, .trr = true };
    pub const @"140": SpeakerArrangement = .{ .l = true, .r = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .bfl = true, .bfr = true, .brl = true, .brr = true };
    pub const @"60_4_4": SpeakerArrangement = @"140";
    pub const @"220": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .lc = true, .rc = true, .s = true, .sl = true, .sr = true, .tc = true, .tfl = true, .tfc = true, .tfr = true, .trl = true, .trc = true, .trr = true, .tsl = true, .tsr = true, .bfl = true, .bfc = true, .bfr = true };
    pub const @"100_9_3": SpeakerArrangement = @"220";
    pub const @"222": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .lc = true, .rc = true, .s = true, .sl = true, .sr = true, .tc = true, .tfl = true, .tfc = true, .tfr = true, .trl = true, .trc = true, .trr = true, .lfe2 = true, .tsl = true, .tsr = true, .bfl = true, .bfc = true, .bfr = true };
    pub const @"102_9_3": SpeakerArrangement = @"222";
    pub const @"50_5_3": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .tfl = true, .tfc = true, .tfr = true, .trl = true, .trr = true, .bfl = true, .bfc = true, .bfr = true };
    pub const @"51_5_3": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .lfe = true, .ls = true, .rs = true, .tfl = true, .tfc = true, .tfr = true, .trl = true, .trr = true, .bfl = true, .bfc = true, .bfr = true };
    pub const @"50_2_2": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .tsl = true, .tsr = true, .bfl = true, .bfr = true };
    pub const @"50_4_2": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .bfl = true, .bfr = true };
    pub const @"70_4_2": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .sl = true, .sr = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .bfl = true, .bfr = true };
    pub const @"50_5_sony": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .tfl = true, .tfc = true, .tfr = true, .trl = true, .trr = true };
    pub const @"40_2_2": SpeakerArrangement = .{ .c = true, .s = true, .sl = true, .sr = true, .tsl = true, .tsr = true, .bsl = true, .bsr = true };
    pub const @"40_4_2": SpeakerArrangement = .{ .l = true, .r = true, .ls = true, .rs = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .bfl = true, .bfr = true };
    pub const @"50_3_2": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .tfl = true, .tfc = true, .tfr = true, .bfl = true, .bfr = true };
    pub const @"30_5_2": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .tfl = true, .tfc = true, .tfr = true, .trl = true, .trr = true, .bfl = true, .bfr = true };
    pub const @"40_4_4": SpeakerArrangement = .{ .l = true, .r = true, .ls = true, .rs = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .bfl = true, .bfr = true, .brl = true, .brr = true };
    pub const @"50_4_4": SpeakerArrangement = .{ .l = true, .r = true, .c = true, .ls = true, .rs = true, .tfl = true, .tfr = true, .trl = true, .trr = true, .bfl = true, .bfr = true, .brl = true, .brr = true };

    pub const string = struct {
        pub const empty = "";
        pub const mono = "Mono";
        pub const stereo = "Stereo";
        pub const stereo_wide = "Stereo (Lw Rw)";
        pub const stereo_r = "Stereo (Ls Rs)";
        pub const stereo_c = "Stereo (Lc Rc)";
        pub const stereo_side = "Stereo (Sl Sr)";
        pub const stereo_c_lfe = "Stereo (C LFE)";
        pub const stereo_tf = "Stereo (Tfl Tfr)";
        pub const stereo_ts = "Stereo (Tsl Tsr)";
        pub const stereo_tr = "Stereo (Trl Trr)";
        pub const stereo_bf = "Stereo (Bfl Bfr)";
        pub const cine_front = "Cine Front";

        pub const @"30_cine" = "LRC";
        pub const @"30_music" = "LRS";
        pub const @"31_cine" = "LRC+LFE";
        pub const @"31_music" = "LRS+LFE";
        pub const @"40_cine" = "LRCS";
        pub const @"40_music" = "Quadro";
        pub const @"41_cine" = "LRCS+LFE";
        pub const @"41_music" = "Quadro+LFE";
        pub const @"50" = "5.0";
        pub const @"51" = "5.1";
        pub const @"60_cine" = "6.0 Cine";
        pub const @"60_music" = "6.0 Music";
        pub const @"61_cine" = "6.1 Cine";
        pub const @"61_music" = "6.1 Music";
        pub const @"70_cine" = "7.0 SDDS";
        pub const @"70_cine_old" = "7.0 Cine (SDDS)";
        pub const @"70_music" = "7.0";
        pub const @"70_music_old" = "7.0 Music (Dolby)";
        pub const @"71_cine" = "7.1 SDDS";
        pub const @"71_cine_old" = "7.1 Cine (SDDS)";
        pub const @"71_music" = "7.1";
        pub const @"71_music_old" = "7.1 Music (Dolby)";
        pub const @"71_cine_top_center" = "7.1 Cine Top Center";
        pub const @"71_cine_center_high" = "7.1 Cine Center High";
        pub const @"71_cine_full_rear" = "7.1 Cine Full Rear";
        pub const @"51_2" = "5.1.2";
        pub const @"50_2" = "5.0.2";
        pub const @"50_2_top_side" = "5.0.2 Top Side";
        pub const @"51_2_top_side" = "5.1.2 Top Side";
        pub const @"71_proximity" = "7.1 Proximity";
        pub const @"80_cine" = "8.0 Cine";
        pub const @"80_music" = "8.0 Music";
        pub const @"40_4" = "8.0 Cube";
        pub const @"81_cine" = "8.1 Cine";
        pub const @"81_music" = "8.1 Music";
        pub const @"90_cine" = "9.0 Cine";
        pub const @"91_cine" = "9.1 Cine";
        pub const @"100_cine" = "10.0 Cine";
        pub const @"101_cine" = "10.1 Cine";
        pub const @"52_5" = "5.2.5";
        pub const @"72_5" = "12.2";
        pub const @"50_4" = "5.0.4";
        pub const @"51_4" = "5.1.4";
        pub const @"50_4_1" = "5.0.4.1";
        pub const @"51_4_1" = "5.1.4.1";
        pub const @"70_2" = "7.0.2";
        pub const @"71_2" = "7.1.2";
        pub const @"70_2_tf" = "7.0.2 Top Front";
        pub const @"71_2_tf" = "7.1.2 Top Front";
        pub const @"70_3" = "7.0.3";
        pub const @"72_3" = "7.2.3";
        pub const @"70_4" = "7.0.4";
        pub const @"71_4" = "7.1.4";
        pub const @"70_6" = "7.0.6";
        pub const @"71_6" = "7.1.6";
        pub const @"90_4" = "9.0.4 ITU";
        pub const @"91_4" = "9.1.4 ITU";
        pub const @"90_6" = "9.0.6 ITU";
        pub const @"91_6" = "9.1.6 ITU";
        pub const @"90_4_w" = "9.0.4";
        pub const @"91_4_w" = "9.1.4";
        pub const @"90_6_w" = "9.0.6";
        pub const @"91_6_w" = "9.1.6";
        pub const @"50_5" = "10.0 Auro-3D";
        pub const @"51_5" = "10.1 Auro-3D";
        pub const @"50_6" = "11.0 Auro-3D";
        pub const @"51_6" = "11.1 Auro-3D";
        pub const @"130" = "13.0 Auro-3D";
        pub const @"131" = "13.1 Auro-3D";
        pub const @"41_4_1" = "8.1 MPEG";
        pub const @"60_4_4" = "14.0";
        pub const @"220" = "22.0";
        pub const @"222" = "22.2";
        pub const @"50_5_3" = "5.0.5.3";
        pub const @"51_5_3" = "5.1.5.3";
        pub const @"50_2_2" = "5.0.2.2";
        pub const @"50_4_2" = "5.0.4.2";
        pub const @"70_4_2" = "7.0.4.2";
        pub const @"50_5_sony" = "5.0.5 Sony";
        pub const @"40_2_2" = "4.0.3.2";
        pub const @"40_4_2" = "4.0.4.2";
        pub const @"50_3_2" = "5.0.3.2";
        pub const @"30_5_2" = "3.0.5.2";
        pub const @"40_4_4" = "4.0.4.4";
        pub const @"50_4_4" = "5.0.4.4";

        pub const ambi_1st_order = "1OA";
        pub const ambi_2cd_order = "2OA";
        pub const ambi_3rd_order = "3OA";
        pub const ambi_4th_order = "4OA";
        pub const ambi_5th_order = "5OA";
        pub const ambi_6th_order = "6OA";
        pub const ambi_7th_order = "7OA";

        pub const mono_s = "M";
        pub const stereo_s = "L R";
        pub const stereo_wide_s = "Lw Rw";
        pub const stereo_r_s = "Ls Rs";
        pub const stereo_c_s = "Lc Rc";
        pub const stereo_s_s = "Sl Sr";
        pub const stereo_c_lfe_s = "C LFE";
        pub const stereo_tf_s = "Tfl Tfr";
        pub const stereo_ts_s = "Tsl Tsr";
        pub const stereo_tr_s = "Trl Trr";
        pub const stereo_bf_s = "Bfl Bfr";
        pub const cine_front_s = "L R C Lc Rc";
        pub const @"30_cine_s" = "L R C";
        pub const @"30_music_s" = "L R S";
        pub const @"31_cine_s" = "L R C LFE";
        pub const @"31_music_s" = "L R LFE S";
        pub const @"40_cine_s" = "L R C S";
        pub const @"40_music_s" = "L R Ls Rs";
        pub const @"41_cine_s" = "L R C LFE S";
        pub const @"41_music_s" = "L R LFE Ls Rs";
        pub const @"50_s" = "L R C Ls Rs";
        pub const @"51_s" = "L R C LFE Ls Rs";
        pub const @"60_cine_s" = "L R C Ls Rs Cs";
        pub const @"60_music_s" = "L R Ls Rs Sl Sr";
        pub const @"61_cine_s" = "L R C LFE Ls Rs Cs";
        pub const @"61_music_s" = "L R LFE Ls Rs Sl Sr";
        pub const @"70_cine_s" = "L R C Ls Rs Lc Rc";
        pub const @"70_music_s" = "L R C Ls Rs Sl Sr";
        pub const @"71_cine_s" = "L R C LFE Ls Rs Lc Rc";
        pub const @"71_music_s" = "L R C LFE Ls Rs Sl Sr";
        pub const @"80_cine_s" = "L R C Ls Rs Lc Rc Cs";
        pub const @"80_music_s" = "L R C Ls Rs Cs Sl Sr";
        pub const @"81_cine_s" = "L R C LFE Ls Rs Lc Rc Cs";
        pub const @"81_music_s" = "L R C LFE Ls Rs Cs Sl Sr";
        pub const @"40_4_s" = "L R Ls Rs Tfl Tfr Trl Trr";
        pub const @"71_cine_top_center_s" = "L R C LFE Ls Rs Cs Tc";
        pub const @"71_cine_center_high_s" = "L R C LFE Ls Rs Cs Tfc";
        pub const @"71_cine_full_rear_s" = "L R C LFE Ls Rs Lcs Rcs";
        pub const @"50_2_s" = "L R C Ls Rs Tfl Tfr";
        pub const @"51_2_s" = "L R C LFE Ls Rs Tfl Tfr";
        pub const @"50_2_top_side_s" = "L R C Ls Rs Tsl Tsr";
        pub const @"51_2_top_side_s" = "L R C LFE Ls Rs Tsl Tsr";
        pub const @"71_proximity_s" = "L R C LFE Ls Rs Pl Pr";
        pub const @"90_cine_s" = "L R C Ls Rs Lc Rc Sl Sr";
        pub const @"91_cine_s" = "L R C LFE Ls Rs Lc Rc Sl Sr";
        pub const @"100_cine_s" = "L R C Ls Rs Lc Rc Cs Sl Sr";
        pub const @"101_cine_s" = "L R C LFE Ls Rs Lc Rc Cs Sl Sr";
        pub const @"50_4_s" = "L R C Ls Rs Tfl Tfr Trl Trr";
        pub const @"51_4_s" = "L R C LFE Ls Rs Tfl Tfr Trl Trr";
        pub const @"50_4_1_s" = "L R C Ls Rs Tfl Tfr Trl Trr Bfc";
        pub const @"51_4_1_s" = "L R C LFE Ls Rs Tfl Tfr Trl Trr Bfc";
        pub const @"70_2_s" = "L R C Ls Rs Sl Sr Tsl Tsr";
        pub const @"71_2_s" = "L R C LFE Ls Rs Sl Sr Tsl Tsr";
        pub const @"70_2_tf_s" = "L R C Ls Rs Sl Sr Tfl Tfr";
        pub const @"71_2_tf_s" = "L R C LFE Ls Rs Sl Sr Tfl Tfr";
        pub const @"70_3_s" = "L R C Ls Rs Sl Sr Tfl Tfr Trc";
        pub const @"72_3_s" = "L R C LFE Ls Rs Sl Sr Tfl Tfr Trc LFE2";
        pub const @"70_4_s" = "L R C Ls Rs Sl Sr Tfl Tfr Trl Trr";
        pub const @"71_4_s" = "L R C LFE Ls Rs Sl Sr Tfl Tfr Trl Trr";
        pub const @"70_6_s" = "L R C Ls Rs Sl Sr Tfl Tfr Trl Trr Tsl Tsr";
        pub const @"71_6_s" = "L R C LFE Ls Rs Sl Sr Tfl Tfr Trl Trr Tsl Tsr";
        pub const @"90_4_s" = "L R C Ls Rs Lc Rc Sl Sr Tfl Tfr Trl Trr";
        pub const @"91_4_s" = "L R C LFE Ls Rs Lc Rc Sl Sr Tfl Tfr Trl Trr";
        pub const @"90_6_s" = "L R C Ls Rs Lc Rc Sl Sr Tfl Tfr Trl Trr Tsl Tsr";
        pub const @"91_6_s" = "L R C LFE Ls Rs Lc Rc Sl Sr Tfl Tfr Trl Trr Tsl Tsr";
        pub const @"90_4_w_s" = "L R C Ls Rs Sl Sr Tfl Tfr Trl Trr Lw Rw";
        pub const @"91_4_w_s" = "L R C LFE Ls Rs Sl Sr Tfl Tfr Trl Trr Lw Rw";
        pub const @"90_6_w_s" = "L R C Ls Rs Sl Sr Tfl Tfr Trl Trr Tsl Tsr Lw Rw";
        pub const @"91_6_w_s" = "L R C LFE Ls Rs Sl Sr Tfl Tfr Trl Trr Tsl Tsr Lw Rw";
        pub const @"50_5_s" = "L R C Ls Rs Tc Tfl Tfr Trl Trr";
        pub const @"51_5_s" = "L R C LFE Ls Rs Tc Tfl Tfr Trl Trr";
        pub const @"50_5_sony_s" = "L R C Ls Rs Tfl Tfc Tfr Trl Trr";
        pub const @"50_6_s" = "L R C Ls Rs Tc Tfl Tfc Tfr Trl Trr";
        pub const @"51_6_s" = "L R C LFE Ls Rs Tc Tfl Tfc Tfr Trl Trr";
        pub const @"130_s" = "L R C Ls Rs Sl Sr Tc Tfl Tfc Tfr Trl Trr";
        pub const @"131_s" = "L R C LFE Ls Rs Sl Sr Tc Tfl Tfc Tfr Trl Trr";
        pub const @"52_5_s" = "L R C LFE Ls Rs Tfl Tfc Tfr Trl Trr LFE2";
        pub const @"72_5_s" = "L R C LFE Ls Rs Lc Rc Tfl Tfc Tfr Trl Trr LFE2";
        pub const @"41_4_1_s" = "L R LFE Ls Rs Tfl Tfc Tfr Bfc";
        pub const @"30_5_2_s" = "L R C Tfl Tfc Tfr Trl Trr Bfl Bfr";
        pub const @"40_2_2_s" = "C Sl Sr Cs Tfc Tsl Tsr Trc";
        pub const @"40_4_2_s" = "L R Ls Rs Tfl Tfr Trl Trr Bfl Bfr";
        pub const @"40_4_4_s" = "L R Ls Rs Tfl Tfr Trl Trr Bfl Bfr Brl Brr";
        pub const @"50_4_4_s" = "L R C Ls Rs Tfl Tfr Trl Trr Bfl Bfr Brl Brr";
        pub const @"60_4_4_s" = "L R Ls Rs Sl Sr Tfl Tfr Trl Trr Bfl Bfr Brl Brr";
        pub const @"50_5_3_s" = "L R C Ls Rs Tfl Tfc Tfr Trl Trr Bfl Bfc Bfr";
        pub const @"51_5_3_s" = "L R C LFE Ls Rs Tfl Tfc Tfr Trl Trr Bfl Bfc Bfr";
        pub const @"50_2_2_s" = "L R C Ls Rs Tsl Tsr Bfl Bfr";
        pub const @"50_3_2_s" = "L R C Ls Rs Tfl Tfc Tfr Bfl Bfr";
        pub const @"50_4_2_s" = "L R C Ls Rs Tfl Tfr Trl Trr Bfl Bfr";
        pub const @"70_4_2_s" = "L R C Ls Rs Sl Sr Tfl Tfr Trl Trr Bfl Bfr";
        pub const @"222_s" = "L R C LFE Ls Rs Lc Rc Cs Sl Sr Tc Tfl Tfc Tfr Trl Trc Trr LFE2 Tsl Tsr Bfl Bfc Bfr";
        pub const @"220_s" = "L R C Ls Rs Lc Rc Cs Sl Sr Tc Tfl Tfc Tfr Trl Trc Trr Tsl Tsr Bfl Bfc Bfr";

        pub const ambi_1st_order_s = "0 1 2 3";
        pub const ambi_2cd_order_s = "0 1 2 3 4 5 6 7 8";
        pub const ambi_3rd_order_s = "0 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15";
        pub const ambi_4th_order_s = "0..24";
        pub const ambi_5th_order_s = "0..35";
        pub const ambi_6th_order_s = "0..48";
        pub const ambi_7th_order_s = "0..63";
    };
};
