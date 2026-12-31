// This is a generated file - do not edit.
//
// Generated from kusinta/iot/commissioning/v1/commissioning.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

/// Who answers a fact, or ran or concluded a test.
class Party extends $pb.ProtobufEnum {
  static const Party PARTY_UNSPECIFIED =
      Party._(0, _omitEnumNames ? '' : 'PARTY_UNSPECIFIED');

  /// The property owner or the gateway's administrators.
  static const Party PARTY_OWNER_ORGANISATION =
      Party._(1, _omitEnumNames ? '' : 'PARTY_OWNER_ORGANISATION');

  /// A household admin of the home (access.v1.MEMBERSHIP_RELATION_HOUSEHOLD_ADMIN).
  static const Party PARTY_HOUSEHOLD =
      Party._(2, _omitEnumNames ? '' : 'PARTY_HOUSEHOLD');

  /// An installer under a commissioning grant (CommissioningGrant).
  static const Party PARTY_INSTALLER =
      Party._(3, _omitEnumNames ? '' : 'PARTY_INSTALLER');

  /// The gateway, from a device, a connector or a measurement of its own.
  static const Party PARTY_AUTOMATIC =
      Party._(4, _omitEnumNames ? '' : 'PARTY_AUTOMATIC');

  static const $core.List<Party> values = <Party>[
    PARTY_UNSPECIFIED,
    PARTY_OWNER_ORGANISATION,
    PARTY_HOUSEHOLD,
    PARTY_INSTALLER,
    PARTY_AUTOMATIC,
  ];

  static final $core.List<Party?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static Party? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Party._(super.value, super.name);
}

/// How much a fact is needed.
class Necessity extends $pb.ProtobufEnum {
  static const Necessity NECESSITY_UNSPECIFIED =
      Necessity._(0, _omitEnumNames ? '' : 'NECESSITY_UNSPECIFIED');

  /// Before the home is set up (HomeSetup).
  static const Necessity NECESSITY_REQUIRED =
      Necessity._(1, _omitEnumNames ? '' : 'NECESSITY_REQUIRED');

  /// Before its feature works (CommissioningFact.feature).
  static const Necessity NECESSITY_FOR_FEATURE =
      Necessity._(2, _omitEnumNames ? '' : 'NECESSITY_FOR_FEATURE');
  static const Necessity NECESSITY_OPTIONAL =
      Necessity._(3, _omitEnumNames ? '' : 'NECESSITY_OPTIONAL');

  static const $core.List<Necessity> values = <Necessity>[
    NECESSITY_UNSPECIFIED,
    NECESSITY_REQUIRED,
    NECESSITY_FOR_FEATURE,
    NECESSITY_OPTIONAL,
  ];

  static final $core.List<Necessity?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static Necessity? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Necessity._(super.value, super.name);
}

/// How an answer was confirmed. A household answers STATED, PHOTO or DRAWING; INSPECTED and
/// MEASURED are an installer's or the gateway's; DERIVED is the gateway's alone. A key may
/// require more (see the file comment); less is refused.
class Evidence extends $pb.ProtobufEnum {
  static const Evidence EVIDENCE_UNSPECIFIED =
      Evidence._(0, _omitEnumNames ? '' : 'EVIDENCE_UNSPECIFIED');
  static const Evidence EVIDENCE_STATED =
      Evidence._(1, _omitEnumNames ? '' : 'EVIDENCE_STATED');
  static const Evidence EVIDENCE_PHOTO =
      Evidence._(2, _omitEnumNames ? '' : 'EVIDENCE_PHOTO');
  static const Evidence EVIDENCE_DRAWING =
      Evidence._(3, _omitEnumNames ? '' : 'EVIDENCE_DRAWING');
  static const Evidence EVIDENCE_INSPECTED =
      Evidence._(4, _omitEnumNames ? '' : 'EVIDENCE_INSPECTED');
  static const Evidence EVIDENCE_MEASURED =
      Evidence._(5, _omitEnumNames ? '' : 'EVIDENCE_MEASURED');

  /// From other facts, the address or a connector's declaration.
  static const Evidence EVIDENCE_DERIVED =
      Evidence._(6, _omitEnumNames ? '' : 'EVIDENCE_DERIVED');

  static const $core.List<Evidence> values = <Evidence>[
    EVIDENCE_UNSPECIFIED,
    EVIDENCE_STATED,
    EVIDENCE_PHOTO,
    EVIDENCE_DRAWING,
    EVIDENCE_INSPECTED,
    EVIDENCE_MEASURED,
    EVIDENCE_DERIVED,
  ];

  static final $core.List<Evidence?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static Evidence? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Evidence._(super.value, super.name);
}

/// What a fact is about, for a client that does not know its key. Closed: a client words a
/// topic it does not know as a detail about the space or record, from its answerer.
class FactTopic extends $pb.ProtobufEnum {
  static const FactTopic FACT_TOPIC_UNSPECIFIED =
      FactTopic._(0, _omitEnumNames ? '' : 'FACT_TOPIC_UNSPECIFIED');

  /// The building: type, house types, drawings, gateway site, service agreements, payer.
  static const FactTopic FACT_TOPIC_BUILDING =
      FactTopic._(1, _omitEnumNames ? '' : 'FACT_TOPIC_BUILDING');

  /// Rooms, walls added or removed, how each room is heated, its thermostats.
  static const FactTopic FACT_TOPIC_ROOMS =
      FactTopic._(2, _omitEnumNames ? '' : 'FACT_TOPIC_ROOMS');

  /// The heat source: heat pump, its inputs, vendor account, blocks.
  static const FactTopic FACT_TOPIC_HEAT_SOURCE =
      FactTopic._(3, _omitEnumNames ? '' : 'FACT_TOPIC_HEAT_SOURCE');

  /// Floor heating: circuits, pump, mixing, supply cap, zones, actuators, probes.
  static const FactTopic FACT_TOPIC_FLOOR_HEATING =
      FactTopic._(4, _omitEnumNames ? '' : 'FACT_TOPIC_FLOOR_HEATING');

  /// Electric comfort loads: bathroom floors, towel heaters, their thermostats.
  static const FactTopic FACT_TOPIC_COMFORT_LOADS =
      FactTopic._(5, _omitEnumNames ? '' : 'FACT_TOPIC_COMFORT_LOADS');

  /// Electricity: grid subscription, operator, fuse size, meter and its port.
  static const FactTopic FACT_TOPIC_ELECTRICITY =
      FactTopic._(6, _omitEnumNames ? '' : 'FACT_TOPIC_ELECTRICITY');

  /// District heating: utility and tariff.
  static const FactTopic FACT_TOPIC_DISTRICT_HEATING =
      FactTopic._(7, _omitEnumNames ? '' : 'FACT_TOPIC_DISTRICT_HEATING');

  /// Radio coverage and the gateways that carry it.
  static const FactTopic FACT_TOPIC_CONNECTIVITY =
      FactTopic._(8, _omitEnumNames ? '' : 'FACT_TOPIC_CONNECTIVITY');

  /// Comfort wishes and schedules. Residents only, never under a commissioning grant.
  static const FactTopic FACT_TOPIC_COMFORT =
      FactTopic._(9, _omitEnumNames ? '' : 'FACT_TOPIC_COMFORT');

  static const $core.List<FactTopic> values = <FactTopic>[
    FACT_TOPIC_UNSPECIFIED,
    FACT_TOPIC_BUILDING,
    FACT_TOPIC_ROOMS,
    FACT_TOPIC_HEAT_SOURCE,
    FACT_TOPIC_FLOOR_HEATING,
    FACT_TOPIC_COMFORT_LOADS,
    FACT_TOPIC_ELECTRICITY,
    FACT_TOPIC_DISTRICT_HEATING,
    FACT_TOPIC_CONNECTIVITY,
    FACT_TOPIC_COMFORT,
  ];

  static final $core.List<FactTopic?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 9);
  static FactTopic? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const FactTopic._(super.value, super.name);
}

/// The heating features a home's commissioning unlocks.
class Feature extends $pb.ProtobufEnum {
  static const Feature FEATURE_UNSPECIFIED =
      Feature._(0, _omitEnumNames ? '' : 'FEATURE_UNSPECIFIED');
  static const Feature FEATURE_FLOOR_ZONES =
      Feature._(1, _omitEnumNames ? '' : 'FEATURE_FLOOR_ZONES');

  /// Steering the heat source (heating.v1.HeatingPlant.control).
  static const Feature FEATURE_PLANT =
      Feature._(2, _omitEnumNames ? '' : 'FEATURE_PLANT');
  static const Feature FEATURE_COMFORT_LOADS =
      Feature._(3, _omitEnumNames ? '' : 'FEATURE_COMFORT_LOADS');

  /// Planning by electricity price and the home's grid tariff.
  static const Feature FEATURE_COST =
      Feature._(4, _omitEnumNames ? '' : 'FEATURE_COST');

  /// Holding the home's load under a power peak, live.
  static const Feature FEATURE_PEAK_GUARD =
      Feature._(5, _omitEnumNames ? '' : 'FEATURE_PEAK_GUARD');

  /// Planning by forecast, from the room models.
  static const Feature FEATURE_PLANNING =
      Feature._(6, _omitEnumNames ? '' : 'FEATURE_PLANNING');

  static const $core.List<Feature> values = <Feature>[
    FEATURE_UNSPECIFIED,
    FEATURE_FLOOR_ZONES,
    FEATURE_PLANT,
    FEATURE_COMFORT_LOADS,
    FEATURE_COST,
    FEATURE_PEAK_GUARD,
    FEATURE_PLANNING,
  ];

  static final $core.List<Feature?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static Feature? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const Feature._(super.value, super.name);
}

class FeatureState extends $pb.ProtobufEnum {
  /// A state this schema does not know: read as NEEDS.
  static const FeatureState FEATURE_STATE_UNSPECIFIED =
      FeatureState._(0, _omitEnumNames ? '' : 'FEATURE_STATE_UNSPECIFIED');
  static const FeatureState FEATURE_STATE_WORKS =
      FeatureState._(1, _omitEnumNames ? '' : 'FEATURE_STATE_WORKS');

  /// Something it needs is missing (FeatureStatus.needs), and nothing blocks it.
  static const FeatureState FEATURE_STATE_NEEDS =
      FeatureState._(2, _omitEnumNames ? '' : 'FEATURE_STATE_NEEDS');

  /// FeatureStatus.blocks says why. Takes precedence over NEEDS.
  static const FeatureState FEATURE_STATE_BLOCKED_FOR_SAFETY = FeatureState._(
      3, _omitEnumNames ? '' : 'FEATURE_STATE_BLOCKED_FOR_SAFETY');

  static const $core.List<FeatureState> values = <FeatureState>[
    FEATURE_STATE_UNSPECIFIED,
    FEATURE_STATE_WORKS,
    FEATURE_STATE_NEEDS,
    FEATURE_STATE_BLOCKED_FOR_SAFETY,
  ];

  static final $core.List<FeatureState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static FeatureState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const FeatureState._(super.value, super.name);
}

class BlockReason extends $pb.ProtobufEnum {
  static const BlockReason BLOCK_REASON_UNSPECIFIED =
      BlockReason._(0, _omitEnumNames ? '' : 'BLOCK_REASON_UNSPECIFIED');

  /// Its latest test failed, and has not passed since.
  static const BlockReason BLOCK_REASON_TEST_FAILED =
      BlockReason._(1, _omitEnumNames ? '' : 'BLOCK_REASON_TEST_FAILED');

  /// Its producer no longer states the output's write as leased with a lapse value at rest
  /// (heating.v1).
  static const BlockReason BLOCK_REASON_OUTPUT_NOT_LEASED =
      BlockReason._(2, _omitEnumNames ? '' : 'BLOCK_REASON_OUTPUT_NOT_LEASED');

  /// Its producer now states a power-on value that would leave the contact away from rest,
  /// though a pass predates it. A test that finds this fails instead
  /// (TEST_FAILURE_POWER_ON_NOT_AT_REST), and blocks as TEST_FAILED.
  static const BlockReason BLOCK_REASON_POWER_ON_NOT_AT_REST = BlockReason._(
      3, _omitEnumNames ? '' : 'BLOCK_REASON_POWER_ON_NOT_AT_REST');
  static const BlockReason BLOCK_REASON_DEVICE_GONE =
      BlockReason._(4, _omitEnumNames ? '' : 'BLOCK_REASON_DEVICE_GONE');

  /// A floor zone that serves rooms, but whose control room is unset, deleted, outside its
  /// plant's space, or on the other side of a home's boundary from its rooms. A control room
  /// that is not one of the zone's rooms is not gone for that (heating.v1
  /// FloorZone.control_room_id). A zone that serves no room is ZONE_HAS_NO_ROOMS instead, and
  /// one whose control room is there but holds no sensor is CONTROL_ROOM_NO_SENSOR.
  static const BlockReason BLOCK_REASON_CONTROL_ROOM_GONE =
      BlockReason._(5, _omitEnumNames ? '' : 'BLOCK_REASON_CONTROL_ROOM_GONE');

  /// The output's shortest lease (device.v1.LeasedWrite.min_lease_seconds) is longer than
  /// the longest it may be held: "plant.max_block_minutes" for a blocking input, or the
  /// OUTPUT_LEASE test's 5 minutes.
  static const BlockReason BLOCK_REASON_LEASE_TOO_LONG =
      BlockReason._(6, _omitEnumNames ? '' : 'BLOCK_REASON_LEASE_TOO_LONG');

  /// The device lies on the other side of a home's boundary from the record that binds or reads
  /// it: a binding stored before such crossings were refused or undone (heating.v1). Mostly
  /// transitional: a gateway removes such a binding once at start-up, before it first reads its
  /// records (webrtc.v1 management.proto, START-UP), so this is sent only by one that holds such
  /// a binding yet. Its output is held at rest and nothing reads it for the record meanwhile.
  static const BlockReason BLOCK_REASON_DEVICE_ACROSS_HOME =
      BlockReason._(7, _omitEnumNames ? '' : 'BLOCK_REASON_DEVICE_ACROSS_HOME');

  /// A floor zone that serves no room, so there is nothing to control it by. Sent before this
  /// value existed as CONTROL_ROOM_GONE; a client that does not know it treats it as any block
  /// reason it does not know.
  static const BlockReason BLOCK_REASON_ZONE_HAS_NO_ROOMS =
      BlockReason._(8, _omitEnumNames ? '' : 'BLOCK_REASON_ZONE_HAS_NO_ROOMS');

  /// A floor zone whose control room is there, on its side of a home's boundary and within its
  /// plant's space, but measures with no room temperature sensor (climate.v1
  /// RoomClimate.sensor_ids empty): the zone is uncontrolled, and is driven by no reading
  /// (heating.v1, UNCONTROLLED ZONES). A sensor it measures with that is not heard does not
  /// block: that is a lost reading, and the zone is driven meanwhile as for any. Judged after
  /// ZONE_HAS_NO_ROOMS and CONTROL_ROOM_GONE, which take its place. A client that does not know
  /// it treats it as any block reason it does not know.
  static const BlockReason BLOCK_REASON_CONTROL_ROOM_NO_SENSOR = BlockReason._(
      9, _omitEnumNames ? '' : 'BLOCK_REASON_CONTROL_ROOM_NO_SENSOR');

  static const $core.List<BlockReason> values = <BlockReason>[
    BLOCK_REASON_UNSPECIFIED,
    BLOCK_REASON_TEST_FAILED,
    BLOCK_REASON_OUTPUT_NOT_LEASED,
    BLOCK_REASON_POWER_ON_NOT_AT_REST,
    BLOCK_REASON_DEVICE_GONE,
    BLOCK_REASON_CONTROL_ROOM_GONE,
    BLOCK_REASON_LEASE_TOO_LONG,
    BLOCK_REASON_DEVICE_ACROSS_HOME,
    BLOCK_REASON_ZONE_HAS_NO_ROOMS,
    BLOCK_REASON_CONTROL_ROOM_NO_SENSOR,
  ];

  static final $core.List<BlockReason?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 9);
  static BlockReason? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const BlockReason._(super.value, super.name);
}

/// What a readiness gate judges (READINESS, THE GATES). A kind this client's schema does not know
/// is shown as a gate, unnamed, met or not.
class ReadinessGateKind extends $pb.ProtobufEnum {
  static const ReadinessGateKind READINESS_GATE_KIND_UNSPECIFIED =
      ReadinessGateKind._(
          0, _omitEnumNames ? '' : 'READINESS_GATE_KIND_UNSPECIFIED');

  /// The blocks the rule decided over the days counted. Met when have reaches need.
  static const ReadinessGateKind READINESS_GATE_KIND_MODELLED_BLOCKS =
      ReadinessGateKind._(
          1, _omitEnumNames ? '' : 'READINESS_GATE_KIND_MODELLED_BLOCKS');

  /// The days counted. Met when have reaches need.
  static const ReadinessGateKind READINESS_GATE_KIND_PRICED_DAYS =
      ReadinessGateKind._(
          2, _omitEnumNames ? '' : 'READINESS_GATE_KIND_PRICED_DAYS');

  /// The rooms judged on the latest day counted. Met when have reaches need, a least number of
  /// rooms, never the rooms heated: a room left out (rooms_left_out) does not by itself keep a
  /// rule from being ready.
  static const ReadinessGateKind READINESS_GATE_KIND_ROOMS_JUDGED =
      ReadinessGateKind._(
          3, _omitEnumNames ? '' : 'READINESS_GATE_KIND_ROOMS_JUDGED');

  /// The days counted on which a room judged fell below its comfort band during a block or soon
  /// after, or, for a rule that heats ahead, rose above it (heating.v1.ShadowDay breach_quarters,
  /// overheat_quarters). Met when have is within need.
  static const ReadinessGateKind READINESS_GATE_KIND_NO_COMFORT_COST =
      ReadinessGateKind._(
          4, _omitEnumNames ? '' : 'READINESS_GATE_KIND_NO_COMFORT_COST');

  /// Whether the rule saved over the days counted, after the cost of what it moved and of making it
  /// up afterwards (heating.v1.ShadowDay, the cautious saving). Met when the saving is above zero;
  /// have and need are 0, since the figure is the shadow summary's. Compressor starts are not
  /// priced into it: they are judged by READINESS_GATE_KIND_EXTRA_COMPRESSOR_STARTS.
  static const ReadinessGateKind READINESS_GATE_KIND_SAVING_AFTER_COSTS =
      ReadinessGateKind._(
          5, _omitEnumNames ? '' : 'READINESS_GATE_KIND_SAVING_AFTER_COSTS');

  /// The compressor starts the rule's blocks would add, on the day counted with the most: at most
  /// one for each block that stops the compressor. 0 for a rule whose blocks never stop it, such as
  /// PRICE_RULE_ADD_ON_HEATER_BLOCK. Met when have is within need.
  static const ReadinessGateKind READINESS_GATE_KIND_EXTRA_COMPRESSOR_STARTS =
      ReadinessGateKind._(6,
          _omitEnumNames ? '' : 'READINESS_GATE_KIND_EXTRA_COMPRESSOR_STARTS');

  /// For a rule that steers floor zones by their rooms' error (heating.v1.PRICE_RULE_FLOOR_TIME_SHARE):
  /// the room quarter hours near target over the days counted, under the rule (have) and under the
  /// control that ran (need), both as the same model predicts them (heating.v1.ShadowDay
  /// floor_control, floor_control_as_run; FloorControlCounts near_target_room_quarters), never a
  /// prediction against the rooms' readings. Met when have reaches need.
  static const ReadinessGateKind READINESS_GATE_KIND_NEAR_TARGET =
      ReadinessGateKind._(
          7, _omitEnumNames ? '' : 'READINESS_GATE_KIND_NEAR_TARGET');

  /// For the same rule: the room quarter hours above target by more than the tolerance over the
  /// days counted, under the rule (have) and under the control that ran (need), both as the same
  /// model predicts them, as for READINESS_GATE_KIND_NEAR_TARGET (FloorControlCounts
  /// above_target_room_quarters). Met when have is below need, or both are 0.
  static const ReadinessGateKind READINESS_GATE_KIND_ABOVE_TARGET =
      ReadinessGateKind._(
          8, _omitEnumNames ? '' : 'READINESS_GATE_KIND_ABOVE_TARGET');

  static const $core.List<ReadinessGateKind> values = <ReadinessGateKind>[
    READINESS_GATE_KIND_UNSPECIFIED,
    READINESS_GATE_KIND_MODELLED_BLOCKS,
    READINESS_GATE_KIND_PRICED_DAYS,
    READINESS_GATE_KIND_ROOMS_JUDGED,
    READINESS_GATE_KIND_NO_COMFORT_COST,
    READINESS_GATE_KIND_SAVING_AFTER_COSTS,
    READINESS_GATE_KIND_EXTRA_COMPRESSOR_STARTS,
    READINESS_GATE_KIND_NEAR_TARGET,
    READINESS_GATE_KIND_ABOVE_TARGET,
  ];

  static final $core.List<ReadinessGateKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 8);
  static ReadinessGateKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ReadinessGateKind._(super.value, super.name);
}

class TestKind extends $pb.ProtobufEnum {
  static const TestKind TEST_KIND_UNSPECIFIED =
      TestKind._(0, _omitEnumNames ? '' : 'TEST_KIND_UNSPECIFIED');

  /// On one bound output (heating.v1). The gateway checks that the output's power-on value,
  /// where its producer states one, leaves the contact at rest; writes the value that takes
  /// it away from rest under a lease of L = the greater of the producer's min_lease_seconds
  /// and 60 seconds, and sees the reported contact leave rest; renews the lease before it
  /// ends and sees the contact hold past the first lease's end; then lets it lapse and sees
  /// the contact return to rest. ends_at is the start plus 2 × L plus 5 minutes for the
  /// reports. Runs only on an output whose producer states its reads REAL_TIME and whose
  /// lease bounds admit an L of at most 5 minutes, so it ends within 15 minutes; any other
  /// is refused before it starts (RunCommissioningTest). Judged by the gateway.
  static const TestKind TEST_KIND_OUTPUT_LEASE =
      TestKind._(1, _omitEnumNames ? '' : 'TEST_KIND_OUTPUT_LEASE');

  /// On one floor zone with a current OUTPUT_LEASE pass. The gateway switches the zone and
  /// sees the temperature of the room it is judged by, and the circuit's return probe,
  /// answer. That room is the zone's control room where the control room is one of the
  /// zone's rooms; otherwise the zone's room with the largest area share that holds a
  /// sensor, and the control room only where none does. Judged by the gateway. Takes hours; the zone is kept within its rooms' comfort while it runs.
  static const TestKind TEST_KIND_ZONE_EFFECT =
      TestKind._(2, _omitEnumNames ? '' : 'TEST_KIND_ZONE_EFFECT');

  /// On one floor circuit whose every zone holds a current OUTPUT_LEASE pass. The gateway
  /// holds every zone off for at most 15 minutes while the installer watches the pump, and
  /// the installer concludes it (ConcludeCommissioningTest). Passed or failed, it sets
  /// "floor.pump_tolerates_all_zones_off" as MEASURED, with the installer's provenance.
  static const TestKind TEST_KIND_PUMP_ALL_ZONES_OFF =
      TestKind._(3, _omitEnumNames ? '' : 'TEST_KIND_PUMP_ALL_ZONES_OFF');

  /// On one plant input, "add_on_heater_block" or "hot_water_block", with a current OUTPUT_LEASE
  /// pass: held away from rest for the minutes asked for (webrtc.v1.RunCommissioningTest
  /// .hold_minutes), renewed as it goes, and let go earlier by what the file comment names (OUTPUT
  /// HOLDS). Always ends ABORTED. A client that does not know this kind shows a test, unnamed, and
  /// whoever may stop a test may stop it there.
  static const TestKind TEST_KIND_OUTPUT_HOLD =
      TestKind._(4, _omitEnumNames ? '' : 'TEST_KIND_OUTPUT_HOLD');

  static const $core.List<TestKind> values = <TestKind>[
    TEST_KIND_UNSPECIFIED,
    TEST_KIND_OUTPUT_LEASE,
    TEST_KIND_ZONE_EFFECT,
    TEST_KIND_PUMP_ALL_ZONES_OFF,
    TEST_KIND_OUTPUT_HOLD,
  ];

  static final $core.List<TestKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static TestKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TestKind._(super.value, super.name);
}

class TestState extends $pb.ProtobufEnum {
  static const TestState TEST_STATE_UNSPECIFIED =
      TestState._(0, _omitEnumNames ? '' : 'TEST_STATE_UNSPECIFIED');
  static const TestState TEST_STATE_RUNNING =
      TestState._(1, _omitEnumNames ? '' : 'TEST_STATE_RUNNING');
  static const TestState TEST_STATE_PASSED =
      TestState._(2, _omitEnumNames ? '' : 'TEST_STATE_PASSED');
  static const TestState TEST_STATE_FAILED =
      TestState._(3, _omitEnumNames ? '' : 'TEST_STATE_FAILED');

  /// Stopped by a caller; ended at ends_at; or, for a test an installer concludes
  /// (PUMP_ALL_ZONES_OFF), ended at conclude_by without a verdict; or an OUTPUT_HOLD, however it
  /// ended, its chosen end included (OutputHold.end). Proves nothing.
  static const TestState TEST_STATE_ABORTED =
      TestState._(4, _omitEnumNames ? '' : 'TEST_STATE_ABORTED');

  static const $core.List<TestState> values = <TestState>[
    TEST_STATE_UNSPECIFIED,
    TEST_STATE_RUNNING,
    TEST_STATE_PASSED,
    TEST_STATE_FAILED,
    TEST_STATE_ABORTED,
  ];

  static final $core.List<TestState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static TestState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TestState._(super.value, super.name);
}

class TestFailure extends $pb.ProtobufEnum {
  static const TestFailure TEST_FAILURE_UNSPECIFIED =
      TestFailure._(0, _omitEnumNames ? '' : 'TEST_FAILURE_UNSPECIFIED');

  /// OUTPUT_LEASE.
  static const TestFailure TEST_FAILURE_POWER_ON_NOT_AT_REST = TestFailure._(
      1, _omitEnumNames ? '' : 'TEST_FAILURE_POWER_ON_NOT_AT_REST');
  static const TestFailure TEST_FAILURE_NO_STATE_CHANGE =
      TestFailure._(2, _omitEnumNames ? '' : 'TEST_FAILURE_NO_STATE_CHANGE');
  static const TestFailure TEST_FAILURE_LEASE_NOT_RENEWED =
      TestFailure._(3, _omitEnumNames ? '' : 'TEST_FAILURE_LEASE_NOT_RENEWED');
  static const TestFailure TEST_FAILURE_DID_NOT_RETURN_TO_REST = TestFailure._(
      4, _omitEnumNames ? '' : 'TEST_FAILURE_DID_NOT_RETURN_TO_REST');

  /// The device answered nothing within the test.
  static const TestFailure TEST_FAILURE_DEVICE_UNREACHABLE =
      TestFailure._(5, _omitEnumNames ? '' : 'TEST_FAILURE_DEVICE_UNREACHABLE');

  /// ZONE_EFFECT: the room it is judged by and the return did not answer the zone.
  static const TestFailure TEST_FAILURE_NO_EFFECT =
      TestFailure._(6, _omitEnumNames ? '' : 'TEST_FAILURE_NO_EFFECT');

  /// PUMP_ALL_ZONES_OFF: the installer's verdict.
  static const TestFailure TEST_FAILURE_OBSERVED =
      TestFailure._(7, _omitEnumNames ? '' : 'TEST_FAILURE_OBSERVED');

  static const $core.List<TestFailure> values = <TestFailure>[
    TEST_FAILURE_UNSPECIFIED,
    TEST_FAILURE_POWER_ON_NOT_AT_REST,
    TEST_FAILURE_NO_STATE_CHANGE,
    TEST_FAILURE_LEASE_NOT_RENEWED,
    TEST_FAILURE_DID_NOT_RETURN_TO_REST,
    TEST_FAILURE_DEVICE_UNREACHABLE,
    TEST_FAILURE_NO_EFFECT,
    TEST_FAILURE_OBSERVED,
  ];

  static final $core.List<TestFailure?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static TestFailure? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const TestFailure._(super.value, super.name);
}

/// Why an output hold ended (OUTPUT HOLDS). A closed list that grows only by a release of this
/// schema.
class OutputHoldEnd extends $pb.ProtobufEnum {
  /// Under way, or a cause this client's schema does not know: a client shows that it ended,
  /// without a cause.
  static const OutputHoldEnd OUTPUT_HOLD_END_UNSPECIFIED =
      OutputHoldEnd._(0, _omitEnumNames ? '' : 'OUTPUT_HOLD_END_UNSPECIFIED');

  /// It ran for the time chosen.
  static const OutputHoldEnd OUTPUT_HOLD_END_COMPLETED =
      OutputHoldEnd._(1, _omitEnumNames ? '' : 'OUTPUT_HOLD_END_COMPLETED');

  /// Stopped by a person: webrtc.v1.ConcludeCommissioningTest, a release of the plant's blocks
  /// (webrtc.v1.ReleaseHeatBlock), or a Clear history or wipe of the home. Never says who; to an
  /// installer, of a hold in a home, only where they stopped it themselves.
  static const OutputHoldEnd OUTPUT_HOLD_END_STOPPED =
      OutputHoldEnd._(2, _omitEnumNames ? '' : 'OUTPUT_HOLD_END_STOPPED');

  /// The heat source reported an alarm.
  static const OutputHoldEnd OUTPUT_HOLD_END_ALARM =
      OutputHoldEnd._(3, _omitEnumNames ? '' : 'OUTPUT_HOLD_END_ALARM');

  /// The tank came near its floor.
  static const OutputHoldEnd OUTPUT_HOLD_END_TANK_LOW =
      OutputHoldEnd._(4, _omitEnumNames ? '' : 'OUTPUT_HOLD_END_TANK_LOW');

  /// A room the plant heats came too far under its target (OutputHold.end_room_id).
  static const OutputHoldEnd OUTPUT_HOLD_END_ROOM_COLD =
      OutputHoldEnd._(5, _omitEnumNames ? '' : 'OUTPUT_HOLD_END_ROOM_COLD');

  /// The compressor was blocked, or stopped where the hold needs it running, or the heat source was
  /// set to run on its add-on heat alone.
  static const OutputHoldEnd OUTPUT_HOLD_END_COMPRESSOR =
      OutputHoldEnd._(6, _omitEnumNames ? '' : 'OUTPUT_HOLD_END_COMPRESSOR');

  /// The heat source's periodic increase came near, by its schedule. Also a tank heated as by one,
  /// or hotter than a usual charge leaves it: that tells of the household, and is UNSTATED to an
  /// installer in a home, and to anyone for a plant outside homes that fewer than three homes share.
  static const OutputHoldEnd OUTPUT_HOLD_END_PERIODIC_INCREASE =
      OutputHoldEnd._(
          7, _omitEnumNames ? '' : 'OUTPUT_HOLD_END_PERIODIC_INCREASE');

  /// A reading or an answer that guards the hold was no longer there: the heat source silent, the
  /// tank or every room not heard, the state of a compressor it has not heard, or the periodic
  /// increase's schedule no longer known, or, while the day it runs on is not known, whether the
  /// tank is being charged or how hot a usual charge leaves it. Where what is missing is any room
  /// heard with a target, whether the tank is being charged, or how hot a usual charge leaves it, it
  /// is UNSTATED to an installer in a home, and to anyone for a plant outside homes that fewer than
  /// three homes share.
  static const OutputHoldEnd OUTPUT_HOLD_END_READING_MISSING = OutputHoldEnd._(
      8, _omitEnumNames ? '' : 'OUTPUT_HOLD_END_READING_MISSING');

  /// The output could no longer be held: a write refused or not taken, its binding or its pass
  /// changed, the heat source's own price function no longer answered off, or the output at rest
  /// unasked.
  static const OutputHoldEnd OUTPUT_HOLD_END_OUTPUT =
      OutputHoldEnd._(9, _omitEnumNames ? '' : 'OUTPUT_HOLD_END_OUTPUT');

  /// The commissioning grant it ran under ended.
  static const OutputHoldEnd OUTPUT_HOLD_END_GRANT_ENDED =
      OutputHoldEnd._(10, _omitEnumNames ? '' : 'OUTPUT_HOLD_END_GRANT_ENDED');

  /// The gateway restarted.
  static const OutputHoldEnd OUTPUT_HOLD_END_GATEWAY_RESTARTED =
      OutputHoldEnd._(
          11, _omitEnumNames ? '' : 'OUTPUT_HOLD_END_GATEWAY_RESTARTED');

  /// Ended early for a cause not told to the recipient: the tank, a room, the compressor or somebody
  /// else, as OUTPUT HOLDS names them. To an installer, of a hold in a home; and to anyone, of one
  /// on a plant outside homes that fewer than three homes share.
  static const OutputHoldEnd OUTPUT_HOLD_END_UNSTATED =
      OutputHoldEnd._(12, _omitEnumNames ? '' : 'OUTPUT_HOLD_END_UNSTATED');

  static const $core.List<OutputHoldEnd> values = <OutputHoldEnd>[
    OUTPUT_HOLD_END_UNSPECIFIED,
    OUTPUT_HOLD_END_COMPLETED,
    OUTPUT_HOLD_END_STOPPED,
    OUTPUT_HOLD_END_ALARM,
    OUTPUT_HOLD_END_TANK_LOW,
    OUTPUT_HOLD_END_ROOM_COLD,
    OUTPUT_HOLD_END_COMPRESSOR,
    OUTPUT_HOLD_END_PERIODIC_INCREASE,
    OUTPUT_HOLD_END_READING_MISSING,
    OUTPUT_HOLD_END_OUTPUT,
    OUTPUT_HOLD_END_GRANT_ENDED,
    OUTPUT_HOLD_END_GATEWAY_RESTARTED,
    OUTPUT_HOLD_END_UNSTATED,
  ];

  static final $core.List<OutputHoldEnd?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 12);
  static OutputHoldEnd? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const OutputHoldEnd._(super.value, super.name);
}

/// How well a model predicts its room or zone.
class ModelFitBand extends $pb.ProtobufEnum {
  static const ModelFitBand MODEL_FIT_BAND_UNSPECIFIED =
      ModelFitBand._(0, _omitEnumNames ? '' : 'MODEL_FIT_BAND_UNSPECIFIED');

  /// Not judged yet: see ModelFit.gap.
  static const ModelFitBand MODEL_FIT_BAND_NOT_ENOUGH_DATA =
      ModelFitBand._(1, _omitEnumNames ? '' : 'MODEL_FIT_BAND_NOT_ENOUGH_DATA');

  /// No better than assuming no change: the planner does not plan with it.
  static const ModelFitBand MODEL_FIT_BAND_POOR =
      ModelFitBand._(2, _omitEnumNames ? '' : 'MODEL_FIT_BAND_POOR');

  /// Better than assuming no change.
  static const ModelFitBand MODEL_FIT_BAND_FAIR =
      ModelFitBand._(3, _omitEnumNames ? '' : 'MODEL_FIT_BAND_FAIR');

  /// Clearly better than assuming no change.
  static const ModelFitBand MODEL_FIT_BAND_GOOD =
      ModelFitBand._(4, _omitEnumNames ? '' : 'MODEL_FIT_BAND_GOOD');

  static const $core.List<ModelFitBand> values = <ModelFitBand>[
    MODEL_FIT_BAND_UNSPECIFIED,
    MODEL_FIT_BAND_NOT_ENOUGH_DATA,
    MODEL_FIT_BAND_POOR,
    MODEL_FIT_BAND_FAIR,
    MODEL_FIT_BAND_GOOD,
  ];

  static final $core.List<ModelFitBand?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static ModelFitBand? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ModelFitBand._(super.value, super.name);
}

/// What keeps a model from being judged, or from fitting at all: a client says what to do
/// about it. Read by a client that does not know a value as UNSPECIFIED.
class ModelFitGap extends $pb.ProtobufEnum {
  /// None, or none the gateway names.
  static const ModelFitGap MODEL_FIT_GAP_UNSPECIFIED =
      ModelFitGap._(0, _omitEnumNames ? '' : 'MODEL_FIT_GAP_UNSPECIFIED');

  /// The heating has not varied enough yet for the model to learn from: the room's target
  /// has barely changed, or it is outside the heating season. Time fixes it.
  static const ModelFitGap MODEL_FIT_GAP_NO_EXCITATION =
      ModelFitGap._(1, _omitEnumNames ? '' : 'MODEL_FIT_GAP_NO_EXCITATION');

  /// No heat source is set up as serving the room's radiators, or more than one is
  /// (heating.v1): the model has no one supply and outdoor temperature to learn against.
  static const ModelFitGap MODEL_FIT_GAP_NO_PLANT =
      ModelFitGap._(2, _omitEnumNames ? '' : 'MODEL_FIT_GAP_NO_PLANT');

  /// A floor zone's circuit has no return temperature: its pipe probes are not bound.
  static const ModelFitGap MODEL_FIT_GAP_NO_RETURNS =
      ModelFitGap._(3, _omitEnumNames ? '' : 'MODEL_FIT_GAP_NO_RETURNS');

  /// A floor zone the gateway does not drive: there is nothing of its own to learn from.
  static const ModelFitGap MODEL_FIT_GAP_NOT_GATEWAY_DRIVEN = ModelFitGap._(
      4, _omitEnumNames ? '' : 'MODEL_FIT_GAP_NOT_GATEWAY_DRIVEN');

  /// The fit came out physically impossible: usually a sensor in the wrong place or a
  /// mapping of rooms to zones that does not match the house. For a floor zone fitted on its
  /// room alone (FAIR at best), its return reads no floor's return: the return probe is
  /// likely on the wrong pipe.
  static const ModelFitGap MODEL_FIT_GAP_NOT_PHYSICAL =
      ModelFitGap._(5, _omitEnumNames ? '' : 'MODEL_FIT_GAP_NOT_PHYSICAL');

  /// A floor zone's return temperature is shared with other zones of its circuit, so it says
  /// nothing of the zone alone: the zone needs a return probe of its own.
  static const ModelFitGap MODEL_FIT_GAP_RETURNS_SHARED =
      ModelFitGap._(6, _omitEnumNames ? '' : 'MODEL_FIT_GAP_RETURNS_SHARED');

  /// The model is fitted, and its predictions have not yet been scored over enough nights to
  /// be judged. Time fixes it.
  static const ModelFitGap MODEL_FIT_GAP_TOO_FEW_NIGHTS =
      ModelFitGap._(7, _omitEnumNames ? '' : 'MODEL_FIT_GAP_TOO_FEW_NIGHTS');

  /// What heats the room or zone changed since its model was last fitted: a heat source, a
  /// circuit, a floor zone's rooms or a comfort load. The model learns again from the next
  /// nightly fit on, and the band said before the change no longer holds. Set with
  /// NOT_ENOUGH_DATA, in place of whatever the last fit's gap was.
  static const ModelFitGap MODEL_FIT_GAP_SETUP_CHANGED =
      ModelFitGap._(8, _omitEnumNames ? '' : 'MODEL_FIT_GAP_SETUP_CHANGED');

  /// A floor zone's return probe is bound, but the zone has not yet flowed alone on its
  /// circuit (zones sharing its control room count as one with it) for enough quarter hours
  /// to learn its return from. Until then it is fitted on its room alone, no better than FAIR.
  /// Time fixes it.
  static const ModelFitGap MODEL_FIT_GAP_LEARNING_RETURNS =
      ModelFitGap._(9, _omitEnumNames ? '' : 'MODEL_FIT_GAP_LEARNING_RETURNS');

  /// Whether the other zones on a floor zone's circuit flowed is not known, so its return
  /// cannot be told apart from theirs: usually one of them has no output bound, or lies in
  /// another home. Binding the other zones' outputs fixes it. Until then the zone is fitted on
  /// its room alone, no better than FAIR.
  static const ModelFitGap MODEL_FIT_GAP_OTHER_ZONES_UNKNOWN = ModelFitGap._(
      10, _omitEnumNames ? '' : 'MODEL_FIT_GAP_OTHER_ZONES_UNKNOWN');

  /// A model whose circuit's supply is not known: its circuit MIXED, or a floor circuit's mixing
  /// not stated, with no supply probe after the mixer (heating.v1 CircuitMixing, SUPPLY). Bind a
  /// supply probe, or state the circuit UNMIXED where no mixing valve feeds it. Also a floor
  /// zone whose circuit is fed straight (UNMIXED) and whose heat source's readings are not bound
  /// (heating.v1.HeatingPlant.readings_device_id): bind them. A model with no heat source is
  /// NO_PLANT instead.
  static const ModelFitGap MODEL_FIT_GAP_NO_SUPPLY =
      ModelFitGap._(11, _omitEnumNames ? '' : 'MODEL_FIT_GAP_NO_SUPPLY');

  /// The fit lies within 5 % of a plausibility bound it is judged on, so it is shown as
  /// FAIR at best and not trusted outright: it may move across the bound from one night to the
  /// next. A band already POOR stays POOR. Time may settle it; where it does not, the installation
  /// is likely near the edge of what the model accepts: the room may be asked about (ASK ON
  /// REFUSAL), and an installer checks the answers about it.
  static const ModelFitGap MODEL_FIT_GAP_NEAR_BOUND =
      ModelFitGap._(12, _omitEnumNames ? '' : 'MODEL_FIT_GAP_NEAR_BOUND');

  static const $core.List<ModelFitGap> values = <ModelFitGap>[
    MODEL_FIT_GAP_UNSPECIFIED,
    MODEL_FIT_GAP_NO_EXCITATION,
    MODEL_FIT_GAP_NO_PLANT,
    MODEL_FIT_GAP_NO_RETURNS,
    MODEL_FIT_GAP_NOT_GATEWAY_DRIVEN,
    MODEL_FIT_GAP_NOT_PHYSICAL,
    MODEL_FIT_GAP_RETURNS_SHARED,
    MODEL_FIT_GAP_TOO_FEW_NIGHTS,
    MODEL_FIT_GAP_SETUP_CHANGED,
    MODEL_FIT_GAP_LEARNING_RETURNS,
    MODEL_FIT_GAP_OTHER_ZONES_UNKNOWN,
    MODEL_FIT_GAP_NO_SUPPLY,
    MODEL_FIT_GAP_NEAR_BOUND,
  ];

  static final $core.List<ModelFitGap?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 12);
  static ModelFitGap? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ModelFitGap._(super.value, super.name);
}

/// A kind of step a home has left before it is set up (HomeSetup).
class SetupMissing extends $pb.ProtobufEnum {
  static const SetupMissing SETUP_MISSING_UNSPECIFIED =
      SetupMissing._(0, _omitEnumNames ? '' : 'SETUP_MISSING_UNSPECIFIED');

  /// A REQUIRED household question not yet answered with a value in some room.
  static const SetupMissing SETUP_MISSING_ROOM_QUESTIONS =
      SetupMissing._(1, _omitEnumNames ? '' : 'SETUP_MISSING_ROOM_QUESTIONS');

  /// An output bound in the home with no OUTPUT_LEASE pass on the output it is bound to.
  static const SetupMissing SETUP_MISSING_OUTPUT_TEST =
      SetupMissing._(2, _omitEnumNames ? '' : 'SETUP_MISSING_OUTPUT_TEST');

  /// The home has no room.
  static const SetupMissing SETUP_MISSING_NO_ROOMS =
      SetupMissing._(3, _omitEnumNames ? '' : 'SETUP_MISSING_NO_ROOMS');

  static const $core.List<SetupMissing> values = <SetupMissing>[
    SETUP_MISSING_UNSPECIFIED,
    SETUP_MISSING_ROOM_QUESTIONS,
    SETUP_MISSING_OUTPUT_TEST,
    SETUP_MISSING_NO_ROOMS,
  ];

  static final $core.List<SetupMissing?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static SetupMissing? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const SetupMissing._(super.value, super.name);
}

/// Where a commissioning grant stands (see the file comment, GRANTS). An ended grant has no
/// state: it is listed no more.
class CommissioningGrantState extends $pb.ProtobufEnum {
  /// A state this schema does not know: read as REQUESTED, which covers nothing.
  static const CommissioningGrantState COMMISSIONING_GRANT_STATE_UNSPECIFIED =
      CommissioningGrantState._(
          0, _omitEnumNames ? '' : 'COMMISSIONING_GRANT_STATE_UNSPECIFIED');

  /// Asked for by the installer and not yet answered. Covers nothing. Lapses unanswered at
  /// expires_at.
  static const CommissioningGrantState COMMISSIONING_GRANT_STATE_REQUESTED =
      CommissioningGrantState._(
          1, _omitEnumNames ? '' : 'COMMISSIONING_GRANT_STATE_REQUESTED');

  /// Granted. Active from starts_at until ends_at; before starts_at it covers nothing yet.
  static const CommissioningGrantState COMMISSIONING_GRANT_STATE_GRANTED =
      CommissioningGrantState._(
          2, _omitEnumNames ? '' : 'COMMISSIONING_GRANT_STATE_GRANTED');

  static const $core.List<CommissioningGrantState> values =
      <CommissioningGrantState>[
    COMMISSIONING_GRANT_STATE_UNSPECIFIED,
    COMMISSIONING_GRANT_STATE_REQUESTED,
    COMMISSIONING_GRANT_STATE_GRANTED,
  ];

  static final $core.List<CommissioningGrantState?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static CommissioningGrantState? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CommissioningGrantState._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
