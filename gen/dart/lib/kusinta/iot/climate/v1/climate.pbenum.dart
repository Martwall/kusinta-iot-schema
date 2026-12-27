// This is a generated file - do not edit.
//
// Generated from kusinta/iot/climate/v1/climate.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// What a room is doing right now, in one word. Details live in the fields of
/// RoomClimate; this is what a list row shows.
///
/// Where several hold at once the room reports the first that applies, in this order:
/// NO_TARGET, NO_HEATING, WINDOW_OPEN, HEATING_UNREACHABLE, SENSOR_LOST, NO_SENSOR,
/// HOLDING — the one that most changes what a person should expect of the room.
class RoomClimateCondition extends $pb.ProtobufEnum {
  static const RoomClimateCondition ROOM_CLIMATE_CONDITION_UNSPECIFIED =
      RoomClimateCondition._(
          0, _omitEnumNames ? '' : 'ROOM_CLIMATE_CONDITION_UNSPECIFIED');

  /// Being held at its effective target from a sensor's reading.
  static const RoomClimateCondition ROOM_CLIMATE_CONDITION_HOLDING =
      RoomClimateCondition._(
          1, _omitEnumNames ? '' : 'ROOM_CLIMATE_CONDITION_HOLDING');

  /// Nobody has set a target yet. Not a fault: a room that was just created.
  static const RoomClimateCondition ROOM_CLIMATE_CONDITION_NO_TARGET =
      RoomClimateCondition._(
          2, _omitEnumNames ? '' : 'ROOM_CLIMATE_CONDITION_NO_TARGET');

  /// Every sensor the room uses has gone quiet. The valves regulate on their own probes
  /// towards the target meanwhile — worse comfort, never a frozen reading.
  static const RoomClimateCondition ROOM_CLIMATE_CONDITION_SENSOR_LOST =
      RoomClimateCondition._(
          3, _omitEnumNames ? '' : 'ROOM_CLIMATE_CONDITION_SENSOR_LOST');

  /// A window in the room is open, so heating is paused.
  static const RoomClimateCondition ROOM_CLIMATE_CONDITION_WINDOW_OPEN =
      RoomClimateCondition._(
          4, _omitEnumNames ? '' : 'ROOM_CLIMATE_CONDITION_WINDOW_OPEN');

  /// The room has a target but nothing in it can heat.
  static const RoomClimateCondition ROOM_CLIMATE_CONDITION_NO_HEATING =
      RoomClimateCondition._(
          5, _omitEnumNames ? '' : 'ROOM_CLIMATE_CONDITION_NO_HEATING');

  /// Every heating device in the room has gone quiet, so nothing is being held however
  /// the target is set.
  static const RoomClimateCondition ROOM_CLIMATE_CONDITION_HEATING_UNREACHABLE =
      RoomClimateCondition._(6,
          _omitEnumNames ? '' : 'ROOM_CLIMATE_CONDITION_HEATING_UNREACHABLE');

  /// The room measures with no temperature sensor (RoomClimate.sensor_ids empty), so its valves
  /// regulate on their own probes towards the target. Not a fault; a room can be set up that
  /// way, one filed in it left out of its order included.
  static const RoomClimateCondition ROOM_CLIMATE_CONDITION_NO_SENSOR =
      RoomClimateCondition._(
          7, _omitEnumNames ? '' : 'ROOM_CLIMATE_CONDITION_NO_SENSOR');

  static const $core.List<RoomClimateCondition> values = <RoomClimateCondition>[
    ROOM_CLIMATE_CONDITION_UNSPECIFIED,
    ROOM_CLIMATE_CONDITION_HOLDING,
    ROOM_CLIMATE_CONDITION_NO_TARGET,
    ROOM_CLIMATE_CONDITION_SENSOR_LOST,
    ROOM_CLIMATE_CONDITION_WINDOW_OPEN,
    ROOM_CLIMATE_CONDITION_NO_HEATING,
    ROOM_CLIMATE_CONDITION_HEATING_UNREACHABLE,
    ROOM_CLIMATE_CONDITION_NO_SENSOR,
  ];

  static final $core.List<RoomClimateCondition?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static RoomClimateCondition? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RoomClimateCondition._(super.value, super.name);
}

/// A comfort preset (ComfortPreference.preset): a named band below and above a room's target.
/// A closed list that grows only by a release of this schema. A client that does not know a
/// preset it is sent shows the band's numbers, which the gateway always fills
/// (ComfortPreference), and never names it.
class ComfortPreset extends $pb.ProtobufEnum {
  /// In a ComfortPreference the gateway sends: none chosen, so the default band holds
  /// (ComfortPreference, PRESETS). Refused in a request: unset the preference instead.
  static const ComfortPreset COMFORT_PRESET_UNSPECIFIED =
      ComfortPreset._(0, _omitEnumNames ? '' : 'COMFORT_PRESET_UNSPECIFIED');

  /// 150 below the target, 50 above it.
  static const ComfortPreset COMFORT_PRESET_ECONOMY =
      ComfortPreset._(1, _omitEnumNames ? '' : 'COMFORT_PRESET_ECONOMY');

  /// 100 below the target, 50 above it.
  static const ComfortPreset COMFORT_PRESET_NORMAL =
      ComfortPreset._(2, _omitEnumNames ? '' : 'COMFORT_PRESET_NORMAL');

  /// 50 below the target, 50 above it.
  static const ComfortPreset COMFORT_PRESET_COMFORT =
      ComfortPreset._(3, _omitEnumNames ? '' : 'COMFORT_PRESET_COMFORT');

  /// Below and above as the household sets them.
  static const ComfortPreset COMFORT_PRESET_CUSTOM =
      ComfortPreset._(4, _omitEnumNames ? '' : 'COMFORT_PRESET_CUSTOM');

  static const $core.List<ComfortPreset> values = <ComfortPreset>[
    COMFORT_PRESET_UNSPECIFIED,
    COMFORT_PRESET_ECONOMY,
    COMFORT_PRESET_NORMAL,
    COMFORT_PRESET_COMFORT,
    COMFORT_PRESET_CUSTOM,
  ];

  static final $core.List<ComfortPreset?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static ComfortPreset? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ComfortPreset._(super.value, super.name);
}

/// Which bound of a room's outer limits clamps the outputs it binds.
class OuterLimitKind extends $pb.ProtobufEnum {
  static const OuterLimitKind OUTER_LIMIT_KIND_UNSPECIFIED =
      OuterLimitKind._(0, _omitEnumNames ? '' : 'OUTER_LIMIT_KIND_UNSPECIFIED');

  /// Also when min stands in as the AWAY FLOOR for an unset away_min.
  static const OuterLimitKind OUTER_LIMIT_KIND_MIN =
      OuterLimitKind._(1, _omitEnumNames ? '' : 'OUTER_LIMIT_KIND_MIN');
  static const OuterLimitKind OUTER_LIMIT_KIND_MAX =
      OuterLimitKind._(2, _omitEnumNames ? '' : 'OUTER_LIMIT_KIND_MAX');
  static const OuterLimitKind OUTER_LIMIT_KIND_AWAY_MIN =
      OuterLimitKind._(3, _omitEnumNames ? '' : 'OUTER_LIMIT_KIND_AWAY_MIN');

  static const $core.List<OuterLimitKind> values = <OuterLimitKind>[
    OUTER_LIMIT_KIND_UNSPECIFIED,
    OUTER_LIMIT_KIND_MIN,
    OUTER_LIMIT_KIND_MAX,
    OUTER_LIMIT_KIND_AWAY_MIN,
  ];

  static final $core.List<OuterLimitKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static OuterLimitKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const OuterLimitKind._(super.value, super.name);
}

/// How many of a room's heating outputs its outer limits bind (OuterRoomLimits, WHAT THEY BIND).
class OuterLimitsCoverage extends $pb.ProtobufEnum {
  /// Not stated: withheld, or the room has no outer limits.
  static const OuterLimitsCoverage OUTER_LIMITS_COVERAGE_UNSPECIFIED =
      OuterLimitsCoverage._(
          0, _omitEnumNames ? '' : 'OUTER_LIMITS_COVERAGE_UNSPECIFIED');

  /// The room has outer limits and they bind none of its heating outputs: it heats only with a
  /// household's own devices, or with nothing.
  static const OuterLimitsCoverage OUTER_LIMITS_COVERAGE_NONE =
      OuterLimitsCoverage._(
          1, _omitEnumNames ? '' : 'OUTER_LIMITS_COVERAGE_NONE');

  /// Some of its heating outputs and not others.
  static const OuterLimitsCoverage OUTER_LIMITS_COVERAGE_SOME =
      OuterLimitsCoverage._(
          2, _omitEnumNames ? '' : 'OUTER_LIMITS_COVERAGE_SOME');

  /// Every heating output in it.
  static const OuterLimitsCoverage OUTER_LIMITS_COVERAGE_ALL =
      OuterLimitsCoverage._(
          3, _omitEnumNames ? '' : 'OUTER_LIMITS_COVERAGE_ALL');

  static const $core.List<OuterLimitsCoverage> values = <OuterLimitsCoverage>[
    OUTER_LIMITS_COVERAGE_UNSPECIFIED,
    OUTER_LIMITS_COVERAGE_NONE,
    OUTER_LIMITS_COVERAGE_SOME,
    OUTER_LIMITS_COVERAGE_ALL,
  ];

  static final $core.List<OuterLimitsCoverage?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static OuterLimitsCoverage? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const OuterLimitsCoverage._(super.value, super.name);
}

/// Whether a plan steers a room: one that looks ahead at prices, weather and the heat
/// source and moves the room within its comfort band. A standing state of the room, not a
/// reason, so it is a field of its own rather than an explanation.
class RoomPlanning extends $pb.ProtobufEnum {
  /// Not stated.
  static const RoomPlanning ROOM_PLANNING_UNSPECIFIED =
      RoomPlanning._(0, _omitEnumNames ? '' : 'ROOM_PLANNING_UNSPECIFIED');

  /// A plan steers the room. Its explanations say what it is doing.
  static const RoomPlanning ROOM_PLANNING_PLANNED =
      RoomPlanning._(1, _omitEnumNames ? '' : 'ROOM_PLANNING_PLANNED');

  /// No plan steers the room: planning is switched off for it, or was never set up. The
  /// room follows its target and schedule.
  static const RoomPlanning ROOM_PLANNING_NOT_PLANNED =
      RoomPlanning._(2, _omitEnumNames ? '' : 'ROOM_PLANNING_NOT_PLANNED');

  /// A plan would steer the room but cannot be made — prices or a forecast are missing —
  /// so the room follows its target and schedule until one can.
  static const RoomPlanning ROOM_PLANNING_UNAVAILABLE =
      RoomPlanning._(3, _omitEnumNames ? '' : 'ROOM_PLANNING_UNAVAILABLE');

  static const $core.List<RoomPlanning> values = <RoomPlanning>[
    ROOM_PLANNING_UNSPECIFIED,
    ROOM_PLANNING_PLANNED,
    ROOM_PLANNING_NOT_PLANNED,
    ROOM_PLANNING_UNAVAILABLE,
  ];

  static final $core.List<RoomPlanning?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static RoomPlanning? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RoomPlanning._(super.value, super.name);
}

/// What held a room, or a part of its heating, where it is. A closed list of causes: the
/// gateway sends a kind, never a sentence, and the app names each kind in its user's
/// language. What the cause acts on is ClimateExplanation.subject, and each kind lists the
/// subjects it may carry. A pair a kind does not list is shown as nothing, so a pair added
/// later reaches an older app as nothing rather than as a guess.
///
/// No kind identifies another household or anything about one, its activity included.
/// Where a limit is shared — a building's power, a shared heat source — the explanation
/// says that this room was limited, never by whom or because of whom. A kind that a source
/// or limit shared with other homes drives — HOT_WATER_PRIORITY on a shared heat source,
/// SHARED_POWER_BUDGET, DISTRICT_HEATING_PEAK on a shared connection — is sent only where at
/// least three homes share that source or limit, in rooms in homes and outside them alike.
/// Below that, its onset and end would track another home's use as it happens, and the
/// room carries no explanation for it. SETBACK_FLOOR_HEAT_SOURCE and
/// SETBACK_FLOOR_SHARED_HEAT_SOURCE are not among those kinds: each starts with this home's
/// own setback and follows from the building's layout alone, never from another home's use
/// or state, so each is sent whatever the number of homes the heat source serves.
///
/// Each kind says whether it carries ClimateExplanation.ends_at. Unset: it holds while the
/// room's latest RoomClimate carries it.
///
/// VISIBILITY. The gateway filters before it sends, and an app drops on arrival any kind its
/// role may not receive, never storing it to hide later:
///   * a home's residents receive every kind, for the rooms of their home;
///   * a recipient who is not a resident of the home and holds a commissioning grant on it
///     (commissioning.v1 CommissioningGrant) receives only ZONE_TEST, TIME_SHARE, ON_OFF_NO_MODEL,
///     AT_REST_NOT_DRIVEN, KEPT_ON_FOR_PUMP and NO_READING, each with the FLOOR_ZONE subject
///     alone: how the zones it commissions are driven, never why the household's rooms are
///     where they are;
///   * service roles receive none (RoomClimate.state_withheld).
/// Outside homes, a room's explanations go to whoever is sent its climate. A kind added
/// later is given to a recipient holding a commissioning grant only where its comment says
/// so.
class ClimateExplanationKind extends $pb.ProtobufEnum {
  /// Sender did not set a kind, or sent one this client's schema does not know. An app
  /// shows nothing for it rather than guessing.
  static const ClimateExplanationKind CLIMATE_EXPLANATION_KIND_UNSPECIFIED =
      ClimateExplanationKind._(
          0, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_UNSPECIFIED');

  /// Heated ahead of a dearer or colder period, within the comfort band, so less is needed
  /// then. Subjects: ROOM, FLOOR_ZONE.
  static const ClimateExplanationKind CLIMATE_EXPLANATION_KIND_PRE_HEAT =
      ClimateExplanationKind._(
          1, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_PRE_HEAT');

  /// Held back while stored heat carries the room, within the comfort band. Subjects: ROOM,
  /// FLOOR_ZONE.
  static const ClimateExplanationKind CLIMATE_EXPLANATION_KIND_COASTING =
      ClimateExplanationKind._(
          2, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_COASTING');

  /// Held back while energy is expensive, within the comfort band. Subjects: ROOM,
  /// FLOOR_ZONE, COMFORT_LOAD, ADD_ON_HEATER.
  static const ClimateExplanationKind CLIMATE_EXPLANATION_KIND_PRICE_HIGH =
      ClimateExplanationKind._(
          3, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_PRICE_HIGH');

  /// Held back to keep the home's own electricity use below a peak it is charged for.
  /// Subjects: ROOM, FLOOR_ZONE, COMFORT_LOAD, ADD_ON_HEATER.
  static const ClimateExplanationKind CLIMATE_EXPLANATION_KIND_PEAK_GUARD =
      ClimateExplanationKind._(
          4, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_PEAK_GUARD');

  /// Paused while the heat source heats domestic hot water. Subjects: ROOM, FLOOR_ZONE.
  static const ClimateExplanationKind
      CLIMATE_EXPLANATION_KIND_HOT_WATER_PRIORITY = ClimateExplanationKind._(5,
          _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_HOT_WATER_PRIORITY');

  /// Held back to keep electricity that several homes share — a building's connection, a
  /// shared heat source — within its limit. Subjects: ROOM, FLOOR_ZONE, COMFORT_LOAD,
  /// ADD_ON_HEATER.
  static const ClimateExplanationKind
      CLIMATE_EXPLANATION_KIND_SHARED_POWER_BUDGET = ClimateExplanationKind._(6,
          _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_SHARED_POWER_BUDGET');

  /// Held back to keep a district-heating connection below its charged peak. Subjects:
  /// ROOM, FLOOR_ZONE.
  static const ClimateExplanationKind
      CLIMATE_EXPLANATION_KIND_DISTRICT_HEATING_PEAK = ClimateExplanationKind._(
          7,
          _omitEnumNames
              ? ''
              : 'CLIMATE_EXPLANATION_KIND_DISTRICT_HEATING_PEAK');

  /// Not heated further because the room is at the top of its comfort band, even though
  /// energy is cheap. Subjects: ROOM, FLOOR_ZONE.
  static const ClimateExplanationKind
      CLIMATE_EXPLANATION_KIND_AT_COMFORT_CEILING = ClimateExplanationKind._(8,
          _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_AT_COMFORT_CEILING');

  /// Run on a cautious fixed share of the time because the reading that steers it has gone
  /// quiet. Subjects: FLOOR_ZONE only — a room's own lost sensor is told by condition. In
  /// the room whose sensor steers the zone, condition says the sensor is lost and this says
  /// what the zone does about it.
  static const ClimateExplanationKind CLIMATE_EXPLANATION_KIND_NO_READING =
      ClimateExplanationKind._(
          9, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_NO_READING');

  /// Off because it is outside its time window — a heated floor kept warm for comfort, a
  /// towel heater. Subjects: COMFORT_LOAD only.
  static const ClimateExplanationKind CLIMATE_EXPLANATION_KIND_OUTSIDE_WINDOW =
      ClimateExplanationKind._(
          10, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_OUTSIDE_WINDOW');

  /// The zone is under on/off control and heating, because the room that steers it is below
  /// its target. Subjects: FLOOR_ZONE only. ends_at: unset.
  static const ClimateExplanationKind
      CLIMATE_EXPLANATION_KIND_HEATING_BELOW_TARGET = ClimateExplanationKind._(
          11,
          _omitEnumNames
              ? ''
              : 'CLIMATE_EXPLANATION_KIND_HEATING_BELOW_TARGET');

  /// The zone is under on/off control and off, because the room that steers it is at or
  /// above its target. Subjects: FLOOR_ZONE only. ends_at: unset.
  static const ClimateExplanationKind CLIMATE_EXPLANATION_KIND_OFF_AT_TARGET =
      ClimateExplanationKind._(
          12, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_OFF_AT_TARGET');

  /// The zone is heated for a share of each control cycle, worked out from a model of the
  /// zone, rather than switched on and off by its room's reading
  /// (ClimateExplanation.share_permille). Subjects: FLOOR_ZONE only. ends_at: the end of the
  /// current cycle; the next cycle's share replaces it.
  static const ClimateExplanationKind CLIMATE_EXPLANATION_KIND_TIME_SHARE =
      ClimateExplanationKind._(
          13, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_TIME_SHARE');

  /// The zone is held off for the whole control cycle, because the room that steers it is a
  /// margin above its target. Subjects: FLOOR_ZONE only. ends_at: unset.
  static const ClimateExplanationKind
      CLIMATE_EXPLANATION_KIND_HELD_OFF_ABOVE_TARGET = ClimateExplanationKind._(
          14,
          _omitEnumNames
              ? ''
              : 'CLIMATE_EXPLANATION_KIND_HELD_OFF_ABOVE_TARGET');

  /// The zone is under on/off control because its share cannot be worked out: the outdoor
  /// temperature or the water supplied to it is not known. Once both are, it is heated by
  /// share (TIME_SHARE). Subjects: FLOOR_ZONE only. ends_at: unset.
  static const ClimateExplanationKind CLIMATE_EXPLANATION_KIND_ON_OFF_NO_MODEL =
      ClimateExplanationKind._(
          15, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_ON_OFF_NO_MODEL');

  /// A commissioning test holds the zone (commissioning.v1 CommissioningTest), whatever its
  /// room needs. Subjects: FLOOR_ZONE only. ends_at: when the test ends.
  static const ClimateExplanationKind CLIMATE_EXPLANATION_KIND_ZONE_TEST =
      ClimateExplanationKind._(
          16, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_ZONE_TEST');

  /// The zone is kept heating, though its room does not need it, because the circuit's pump
  /// must not run with every zone on it closed (commissioning.v1
  /// "floor.pump_tolerates_all_zones_off"). Subjects: FLOOR_ZONE only. ends_at: unset.
  static const ClimateExplanationKind
      CLIMATE_EXPLANATION_KIND_KEPT_ON_FOR_PUMP = ClimateExplanationKind._(17,
          _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_KEPT_ON_FOR_PUMP');

  /// The gateway cannot drive the zone's output, so the output is at its rest value, and
  /// that value heats. Subjects: FLOOR_ZONE only. ends_at: unset.
  static const ClimateExplanationKind
      CLIMATE_EXPLANATION_KIND_AT_REST_NOT_DRIVEN = ClimateExplanationKind._(18,
          _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_AT_REST_NOT_DRIVEN');

  /// Heating is paused because a window or a door is open. RoomClimate.condition tells that
  /// it is open; this tells that heating paused for it. Subjects: FLOOR_ZONE, ROOM. ends_at:
  /// unset.
  static const ClimateExplanationKind CLIMATE_EXPLANATION_KIND_WINDOW_OPEN =
      ClimateExplanationKind._(
          19, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_KIND_WINDOW_OPEN');

  /// The zone is under on/off control, the backup, because the room that steers it ran too
  /// cold while heated by share: further below its target, for longer, than the gateway lets
  /// the share try (fixed edges from the target in force, never narrowed by the room's comfort
  /// band, ComfortPreference, THE BAND). Not where the zone was fully on throughout, since on/off would heat it no more.
  /// Once the room is back near its target, the zone is heated by share again (TIME_SHARE),
  /// unless it has fallen back too often, when it stays on on/off for a time the gateway
  /// states, or until that hold is reset (heating.v1 FLOOR BACKUP HOLDS). Subjects: FLOOR_ZONE only. ends_at: when it is to be heated by share again, where
  /// the gateway has set a time; unset while it waits for the room. Given to a home's residents
  /// only, never to a recipient under a commissioning grant (VISIBILITY): it tells how the
  /// household's room has been. A technician under a grant is told only that a zone is held, and
  /// until when (heating.v1 FLOOR BACKUP HOLDS).
  static const ClimateExplanationKind
      CLIMATE_EXPLANATION_KIND_COMFORT_FALLBACK_COLD = ClimateExplanationKind._(
          20,
          _omitEnumNames
              ? ''
              : 'CLIMATE_EXPLANATION_KIND_COMFORT_FALLBACK_COLD');

  /// As COMFORT_FALLBACK_COLD, for a room that ran too warm while heated by share: further
  /// above its target, for longer, than the gateway lets the share try, after the zone had
  /// heated it. Over-target time with the zone not heating is free heat, and does not count.
  /// Subjects: FLOOR_ZONE only. ends_at, and who is given it: as COMFORT_FALLBACK_COLD.
  static const ClimateExplanationKind
      CLIMATE_EXPLANATION_KIND_COMFORT_FALLBACK_WARM = ClimateExplanationKind._(
          21,
          _omitEnumNames
              ? ''
              : 'CLIMATE_EXPLANATION_KIND_COMFORT_FALLBACK_WARM');

  /// A setback — a ClimateMode's, or the vacancy setback (webrtc.v1 household.proto, VACANCY
  /// SETBACK) — is held above what was chosen, because the room's heat source takes its heat
  /// from the exhaust air drawn from this room and stops below a limit of that air; the setback
  /// stops above that limit (RoomClimate.setback_floor). The heat source serves this home alone,
  /// or it and one other home. Sent while it binds: while the room is held above both the setback
  /// and what the outer limits clamp it to. An outer bound at or above the floor is told by
  /// RoomClimate.outer_limit_clamp alone, never by this too. A room whose own target is below the
  /// floor is held at its target, still above the setback, and carries this kind. Subjects: ROOM
  /// only. started_at: when the setback began. ends_at: unset. In a home, given to its
  /// residents only, never to a recipient under a commissioning grant (VISIBILITY). Outside
  /// homes, as any explanation there: to whoever is sent the room's climate.
  static const ClimateExplanationKind
      CLIMATE_EXPLANATION_KIND_SETBACK_FLOOR_HEAT_SOURCE =
      ClimateExplanationKind._(
          22,
          _omitEnumNames
              ? ''
              : 'CLIMATE_EXPLANATION_KIND_SETBACK_FLOOR_HEAT_SOURCE');

  /// As SETBACK_FLOOR_HEAT_SOURCE, for a heat source serving three homes or more: a kind of its
  /// own so that an app words it as the building's heat source, drawing the air of the homes.
  /// The rule is the same, and fixed by the layout. Subjects: ROOM only. started_at, ends_at,
  /// and who is given it: as SETBACK_FLOOR_HEAT_SOURCE.
  static const ClimateExplanationKind
      CLIMATE_EXPLANATION_KIND_SETBACK_FLOOR_SHARED_HEAT_SOURCE =
      ClimateExplanationKind._(
          23,
          _omitEnumNames
              ? ''
              : 'CLIMATE_EXPLANATION_KIND_SETBACK_FLOOR_SHARED_HEAT_SOURCE');

  /// A holiday's setback is held less deep than chosen, because the holiday is too short to set
  /// the room back further and still warm it to its target by the holiday's end. Sent while it
  /// binds, as SETBACK_FLOOR_HEAT_SOURCE: where a setback floor or an outer bound holds the room
  /// higher still, that is told instead. Subjects: ROOM only. started_at: when the setback began.
  /// ends_at: when the room starts to warm up for the holiday's end, with the rooms it warms up
  /// with (RoomClimate.warm_up_lead_minutes). Who is given it: as SETBACK_FLOOR_HEAT_SOURCE.
  static const ClimateExplanationKind
      CLIMATE_EXPLANATION_KIND_SETBACK_SHALLOWER_FOR_RETURN =
      ClimateExplanationKind._(
          24,
          _omitEnumNames
              ? ''
              : 'CLIMATE_EXPLANATION_KIND_SETBACK_SHALLOWER_FOR_RETURN');

  static const $core.List<ClimateExplanationKind> values =
      <ClimateExplanationKind>[
    CLIMATE_EXPLANATION_KIND_UNSPECIFIED,
    CLIMATE_EXPLANATION_KIND_PRE_HEAT,
    CLIMATE_EXPLANATION_KIND_COASTING,
    CLIMATE_EXPLANATION_KIND_PRICE_HIGH,
    CLIMATE_EXPLANATION_KIND_PEAK_GUARD,
    CLIMATE_EXPLANATION_KIND_HOT_WATER_PRIORITY,
    CLIMATE_EXPLANATION_KIND_SHARED_POWER_BUDGET,
    CLIMATE_EXPLANATION_KIND_DISTRICT_HEATING_PEAK,
    CLIMATE_EXPLANATION_KIND_AT_COMFORT_CEILING,
    CLIMATE_EXPLANATION_KIND_NO_READING,
    CLIMATE_EXPLANATION_KIND_OUTSIDE_WINDOW,
    CLIMATE_EXPLANATION_KIND_HEATING_BELOW_TARGET,
    CLIMATE_EXPLANATION_KIND_OFF_AT_TARGET,
    CLIMATE_EXPLANATION_KIND_TIME_SHARE,
    CLIMATE_EXPLANATION_KIND_HELD_OFF_ABOVE_TARGET,
    CLIMATE_EXPLANATION_KIND_ON_OFF_NO_MODEL,
    CLIMATE_EXPLANATION_KIND_ZONE_TEST,
    CLIMATE_EXPLANATION_KIND_KEPT_ON_FOR_PUMP,
    CLIMATE_EXPLANATION_KIND_AT_REST_NOT_DRIVEN,
    CLIMATE_EXPLANATION_KIND_WINDOW_OPEN,
    CLIMATE_EXPLANATION_KIND_COMFORT_FALLBACK_COLD,
    CLIMATE_EXPLANATION_KIND_COMFORT_FALLBACK_WARM,
    CLIMATE_EXPLANATION_KIND_SETBACK_FLOOR_HEAT_SOURCE,
    CLIMATE_EXPLANATION_KIND_SETBACK_FLOOR_SHARED_HEAT_SOURCE,
    CLIMATE_EXPLANATION_KIND_SETBACK_SHALLOWER_FOR_RETURN,
  ];

  static final $core.List<ClimateExplanationKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 24);
  static ClimateExplanationKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ClimateExplanationKind._(super.value, super.name);
}

/// What a cause acts on.
class ClimateExplanationSubject extends $pb.ProtobufEnum {
  /// Sender did not set a subject, or sent one this client's schema does not know — some
  /// decoders read an unknown value as this one. Never the room as a whole.
  static const ClimateExplanationSubject
      CLIMATE_EXPLANATION_SUBJECT_UNSPECIFIED = ClimateExplanationSubject._(
          0, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_SUBJECT_UNSPECIFIED');

  /// The room's heating as a whole.
  static const ClimateExplanationSubject CLIMATE_EXPLANATION_SUBJECT_ROOM =
      ClimateExplanationSubject._(
          1, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_SUBJECT_ROOM');

  /// A floor zone heating this room. A zone's explanation is sent only in rooms on the same
  /// side of a home's boundary as the zone's control room: rooms in the same home as it, or
  /// rooms outside homes when it is outside one. A zone that heats rooms on both sides
  /// explains itself on its control room's side alone, so a fact withheld across that
  /// boundary does not cross it here.
  static const ClimateExplanationSubject
      CLIMATE_EXPLANATION_SUBJECT_FLOOR_ZONE = ClimateExplanationSubject._(
          2, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_SUBJECT_FLOOR_ZONE');

  /// A comfort load in the room: a heated floor kept warm for comfort, a towel heater.
  static const ClimateExplanationSubject
      CLIMATE_EXPLANATION_SUBJECT_COMFORT_LOAD = ClimateExplanationSubject._(
          3, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_SUBJECT_COMFORT_LOAD');

  /// The heat source's add-on heater.
  static const ClimateExplanationSubject
      CLIMATE_EXPLANATION_SUBJECT_ADD_ON_HEATER = ClimateExplanationSubject._(
          4, _omitEnumNames ? '' : 'CLIMATE_EXPLANATION_SUBJECT_ADD_ON_HEATER');

  static const $core.List<ClimateExplanationSubject> values =
      <ClimateExplanationSubject>[
    CLIMATE_EXPLANATION_SUBJECT_UNSPECIFIED,
    CLIMATE_EXPLANATION_SUBJECT_ROOM,
    CLIMATE_EXPLANATION_SUBJECT_FLOOR_ZONE,
    CLIMATE_EXPLANATION_SUBJECT_COMFORT_LOAD,
    CLIMATE_EXPLANATION_SUBJECT_ADD_ON_HEATER,
  ];

  static final $core.List<ClimateExplanationSubject?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static ClimateExplanationSubject? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ClimateExplanationSubject._(super.value, super.name);
}

/// A setback that applies to every room in a space while it is on.
class ClimateModeKind extends $pb.ProtobufEnum {
  /// No mode: every room at its own target.
  static const ClimateModeKind CLIMATE_MODE_KIND_UNSPECIFIED =
      ClimateModeKind._(
          0, _omitEnumNames ? '' : 'CLIMATE_MODE_KIND_UNSPECIFIED');

  /// Every room to the setback until the mode is switched off.
  static const ClimateModeKind CLIMATE_MODE_KIND_AWAY =
      ClimateModeKind._(1, _omitEnumNames ? '' : 'CLIMATE_MODE_KIND_AWAY');

  /// Every room to the setback between starts_at and ends_at, then back to normal on its
  /// own — timed so the rooms are warm again at ends_at, not starting to heat then.
  static const ClimateModeKind CLIMATE_MODE_KIND_HOLIDAY =
      ClimateModeKind._(2, _omitEnumNames ? '' : 'CLIMATE_MODE_KIND_HOLIDAY');

  static const $core.List<ClimateModeKind> values = <ClimateModeKind>[
    CLIMATE_MODE_KIND_UNSPECIFIED,
    CLIMATE_MODE_KIND_AWAY,
    CLIMATE_MODE_KIND_HOLIDAY,
  ];

  static final $core.List<ClimateModeKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ClimateModeKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ClimateModeKind._(super.value, super.name);
}

/// The length of the buckets a room's history is given in. Buckets are fixed and aligned to
/// UTC, whatever the building's time zone.
class RoomHistoryResolution extends $pb.ProtobufEnum {
  /// In a request: the gateway chooses (webrtc.v1.GetRoomHistory). In an answer: quarter hours,
  /// from a gateway that predates this field.
  ///
  /// Rollout note: an app that predates this field asks with it unset and reads every sample as
  /// a quarter hour and every answer as whole. A gateway may therefore give hours, or cap an
  /// answer, only to apps that read RoomHistory.resolution and its covered range: app handling
  /// ships before or with the gateway that does.
  static const RoomHistoryResolution ROOM_HISTORY_RESOLUTION_UNSPECIFIED =
      RoomHistoryResolution._(
          0, _omitEnumNames ? '' : 'ROOM_HISTORY_RESOLUTION_UNSPECIFIED');

  /// 15-minute buckets (:00, :15, :30, :45).
  static const RoomHistoryResolution ROOM_HISTORY_RESOLUTION_QUARTER_HOUR =
      RoomHistoryResolution._(
          1, _omitEnumNames ? '' : 'ROOM_HISTORY_RESOLUTION_QUARTER_HOUR');

  /// Hour buckets, each made of its four quarter hours as RoomHistorySample says. An hour is
  /// given only where all of it lies within what the recipient may read (RoomHistory): one
  /// that straddles the start of their residency, or the room joining their home, is left out,
  /// never trimmed or averaged again from its readable part.
  static const RoomHistoryResolution ROOM_HISTORY_RESOLUTION_HOUR =
      RoomHistoryResolution._(
          2, _omitEnumNames ? '' : 'ROOM_HISTORY_RESOLUTION_HOUR');

  static const $core.List<RoomHistoryResolution> values =
      <RoomHistoryResolution>[
    ROOM_HISTORY_RESOLUTION_UNSPECIFIED,
    ROOM_HISTORY_RESOLUTION_QUARTER_HOUR,
    ROOM_HISTORY_RESOLUTION_HOUR,
  ];

  static final $core.List<RoomHistoryResolution?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static RoomHistoryResolution? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const RoomHistoryResolution._(super.value, super.name);
}

/// The length of the periods an ApartmentClimateSummary is given in. Each period runs from
/// the start of one local date to the start of another in the building's time zone
/// (space.v1.Space.time_zone) — midnight, or the first moment of the date where daylight
/// saving skips midnight — so a day is 23 or 25 hours long across a change of daylight
/// saving time. A period is cut by the time zone in force when it opened, and kept as cut.
/// After a change of zone, the next period runs from that cut to the first boundary of its
/// length in the new zone — a midnight, a Monday or a first of the month — that leaves it
/// covering at least one whole day, week or month of the new zone's calendar, so no period
/// covers less than one whole day, week or month of its calendar, however many hours that
/// is. While the zone is unknown — never set, or cleared — nothing is summarised, and the
/// period open when it was cleared ends unsummarised; once it is known again, the first
/// period begins at the first boundary of its length after that.
class ClimateSummaryPeriod extends $pb.ProtobufEnum {
  static const ClimateSummaryPeriod CLIMATE_SUMMARY_PERIOD_UNSPECIFIED =
      ClimateSummaryPeriod._(
          0, _omitEnumNames ? '' : 'CLIMATE_SUMMARY_PERIOD_UNSPECIFIED');
  static const ClimateSummaryPeriod CLIMATE_SUMMARY_PERIOD_DAY =
      ClimateSummaryPeriod._(
          1, _omitEnumNames ? '' : 'CLIMATE_SUMMARY_PERIOD_DAY');

  /// ISO weeks, Monday to Monday.
  static const ClimateSummaryPeriod CLIMATE_SUMMARY_PERIOD_WEEK =
      ClimateSummaryPeriod._(
          2, _omitEnumNames ? '' : 'CLIMATE_SUMMARY_PERIOD_WEEK');

  /// Calendar months.
  static const ClimateSummaryPeriod CLIMATE_SUMMARY_PERIOD_MONTH =
      ClimateSummaryPeriod._(
          3, _omitEnumNames ? '' : 'CLIMATE_SUMMARY_PERIOD_MONTH');

  static const $core.List<ClimateSummaryPeriod> values = <ClimateSummaryPeriod>[
    CLIMATE_SUMMARY_PERIOD_UNSPECIFIED,
    CLIMATE_SUMMARY_PERIOD_DAY,
    CLIMATE_SUMMARY_PERIOD_WEEK,
    CLIMATE_SUMMARY_PERIOD_MONTH,
  ];

  static final $core.List<ClimateSummaryPeriod?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static ClimateSummaryPeriod? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ClimateSummaryPeriod._(super.value, super.name);
}

/// How an apartment's mean is formed from its rooms' means.
class ClimateSummaryWeighting extends $pb.ProtobufEnum {
  static const ClimateSummaryWeighting CLIMATE_SUMMARY_WEIGHTING_UNSPECIFIED =
      ClimateSummaryWeighting._(
          0, _omitEnumNames ? '' : 'CLIMATE_SUMMARY_WEIGHTING_UNSPECIFIED');

  /// Each room counts once, whatever its size: a bathroom weighs as much as a living room.
  static const ClimateSummaryWeighting CLIMATE_SUMMARY_WEIGHTING_ROOMS_EQUAL =
      ClimateSummaryWeighting._(
          1, _omitEnumNames ? '' : 'CLIMATE_SUMMARY_WEIGHTING_ROOMS_EQUAL');

  static const $core.List<ClimateSummaryWeighting> values =
      <ClimateSummaryWeighting>[
    CLIMATE_SUMMARY_WEIGHTING_UNSPECIFIED,
    CLIMATE_SUMMARY_WEIGHTING_ROOMS_EQUAL,
  ];

  static final $core.List<ClimateSummaryWeighting?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 1);
  static ClimateSummaryWeighting? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ClimateSummaryWeighting._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
