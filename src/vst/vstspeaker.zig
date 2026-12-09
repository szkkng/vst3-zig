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
};
