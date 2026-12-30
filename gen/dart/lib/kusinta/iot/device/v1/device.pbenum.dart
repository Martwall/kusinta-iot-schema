// This is a generated file - do not edit.
//
// Generated from kusinta/iot/device/v1/device.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// The value set of HeatSourceReadings.producing, what a heat source is producing now, and of
/// HeatSourceReadings.compressor_phase, what its compressor is working for now. Not a field
/// type — each is a uint32 like every enum-valued reading, so it keeps explicit presence — but
/// the named constants for its numbers. A connector maps its maker's codes onto these: a state
/// the maker names that none of them does is OTHER, and a code whose meaning the connector does
/// not know is sent as none, never a guess or OTHER.
class HeatSourceProduction extends $pb.ProtobufEnum {
  /// Never sent; an unreported state is an absent field.
  static const HeatSourceProduction HEAT_SOURCE_PRODUCTION_UNSPECIFIED =
      HeatSourceProduction._(
          0, _omitEnumNames ? '' : 'HEAT_SOURCE_PRODUCTION_UNSPECIFIED');

  /// Producing nothing.
  static const HeatSourceProduction HEAT_SOURCE_PRODUCTION_OFF =
      HeatSourceProduction._(
          1, _omitEnumNames ? '' : 'HEAT_SOURCE_PRODUCTION_OFF');

  /// Heating the building: its climate systems.
  static const HeatSourceProduction HEAT_SOURCE_PRODUCTION_SPACE_HEATING =
      HeatSourceProduction._(
          2, _omitEnumNames ? '' : 'HEAT_SOURCE_PRODUCTION_SPACE_HEATING');

  /// Making hot water.
  static const HeatSourceProduction HEAT_SOURCE_PRODUCTION_HOT_WATER =
      HeatSourceProduction._(
          3, _omitEnumNames ? '' : 'HEAT_SOURCE_PRODUCTION_HOT_WATER');

  /// Heating a pool.
  static const HeatSourceProduction HEAT_SOURCE_PRODUCTION_POOL =
      HeatSourceProduction._(
          4, _omitEnumNames ? '' : 'HEAT_SOURCE_PRODUCTION_POOL');

  /// Cooling.
  static const HeatSourceProduction HEAT_SOURCE_PRODUCTION_COOLING =
      HeatSourceProduction._(
          5, _omitEnumNames ? '' : 'HEAT_SOURCE_PRODUCTION_COOLING');

  /// Something none of the others names.
  static const HeatSourceProduction HEAT_SOURCE_PRODUCTION_OTHER =
      HeatSourceProduction._(
          6, _omitEnumNames ? '' : 'HEAT_SOURCE_PRODUCTION_OTHER');

  /// Between two phases: it has finished one, such as a hot-water charge, and holds before it
  /// begins the next, such as heating the climate systems.
  static const HeatSourceProduction HEAT_SOURCE_PRODUCTION_TRANSFER =
      HeatSourceProduction._(
          7, _omitEnumNames ? '' : 'HEAT_SOURCE_PRODUCTION_TRANSFER');

  static const $core.List<HeatSourceProduction> values = <HeatSourceProduction>[
    HEAT_SOURCE_PRODUCTION_UNSPECIFIED,
    HEAT_SOURCE_PRODUCTION_OFF,
    HEAT_SOURCE_PRODUCTION_SPACE_HEATING,
    HEAT_SOURCE_PRODUCTION_HOT_WATER,
    HEAT_SOURCE_PRODUCTION_POOL,
    HEAT_SOURCE_PRODUCTION_COOLING,
    HEAT_SOURCE_PRODUCTION_OTHER,
    HEAT_SOURCE_PRODUCTION_TRANSFER,
  ];

  static final $core.List<HeatSourceProduction?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static HeatSourceProduction? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatSourceProduction._(super.value, super.name);
}

/// The value set of HeatSourceReadings.operating_mode, as the named constants for its numbers.
class HeatSourceOperatingMode extends $pb.ProtobufEnum {
  /// Never sent; an unreported mode is an absent field.
  static const HeatSourceOperatingMode HEAT_SOURCE_OPERATING_MODE_UNSPECIFIED =
      HeatSourceOperatingMode._(
          0, _omitEnumNames ? '' : 'HEAT_SOURCE_OPERATING_MODE_UNSPECIFIED');

  /// It decides itself, by the outdoor temperature, when to heat and when its add-on may run.
  static const HeatSourceOperatingMode HEAT_SOURCE_OPERATING_MODE_AUTOMATIC =
      HeatSourceOperatingMode._(
          1, _omitEnumNames ? '' : 'HEAT_SOURCE_OPERATING_MODE_AUTOMATIC');

  /// Heating and its add-on are allowed or not as set by hand.
  static const HeatSourceOperatingMode HEAT_SOURCE_OPERATING_MODE_MANUAL =
      HeatSourceOperatingMode._(
          2, _omitEnumNames ? '' : 'HEAT_SOURCE_OPERATING_MODE_MANUAL');

  /// Its add-on heat alone: the compressor makes none.
  static const HeatSourceOperatingMode HEAT_SOURCE_OPERATING_MODE_ADD_ON_ONLY =
      HeatSourceOperatingMode._(
          3, _omitEnumNames ? '' : 'HEAT_SOURCE_OPERATING_MODE_ADD_ON_ONLY');

  /// A mode none of the above names.
  static const HeatSourceOperatingMode HEAT_SOURCE_OPERATING_MODE_OTHER =
      HeatSourceOperatingMode._(
          4, _omitEnumNames ? '' : 'HEAT_SOURCE_OPERATING_MODE_OTHER');

  static const $core.List<HeatSourceOperatingMode> values =
      <HeatSourceOperatingMode>[
    HEAT_SOURCE_OPERATING_MODE_UNSPECIFIED,
    HEAT_SOURCE_OPERATING_MODE_AUTOMATIC,
    HEAT_SOURCE_OPERATING_MODE_MANUAL,
    HEAT_SOURCE_OPERATING_MODE_ADD_ON_ONLY,
    HEAT_SOURCE_OPERATING_MODE_OTHER,
  ];

  static final $core.List<HeatSourceOperatingMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static HeatSourceOperatingMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatSourceOperatingMode._(super.value, super.name);
}

/// The value set of HeatSourceReadings.hot_water_comfort_mode, as the named constants for its
/// numbers. Most makers offer such a choice under names of their own (a small, medium and large
/// amount; economy, normal and comfort): a connector maps the lowest of three fixed levels onto
/// economy, the middle onto normal and the highest onto luxury. One fixed level is normal. Of
/// two, the lower is economy and the higher normal. Of four or more, the lowest is economy, the
/// maker's default, else the middle one, normal, and the highest luxury, and any other is OTHER,
/// as is a choice that is no fixed level (an adaptive mode that picks its own temperatures, say).
/// A mode the maker does not offer has no start or stop sent. The names are positions among a
/// maker's levels, not the same comfort across makers: a consumer judges a mode by the start and
/// stop sent for it, never by its name.
class HotWaterComfortMode extends $pb.ProtobufEnum {
  /// Never sent; an unreported mode is an absent field.
  static const HotWaterComfortMode HOT_WATER_COMFORT_MODE_UNSPECIFIED =
      HotWaterComfortMode._(
          0, _omitEnumNames ? '' : 'HOT_WATER_COMFORT_MODE_UNSPECIFIED');

  /// The least hot water kept ready, charged to the lowest temperatures: the most efficient.
  static const HotWaterComfortMode HOT_WATER_COMFORT_MODE_ECONOMY =
      HotWaterComfortMode._(
          1, _omitEnumNames ? '' : 'HOT_WATER_COMFORT_MODE_ECONOMY');

  /// The middle level.
  static const HotWaterComfortMode HOT_WATER_COMFORT_MODE_NORMAL =
      HotWaterComfortMode._(
          2, _omitEnumNames ? '' : 'HOT_WATER_COMFORT_MODE_NORMAL');

  /// The most hot water kept ready, charged to the highest temperatures.
  static const HotWaterComfortMode HOT_WATER_COMFORT_MODE_LUXURY =
      HotWaterComfortMode._(
          3, _omitEnumNames ? '' : 'HOT_WATER_COMFORT_MODE_LUXURY');

  /// A mode none of the above names; no start or stop above is in force for it.
  static const HotWaterComfortMode HOT_WATER_COMFORT_MODE_OTHER =
      HotWaterComfortMode._(
          4, _omitEnumNames ? '' : 'HOT_WATER_COMFORT_MODE_OTHER');

  static const $core.List<HotWaterComfortMode> values = <HotWaterComfortMode>[
    HOT_WATER_COMFORT_MODE_UNSPECIFIED,
    HOT_WATER_COMFORT_MODE_ECONOMY,
    HOT_WATER_COMFORT_MODE_NORMAL,
    HOT_WATER_COMFORT_MODE_LUXURY,
    HOT_WATER_COMFORT_MODE_OTHER,
  ];

  static final $core.List<HotWaterComfortMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static HotWaterComfortMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HotWaterComfortMode._(super.value, super.name);
}

/// The value set of HeatSourceReadings.compressor_state, as the named constants for its
/// numbers. Starting and stopping are kept apart from running and stopped: while a compressor
/// starts, the heat it makes has not yet reached the supply, and readings then are not yet what
/// it runs at.
class CompressorState extends $pb.ProtobufEnum {
  /// Never sent; an unreported state is an absent field.
  static const CompressorState COMPRESSOR_STATE_UNSPECIFIED = CompressorState._(
      0, _omitEnumNames ? '' : 'COMPRESSOR_STATE_UNSPECIFIED');
  static const CompressorState COMPRESSOR_STATE_STOPPED =
      CompressorState._(1, _omitEnumNames ? '' : 'COMPRESSOR_STATE_STOPPED');
  static const CompressorState COMPRESSOR_STATE_STARTING =
      CompressorState._(2, _omitEnumNames ? '' : 'COMPRESSOR_STATE_STARTING');
  static const CompressorState COMPRESSOR_STATE_RUNNING =
      CompressorState._(3, _omitEnumNames ? '' : 'COMPRESSOR_STATE_RUNNING');
  static const CompressorState COMPRESSOR_STATE_STOPPING =
      CompressorState._(4, _omitEnumNames ? '' : 'COMPRESSOR_STATE_STOPPING');

  /// Stopped and held off: the heat source says its compressor is blocked, for whatever reason
  /// it has (an external input, a low outdoor temperature, its own restart delay, an alarm).
  /// Not a statement of why.
  static const CompressorState COMPRESSOR_STATE_BLOCKED =
      CompressorState._(5, _omitEnumNames ? '' : 'COMPRESSOR_STATE_BLOCKED');

  static const $core.List<CompressorState> values = <CompressorState>[
    COMPRESSOR_STATE_UNSPECIFIED,
    COMPRESSOR_STATE_STOPPED,
    COMPRESSOR_STATE_STARTING,
    COMPRESSOR_STATE_RUNNING,
    COMPRESSOR_STATE_STOPPING,
    COMPRESSOR_STATE_BLOCKED,
  ];

  static final $core.List<CompressorState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static CompressorState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CompressorState._(super.value, super.name);
}

/// The value set of HeatSourceReadings.add_on_heat_state, as the named constants for its
/// numbers.
class AddOnHeatState extends $pb.ProtobufEnum {
  /// Never sent; an unreported state is an absent field.
  static const AddOnHeatState ADD_ON_HEAT_STATE_UNSPECIFIED = AddOnHeatState._(
      0, _omitEnumNames ? '' : 'ADD_ON_HEAT_STATE_UNSPECIFIED');

  /// Not running, and free to run when the heat source needs it.
  static const AddOnHeatState ADD_ON_HEAT_STATE_OFF =
      AddOnHeatState._(1, _omitEnumNames ? '' : 'ADD_ON_HEAT_STATE_OFF');

  /// In use by the heat source now; what it draws is add_on_heat_watts.
  static const AddOnHeatState ADD_ON_HEAT_STATE_ACTIVE =
      AddOnHeatState._(2, _omitEnumNames ? '' : 'ADD_ON_HEAT_STATE_ACTIVE');

  /// Held off: the heat source says its add-on may not run, for whatever reason it has (a
  /// setting, an external input, a tariff or load limit) other than a fault of the add-on's own,
  /// which is ALARM. Not a statement of why.
  static const AddOnHeatState ADD_ON_HEAT_STATE_BLOCKED =
      AddOnHeatState._(3, _omitEnumNames ? '' : 'ADD_ON_HEAT_STATE_BLOCKED');

  /// The heat source reports a fault of its add-on.
  static const AddOnHeatState ADD_ON_HEAT_STATE_ALARM =
      AddOnHeatState._(4, _omitEnumNames ? '' : 'ADD_ON_HEAT_STATE_ALARM');

  static const $core.List<AddOnHeatState> values = <AddOnHeatState>[
    ADD_ON_HEAT_STATE_UNSPECIFIED,
    ADD_ON_HEAT_STATE_OFF,
    ADD_ON_HEAT_STATE_ACTIVE,
    ADD_ON_HEAT_STATE_BLOCKED,
    ADD_ON_HEAT_STATE_ALARM,
  ];

  static final $core.List<AddOnHeatState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static AddOnHeatState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AddOnHeatState._(super.value, super.name);
}

/// The value set of RadioLink.quality: how well a link is doing, as the device's
/// connector rates it. Not a field type — quality is a uint32 like every enum-valued
/// reading, so it keeps explicit presence — but the named constants for its numbers.
/// Defined here, unlike the HomeMatic enum parameters, because this vocabulary is the
/// schema's own rather than an upstream system's.
///
/// The rating is radio-specific and made by the connector that reaches the device, from
/// whatever its technology measures; the thresholds behind it are not part of this
/// contract and may differ between technologies. A consumer shows the rating, and treats
/// the raw readings as detail.
class RadioQuality extends $pb.ProtobufEnum {
  /// Never sent; an unreported quality is an absent field.
  static const RadioQuality RADIO_QUALITY_UNSPECIFIED =
      RadioQuality._(0, _omitEnumNames ? '' : 'RADIO_QUALITY_UNSPECIFIED');
  static const RadioQuality RADIO_QUALITY_GOOD =
      RadioQuality._(1, _omitEnumNames ? '' : 'RADIO_QUALITY_GOOD');
  static const RadioQuality RADIO_QUALITY_FAIR =
      RadioQuality._(2, _omitEnumNames ? '' : 'RADIO_QUALITY_FAIR');
  static const RadioQuality RADIO_QUALITY_POOR =
      RadioQuality._(3, _omitEnumNames ? '' : 'RADIO_QUALITY_POOR');

  static const $core.List<RadioQuality> values = <RadioQuality>[
    RADIO_QUALITY_UNSPECIFIED,
    RADIO_QUALITY_GOOD,
    RADIO_QUALITY_FAIR,
    RADIO_QUALITY_POOR,
  ];

  static final $core.List<RadioQuality?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static RadioQuality? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RadioQuality._(super.value, super.name);
}

/// Why a device needs a person's attention before it works as it should (DeviceAttention). A
/// closed list of device conditions that grows only by a release of this schema, in order of
/// priority: where several hold, the lowest number is the one reported. A client words a reason
/// it does not know as the device needing attention, unnamed.
class AttentionReason extends $pb.ProtobufEnum {
  /// None, or one this client's schema does not know.
  static const AttentionReason ATTENTION_REASON_UNSPECIFIED = AttentionReason._(
      0, _omitEnumNames ? '' : 'ATTENTION_REASON_UNSPECIFIED');

  /// A radiator valve whose motor calibration failed: it cannot tell how far it is open, so
  /// what it reports of its opening is not used. Calibrating it again — refitting it on the
  /// valve, as its maker says — clears it.
  static const AttentionReason ATTENTION_REASON_VALVE_NOT_CALIBRATED =
      AttentionReason._(
          1, _omitEnumNames ? '' : 'ATTENTION_REASON_VALVE_NOT_CALIBRATED');

  /// A device that says its own temperature sensor has failed. The temperature that sensor
  /// gives is not used: while this holds the connector reports it as unknown
  /// (PropertyUpdate.null_value), never the last good value. Nothing else the device reports
  /// is in doubt because of it. A report from the device that its sensor works again clears
  /// it; a sensor that stays broken is a matter of repairing or replacing the device.
  static const AttentionReason ATTENTION_REASON_TEMPERATURE_SENSOR_FAILED =
      AttentionReason._(2,
          _omitEnumNames ? '' : 'ATTENTION_REASON_TEMPERATURE_SENSOR_FAILED');

  static const $core.List<AttentionReason> values = <AttentionReason>[
    ATTENTION_REASON_UNSPECIFIED,
    ATTENTION_REASON_VALVE_NOT_CALIBRATED,
    ATTENTION_REASON_TEMPERATURE_SENSOR_FAILED,
  ];

  static final $core.List<AttentionReason?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static AttentionReason? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const AttentionReason._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
