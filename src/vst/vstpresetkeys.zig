pub const preset_attributes = struct {
    pub const plug_in_name = "PlugInName";
    pub const plug_in_category = "PlugInCategory";

    pub const instrument = "MusicalInstrument";
    pub const style = "MusicalStyle";
    pub const character = "MusicalCharacter";

    pub const state_type = "StateType";
    pub const file_path_string_type = "FilePathString";
    pub const name = "Name";
    pub const file_name = "FileName";
};

pub const state_type = struct {
    pub const project = "Project";
    pub const default = "Default";
    pub const track_preset = "TrackPreset";
};

pub const musical_instrument = struct {
    pub const accordion = "Accordion";
    pub const accordion_accordion = "Accordion|Accordion";
    pub const accordion_harmonica = "Accordion|Harmonica";
    pub const accordion_other = "Accordion|Other";

    pub const bass = "Bass";
    pub const bass_a_bass = "Bass|A. Bass";
    pub const bass_e_bass = "Bass|E. Bass";
    pub const bass_synth_bass = "Bass|Synth Bass";
    pub const bass_other = "Bass|Other";

    pub const brass = "Brass";
    pub const brass_french_horn = "Brass|French Horn";
    pub const brass_trumpet = "Brass|Trumpet";
    pub const brass_trombone = "Brass|Trombone";
    pub const brass_tuba = "Brass|Tuba";
    pub const brass_section = "Brass|Section";
    pub const brass_synth = "Brass|Synth";
    pub const brass_other = "Brass|Other";

    pub const chromatic_perc = "Chromatic Perc";
    pub const chromatic_perc_bell = "Chromatic Perc|Bell";
    pub const chromatic_perc_mallett = "Chromatic Perc|Mallett";
    pub const chromatic_perc_wood = "Chromatic Perc|Wood";
    pub const chromatic_perc_percussion = "Chromatic Perc|Percussion";
    pub const chromatic_perc_timpani = "Chromatic Perc|Timpani";
    pub const chromatic_perc_other = "Chromatic Perc|Other";

    pub const drum_perc = "Drum&Perc";
    pub const drum_perc_drumset_gm = "Drum&Perc|Drumset GM";
    pub const drum_perc_drumset = "Drum&Perc|Drumset";
    pub const drum_perc_drum_menues = "Drum&Perc|Drum Menues";
    pub const drum_perc_beats = "Drum&Perc|Beats";
    pub const drum_perc_percussion = "Drum&Perc|Percussion";
    pub const drum_perc_kick_drum = "Drum&Perc|Kick Drum";
    pub const drum_perc_snare_drum = "Drum&Perc|Snare Drum";
    pub const drum_perc_toms = "Drum&Perc|Toms";
    pub const drum_perc_hi_hats = "Drum&Perc|HiHats";
    pub const drum_perc_cymbals = "Drum&Perc|Cymbals";
    pub const drum_perc_other = "Drum&Perc|Other";

    pub const ethnic = "Ethnic";
    pub const ethnic_asian = "Ethnic|Asian";
    pub const ethnic_african = "Ethnic|African";
    pub const ethnic_european = "Ethnic|European";
    pub const ethnic_latin = "Ethnic|Latin";
    pub const ethnic_american = "Ethnic|American";
    pub const ethnic_alien = "Ethnic|Alien";
    pub const ethnic_other = "Ethnic|Other";

    pub const guitar = "Guitar/Plucked";
    pub const guitar_a_guitar = "Guitar/Plucked|A. Guitar";
    pub const guitar_e_guitar = "Guitar/Plucked|E. Guitar";
    pub const guitar_harp = "Guitar/Plucked|Harp";
    pub const guitar_ethnic = "Guitar/Plucked|Ethnic";
    pub const guitar_other = "Guitar/Plucked|Other";

    pub const keyboard = "Keyboard";
    pub const keyboard_clavi = "Keyboard|Clavi";
    pub const keyboard_e_piano = "Keyboard|E. Piano";
    pub const keyboard_harpsichord = "Keyboard|Harpsichord";
    pub const keyboard_other = "Keyboard|Other";

    pub const musical_fx = "Musical FX";
    pub const musical_fx_hits_stabs = "Musical FX|Hits&Stabs";
    pub const musical_fx_motion = "Musical FX|Motion";
    pub const musical_fx_sweeps = "Musical FX|Sweeps";
    pub const musical_fx_beeps_blips = "Musical FX|Beeps&Blips";
    pub const musical_fx_scratches = "Musical FX|Scratches";
    pub const musical_fx_other = "Musical FX|Other";

    pub const organ = "Organ";
    pub const organ_electric = "Organ|Electric";
    pub const organ_pipe = "Organ|Pipe";
    pub const organ_other = "Organ|Other";

    pub const piano = "Piano";
    pub const piano_a_piano = "Piano|A. Piano";
    pub const piano_e_grand = "Piano|E. Grand";
    pub const piano_other = "Piano|Other";

    pub const sound_fx = "Sound FX";
    pub const sound_fx_nature = "Sound FX|Nature";
    pub const sound_fx_mechanical = "Sound FX|Mechanical";
    pub const sound_fx_synthetic = "Sound FX|Synthetic";
    pub const sound_fx_other = "Sound FX|Other";

    pub const strings = "Strings";
    pub const strings_violin = "Strings|Violin";
    pub const strings_viola = "Strings|Viola";
    pub const strings_cello = "Strings|Cello";
    pub const strings_bass = "Strings|Bass";
    pub const strings_section = "Strings|Section";
    pub const strings_synth = "Strings|Synth";
    pub const strings_other = "Strings|Other";

    pub const synth_lead = "Synth Lead";
    pub const synth_lead_analog = "Synth Lead|Analog";
    pub const synth_lead_digital = "Synth Lead|Digital";
    pub const synth_lead_arpeggio = "Synth Lead|Arpeggio";
    pub const synth_lead_other = "Synth Lead|Other";

    pub const synth_pad = "Synth Pad";
    pub const synth_pad_synth_choir = "Synth Pad|Synth Choir";
    pub const synth_pad_analog = "Synth Pad|Analog";
    pub const synth_pad_digital = "Synth Pad|Digital";
    pub const synth_pad_motion = "Synth Pad|Motion";
    pub const synth_pad_other = "Synth Pad|Other";

    pub const synth_comp = "Synth Comp";
    pub const synth_comp_analog = "Synth Comp|Analog";
    pub const synth_comp_digital = "Synth Comp|Digital";
    pub const synth_comp_other = "Synth Comp|Other";

    pub const vocal = "Vocal";
    pub const vocal_lead_vocal = "Vocal|Lead Vocal";
    pub const vocal_adlibs = "Vocal|Adlibs";
    pub const vocal_choir = "Vocal|Choir";
    pub const vocal_solo = "Vocal|Solo";
    pub const vocal_fx = "Vocal|FX";
    pub const vocal_spoken = "Vocal|Spoken";
    pub const vocal_other = "Vocal|Other";

    pub const woodwinds = "Woodwinds";
    pub const woodwinds_ethnic = "Woodwinds|Ethnic";
    pub const woodwinds_flute = "Woodwinds|Flute";
    pub const woodwinds_oboe = "Woodwinds|Oboe";
    pub const woodwinds_engl_horn = "Woodwinds|Engl. Horn";
    pub const woodwinds_clarinet = "Woodwinds|Clarinet";
    pub const woodwinds_saxophone = "Woodwinds|Saxophone";
    pub const woodwinds_bassoon = "Woodwinds|Bassoon";
    pub const woodwinds_other = "Woodwinds|Other";
};
