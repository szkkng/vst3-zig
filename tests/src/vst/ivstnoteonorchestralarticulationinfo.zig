const abi = @import("../abi.zig");
const vst3 = @import("vst3_zig");
const c = @import("vst3_c_api");

comptime {
    abi.assertCompatible(c.Steinberg_Vst_NoteOnOrchestralArticulation_Variations, vst3.note_on_orchestral_articulation.Variations);
    abi.assertCompatible(c.Steinberg_Vst_NoteOnOrchestralArticulation_ClassificationVariations, vst3.note_on_orchestral_articulation.ClassificationVariations);
    abi.assertInterface(c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo, c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_iid, vst3.note_on_orchestral_articulation.IInfo);
    abi.assertEnum(c.Steinberg_uint32, vst3.note_on_orchestral_articulation.IInfo.Classification, .{
        .core_sound_sustain_and_strikes = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kCoreSoundSustainAndStrikes,
        .staccatos_and_shorts = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kStaccatosAndShorts,
        .same_note_trills_repeats = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kSameNoteTrillsRepeats,
        .intervallic_trills = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kIntervallicTrills,
        .additional_colors = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kAdditionalColors,
        .pitch_and_dynamic_gestures = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kPitchAndDynamicGestures,
        .scales_runs_and_arpeggios = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kScalesRunsAndArpeggios,
        .effects_and_noises = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kEffectsAndNoises,
        .reserved1 = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kReserved1,
        .reserved2 = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kReserved2,
        .custom_note_on1 = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kCustomNoteOn1,
        .custom_note_on2 = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kCustomNoteOn2,
        .custom_note_on3 = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kCustomNoteOn3,
        .custom_note_on4 = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kCustomNoteOn4,
        .custom_note_on5 = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kCustomNoteOn5,
        .custom_note_on6 = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kCustomNoteOn6,
        .reserved3 = c.Steinberg_Vst_NoteOnOrchestralArticulation_IInfo_Classification_kReserved3,
    });
}
