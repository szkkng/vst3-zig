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

pub const musical_style = struct {
    pub const alternative_indie = "Alternative/Indie";
    pub const alternative_indie_goth_rock = "Alternative/Indie|Goth Rock";
    pub const alternative_indie_grunge = "Alternative/Indie|Grunge";
    pub const alternative_indie_new_wave = "Alternative/Indie|New Wave";
    pub const alternative_indie_punk = "Alternative/Indie|Punk";
    pub const alternative_indie_college_rock = "Alternative/Indie|College Rock";
    pub const alternative_indie_dark_wave = "Alternative/Indie|Dark Wave";
    pub const alternative_indie_hardcore = "Alternative/Indie|Hardcore";

    pub const ambient_chill_out = "Ambient/ChillOut";
    pub const ambient_chill_out_new_age_meditation = "Ambient/ChillOut|New Age/Meditation";
    pub const ambient_chill_out_dark_ambient = "Ambient/ChillOut|Dark Ambient";
    pub const ambient_chill_out_downtempo = "Ambient/ChillOut|Downtempo";
    pub const ambient_chill_out_lounge = "Ambient/ChillOut|Lounge";

    pub const blues = "Blues";
    pub const blues_acoustic_blues = "Blues|Acoustic Blues";
    pub const blues_country_blues = "Blues|Country Blues";
    pub const blues_electric_blues = "Blues|Electric Blues";
    pub const blues_chicago_blues = "Blues|Chicago Blues";

    pub const classical = "Classical";
    pub const classical_baroque = "Classical|Baroque";
    pub const classical_chamber_music = "Classical|Chamber Music";
    pub const classical_medieval = "Classical|Medieval";
    pub const classical_modern_composition = "Classical|Modern Composition";
    pub const classical_opera = "Classical|Opera";
    pub const classical_gregorian = "Classical|Gregorian";
    pub const classical_renaissance = "Classical|Renaissance";
    pub const classical_classic = "Classical|Classic";
    pub const classical_romantic = "Classical|Romantic";
    pub const classical_soundtrack = "Classical|Soundtrack";

    pub const country = "Country";
    pub const country_country_western = "Country|Country/Western";
    pub const country_honky_tonk = "Country|Honky Tonk";
    pub const country_urban_cowboy = "Country|Urban Cowboy";
    pub const country_bluegrass = "Country|Bluegrass";
    pub const country_americana = "Country|Americana";
    pub const country_squaredance = "Country|Squaredance";
    pub const country_north_american_folk = "Country|North American Folk";

    pub const electronica_dance = "Electronica/Dance";
    pub const electronica_dance_minimal = "Electronica/Dance|Minimal";
    pub const electronica_dance_classic_house = "Electronica/Dance|Classic House";
    pub const electronica_dance_elektro_house = "Electronica/Dance|Elektro House";
    pub const electronica_dance_funky_house = "Electronica/Dance|Funky House";
    pub const electronica_dance_industrial = "Electronica/Dance|Industrial";
    pub const electronica_dance_electronic_body_music = "Electronica/Dance|Electronic Body Music";
    pub const electronica_dance_trip_hop = "Electronica/Dance|Trip Hop";
    pub const electronica_dance_techno = "Electronica/Dance|Techno";
    pub const electronica_dance_drum_n_bass_jungle = "Electronica/Dance|Drum'n'Bass/Jungle";
    pub const electronica_dance_elektro = "Electronica/Dance|Elektro";
    pub const electronica_dance_trance = "Electronica/Dance|Trance";
    pub const electronica_dance_dub = "Electronica/Dance|Dub";
    pub const electronica_dance_big_beats = "Electronica/Dance|Big Beats";

    pub const experimental = "Experimental";
    pub const experimental_new_music = "Experimental|New Music";
    pub const experimental_free_improvisation = "Experimental|Free Improvisation";
    pub const experimental_electronic_art_music = "Experimental|Electronic Art Music";
    pub const experimental_noise = "Experimental|Noise";

    pub const jazz = "Jazz";
    pub const jazz_new_orleans_jazz = "Jazz|New Orleans Jazz";
    pub const jazz_traditional_jazz = "Jazz|Traditional Jazz";
    pub const jazz_oldtime_jazz_dixiland = "Jazz|Oldtime Jazz/Dixiland";
    pub const jazz_fusion = "Jazz|Fusion";
    pub const jazz_avantgarde = "Jazz|Avantgarde";
    pub const jazz_latin_jazz = "Jazz|Latin Jazz";
    pub const jazz_free_jazz = "Jazz|Free Jazz";
    pub const jazz_ragtime = "Jazz|Ragtime";

    pub const pop = "Pop";
    pub const pop_britpop = "Pop|Britpop";
    pub const pop_rock = "Pop|Pop/Rock";
    pub const pop_teen_pop = "Pop|Teen Pop";
    pub const pop_chart_dance = "Pop|Chart Dance";
    pub const pop_80s_pop = "Pop|80's Pop";
    pub const pop_dancehall = "Pop|Dancehall";
    pub const pop_disco = "Pop|Disco";

    pub const rock_metal = "Rock/Metal";
    pub const rock_metal_blues_rock = "Rock/Metal|Blues Rock";
    pub const rock_metal_classic_rock = "Rock/Metal|Classic Rock";
    pub const rock_metal_hard_rock = "Rock/Metal|Hard Rock";
    pub const rock_metal_rock_roll = "Rock/Metal|Rock &amp; Roll";
    pub const rock_metal_singer_songwriter = "Rock/Metal|Singer/Songwriter";
    pub const rock_metal_heavy_metal = "Rock/Metal|Heavy Metal";
    pub const rock_metal_death_black_metal = "Rock/Metal|Death/Black Metal";
    pub const rock_metal_nu_metal = "Rock/Metal|NuMetal";
    pub const rock_metal_reggae = "Rock/Metal|Reggae";
    pub const rock_metal_ballad = "Rock/Metal|Ballad";
    pub const rock_metal_alternative_rock = "Rock/Metal|Alternative Rock";
    pub const rock_metal_rockabilly = "Rock/Metal|Rockabilly";
    pub const rock_metal_thrash_metal = "Rock/Metal|Thrash Metal";
    pub const rock_metal_progressive_rock = "Rock/Metal|Progressive Rock";

    pub const urban_hip_hop_rb = "Urban (Hip-Hop / R&B)";
    pub const urban_hip_hop_rb_classic = "Urban (Hip-Hop / R&B)|Classic R&B";
    pub const urban_hip_hop_rb_modern = "Urban (Hip-Hop / R&B)|Modern R&B";
    pub const urban_hip_hop_rb_pop = "Urban (Hip-Hop / R&B)|R&B Pop";
    pub const urban_hip_hop_rb_west_coast_hip_hop = "Urban (Hip-Hop / R&B)|WestCoast Hip-Hop";
    pub const urban_hip_hop_rb_east_coast_hip_hop = "Urban (Hip-Hop / R&B)|EastCoast Hip-Hop";
    pub const urban_hip_hop_rb_rap_hip_hop = "Urban (Hip-Hop / R&B)|Rap/Hip Hop";
    pub const urban_hip_hop_rb_soul = "Urban (Hip-Hop / R&B)|Soul";
    pub const urban_hip_hop_rb_funk = "Urban (Hip-Hop / R&B)|Funk";

    pub const world_ethnic = "World/Ethnic";
    pub const world_ethnic_africa = "World/Ethnic|Africa";
    pub const world_ethnic_asia = "World/Ethnic|Asia";
    pub const world_ethnic_celtic = "World/Ethnic|Celtic";
    pub const world_ethnic_europe = "World/Ethnic|Europe";
    pub const world_ethnic_klezmer = "World/Ethnic|Klezmer";
    pub const world_ethnic_scandinavia = "World/Ethnic|Scandinavia";
    pub const world_ethnic_eastern_europe = "World/Ethnic|Eastern Europe";
    pub const world_ethnic_india_oriental = "World/Ethnic|India/Oriental";
    pub const world_ethnic_north_america = "World/Ethnic|North America";
    pub const world_ethnic_south_america = "World/Ethnic|South America";
    pub const world_ethnic_australia = "World/Ethnic|Australia";
};

pub const musical_character = struct {
    pub const mono = "Mono";
    pub const poly = "Poly";

    pub const split = "Split";
    pub const layer = "Layer";

    pub const glide = "Glide";
    pub const glissando = "Glissando";

    pub const major = "Major";
    pub const minor = "Minor";

    pub const single = "Single";
    pub const ensemble = "Ensemble";

    pub const acoustic = "Acoustic";
    pub const electric = "Electric";

    pub const analog = "Analog";
    pub const digital = "Digital";

    pub const vintage = "Vintage";
    pub const modern = "Modern";

    pub const old = "Old";
    pub const new = "New";

    pub const clean = "Clean";
    pub const distorted = "Distorted";

    pub const dry = "Dry";
    pub const processed = "Processed";

    pub const harmonic = "Harmonic";
    pub const dissonant = "Dissonant";

    pub const clear = "Clear";
    pub const noisy = "Noisy";

    pub const thin = "Thin";
    pub const rich = "Rich";

    pub const dark = "Dark";
    pub const bright = "Bright";

    pub const cold = "Cold";
    pub const warm = "Warm";

    pub const metallic = "Metallic";
    pub const wooden = "Wooden";

    pub const glass = "Glass";
    pub const plastic = "Plastic";

    pub const percussive = "Percussive";
    pub const soft = "Soft";

    pub const fast = "Fast";
    pub const slow = "Slow";

    pub const short = "Short";
    pub const long = "Long";

    pub const attack = "Attack";
    pub const release = "Release";

    pub const decay = "Decay";
    pub const sustain = "Sustain";

    pub const fast_attack = "Fast Attack";
    pub const slow_attack = "Slow Attack";

    pub const short_release = "Short Release";
    pub const long_release = "Long Release";

    pub const static = "Static";
    pub const moving = "Moving";

    pub const loop = "Loop";
    pub const one_shot = "One Shot";
};
