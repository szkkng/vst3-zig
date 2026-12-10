pub const plugin_api = @import("base/fplatform.zig").plugin_api;

const ftypes = @import("base/ftypes.zig");
pub const TBool = ftypes.TBool;
pub const FIDString = ftypes.FIDString;
pub const UCoord = ftypes.UCoord;

const funknown = @import("base/funknown.zig");
pub const TResult = funknown.TResult;
pub const TUID = funknown.TUID;
pub const inlineUid = funknown.inlineUid;
pub const FUnknown = funknown.FUnknown;

const ibstream = @import("base/ibstream.zig");
pub const IBStream = ibstream.IBStream;
pub const ISizeableStream = ibstream.ISizeableStream;

const ipluginbase = @import("base/ipluginbase.zig");
pub const IPluginBase = ipluginbase.IPluginBase;
pub const PFactoryInfo = ipluginbase.PFactoryInfo;
pub const PClassInfo = ipluginbase.PClassInfo;
pub const IPluginFactory = ipluginbase.IPluginFactory;
pub const PClassInfo2 = ipluginbase.PClassInfo2;
pub const IPluginFactory2 = ipluginbase.IPluginFactory2;
pub const PClassInfoW = ipluginbase.PClassInfoW;
pub const IPluginFactory3 = ipluginbase.IPluginFactory3;
pub const GetFactoryProc = ipluginbase.GetFactoryProc;

const iplugincompatibility = @import("base/iplugincompatibility.zig");
pub const plugin_compatibility_class = iplugincompatibility.plugin_compatibility_class;
pub const IPluginCompatibility = iplugincompatibility.IPluginCompatibility;

const keycodes = @import("base/keycodes.zig");
pub const virtual_key_codes = keycodes.virtual_key_codes;
pub const KeyModifier = keycodes.KeyModifier;

const iplugview = @import("gui/iplugview.zig");
pub const ViewRect = iplugview.ViewRect;
pub const platform_type = iplugview.platform_type;
pub const IPlugView = iplugview.IPlugView;
pub const IPlugFrame = iplugview.IPlugFrame;
pub const linux = iplugview.linux;

pub const IPlugViewContentScaleSupport = @import("gui/iplugviewcontentscalesupport.zig").IPlugViewContentScaleSupport;

const ivstattributes = @import("vst/ivstattributes.zig");
pub const IAttributeList = ivstattributes.IAttributeList;
pub const IStreamAttributes = ivstattributes.IStreamAttributes;

const ivstaudioprocessor = @import("vst/ivstaudioprocessor.zig");
pub const audio_effect_class = ivstaudioprocessor.audio_effect_class;
pub const plug_type = ivstaudioprocessor.plug_type;
pub const ComponentFlags = ivstaudioprocessor.ComponentFlags;
pub const SymbolicSampleSizes = ivstaudioprocessor.SymbolicSampleSizes;
pub const ProcessModes = ivstaudioprocessor.ProcessModes;
pub const no_tail = ivstaudioprocessor.no_tail;
pub const infinite_tail = ivstaudioprocessor.infinite_tail;
pub const ProcessSetup = ivstaudioprocessor.ProcessSetup;
pub const AudioBusBuffers = ivstaudioprocessor.AudioBusBuffers;
pub const ProcessData = ivstaudioprocessor.ProcessData;
pub const IAudioProcessor = ivstaudioprocessor.IAudioProcessor;
pub const IAudioPresentationLatency = ivstaudioprocessor.IAudioPresentationLatency;
pub const IProcessContextRequirements = ivstaudioprocessor.IProcessContextRequirements;

pub const IAutomationState = @import("vst/ivstautomationstate.zig").IAutomationState;

pub const channel_context = @import("vst/ivstchannelcontextinfo.zig").channel_context;

const ivstcomponent = @import("vst/ivstcomponent.zig");
pub const default_factory_flags = ivstcomponent.default_factory_flags;
pub const MediaType = ivstcomponent.MediaType;
pub const BusDirection = ivstcomponent.BusDirection;
pub const BusType = ivstcomponent.BusType;
pub const BusInfo = ivstcomponent.BusInfo;
pub const IoMode = ivstcomponent.IoMode;
pub const RoutingInfo = ivstcomponent.RoutingInfo;
pub const IComponent = ivstcomponent.IComponent;

const ivstcontextmenu = @import("vst/ivstcontextmenu.zig");
pub const IComponentHandler3 = ivstcontextmenu.IComponentHandler3;
pub const IContextMenuTarget = ivstcontextmenu.IContextMenuTarget;
pub const IContextMenuItem = ivstcontextmenu.IContextMenuItem;
pub const IContextMenu = ivstcontextmenu.IContextMenu;

const ivstdataexchange = @import("vst/ivstdataexchange.zig");
pub const DataExchangeQueueID = ivstdataexchange.DataExchangeQueueID;
pub const DataExchangeBlockID = ivstdataexchange.DataExchangeBlockID;
pub const DataExchangeUserContextID = ivstdataexchange.DataExchangeUserContextID;
pub const invalid_data_exchange_queue_id = ivstdataexchange.invalid_data_exchange_queue_id;
pub const invalid_data_exchange_block_id = ivstdataexchange.invalid_data_exchange_block_id;
pub const DataExchangeBlock = ivstdataexchange.DataExchangeBlock;
pub const IDataExchangeHandler = ivstdataexchange.IDataExchangeHandler;
pub const IDataExchangeReceiver = ivstdataexchange.IDataExchangeReceiver;

const ivsteditcontroller = @import("vst/ivsteditcontroller.zig");
pub const component_controller_class = ivsteditcontroller.component_controller_class;
pub const ParameterInfo = ivsteditcontroller.ParameterInfo;
pub const view_type = ivsteditcontroller.view_type;
pub const RestartFlags = ivsteditcontroller.RestartFlags;
pub const IComponentHandler = ivsteditcontroller.IComponentHandler;
pub const IComponentHandler2 = ivsteditcontroller.IComponentHandler2;
pub const IComponentHandlerBusActivation = ivsteditcontroller.IComponentHandlerBusActivation;
pub const IProgress = ivsteditcontroller.IProgress;
pub const IEditController = ivsteditcontroller.IEditController;
pub const KnobMode = ivsteditcontroller.KnobMode;
pub const IEditController2 = ivsteditcontroller.IEditController2;
pub const IMidiMapping = ivsteditcontroller.IMidiMapping;
pub const IEditControllerHostEditing = ivsteditcontroller.IEditControllerHostEditing;
pub const IComponentHandlerSystemTime = ivsteditcontroller.IComponentHandlerSystemTime;

const ivstevents = @import("vst/ivstevents.zig");
pub const note_id_user_range = ivstevents.note_id_user_range;
pub const NoteOnEvent = ivstevents.NoteOnEvent;
pub const NoteOffEvent = ivstevents.NoteOffEvent;
pub const DataEvent = ivstevents.DataEvent;
pub const PolyPressureEvent = ivstevents.PolyPressureEvent;
pub const ChordEvent = ivstevents.ChordEvent;
pub const ScaleEvent = ivstevents.ScaleEvent;
pub const LegacyMIDICCOutEvent = ivstevents.LegacyMIDICCOutEvent;
pub const Event = ivstevents.Event;
pub const IEventList = ivstevents.IEventList;

const ivsthostapplication = @import("vst/ivsthostapplication.zig");
pub const IHostApplication = ivsthostapplication.IHostApplication;
pub const IVst3ToVst2Wrapper = ivsthostapplication.IVst3ToVst2Wrapper;
pub const IVst3ToAUWrapper = ivsthostapplication.IVst3ToAUWrapper;
pub const IVst3ToAAXWrapper = ivsthostapplication.IVst3ToAAXWrapper;
pub const IVst3WrapperMPESupport = ivsthostapplication.IVst3WrapperMPESupport;

const ivstinterappaudio = @import("vst/ivstinterappaudio.zig");
pub const IInterAppAudioHost = ivstinterappaudio.IInterAppAudioHost;
pub const IInterAppAudioConnectionNotification = ivstinterappaudio.IInterAppAudioConnectionNotification;
pub const IInterAppAudioPresetManager = ivstinterappaudio.IInterAppAudioPresetManager;

const ivstmessage = @import("vst/ivstmessage.zig");
pub const IMessage = ivstmessage.IMessage;
pub const IConnectionPoint = ivstmessage.IConnectionPoint;

pub const controller_numbers = @import("vst/ivstmidicontrollers.zig").controller_numbers;

pub const IMidiLearn = @import("vst/ivstmidilearn.zig").IMidiLearn;

const ivstmidimapping2 = @import("vst/ivstmidimapping2.zig");
pub const MidiGroup = ivstmidimapping2.MidiGroup;
pub const MidiChannel = ivstmidimapping2.MidiChannel;
pub const BusIndex = ivstmidimapping2.BusIndex;
pub const Midi2Controller = ivstmidimapping2.Midi2Controller;
pub const Midi2ControllerParamIDAssignment = ivstmidimapping2.Midi2ControllerParamIDAssignment;
pub const Midi2ControllerParamIDAssignmentList = ivstmidimapping2.Midi2ControllerParamIDAssignmentList;
pub const Midi1ControllerParamIDAssignment = ivstmidimapping2.Midi1ControllerParamIDAssignment;
pub const Midi1ControllerParamIDAssignmentList = ivstmidimapping2.Midi1ControllerParamIDAssignmentList;
pub const IMidiMapping2 = ivstmidimapping2.IMidiMapping2;
pub const IMidiLearn2 = ivstmidimapping2.IMidiLearn2;

const ivstnoteexpression = @import("vst/ivstnoteexpression.zig");
pub const NoteExpressionTypeID = ivstnoteexpression.NoteExpressionTypeID;
pub const NoteExpressionValue = ivstnoteexpression.NoteExpressionValue;
pub const NoteExpressionValueDescription = ivstnoteexpression.NoteExpressionValueDescription;
pub const NoteExpressionValueEvent = ivstnoteexpression.NoteExpressionValueEvent;
pub const NoteExpressionIntValueEvent = ivstnoteexpression.NoteExpressionIntValueEvent;
pub const NoteExpressionTextEvent = ivstnoteexpression.NoteExpressionTextEvent;
pub const NoteExpressionTypeInfo = ivstnoteexpression.NoteExpressionTypeInfo;
pub const INoteExpressionController = ivstnoteexpression.INoteExpressionController;
pub const KeyswitchTypeID = ivstnoteexpression.KeyswitchTypeID;
pub const KeyswitchInfo = ivstnoteexpression.KeyswitchInfo;
pub const IKeyswitchController = ivstnoteexpression.IKeyswitchController;

pub const note_on_orchestral_articulation = @import("vst/ivstnoteonorchestralarticulationinfo.zig").note_on_orchestral_articulation;

const ivstparameterchanges = @import("vst/ivstparameterchanges.zig");
pub const IParamValueQueue = ivstparameterchanges.IParamValueQueue;
pub const IParameterChanges = ivstparameterchanges.IParameterChanges;

const ivstparameterfunctionname = @import("vst/ivstparameterfunctionname.zig");
pub const function_name_type = ivstparameterfunctionname.function_name_type;
pub const IParameterFunctionName = ivstparameterfunctionname.IParameterFunctionName;

const ivstphysicalui = @import("vst/ivstphysicalui.zig");
pub const PhysicalUITypeID = ivstphysicalui.PhysicalUITypeID;
pub const PhysicalUIMap = ivstphysicalui.PhysicalUIMap;
pub const PhysicalUIMapList = ivstphysicalui.PhysicalUIMapList;
pub const INoteExpressionPhysicalUIMapping = ivstphysicalui.INoteExpressionPhysicalUIMapping;

pub const IPlugInterfaceSupport = @import("vst/ivstpluginterfacesupport.zig").IPlugInterfaceSupport;

pub const IParameterFinder = @import("vst/ivstplugview.zig").IParameterFinder;

const ivstprefetchablesupport = @import("vst/ivstprefetchablesupport.zig");
pub const PrefetchableSupport = ivstprefetchablesupport.PrefetchableSupport;
pub const IPrefetchableSupport = ivstprefetchablesupport.IPrefetchableSupport;

const ivstprocesscontext = @import("vst/ivstprocesscontext.zig");
pub const FrameRate = ivstprocesscontext.FrameRate;
pub const Chord = ivstprocesscontext.Chord;
pub const ProcessContext = ivstprocesscontext.ProcessContext;

pub const IRemapParamID = @import("vst/ivstremapparamid.zig").IRemapParamID;

const ivstrepresentation = @import("vst/ivstrepresentation.zig");
pub const RepresentationInfo = ivstrepresentation.RepresentationInfo;
pub const IXmlRepresentationController = ivstrepresentation.IXmlRepresentationController;
pub const layer_type = ivstrepresentation.layer_type;
pub const curve_type = ivstrepresentation.curve_type;
pub const attributes = ivstrepresentation.attributes;
pub const attributes_function = ivstrepresentation.attributes_function;
pub const attributes_style = ivstrepresentation.attributes_style;
pub const attributes_flags = ivstrepresentation.attributes_flags;

const ivsttransportcontrol = @import("vst/ivsttransportcontrol.zig");
pub const TransportPositionType = ivsttransportcontrol.TransportPositionType;
pub const TransportPosition = ivsttransportcontrol.TransportPosition;
pub const ITransportControl = ivsttransportcontrol.ITransportControl;

const ivstunits = @import("vst/ivstunits.zig");
pub const root_unit_id = ivstunits.root_unit_id;
pub const no_parent_unit_id = ivstunits.no_parent_unit_id;
pub const no_program_list_id = ivstunits.no_program_list_id;
pub const UnitInfo = ivstunits.UnitInfo;
pub const ProgramListInfo = ivstunits.ProgramListInfo;
pub const all_program_invalid = ivstunits.all_program_invalid;
pub const IUnitHandler = ivstunits.IUnitHandler;
pub const IUnitHandler2 = ivstunits.IUnitHandler2;
pub const IUnitInfo = ivstunits.IUnitInfo;
pub const IProgramListData = ivstunits.IProgramListData;
pub const IUnitData = ivstunits.IUnitData;

const vstpresetkeys = @import("vst/vstpresetkeys.zig");
pub const preset_attributes = vstpresetkeys.preset_attributes;
pub const state_type = vstpresetkeys.state_type;
pub const musical_instrument = vstpresetkeys.musical_instrument;
pub const musical_style = vstpresetkeys.musical_style;
pub const musical_character = vstpresetkeys.musical_character;

const vstspeaker = @import("vst/vstspeaker.zig");
pub const SpeakerArrangement = vstspeaker.SpeakerArrangement;
pub const Speaker = vstspeaker.Speaker;
pub const speaker_arr = vstspeaker.speaker_arr;

const vsttypes = @import("vst/vsttypes.zig");
pub const TChar = vsttypes.TChar;
pub const String128 = vsttypes.String128;
pub const CString = vsttypes.CString;
pub const UnitID = vsttypes.UnitID;
pub const ParamValue = vsttypes.ParamValue;
pub const ParamID = vsttypes.ParamID;
pub const ProgramListID = vsttypes.ProgramListID;
pub const CtrlNumber = vsttypes.CtrlNumber;
pub const TQuarterNotes = vsttypes.TQuarterNotes;
pub const TSamples = vsttypes.TSamples;
pub const ColorSpec = vsttypes.ColorSpec;
pub const no_param_id = vsttypes.no_param_id;
pub const min_param_id = vsttypes.min_param_id;
pub const max_param_id = vsttypes.max_param_id;
pub const step_count = vsttypes.step_count;
pub const Sample32 = vsttypes.Sample32;
pub const Sample64 = vsttypes.Sample64;
pub const SampleRate = vsttypes.SampleRate;
pub const sdk_version = vsttypes.sdk_version;
