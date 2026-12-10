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

pub const ViewRect = @import("gui/iplugview.zig").ViewRect;
pub const platform_type = @import("gui/iplugview.zig").platform_type;
pub const IPlugView = @import("gui/iplugview.zig").IPlugView;
pub const IPlugFrame = @import("gui/iplugview.zig").IPlugFrame;
pub const linux = @import("gui/iplugview.zig").linux;

pub const IAttributeList = @import("vst/ivstattributes.zig").IAttributeList;
pub const IStreamAttributes = @import("vst/ivstattributes.zig").IStreamAttributes;

pub const audio_effect_class = @import("vst/ivstaudioprocessor.zig").audio_effect_class;
pub const plug_type = @import("vst/ivstaudioprocessor.zig").plug_type;
pub const ComponentFlags = @import("vst/ivstaudioprocessor.zig").ComponentFlags;
pub const SymbolicSampleSizes = @import("vst/ivstaudioprocessor.zig").SymbolicSampleSizes;
pub const ProcessModes = @import("vst/ivstaudioprocessor.zig").ProcessModes;
pub const no_tail = @import("vst/ivstaudioprocessor.zig").no_tail;
pub const infinite_tail = @import("vst/ivstaudioprocessor.zig").infinite_tail;
pub const ProcessSetup = @import("vst/ivstaudioprocessor.zig").ProcessSetup;
pub const AudioBusBuffers = @import("vst/ivstaudioprocessor.zig").AudioBusBuffers;
pub const ProcessData = @import("vst/ivstaudioprocessor.zig").ProcessData;
pub const IAudioProcessor = @import("vst/ivstaudioprocessor.zig").IAudioProcessor;
pub const IAudioPresentationLatency = @import("vst/ivstaudioprocessor.zig").IAudioPresentationLatency;
pub const IProcessContextRequirements = @import("vst/ivstaudioprocessor.zig").IProcessContextRequirements;

pub const IAutomationState = @import("vst/ivstautomationstate.zig").IAutomationState;

pub const channel_context = @import("vst/ivstchannelcontextinfo.zig").channel_context;

pub const default_factory_flags = @import("vst/ivstcomponent.zig").default_factory_flags;
pub const MediaType = @import("vst/ivstcomponent.zig").MediaType;
pub const BusDirection = @import("vst/ivstcomponent.zig").BusDirection;
pub const BusType = @import("vst/ivstcomponent.zig").BusType;
pub const BusInfo = @import("vst/ivstcomponent.zig").BusInfo;
pub const IoMode = @import("vst/ivstcomponent.zig").IoMode;
pub const RoutingInfo = @import("vst/ivstcomponent.zig").RoutingInfo;
pub const IComponent = @import("vst/ivstcomponent.zig").IComponent;

pub const IComponentHandler3 = @import("vst/ivstcontextmenu.zig").IComponentHandler3;
pub const IContextMenuTarget = @import("vst/ivstcontextmenu.zig").IContextMenuTarget;
pub const IContextMenuItem = @import("vst/ivstcontextmenu.zig").IContextMenuItem;
pub const IContextMenu = @import("vst/ivstcontextmenu.zig").IContextMenu;

pub const DataExchangeQueueID = @import("vst/ivstdataexchange.zig").DataExchangeQueueID;
pub const DataExchangeBlockID = @import("vst/ivstdataexchange.zig").DataExchangeBlockID;
pub const DataExchangeUserContextID = @import("vst/ivstdataexchange.zig").DataExchangeUserContextID;
pub const invalid_data_exchange_queue_id = @import("vst/ivstdataexchange.zig").invalid_data_exchange_queue_id;
pub const invalid_data_exchange_block_id = @import("vst/ivstdataexchange.zig").invalid_data_exchange_block_id;
pub const DataExchangeBlock = @import("vst/ivstdataexchange.zig").DataExchangeBlock;
pub const IDataExchangeHandler = @import("vst/ivstdataexchange.zig").IDataExchangeHandler;
pub const IDataExchangeReceiver = @import("vst/ivstdataexchange.zig").IDataExchangeReceiver;

pub const component_controller_class = @import("vst/ivsteditcontroller.zig").component_controller_class;
pub const ParameterInfo = @import("vst/ivsteditcontroller.zig").ParameterInfo;
pub const view_type = @import("vst/ivsteditcontroller.zig").view_type;
pub const RestartFlags = @import("vst/ivsteditcontroller.zig").RestartFlags;
pub const IComponentHandler = @import("vst/ivsteditcontroller.zig").IComponentHandler;
pub const IComponentHandler2 = @import("vst/ivsteditcontroller.zig").IComponentHandler2;
pub const IComponentHandlerBusActivation = @import("vst/ivsteditcontroller.zig").IComponentHandlerBusActivation;
pub const IProgress = @import("vst/ivsteditcontroller.zig").IProgress;
pub const IEditController = @import("vst/ivsteditcontroller.zig").IEditController;
pub const KnobMode = @import("vst/ivsteditcontroller.zig").KnobMode;
pub const IEditController2 = @import("vst/ivsteditcontroller.zig").IEditController2;
pub const IMidiMapping = @import("vst/ivsteditcontroller.zig").IMidiMapping;
pub const IEditControllerHostEditing = @import("vst/ivsteditcontroller.zig").IEditControllerHostEditing;
pub const IComponentHandlerSystemTime = @import("vst/ivsteditcontroller.zig").IComponentHandlerSystemTime;

pub const note_id_user_range = @import("vst/ivstevents.zig").note_id_user_range;
pub const NoteOnEvent = @import("vst/ivstevents.zig").NoteOnEvent;
pub const NoteOffEvent = @import("vst/ivstevents.zig").NoteOffEvent;
pub const DataEvent = @import("vst/ivstevents.zig").DataEvent;
pub const PolyPressureEvent = @import("vst/ivstevents.zig").PolyPressureEvent;
pub const ChordEvent = @import("vst/ivstevents.zig").ChordEvent;
pub const ScaleEvent = @import("vst/ivstevents.zig").ScaleEvent;
pub const LegacyMIDICCOutEvent = @import("vst/ivstevents.zig").LegacyMIDICCOutEvent;
pub const Event = @import("vst/ivstevents.zig").Event;
pub const IEventList = @import("vst/ivstevents.zig").IEventList;

pub const IHostApplication = @import("vst/ivsthostapplication.zig").IHostApplication;
pub const IVst3ToVst2Wrapper = @import("vst/ivsthostapplication.zig").IVst3ToVst2Wrapper;
pub const IVst3ToAUWrapper = @import("vst/ivsthostapplication.zig").IVst3ToAUWrapper;
pub const IVst3ToAAXWrapper = @import("vst/ivsthostapplication.zig").IVst3ToAAXWrapper;
pub const IVst3WrapperMPESupport = @import("vst/ivsthostapplication.zig").IVst3WrapperMPESupport;

pub const IInterAppAudioHost = @import("vst/ivstinterappaudio.zig").IInterAppAudioHost;
pub const IInterAppAudioConnectionNotification = @import("vst/ivstinterappaudio.zig").IInterAppAudioConnectionNotification;
pub const IInterAppAudioPresetManager = @import("vst/ivstinterappaudio.zig").IInterAppAudioPresetManager;

pub const IMessage = @import("vst/ivstmessage.zig").IMessage;
pub const IConnectionPoint = @import("vst/ivstmessage.zig").IConnectionPoint;

pub const controller_numbers = @import("vst/ivstmidicontrollers.zig").controller_numbers;

pub const IMidiLearn = @import("vst/ivstmidilearn.zig").IMidiLearn;

pub const MidiGroup = @import("vst/ivstmidimapping2.zig").MidiGroup;
pub const MidiChannel = @import("vst/ivstmidimapping2.zig").MidiChannel;
pub const BusIndex = @import("vst/ivstmidimapping2.zig").BusIndex;
pub const Midi2Controller = @import("vst/ivstmidimapping2.zig").Midi2Controller;
pub const Midi2ControllerParamIDAssignment = @import("vst/ivstmidimapping2.zig").Midi2ControllerParamIDAssignment;
pub const Midi2ControllerParamIDAssignmentList = @import("vst/ivstmidimapping2.zig").Midi2ControllerParamIDAssignmentList;
pub const Midi1ControllerParamIDAssignment = @import("vst/ivstmidimapping2.zig").Midi1ControllerParamIDAssignment;
pub const Midi1ControllerParamIDAssignmentList = @import("vst/ivstmidimapping2.zig").Midi1ControllerParamIDAssignmentList;
pub const IMidiMapping2 = @import("vst/ivstmidimapping2.zig").IMidiMapping2;
pub const IMidiLearn2 = @import("vst/ivstmidimapping2.zig").IMidiLearn2;

pub const NoteExpressionTypeID = @import("vst/ivstnoteexpression.zig").NoteExpressionTypeID;
pub const NoteExpressionValue = @import("vst/ivstnoteexpression.zig").NoteExpressionValue;
pub const NoteExpressionValueDescription = @import("vst/ivstnoteexpression.zig").NoteExpressionValueDescription;
pub const NoteExpressionValueEvent = @import("vst/ivstnoteexpression.zig").NoteExpressionValueEvent;
pub const NoteExpressionIntValueEvent = @import("vst/ivstnoteexpression.zig").NoteExpressionIntValueEvent;
pub const NoteExpressionTextEvent = @import("vst/ivstnoteexpression.zig").NoteExpressionTextEvent;
pub const NoteExpressionTypeInfo = @import("vst/ivstnoteexpression.zig").NoteExpressionTypeInfo;
pub const INoteExpressionController = @import("vst/ivstnoteexpression.zig").INoteExpressionController;
pub const KeyswitchTypeID = @import("vst/ivstnoteexpression.zig").KeyswitchTypeID;
pub const KeyswitchInfo = @import("vst/ivstnoteexpression.zig").KeyswitchInfo;
pub const IKeyswitchController = @import("vst/ivstnoteexpression.zig").IKeyswitchController;

pub const note_on_orchestral_articulation = @import("vst/ivstnoteonorchestralarticulationinfo.zig").note_on_orchestral_articulation;

pub const IParamValueQueue = @import("vst/ivstparameterchanges.zig").IParamValueQueue;
pub const IParameterChanges = @import("vst/ivstparameterchanges.zig").IParameterChanges;

pub const function_name_type = @import("vst/ivstparameterfunctionname.zig").function_name_type;
pub const IParameterFunctionName = @import("vst/ivstparameterfunctionname.zig").IParameterFunctionName;

pub const PhysicalUITypeID = @import("vst/ivstphysicalui.zig").PhysicalUITypeID;
pub const PhysicalUIMap = @import("vst/ivstphysicalui.zig").PhysicalUIMap;
pub const PhysicalUIMapList = @import("vst/ivstphysicalui.zig").PhysicalUIMapList;
pub const INoteExpressionPhysicalUIMapping = @import("vst/ivstphysicalui.zig").INoteExpressionPhysicalUIMapping;

pub const IPlugInterfaceSupport = @import("vst/ivstpluginterfacesupport.zig").IPlugInterfaceSupport;

pub const IParameterFinder = @import("vst/ivstplugview.zig").IParameterFinder;

pub const PrefetchableSupport = @import("vst/ivstprefetchablesupport.zig").PrefetchableSupport;
pub const IPrefetchableSupport = @import("vst/ivstprefetchablesupport.zig").IPrefetchableSupport;

pub const FrameRate = @import("vst/ivstprocesscontext.zig").FrameRate;
pub const Chord = @import("vst/ivstprocesscontext.zig").Chord;
pub const ProcessContext = @import("vst/ivstprocesscontext.zig").ProcessContext;

pub const IRemapParamID = @import("vst/ivstremapparamid.zig").IRemapParamID;

pub const RepresentationInfo = @import("vst/ivstrepresentation.zig").RepresentationInfo;
pub const IXmlRepresentationController = @import("vst/ivstrepresentation.zig").IXmlRepresentationController;
pub const layer_type = @import("vst/ivstrepresentation.zig").layer_type;
pub const curve_type = @import("vst/ivstrepresentation.zig").curve_type;
pub const attributes = @import("vst/ivstrepresentation.zig").attributes;
pub const attributes_function = @import("vst/ivstrepresentation.zig").attributes_function;
pub const attributes_style = @import("vst/ivstrepresentation.zig").attributes_style;
pub const attributes_flags = @import("vst/ivstrepresentation.zig").attributes_flags;

pub const TransportPositionType = @import("vst/ivsttransportcontrol.zig").TransportPositionType;
pub const TransportPosition = @import("vst/ivsttransportcontrol.zig").TransportPosition;
pub const ITransportControl = @import("vst/ivsttransportcontrol.zig").ITransportControl;

pub const root_unit_id = @import("vst/ivstunits.zig").root_unit_id;
pub const no_parent_unit_id = @import("vst/ivstunits.zig").no_parent_unit_id;
pub const no_program_list_id = @import("vst/ivstunits.zig").no_program_list_id;
pub const UnitInfo = @import("vst/ivstunits.zig").UnitInfo;
pub const ProgramListInfo = @import("vst/ivstunits.zig").ProgramListInfo;
pub const all_program_invalid = @import("vst/ivstunits.zig").all_program_invalid;
pub const IUnitHandler = @import("vst/ivstunits.zig").IUnitHandler;
pub const IUnitHandler2 = @import("vst/ivstunits.zig").IUnitHandler2;
pub const IUnitInfo = @import("vst/ivstunits.zig").IUnitInfo;
pub const IProgramListData = @import("vst/ivstunits.zig").IProgramListData;
pub const IUnitData = @import("vst/ivstunits.zig").IUnitData;

pub const preset_attributes = @import("vst/vstpresetkeys.zig").preset_attributes;
pub const state_type = @import("vst/vstpresetkeys.zig").state_type;

pub const SpeakerArrangement = @import("vst/vstspeaker.zig").SpeakerArrangement;
pub const Speaker = @import("vst/vstspeaker.zig").Speaker;
pub const speaker_arr = @import("vst/vstspeaker.zig").speaker_arr;

pub const TChar = @import("vst/vsttypes.zig").TChar;
pub const String128 = @import("vst/vsttypes.zig").String128;
pub const CString = @import("vst/vsttypes.zig").CString;
pub const UnitID = @import("vst/vsttypes.zig").UnitID;
pub const ParamValue = @import("vst/vsttypes.zig").ParamValue;
pub const ParamID = @import("vst/vsttypes.zig").ParamID;
pub const ProgramListID = @import("vst/vsttypes.zig").ProgramListID;
pub const CtrlNumber = @import("vst/vsttypes.zig").CtrlNumber;
pub const TQuarterNotes = @import("vst/vsttypes.zig").TQuarterNotes;
pub const TSamples = @import("vst/vsttypes.zig").TSamples;
pub const ColorSpec = @import("vst/vsttypes.zig").ColorSpec;
pub const no_param_id = @import("vst/vsttypes.zig").no_param_id;
pub const min_param_id = @import("vst/vsttypes.zig").min_param_id;
pub const max_param_id = @import("vst/vsttypes.zig").max_param_id;
pub const step_count = @import("vst/vsttypes.zig").step_count;
pub const Sample32 = @import("vst/vsttypes.zig").Sample32;
pub const Sample64 = @import("vst/vsttypes.zig").Sample64;
pub const SampleRate = @import("vst/vsttypes.zig").SampleRate;
pub const sdk_version = @import("vst/vsttypes.zig").sdk_version;
