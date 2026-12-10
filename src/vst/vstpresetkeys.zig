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
