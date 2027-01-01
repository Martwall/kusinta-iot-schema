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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../../../google/protobuf/timestamp.pb.dart' as $0;
import '../../access/v1/roles.pbenum.dart' as $2;
import '../../identity/v1/identity.pb.dart' as $1;
import 'climate.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'climate.pbenum.dart';

enum TargetChange_By { user, device, moveIn, notSet }

/// Who or what last set a room's target, and when.
///
/// Shown beside the target, because under "last change wins" a target that moved on its
/// own looks like a fault unless the reader can see that somebody turned a radiator by
/// hand ten minutes ago.
class TargetChange extends $pb.GeneratedMessage {
  factory TargetChange({
    $0.Timestamp? at,
    $1.UserId? user,
    $1.DeviceId? device,
    $core.bool? moveIn,
  }) {
    final result = create();
    if (at != null) result.at = at;
    if (user != null) result.user = user;
    if (device != null) result.device = device;
    if (moveIn != null) result.moveIn = moveIn;
    return result;
  }

  TargetChange._();

  factory TargetChange.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TargetChange.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, TargetChange_By> _TargetChange_ByByTag = {
    2: TargetChange_By.user,
    3: TargetChange_By.device,
    4: TargetChange_By.moveIn,
    0: TargetChange_By.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TargetChange',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..oo(0, [2, 3, 4])
    ..aOM<$0.Timestamp>(1, _omitFieldNames ? '' : 'at',
        subBuilder: $0.Timestamp.create)
    ..aOM<$1.UserId>(2, _omitFieldNames ? '' : 'user',
        subBuilder: $1.UserId.create)
    ..aOM<$1.DeviceId>(3, _omitFieldNames ? '' : 'device',
        subBuilder: $1.DeviceId.create)
    ..aOB(4, _omitFieldNames ? '' : 'moveIn')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TargetChange clone() => TargetChange()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TargetChange copyWith(void Function(TargetChange) updates) =>
      super.copyWith((message) => updates(message as TargetChange))
          as TargetChange;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TargetChange create() => TargetChange._();
  @$core.override
  TargetChange createEmptyInstance() => create();
  static $pb.PbList<TargetChange> createRepeated() =>
      $pb.PbList<TargetChange>();
  @$core.pragma('dart2js:noInline')
  static TargetChange getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TargetChange>(create);
  static TargetChange? _defaultInstance;

  TargetChange_By whichBy() => _TargetChange_ByByTag[$_whichOneof(0)]!;
  void clearBy() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $0.Timestamp get at => $_getN(0);
  @$pb.TagNumber(1)
  set at($0.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAt() => $_has(0);
  @$pb.TagNumber(1)
  void clearAt() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Timestamp ensureAt() => $_ensure(0);

  /// Set in the app, by this user.
  @$pb.TagNumber(2)
  $1.UserId get user => $_getN(1);
  @$pb.TagNumber(2)
  set user($1.UserId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUser() => $_has(1);
  @$pb.TagNumber(2)
  void clearUser() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.UserId ensureUser() => $_ensure(1);

  /// Turned by hand at this device: a valve's knob or a wall thermostat's dial, as the
  /// device reported it (Matter Thermostat SetpointChangeSource = Manual). A change the
  /// device made on its own — window-open, frost protection, its own schedule — is never
  /// adopted and never appears here.
  @$pb.TagNumber(3)
  $1.DeviceId get device => $_getN(2);
  @$pb.TagNumber(3)
  set device($1.DeviceId value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasDevice() => $_has(2);
  @$pb.TagNumber(3)
  void clearDevice() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.DeviceId ensureDevice() => $_ensure(2);

  /// Set by the gateway when the home gained a resident, from the room's outer move-in target
  /// (OuterRoomLimits.move_in_target; webrtc.v1 household.proto, MOVE-IN). Only true is sent.
  @$pb.TagNumber(4)
  $core.bool get moveIn => $_getBF(3);
  @$pb.TagNumber(4)
  set moveIn($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasMoveIn() => $_has(3);
  @$pb.TagNumber(4)
  void clearMoveIn() => $_clearField(4);
}

/// The climate of one room.
///
/// Apply as an upsert keyed on space_id: the same room is sent again whenever any of it
/// that the recipient is sent moves (see state_withheld).
class RoomClimate extends $pb.GeneratedMessage {
  factory RoomClimate({
    $1.SpaceId? spaceId,
    $core.int? targetCentidegrees,
    TargetChange? targetChange,
    $core.int? effectiveTargetCentidegrees,
    $core.bool? overridesMode,
    @$core.Deprecated('This field is deprecated.') $core.int? minCentidegrees,
    @$core.Deprecated('This field is deprecated.') $core.int? maxCentidegrees,
    $core.Iterable<$1.DeviceId>? sensorIds,
    $core.int? measuredCentidegrees,
    $1.DeviceId? measuredBy,
    RoomClimateCondition? condition,
    $core.bool? lockDeviceControls,
    $1.SpaceId? modeSpaceId,
    $core.bool? sensorsConfigured,
    $core.bool? stateWithheld,
    $core.Iterable<ClimateExplanation>? explanations,
    $0.Timestamp? targetHeldUntil,
    RoomPlanning? planning,
    $core.int? comfortBandLowCentidegrees,
    $core.int? comfortBandHighCentidegrees,
    OuterRoomLimits? outerLimits,
    InnerRoomLimits? innerLimits,
    OuterLimitClamp? outerLimitClamp,
    OuterLimitsCoverage? outerLimitsCoverage,
    $core.Iterable<$1.DeviceId>? outerBoundDeviceIds,
    ComfortPreference? comfortPreference,
    ComfortPreference? homeComfortPreference,
    BuildingLimits? homeBounds,
    SetbackFloor? setbackFloor,
    $core.int? warmUpLeadMinutes,
    $core.bool? heldBySharedFloorZone,
    $core.bool? residentSensorsConfigured,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (targetCentidegrees != null)
      result.targetCentidegrees = targetCentidegrees;
    if (targetChange != null) result.targetChange = targetChange;
    if (effectiveTargetCentidegrees != null)
      result.effectiveTargetCentidegrees = effectiveTargetCentidegrees;
    if (overridesMode != null) result.overridesMode = overridesMode;
    if (minCentidegrees != null) result.minCentidegrees = minCentidegrees;
    if (maxCentidegrees != null) result.maxCentidegrees = maxCentidegrees;
    if (sensorIds != null) result.sensorIds.addAll(sensorIds);
    if (measuredCentidegrees != null)
      result.measuredCentidegrees = measuredCentidegrees;
    if (measuredBy != null) result.measuredBy = measuredBy;
    if (condition != null) result.condition = condition;
    if (lockDeviceControls != null)
      result.lockDeviceControls = lockDeviceControls;
    if (modeSpaceId != null) result.modeSpaceId = modeSpaceId;
    if (sensorsConfigured != null) result.sensorsConfigured = sensorsConfigured;
    if (stateWithheld != null) result.stateWithheld = stateWithheld;
    if (explanations != null) result.explanations.addAll(explanations);
    if (targetHeldUntil != null) result.targetHeldUntil = targetHeldUntil;
    if (planning != null) result.planning = planning;
    if (comfortBandLowCentidegrees != null)
      result.comfortBandLowCentidegrees = comfortBandLowCentidegrees;
    if (comfortBandHighCentidegrees != null)
      result.comfortBandHighCentidegrees = comfortBandHighCentidegrees;
    if (outerLimits != null) result.outerLimits = outerLimits;
    if (innerLimits != null) result.innerLimits = innerLimits;
    if (outerLimitClamp != null) result.outerLimitClamp = outerLimitClamp;
    if (outerLimitsCoverage != null)
      result.outerLimitsCoverage = outerLimitsCoverage;
    if (outerBoundDeviceIds != null)
      result.outerBoundDeviceIds.addAll(outerBoundDeviceIds);
    if (comfortPreference != null) result.comfortPreference = comfortPreference;
    if (homeComfortPreference != null)
      result.homeComfortPreference = homeComfortPreference;
    if (homeBounds != null) result.homeBounds = homeBounds;
    if (setbackFloor != null) result.setbackFloor = setbackFloor;
    if (warmUpLeadMinutes != null) result.warmUpLeadMinutes = warmUpLeadMinutes;
    if (heldBySharedFloorZone != null)
      result.heldBySharedFloorZone = heldBySharedFloorZone;
    if (residentSensorsConfigured != null)
      result.residentSensorsConfigured = residentSensorsConfigured;
    return result;
  }

  RoomClimate._();

  factory RoomClimate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RoomClimate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoomClimate',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..aOM<$1.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $1.SpaceId.create)
    ..a<$core.int>(
        2, _omitFieldNames ? '' : 'targetCentidegrees', $pb.PbFieldType.OS3)
    ..aOM<TargetChange>(3, _omitFieldNames ? '' : 'targetChange',
        subBuilder: TargetChange.create)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'effectiveTargetCentidegrees',
        $pb.PbFieldType.OS3)
    ..aOB(5, _omitFieldNames ? '' : 'overridesMode')
    ..a<$core.int>(
        6, _omitFieldNames ? '' : 'minCentidegrees', $pb.PbFieldType.OS3)
    ..a<$core.int>(
        7, _omitFieldNames ? '' : 'maxCentidegrees', $pb.PbFieldType.OS3)
    ..pc<$1.DeviceId>(8, _omitFieldNames ? '' : 'sensorIds', $pb.PbFieldType.PM,
        subBuilder: $1.DeviceId.create)
    ..a<$core.int>(
        9, _omitFieldNames ? '' : 'measuredCentidegrees', $pb.PbFieldType.OS3)
    ..aOM<$1.DeviceId>(10, _omitFieldNames ? '' : 'measuredBy',
        subBuilder: $1.DeviceId.create)
    ..e<RoomClimateCondition>(
        11, _omitFieldNames ? '' : 'condition', $pb.PbFieldType.OE,
        defaultOrMaker: RoomClimateCondition.ROOM_CLIMATE_CONDITION_UNSPECIFIED,
        valueOf: RoomClimateCondition.valueOf,
        enumValues: RoomClimateCondition.values)
    ..aOB(12, _omitFieldNames ? '' : 'lockDeviceControls')
    ..aOM<$1.SpaceId>(13, _omitFieldNames ? '' : 'modeSpaceId',
        subBuilder: $1.SpaceId.create)
    ..aOB(14, _omitFieldNames ? '' : 'sensorsConfigured')
    ..aOB(15, _omitFieldNames ? '' : 'stateWithheld')
    ..pc<ClimateExplanation>(
        16, _omitFieldNames ? '' : 'explanations', $pb.PbFieldType.PM,
        subBuilder: ClimateExplanation.create)
    ..aOM<$0.Timestamp>(17, _omitFieldNames ? '' : 'targetHeldUntil',
        subBuilder: $0.Timestamp.create)
    ..e<RoomPlanning>(18, _omitFieldNames ? '' : 'planning', $pb.PbFieldType.OE,
        defaultOrMaker: RoomPlanning.ROOM_PLANNING_UNSPECIFIED,
        valueOf: RoomPlanning.valueOf,
        enumValues: RoomPlanning.values)
    ..a<$core.int>(19, _omitFieldNames ? '' : 'comfortBandLowCentidegrees',
        $pb.PbFieldType.OS3)
    ..a<$core.int>(20, _omitFieldNames ? '' : 'comfortBandHighCentidegrees',
        $pb.PbFieldType.OS3)
    ..aOM<OuterRoomLimits>(21, _omitFieldNames ? '' : 'outerLimits',
        subBuilder: OuterRoomLimits.create)
    ..aOM<InnerRoomLimits>(22, _omitFieldNames ? '' : 'innerLimits',
        subBuilder: InnerRoomLimits.create)
    ..aOM<OuterLimitClamp>(23, _omitFieldNames ? '' : 'outerLimitClamp',
        subBuilder: OuterLimitClamp.create)
    ..e<OuterLimitsCoverage>(
        24, _omitFieldNames ? '' : 'outerLimitsCoverage', $pb.PbFieldType.OE,
        defaultOrMaker: OuterLimitsCoverage.OUTER_LIMITS_COVERAGE_UNSPECIFIED,
        valueOf: OuterLimitsCoverage.valueOf,
        enumValues: OuterLimitsCoverage.values)
    ..pc<$1.DeviceId>(
        25, _omitFieldNames ? '' : 'outerBoundDeviceIds', $pb.PbFieldType.PM,
        subBuilder: $1.DeviceId.create)
    ..aOM<ComfortPreference>(26, _omitFieldNames ? '' : 'comfortPreference',
        subBuilder: ComfortPreference.create)
    ..aOM<ComfortPreference>(27, _omitFieldNames ? '' : 'homeComfortPreference',
        subBuilder: ComfortPreference.create)
    ..aOM<BuildingLimits>(28, _omitFieldNames ? '' : 'homeBounds',
        subBuilder: BuildingLimits.create)
    ..aOM<SetbackFloor>(29, _omitFieldNames ? '' : 'setbackFloor',
        subBuilder: SetbackFloor.create)
    ..a<$core.int>(
        30, _omitFieldNames ? '' : 'warmUpLeadMinutes', $pb.PbFieldType.OU3)
    ..aOB(31, _omitFieldNames ? '' : 'heldBySharedFloorZone')
    ..aOB(32, _omitFieldNames ? '' : 'residentSensorsConfigured')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomClimate clone() => RoomClimate()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomClimate copyWith(void Function(RoomClimate) updates) =>
      super.copyWith((message) => updates(message as RoomClimate))
          as RoomClimate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RoomClimate create() => RoomClimate._();
  @$core.override
  RoomClimate createEmptyInstance() => create();
  static $pb.PbList<RoomClimate> createRepeated() => $pb.PbList<RoomClimate>();
  @$core.pragma('dart2js:noInline')
  static RoomClimate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RoomClimate>(create);
  static RoomClimate? _defaultInstance;

  /// A Space of SPACE_TYPE_ROOM.
  @$pb.TagNumber(1)
  $1.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($1.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.SpaceId ensureSpaceId() => $_ensure(0);

  /// The temperature the room is to be held at, in centidegrees. Unset: nobody has set
  /// one. Always within the inner limits where those are set (inner_limits), and bounded by
  /// nothing of the room where they are not. Never clamped by the outer ones, a change made by
  /// hand at a device they bind included: the target keeps the change, and that device's output
  /// is held within them (OuterRoomLimits, WHAT THEY BIND and DEVICE LIMITS).
  ///
  /// Rollout note: an app that predates outer_limits reads min_centidegrees and
  /// max_centidegrees as bounds on this field, and may be sent a target outside them; one that
  /// holds its control to them may, on any touch, send the outer bound as the target and so
  /// rewrite a household's target set beyond it. An app tells a gateway that predates outer
  /// limits by outer_limits unset, and offers it only min and max (ConfigureRoomClimate.limits).
  @$pb.TagNumber(2)
  $core.int get targetCentidegrees => $_getIZ(1);
  @$pb.TagNumber(2)
  set targetCentidegrees($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetCentidegrees() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetCentidegrees() => $_clearField(2);

  /// Who or what set target_centidegrees. Unset while the target is, and when it is withheld
  /// from the recipient: from service in a home, and from anyone when it dates from before
  /// their current residency in the home, or from a home they did not live in at the time
  /// (see access.v1.MembershipRelation). The property owner and the gateway administrators are
  /// given it for a target set in a home while it is empty, as they are given its rooms then
  /// (webrtc.v1 household.proto, EMPTY HOME); technicians stay withheld, empty or not.
  @$pb.TagNumber(3)
  TargetChange get targetChange => $_getN(2);
  @$pb.TagNumber(3)
  set targetChange(TargetChange value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTargetChange() => $_has(2);
  @$pb.TagNumber(3)
  void clearTargetChange() => $_clearField(3);
  @$pb.TagNumber(3)
  TargetChange ensureTargetChange() => $_ensure(2);

  /// What the valves are actually being held at, in centidegrees. Equal to the target
  /// unless a ClimateMode on an enclosing space sets the room back — and then the room's
  /// own target again if somebody changed this room during the mode (see
  /// overrides_mode) — or the vacancy setback holds it (webrtc.v1 household.proto, VACANCY), or
  /// an outer bound clamps it (outer_limit_clamp). Where the outer limits bind some of the
  /// room's outputs and not others, what those they bind are held at (OuterRoomLimits, HELD).
  /// Unset while nothing is being held, and to a recipient who is not told it
  /// (held_by_shared_floor_zone). Unset, it never says that the room has no target: condition
  /// does (ROOM_CLIMATE_CONDITION_NO_TARGET).
  @$pb.TagNumber(4)
  $core.int get effectiveTargetCentidegrees => $_getIZ(3);
  @$pb.TagNumber(4)
  set effectiveTargetCentidegrees($core.int value) =>
      $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEffectiveTargetCentidegrees() => $_has(3);
  @$pb.TagNumber(4)
  void clearEffectiveTargetCentidegrees() => $_clearField(4);

  /// Set when somebody changed this room while a ClimateMode was on: the room keeps its
  /// own target until the mode ends, while the rest of the apartment stays set back.
  @$pb.TagNumber(5)
  $core.bool get overridesMode => $_getBF(4);
  @$pb.TagNumber(5)
  set overridesMode($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasOverridesMode() => $_has(4);
  @$pb.TagNumber(5)
  void clearOverridesMode() => $_clearField(5);

  /// A copy of outer_limits.min and .max, in centidegrees, kept for apps that predate
  /// outer_limits: each set exactly when its outer bound is, and unset otherwise. Read
  /// outer_limits instead. What the gateway writes into a device's own setpoint limits is
  /// OuterRoomLimits' (DEVICE LIMITS).
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(6)
  $core.int get minCentidegrees => $_getIZ(5);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(6)
  set minCentidegrees($core.int value) => $_setSignedInt32(5, value);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(6)
  $core.bool hasMinCentidegrees() => $_has(5);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(6)
  void clearMinCentidegrees() => $_clearField(6);

  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(7)
  $core.int get maxCentidegrees => $_getIZ(6);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(7)
  set maxCentidegrees($core.int value) => $_setSignedInt32(6, value);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(7)
  $core.bool hasMaxCentidegrees() => $_has(6);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(7)
  void clearMaxCentidegrees() => $_clearField(7);

  /// The sensors the room measures with, in order: the first is used, each later one
  /// takes over while those before it are quiet. Only devices filed in this room.
  ///
  /// In a home, sensors its residents own come first, and then the building's; outside homes a
  /// room measures with the building's sensors only. The residents' are by default every
  /// temperature sensor a resident owns filed in the room, in the order it was filed; the
  /// household can set their order, and leave some or all of them out
  /// (resident_sensors_configured, webrtc.v1.SetResidentSensors). The building's are by default
  /// every building temperature sensor filed in the room, in the order it was filed, so a sensor
  /// filed later joins at the end without anyone configuring anything; an owner can set their
  /// order explicitly (see sensors_configured). Empty: the room measures with no sensor, and its
  /// valves regulate on their own probes (NO_SENSOR).
  @$pb.TagNumber(8)
  $pb.PbList<$1.DeviceId> get sensorIds => $_getList(7);

  /// The reading steering the room now, in centidegrees, and which sensor it came from.
  /// measured_by unset while the valves are on their own probes.
  @$pb.TagNumber(9)
  $core.int get measuredCentidegrees => $_getIZ(8);
  @$pb.TagNumber(9)
  set measuredCentidegrees($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasMeasuredCentidegrees() => $_has(8);
  @$pb.TagNumber(9)
  void clearMeasuredCentidegrees() => $_clearField(9);

  @$pb.TagNumber(10)
  $1.DeviceId get measuredBy => $_getN(9);
  @$pb.TagNumber(10)
  set measuredBy($1.DeviceId value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasMeasuredBy() => $_has(9);
  @$pb.TagNumber(10)
  void clearMeasuredBy() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.DeviceId ensureMeasuredBy() => $_ensure(9);

  @$pb.TagNumber(11)
  RoomClimateCondition get condition => $_getN(10);
  @$pb.TagNumber(11)
  set condition(RoomClimateCondition value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasCondition() => $_has(10);
  @$pb.TagNumber(11)
  void clearCondition() => $_clearField(11);

  /// Whether the controls on this room's devices are locked. While unlocked, a change made
  /// by hand at a device becomes the room's target. Locked, the gateway sets the devices'
  /// own lock (Matter Thermostat User Interface Configuration KeypadLockout), so the
  /// refusal happens at the device rather than being undone later.
  ///
  /// Stated as the lock rather than as a permission so that the proto3 default — false,
  /// unlocked — is the intended default: a room nobody has configured takes changes at its
  /// devices, as a room in an apartment should until its residents decide otherwise; when a
  /// home loses its last resident, its rooms' locks are cleared, and so are those set while it
  /// stood empty when it gains one (webrtc.v1 household.proto, MOVE-IN). Elsewhere locking is
  /// the owner's choice.
  @$pb.TagNumber(12)
  $core.bool get lockDeviceControls => $_getBF(11);
  @$pb.TagNumber(12)
  set lockDeviceControls($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasLockDeviceControls() => $_has(11);
  @$pb.TagNumber(12)
  void clearLockDeviceControls() => $_clearField(12);

  /// The space whose ClimateMode applies to this room, if one does — set back or,
  /// with overrides_mode, overridden. Unset when no mode applies.
  @$pb.TagNumber(13)
  $1.SpaceId get modeSpaceId => $_getN(12);
  @$pb.TagNumber(13)
  set modeSpaceId($1.SpaceId value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasModeSpaceId() => $_has(12);
  @$pb.TagNumber(13)
  void clearModeSpaceId() => $_clearField(13);
  @$pb.TagNumber(13)
  $1.SpaceId ensureModeSpaceId() => $_ensure(12);

  /// Whether the building's part of sensor_ids is an order an owner chose, rather than the
  /// default of filing order. A building sensor filed into a room with a chosen order is
  /// not added to it. A sensor that becomes the building's in a room — released by its owner —
  /// counts as filed there at that moment. It says nothing of the residents' part, chosen or not.
  @$pb.TagNumber(14)
  $core.bool get sensorsConfigured => $_getBF(13);
  @$pb.TagNumber(14)
  set sensorsConfigured($core.bool value) => $_setBool(13, value);
  @$pb.TagNumber(14)
  $core.bool hasSensorsConfigured() => $_has(13);
  @$pb.TagNumber(14)
  void clearSensorsConfigured() => $_clearField(14);

  /// Set when the recipient reaches this room only as service (see
  /// access.v1.MembershipRelation): the room is in someone's home, and what describes the people
  /// in it is WITHHELD. Never set for the property owner or a gateway administrator while the
  /// home is empty (webrtc.v1 household.proto, EMPTY HOME): they are sent its rooms as rooms
  /// outside homes are, and at MOVE-IN sent them again with it set. When it is set,
  /// target_centidegrees, target_change, effective_target_centidegrees, overrides_mode,
  /// mode_space_id, measured_centidegrees, measured_by, condition, lock_device_controls,
  /// inner_limits, outer_limit_clamp, outer_limits_coverage, outer_bound_device_ids and
  /// resident_sensors_configured are all left unset, and sensor_ids leaves out sensors a
  /// resident owns.
  ///
  /// Unset because withheld, not because unknown: an app must not render them as NO_TARGET or
  /// a lost sensor. A withheld room is sent again only when something that IS sent changes,
  /// so that the timing of an update does not give away what was withheld. Its outer limits
  /// and the sensors service may see are still sent, since setting a room up is service work.
  /// Its climate over time is available to service only as an ApartmentClimateSummary.
  ///
  /// explanations, target_held_until, planning, the comfort band, the comfort preferences
  /// (comfort_preference, home_comfort_preference), setback_floor and warm_up_lead_minutes are
  /// withheld in the same way.
  @$pb.TagNumber(15)
  $core.bool get stateWithheld => $_getBF(14);
  @$pb.TagNumber(15)
  set stateWithheld($core.bool value) => $_setBool(14, value);
  @$pb.TagNumber(15)
  $core.bool hasStateWithheld() => $_has(14);
  @$pb.TagNumber(15)
  void clearStateWithheld() => $_clearField(15);

  /// Why the room is being held where it is, when that differs from simply holding its
  /// target: a plan heating ahead of an expensive hour, the heat source busy with hot water,
  /// a floor zone held back. Most significant first. An app that shows one shows the first
  /// it can show: a kind and subject it knows, a pair that kind lists, and not past its
  /// ends_at. Empty: nothing beyond the target and condition needs explaining.
  ///
  /// A window, a lost sensor and the rest of RoomClimateCondition are told by condition and
  /// never repeated here — CLIMATE_EXPLANATION_KIND_WINDOW_OPEN tells what heating does about
  /// an open window, not that it is open; a target a person set is told by target_change and
  /// target_held_until; whether the room is planned for at all is told by planning — one
  /// fact, one place.
  ///
  /// Sent with the room, so a replaced room replaces its list: an explanation absent from
  /// the latest RoomClimate no longer holds.
  @$pb.TagNumber(16)
  $pb.PbList<ClimateExplanation> get explanations => $_getList(15);

  /// When a target a person set will next be moved by the gateway on its own — a schedule
  /// step, a plan taking over again. Unset: it holds until somebody changes it. Told so that
  /// a person is not surprised when their change ends. Unset whenever target_change is
  /// withheld from the recipient, for the same reasons: it describes the same change.
  @$pb.TagNumber(17)
  $0.Timestamp get targetHeldUntil => $_getN(16);
  @$pb.TagNumber(17)
  set targetHeldUntil($0.Timestamp value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasTargetHeldUntil() => $_has(16);
  @$pb.TagNumber(17)
  void clearTargetHeldUntil() => $_clearField(17);
  @$pb.TagNumber(17)
  $0.Timestamp ensureTargetHeldUntil() => $_ensure(16);

  /// Whether a plan steers the room. See RoomPlanning.
  @$pb.TagNumber(18)
  RoomPlanning get planning => $_getN(17);
  @$pb.TagNumber(18)
  set planning(RoomPlanning value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasPlanning() => $_has(17);
  @$pb.TagNumber(18)
  void clearPlanning() => $_clearField(18);

  /// The comfort band in force, in centidegrees: the lowest and highest a plan or a price rule
  /// (heating.v1.PriceRule) may hold the room at while it heats ahead, coasts or saves on dear
  /// energy, and what a price rule judges the room by, ending a block early where the room falls
  /// below it (heating.v1.HEAT_BLOCK_END_ROOM_BELOW_BAND). Worked out from the room's comfort
  /// preference around its effective target, as ComfortPreference (THE BAND) says. Both set or
  /// neither, low no higher than high, and within the inner limits where those are set; at the
  /// outputs the outer limits bind, a plan holds within them too (OuterRoomLimits, HELD). Absent:
  /// no band — the room has no effective target — and a plan holds the room at its target —
  /// never 0 °C; or the recipient is not told it (held_by_shared_floor_zone).
  @$pb.TagNumber(19)
  $core.int get comfortBandLowCentidegrees => $_getIZ(18);
  @$pb.TagNumber(19)
  set comfortBandLowCentidegrees($core.int value) =>
      $_setSignedInt32(18, value);
  @$pb.TagNumber(19)
  $core.bool hasComfortBandLowCentidegrees() => $_has(18);
  @$pb.TagNumber(19)
  void clearComfortBandLowCentidegrees() => $_clearField(19);

  @$pb.TagNumber(20)
  $core.int get comfortBandHighCentidegrees => $_getIZ(19);
  @$pb.TagNumber(20)
  set comfortBandHighCentidegrees($core.int value) =>
      $_setSignedInt32(19, value);
  @$pb.TagNumber(20)
  $core.bool hasComfortBandHighCentidegrees() => $_has(19);
  @$pb.TagNumber(20)
  void clearComfortBandHighCentidegrees() => $_clearField(20);

  /// The room's outer limits, each bound with who set it and when (OuterRoomLimits). Sent to
  /// whoever is sent the room, service included and with state_withheld too: they are the
  /// building's, and setting them is service work. In a home, as read within the building's home
  /// bounds (OuterRoomLimits, HOME BOUNDS): what is in force, and what the outputs they bind are
  /// held at.
  ///
  /// Always set by a gateway that keeps outer limits: an empty OuterRoomLimits where the room
  /// has none. Unset only from a gateway that predates them, which keeps min and max alone: an
  /// app reads unset so, and offers only min and max, through ConfigureRoomClimate.limits,
  /// rather than an editor whose away minimum and move-in target that gateway would drop.
  @$pb.TagNumber(21)
  OuterRoomLimits get outerLimits => $_getN(20);
  @$pb.TagNumber(21)
  set outerLimits(OuterRoomLimits value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasOuterLimits() => $_has(20);
  @$pb.TagNumber(21)
  void clearOuterLimits() => $_clearField(21);
  @$pb.TagNumber(21)
  OuterRoomLimits ensureOuterLimits() => $_ensure(20);

  /// The household's limits (InnerRoomLimits). Sent to the home's residents only, and never with
  /// state_withheld. Unset: none, or a room outside homes.
  @$pb.TagNumber(22)
  InnerRoomLimits get innerLimits => $_getN(21);
  @$pb.TagNumber(22)
  set innerLimits(InnerRoomLimits value) => $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasInnerLimits() => $_has(21);
  @$pb.TagNumber(22)
  void clearInnerLimits() => $_clearField(22);
  @$pb.TagNumber(22)
  InnerRoomLimits ensureInnerLimits() => $_ensure(21);

  /// Set while an outer bound holds the outputs it binds away from where the room would be held
  /// without it — the household's target, its inner limits or its mode's setback — so the
  /// household is told which bound does it, and from outer_limits the role behind it and since
  /// when. Gone once nothing is clamped. Sent as outer_limits_coverage is.
  @$pb.TagNumber(23)
  OuterLimitClamp get outerLimitClamp => $_getN(22);
  @$pb.TagNumber(23)
  set outerLimitClamp(OuterLimitClamp value) => $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasOuterLimitClamp() => $_has(22);
  @$pb.TagNumber(23)
  void clearOuterLimitClamp() => $_clearField(23);
  @$pb.TagNumber(23)
  OuterLimitClamp ensureOuterLimitClamp() => $_ensure(22);

  /// How many of the room's heating outputs the outer limits bind, so that an app shows the
  /// building's bounds where they apply and not where they do not. In a home, sent to its
  /// residents only: to anyone else it would tell whether the room holds a device a resident
  /// owns. The exception is a home that stands empty (webrtc.v1 household.proto, EMPTY HOME):
  /// its property owner and gateway administrators are sent its rooms as rooms outside homes
  /// are, this included, as no household's device or setting is left in it. Outside homes, sent
  /// to whoever is sent the room, judged over the outputs of devices the recipient sees, so
  /// that a device hidden from them changes nothing they are sent.
  @$pb.TagNumber(24)
  OuterLimitsCoverage get outerLimitsCoverage => $_getN(23);
  @$pb.TagNumber(24)
  set outerLimitsCoverage(OuterLimitsCoverage value) => $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasOuterLimitsCoverage() => $_has(23);
  @$pb.TagNumber(24)
  void clearOuterLimitsCoverage() => $_clearField(24);

  /// The devices in the room with a heating output the outer limits bind
  /// (OuterRoomLimits, WHAT THEY BIND), so that an app marks a device's own limit settings as
  /// governed by them only where they are. Sent as outer_limits_coverage is, and judged over the
  /// same devices: outside homes, only devices the recipient sees are listed. Empty under
  /// coverage NONE or UNSPECIFIED; under ALL, every heating device in the room the recipient
  /// sees is in it; under SOME, some are.
  @$pb.TagNumber(25)
  $pb.PbList<$1.DeviceId> get outerBoundDeviceIds => $_getList(24);

  /// The room's own comfort preference (ComfortPreference), set with
  /// webrtc.v1.SetComfortPreference. Unset: the room has none of its own, and follows its home's
  /// (home_comfort_preference). Sent to the home's residents only, never with state_withheld;
  /// unset to anyone else, and on a room outside homes, which has none.
  @$pb.TagNumber(26)
  ComfortPreference get comfortPreference => $_getN(25);
  @$pb.TagNumber(26)
  set comfortPreference(ComfortPreference value) => $_setField(26, value);
  @$pb.TagNumber(26)
  $core.bool hasComfortPreference() => $_has(25);
  @$pb.TagNumber(26)
  void clearComfortPreference() => $_clearField(26);
  @$pb.TagNumber(26)
  ComfortPreference ensureComfortPreference() => $_ensure(25);

  /// The comfort preference of the home the room is in, sent with each of its rooms so that one
  /// RoomClimate says what the room follows; a change to it sends every room of the home again
  /// (webrtc.v1.RoomClimateChanged). Sent to the home's residents only, as comfort_preference is.
  ///
  /// Always set to them by a gateway that keeps comfort preferences: the default
  /// (ComfortPreference, PRESETS) where the household has chosen none. Unset to a resident only
  /// from a gateway that predates comfort preferences: an app reads unset so, shows the band in
  /// force (comfort_band_low_centidegrees, comfort_band_high_centidegrees) alone, and offers no
  /// choice of preference, since that gateway would refuse it.
  @$pb.TagNumber(27)
  ComfortPreference get homeComfortPreference => $_getN(26);
  @$pb.TagNumber(27)
  set homeComfortPreference(ComfortPreference value) => $_setField(27, value);
  @$pb.TagNumber(27)
  $core.bool hasHomeComfortPreference() => $_has(26);
  @$pb.TagNumber(27)
  void clearHomeComfortPreference() => $_clearField(27);
  @$pb.TagNumber(27)
  ComfortPreference ensureHomeComfortPreference() => $_ensure(26);

  /// The building's bounds on the rooms of every home in it (BuildingLimits; OuterRoomLimits,
  /// HOME BOUNDS), so that the household is told the bound its room's outer limits are read
  /// within, and the role that set it and when, never a name. Set on a room in a home while the
  /// building has them, and sent to whoever is sent the room, service included and with
  /// state_withheld too: they are the building's policy, the same for every home, and tell
  /// nothing of this one. Unset: the building has none, or the room is outside homes, where the
  /// outer limits are the room's own.
  ///
  /// outer_limits is already sent as read within them, so an app that predates this field shows
  /// the limits in force, stamped with the role that set the home bound where that is what holds.
  @$pb.TagNumber(28)
  BuildingLimits get homeBounds => $_getN(27);
  @$pb.TagNumber(28)
  set homeBounds(BuildingLimits value) => $_setField(28, value);
  @$pb.TagNumber(28)
  $core.bool hasHomeBounds() => $_has(27);
  @$pb.TagNumber(28)
  void clearHomeBounds() => $_clearField(28);
  @$pb.TagNumber(28)
  BuildingLimits ensureHomeBounds() => $_ensure(27);

  /// Where any setback would stop in this room, and why (SetbackFloor), whether or not a mode is
  /// on. Unset: no floor — the room's heat source does not draw its exhaust air — or a gateway
  /// that predates this field. An app tells the two apart by warm_up_lead_minutes, which a
  /// gateway that sends this field sets on every room it holds a target for, and words a sheet
  /// for an older gateway as a possibility rather than a claim.
  ///
  /// In a home, sent to its residents only, and never with state_withheld: never to a recipient
  /// under a commissioning grant, service, the property owner or a gateway administrator, an
  /// empty home included. Outside homes, to whoever is sent the room's climate, as its
  /// explanations are (ClimateExplanationKind, VISIBILITY): there it tells of no household.
  @$pb.TagNumber(29)
  SetbackFloor get setbackFloor => $_getN(28);
  @$pb.TagNumber(29)
  set setbackFloor(SetbackFloor value) => $_setField(29, value);
  @$pb.TagNumber(29)
  $core.bool hasSetbackFloor() => $_has(28);
  @$pb.TagNumber(29)
  void clearSetbackFloor() => $_clearField(29);
  @$pb.TagNumber(29)
  SetbackFloor ensureSetbackFloor() => $_ensure(28);

  /// How long the room takes to get back to its target, in minutes, as planned: the lead its
  /// warm-up starts by. While a setback holds it: from where it is held, by its depth and its
  /// slowest heating emitter. Otherwise: the shortest, by that emitter alone. A room that warms
  /// up together with others — an open plan, rooms on one floor zone — starts with the slowest
  /// of them, so it is given that group's lead, the longest of theirs, not its own. Unset: the
  /// room has no target, or a gateway that predates this field.
  ///
  /// Sent as setback_floor is: in a home, to its residents only, since by its depth it tells
  /// whether the home is set back; outside homes, to whoever is sent the room's climate.
  @$pb.TagNumber(30)
  $core.int get warmUpLeadMinutes => $_getIZ(29);
  @$pb.TagNumber(30)
  set warmUpLeadMinutes($core.int value) => $_setUnsignedInt32(29, value);
  @$pb.TagNumber(30)
  $core.bool hasWarmUpLeadMinutes() => $_has(29);
  @$pb.TagNumber(30)
  void clearWarmUpLeadMinutes() => $_clearField(30);

  /// Set where the room is heated alone by a floor zone steered from a room in another home.
  /// effective_target_centidegrees is then that zone's chosen target, not what it is held at:
  /// no setback of the other home (a ClimateMode on it, or its vacancy setback) is told by it,
  /// and the zone's explanations are not sent (ClimateExplanation.subject FLOOR_ZONE), nor is
  /// the room told that the other home's window paused the zone (WINDOW_OPEN). The room's
  /// temperature still follows the zone.
  ///
  /// Where the other home has no target any longer, its settings cleared at a handover or
  /// when its rooms are filed elsewhere, effective_target_centidegrees stays the last target
  /// that home chose for the zone until it chooses a new one: the gateway keeps it, across a
  /// restart too. The room holds no target (ROOM_CLIMATE_CONDITION_NO_TARGET) only where that
  /// home has chosen none since the zone was first told to the room.
  ///
  /// WHO IS TOLD THE TARGET. effective_target_centidegrees and the comfort band worked out
  /// around it (comfort_band_low_centidegrees, comfort_band_high_centidegrees) are what the
  /// other household chose, so they are sent only to the residents of the room's own home, and
  /// for a room outside homes to no one. To any other recipient — the property owner, a gateway
  /// administrator or a technician, a resident of a common area, a resident of the home steering
  /// the zone — they are left unset however the room is held: not told to this recipient, and an
  /// app MUST NOT show the room as having no target, or as holding nothing, for want of them.
  /// Only ROOM_CLIMATE_CONDITION_NO_TARGET says that there is no target; condition is sent to
  /// every recipient this field is sent to. Nor is such a recipient sent the room again because
  /// that target changed, so that the timing of an update does not give it away.
  ///
  /// This field changes only with the heating layout and where the rooms are filed, never with
  /// the other home's state. It is sent to whoever is sent the room, told its effective target
  /// or not, and set whether or not the room holds one. Never sent with state_withheld. Unset:
  /// no such zone heats it, or a gateway that predates this field.
  @$pb.TagNumber(31)
  $core.bool get heldBySharedFloorZone => $_getBF(30);
  @$pb.TagNumber(31)
  set heldBySharedFloorZone($core.bool value) => $_setBool(30, value);
  @$pb.TagNumber(31)
  $core.bool hasHeldBySharedFloorZone() => $_has(30);
  @$pb.TagNumber(31)
  void clearHeldBySharedFloorZone() => $_clearField(31);

  /// Whether the residents' part of sensor_ids is an order the household chose
  /// (webrtc.v1.SetResidentSensors), rather than filing order. While it is, only the sensors
  /// chosen are in sensor_ids, which may be none of the residents' own, and one filed in the
  /// room or claimed by a resident later is not added.
  ///
  /// A chosen sensor that no resident of the home owns any longer leaves the order for good; one
  /// filed elsewhere is passed over until it is filed back. While every sensor chosen has left or
  /// is passed over, filing order applies and this is false; the order applies again, and this is
  /// true, once one passed over is filed back. An order that chose none is not such an order: it
  /// stays, and this stays true, until SetResidentSensors changes it.
  ///
  /// An order a gateway holds from before SetResidentSensors that names residents' own sensors
  /// still puts those ahead of the residents' other sensors, leaving none out, and this is false.
  /// The first SetResidentSensors of the room ends it, one that goes back to filing order
  /// included.
  ///
  /// Told to every resident of the home the room is in, household admins or not, so that whoever
  /// owns a sensor left out can see it; never to anyone else. Unset otherwise, outside homes, and
  /// from a gateway that does not know SetResidentSensors: a client offers it only where this is
  /// set, true or false, and to the home's household admins.
  @$pb.TagNumber(32)
  $core.bool get residentSensorsConfigured => $_getBF(31);
  @$pb.TagNumber(32)
  set residentSensorsConfigured($core.bool value) => $_setBool(31, value);
  @$pb.TagNumber(32)
  $core.bool hasResidentSensorsConfigured() => $_has(31);
  @$pb.TagNumber(32)
  void clearResidentSensorsConfigured() => $_clearField(32);
}

/// One bound of a room's outer limits, with who set it and when. Shown to the household as the
/// role and the time, never a name: "building administrator, since …".
class OuterLimit extends $pb.GeneratedMessage {
  factory OuterLimit({
    $core.int? centidegrees,
    $2.Role? setByRole,
    $0.Timestamp? setAt,
  }) {
    final result = create();
    if (centidegrees != null) result.centidegrees = centidegrees;
    if (setByRole != null) result.setByRole = setByRole;
    if (setAt != null) result.setAt = setAt;
    return result;
  }

  OuterLimit._();

  factory OuterLimit.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory OuterLimit.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OuterLimit',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..a<$core.int>(
        1, _omitFieldNames ? '' : 'centidegrees', $pb.PbFieldType.OS3)
    ..e<$2.Role>(2, _omitFieldNames ? '' : 'setByRole', $pb.PbFieldType.OE,
        defaultOrMaker: $2.Role.ROLE_UNSPECIFIED,
        valueOf: $2.Role.valueOf,
        enumValues: $2.Role.values)
    ..aOM<$0.Timestamp>(3, _omitFieldNames ? '' : 'setAt',
        subBuilder: $0.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OuterLimit clone() => OuterLimit()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OuterLimit copyWith(void Function(OuterLimit) updates) =>
      super.copyWith((message) => updates(message as OuterLimit)) as OuterLimit;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OuterLimit create() => OuterLimit._();
  @$core.override
  OuterLimit createEmptyInstance() => create();
  static $pb.PbList<OuterLimit> createRepeated() => $pb.PbList<OuterLimit>();
  @$core.pragma('dart2js:noInline')
  static OuterLimit getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OuterLimit>(create);
  static OuterLimit? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get centidegrees => $_getIZ(0);
  @$pb.TagNumber(1)
  set centidegrees($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCentidegrees() => $_has(0);
  @$pb.TagNumber(1)
  void clearCentidegrees() => $_clearField(1);

  /// The role its setter acted in (webrtc.v1.ConfigureRoomClimate): ROLE_PROPERTY_OWNER where
  /// they hold it, else ROLE_GATEWAY_ADMIN, else ROLE_TECHNICIAN. In a home, a bound an
  /// installer set under a commissioning grant has it unset to anyone but the home's residents:
  /// staff are shown its value and set_at alone, so the stamp tells them nothing of when the
  /// household let an installer in. An app shows an unset role as not stated. A room's bound read
  /// as the building's home bound carries that bound's stamp (OuterRoomLimits, HOME BOUNDS).
  @$pb.TagNumber(2)
  $2.Role get setByRole => $_getN(1);
  @$pb.TagNumber(2)
  set setByRole($2.Role value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSetByRole() => $_has(1);
  @$pb.TagNumber(2)
  void clearSetByRole() => $_clearField(2);

  /// When the bound was last given a new value. Always sent, also when it dates from before the
  /// recipient's residency: it records an act of the building's, and nothing of a household.
  @$pb.TagNumber(3)
  $0.Timestamp get setAt => $_getN(2);
  @$pb.TagNumber(3)
  set setAt($0.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSetAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearSetAt() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Timestamp ensureSetAt() => $_ensure(2);
}

/// A room's outer limits: the building's bounds on the heating it owns, set by the parties
/// webrtc.v1.ConfigureRoomClimate names. Every bound is optional: a building where each home
/// pays its own heating may set floors only.
///
/// WHAT THEY BIND. The asset owner decides whether they can bind a device, and the
/// organisation whether to use them. They bind an output only on one of the building's own
/// devices (common.v1.DeviceOwnershipType COMPANY) whose asset owner is the organisation, or
/// that has none recorded (common.v1.AssetOwner); never a household's asset, nor a device a
/// person owns outright. The clamp is applied per output, by its device's owner: in a room with
/// a valve the organisation owns and a heater a resident owns, the valve is held within the
/// outer limits and the heater at the room's target. So they bind outputs, never the room: the
/// room's target and its inner limits are the household's, are not rewritten when an outer bound
/// moves, and hold again at those outputs once it moves back out.
///
/// HELD. What an output is held at is worked out in this order, each step clamping the one
/// before:
///   1. the room's target, or while a mode (ClimateMode) sets the room back its setback;
///   2. the inner limits (InnerRoomLimits): the maximum always, the minimum — the household's
///      everyday floor — only while no mode sets the room back;
///   3. at an output the outer limits bind: [min, max] while no mode sets the room back, and
///      [AWAY FLOOR, max] while one does; during the vacancy setback (webrtc.v1 household.proto,
///      VACANCY), the AWAY FLOOR itself;
///   4. an installer's equipment-safety limits — a floor's surface maximum, a supply cap
///      (commissioning.v1) — which neither tier of comfort limits widens.
/// So where an inner bound and an outer bound disagree the outer one wins, and the household's
/// range at those outputs is always inside the building's; outputs the outer limits do not bind
/// stop at step 2. The AWAY FLOOR is away_min, or min where away_min is unset: kept apart from
/// min so that a household going away may set back below its everyday floor but never below what
/// the building needs — frost, damp, heat drawn from neighbours. With neither set, a room has no
/// away floor, and no vacancy setback.
///
/// DEVICE LIMITS. Where the gateway writes a room's outer limits into a device's own setpoint
/// limits (Matter Min/MaxHeatSetpointLimit), so that a knob stops at them, it writes them only
/// to devices they bind (WHAT THEY BIND), and writes the AWAY FLOOR as the minimum and max as
/// the maximum, each only where set: a device holding min as its own minimum would refuse the
/// setbacks of step 3. Outside a setback the gateway holds min itself: a change made by hand at
/// such a device below min is adopted as the room's target as it was made, within the inner
/// limits and never clamped by the outer ones, while the device's output is held at min and min
/// is written back to it. Into a device the outer limits do not bind that holds room limits
/// written before, it writes the device's defaults back, queued and retried as the wipe's device
/// writes are (webrtc.v1 household.proto, WIPE).
///
/// HOME BOUNDS. In a home — a room under an apartment — the building's bounds on every home's
/// rooms (RoomClimate.home_bounds; webrtc.v1 management.proto, BUILDING ROOM LIMITS) fence the
/// room's own outer limits. The room keeps its own as they were set, and everything that reads
/// them reads them held within the home bounds: HELD, the AWAY FLOOR, DEVICE LIMITS, the vacancy
/// setback and MOVE-IN (webrtc.v1 household.proto), the comfort band's FLOOR
/// (ComfortPreference, THE BAND), and the outer_limits a recipient is sent:
///   * min and max are each read clamped into [home min, home max], and one unset is read as the
///     home bound on its side where that is set;
///   * away_min and move_in_target are each read clamped into [home min, home max]; one unset
///     stays unset, so the AWAY FLOOR is away_min as read or, where unset, min as read.
/// Clamping keeps the order the room's own limits have, so its limits as read are in order too,
/// with one addition: an away_min is never read above the min as read, so a room with no own min
/// and an own away_min above the home min reads its AWAY FLOOR at that min, never above the
/// everyday floor.
/// A bound read as a home bound carries that bound's stamp (OuterLimit), and min, read as the
/// home min or down to the home max, the home bounds' acceptance of the threshold
/// (BuildingLimits.min_accepted_threshold_centidegrees) in place of its own. The home bounds bind what the outer limits bind and nothing more (WHAT
/// THEY BIND): a household's own devices stay outside them.
///
/// The household's inner limits (InnerRoomLimits) are read within the outer limits as read, as
/// they are when the outer limits change: stored as set, never rewritten, and held within them at
/// the outputs the outer limits bind, the outer bound winning where the two disagree (HELD,
/// steps 2 and 3). So no output the home bounds bind is held from an inner max above the home max
/// or an inner min below the home min; an output they do not bind stops at step 2, as before.
///
/// Nothing of the room is rewritten when the home bounds move. Tightened, a room's own bounds
/// outside them stay as they were set, and are held within them; loosened or cleared, the room's
/// own come back into force as they stand, and a room with none has none again. A room's own
/// bound set outside the home bounds is accepted as it is (webrtc.v1.ConfigureRoomClimate) and
/// read within them. Outside homes there are no home bounds: a room's outer limits there are its
/// own, set room by room or from the building's setting for common areas.
///
/// They stay with the home: a household handover wipes the inner limits, never these
/// (webrtc.v1 household.proto, WIPE).
class OuterRoomLimits extends $pb.GeneratedMessage {
  factory OuterRoomLimits({
    OuterLimit? min,
    OuterLimit? max,
    OuterLimit? awayMin,
    OuterLimit? moveInTarget,
    $core.int? minAcceptedThresholdCentidegrees,
  }) {
    final result = create();
    if (min != null) result.min = min;
    if (max != null) result.max = max;
    if (awayMin != null) result.awayMin = awayMin;
    if (moveInTarget != null) result.moveInTarget = moveInTarget;
    if (minAcceptedThresholdCentidegrees != null)
      result.minAcceptedThresholdCentidegrees =
          minAcceptedThresholdCentidegrees;
    return result;
  }

  OuterRoomLimits._();

  factory OuterRoomLimits.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory OuterRoomLimits.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OuterRoomLimits',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..aOM<OuterLimit>(1, _omitFieldNames ? '' : 'min',
        subBuilder: OuterLimit.create)
    ..aOM<OuterLimit>(2, _omitFieldNames ? '' : 'max',
        subBuilder: OuterLimit.create)
    ..aOM<OuterLimit>(3, _omitFieldNames ? '' : 'awayMin',
        subBuilder: OuterLimit.create)
    ..aOM<OuterLimit>(4, _omitFieldNames ? '' : 'moveInTarget',
        subBuilder: OuterLimit.create)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'minAcceptedThresholdCentidegrees',
        $pb.PbFieldType.OS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OuterRoomLimits clone() => OuterRoomLimits()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OuterRoomLimits copyWith(void Function(OuterRoomLimits) updates) =>
      super.copyWith((message) => updates(message as OuterRoomLimits))
          as OuterRoomLimits;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OuterRoomLimits create() => OuterRoomLimits._();
  @$core.override
  OuterRoomLimits createEmptyInstance() => create();
  static $pb.PbList<OuterRoomLimits> createRepeated() =>
      $pb.PbList<OuterRoomLimits>();
  @$core.pragma('dart2js:noInline')
  static OuterRoomLimits getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OuterRoomLimits>(create);
  static OuterRoomLimits? _defaultInstance;

  /// The normal minimum and maximum.
  @$pb.TagNumber(1)
  OuterLimit get min => $_getN(0);
  @$pb.TagNumber(1)
  set min(OuterLimit value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMin() => $_has(0);
  @$pb.TagNumber(1)
  void clearMin() => $_clearField(1);
  @$pb.TagNumber(1)
  OuterLimit ensureMin() => $_ensure(0);

  @$pb.TagNumber(2)
  OuterLimit get max => $_getN(1);
  @$pb.TagNumber(2)
  set max(OuterLimit value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMax() => $_has(1);
  @$pb.TagNumber(2)
  void clearMax() => $_clearField(2);
  @$pb.TagNumber(2)
  OuterLimit ensureMax() => $_ensure(1);

  /// The floor under a setback; see AWAY FLOOR above.
  @$pb.TagNumber(3)
  OuterLimit get awayMin => $_getN(2);
  @$pb.TagNumber(3)
  set awayMin(OuterLimit value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasAwayMin() => $_has(2);
  @$pb.TagNumber(3)
  void clearAwayMin() => $_clearField(3);
  @$pb.TagNumber(3)
  OuterLimit ensureAwayMin() => $_ensure(2);

  /// The target the room starts at when an empty home gains a resident (webrtc.v1
  /// household.proto, MOVE-IN). A start, never a limit, and a target like any other. Always
  /// within [min, max] where those are set (webrtc.v1.ConfigureRoomClimate, "limits_order").
  @$pb.TagNumber(4)
  OuterLimit get moveInTarget => $_getN(3);
  @$pb.TagNumber(4)
  set moveInTarget(OuterLimit value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasMoveInTarget() => $_has(3);
  @$pb.TagNumber(4)
  void clearMoveInTarget() => $_clearField(4);
  @$pb.TagNumber(4)
  OuterLimit ensureMoveInTarget() => $_ensure(3);

  /// Set while min was set below the gateway's public-health threshold: the threshold in force
  /// then, which min's setter explicitly accepted going below (ConfigureRoomClimate
  /// .accept_below_threshold). The acceptance is recorded with min's set_by_role and set_at.
  /// Unset while min is unset or was set at or above the threshold. A threshold changed later
  /// re-judges nothing already set.
  @$pb.TagNumber(5)
  $core.int get minAcceptedThresholdCentidegrees => $_getIZ(4);
  @$pb.TagNumber(5)
  set minAcceptedThresholdCentidegrees($core.int value) =>
      $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMinAcceptedThresholdCentidegrees() => $_has(4);
  @$pb.TagNumber(5)
  void clearMinAcceptedThresholdCentidegrees() => $_clearField(5);
}

/// One of a building's two room-limit settings, a minimum and a maximum, each optional (webrtc.v1
/// management.proto, BUILDING ROOM LIMITS): for the rooms of its homes, the hard outer bounds
/// their own outer limits are read within (OuterRoomLimits, HOME BOUNDS); for its common areas,
/// the outer limits a room outside homes is given when created, or when the setting is applied.
class BuildingLimits extends $pb.GeneratedMessage {
  factory BuildingLimits({
    OuterLimit? min,
    OuterLimit? max,
    $core.int? minAcceptedThresholdCentidegrees,
  }) {
    final result = create();
    if (min != null) result.min = min;
    if (max != null) result.max = max;
    if (minAcceptedThresholdCentidegrees != null)
      result.minAcceptedThresholdCentidegrees =
          minAcceptedThresholdCentidegrees;
    return result;
  }

  BuildingLimits._();

  factory BuildingLimits.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BuildingLimits.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BuildingLimits',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..aOM<OuterLimit>(1, _omitFieldNames ? '' : 'min',
        subBuilder: OuterLimit.create)
    ..aOM<OuterLimit>(2, _omitFieldNames ? '' : 'max',
        subBuilder: OuterLimit.create)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'minAcceptedThresholdCentidegrees',
        $pb.PbFieldType.OS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BuildingLimits clone() => BuildingLimits()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BuildingLimits copyWith(void Function(BuildingLimits) updates) =>
      super.copyWith((message) => updates(message as BuildingLimits))
          as BuildingLimits;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BuildingLimits create() => BuildingLimits._();
  @$core.override
  BuildingLimits createEmptyInstance() => create();
  static $pb.PbList<BuildingLimits> createRepeated() =>
      $pb.PbList<BuildingLimits>();
  @$core.pragma('dart2js:noInline')
  static BuildingLimits getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BuildingLimits>(create);
  static BuildingLimits? _defaultInstance;

  /// Each with the role that set it and when (OuterLimit): ROLE_PROPERTY_OWNER where its setter
  /// holds it, else ROLE_GATEWAY_ADMIN. Never a name.
  @$pb.TagNumber(1)
  OuterLimit get min => $_getN(0);
  @$pb.TagNumber(1)
  set min(OuterLimit value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMin() => $_has(0);
  @$pb.TagNumber(1)
  void clearMin() => $_clearField(1);
  @$pb.TagNumber(1)
  OuterLimit ensureMin() => $_ensure(0);

  @$pb.TagNumber(2)
  OuterLimit get max => $_getN(1);
  @$pb.TagNumber(2)
  set max(OuterLimit value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasMax() => $_has(1);
  @$pb.TagNumber(2)
  void clearMax() => $_clearField(2);
  @$pb.TagNumber(2)
  OuterLimit ensureMax() => $_ensure(1);

  /// As OuterRoomLimits.min_accepted_threshold_centidegrees, for this setting: set while its min,
  /// or its max, was set below the gateway's public-health threshold, the threshold in force then,
  /// which the setter explicitly accepted going below. A room's min that applying the setting
  /// moves down, or that the home bounds read down to their max, carries it.
  @$pb.TagNumber(3)
  $core.int get minAcceptedThresholdCentidegrees => $_getIZ(2);
  @$pb.TagNumber(3)
  set minAcceptedThresholdCentidegrees($core.int value) =>
      $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMinAcceptedThresholdCentidegrees() => $_has(2);
  @$pb.TagNumber(3)
  void clearMinAcceptedThresholdCentidegrees() => $_clearField(3);
}

/// A room's inner limits: the household's own minimum and maximum, set by the home's household
/// admins (webrtc.v1.SetInnerRoomLimits). They clamp the room's target, from the app or a knob
/// alike, and setting them clamps the target already set. They apply to every output in the
/// room, a household's own devices included, as OuterRoomLimits (HELD) orders them. Household
/// data: never told to anyone but the home's residents, and wiped at a handover (webrtc.v1
/// household.proto, WIPE). They belong to the room while it is in the home: cleared when it
/// leaves the home, or the space stops being an apartment, so an empty home's rooms hold none
/// and a move-in target meets none.
class InnerRoomLimits extends $pb.GeneratedMessage {
  factory InnerRoomLimits({
    $core.int? minCentidegrees,
    $core.int? maxCentidegrees,
  }) {
    final result = create();
    if (minCentidegrees != null) result.minCentidegrees = minCentidegrees;
    if (maxCentidegrees != null) result.maxCentidegrees = maxCentidegrees;
    return result;
  }

  InnerRoomLimits._();

  factory InnerRoomLimits.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory InnerRoomLimits.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'InnerRoomLimits',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..a<$core.int>(
        1, _omitFieldNames ? '' : 'minCentidegrees', $pb.PbFieldType.OS3)
    ..a<$core.int>(
        2, _omitFieldNames ? '' : 'maxCentidegrees', $pb.PbFieldType.OS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InnerRoomLimits clone() => InnerRoomLimits()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  InnerRoomLimits copyWith(void Function(InnerRoomLimits) updates) =>
      super.copyWith((message) => updates(message as InnerRoomLimits))
          as InnerRoomLimits;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static InnerRoomLimits create() => InnerRoomLimits._();
  @$core.override
  InnerRoomLimits createEmptyInstance() => create();
  static $pb.PbList<InnerRoomLimits> createRepeated() =>
      $pb.PbList<InnerRoomLimits>();
  @$core.pragma('dart2js:noInline')
  static InnerRoomLimits getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<InnerRoomLimits>(create);
  static InnerRoomLimits? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get minCentidegrees => $_getIZ(0);
  @$pb.TagNumber(1)
  set minCentidegrees($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMinCentidegrees() => $_has(0);
  @$pb.TagNumber(1)
  void clearMinCentidegrees() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get maxCentidegrees => $_getIZ(1);
  @$pb.TagNumber(2)
  set maxCentidegrees($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMaxCentidegrees() => $_has(1);
  @$pb.TagNumber(2)
  void clearMaxCentidegrees() => $_clearField(2);
}

/// A household's choice of how far a plan or a price rule (heating.v1.PriceRule) may move a room
/// away from its target to save: below_target_centidegrees under it and
/// above_target_centidegrees over it. Chosen for a home, and for any of its rooms
/// (webrtc.v1.SetComfortPreference): a room with a preference of its own follows it, and a room
/// without one follows its home's (RoomClimate.comfort_preference, home_comfort_preference).
/// Lowering a room below its target is the household's call: no plan or rule takes a room below
/// its target further than its household chose.
///
/// PRESETS. ECONOMY 150 below and 50 above; NORMAL 100 and 50; COMFORT 50 and 50; CUSTOM what
/// the household sets, below 0 to 500 and above 0 to 200. Until a household chooses for its home,
/// the home's preference is the default: preset UNSPECIFIED, 0 below and 50 above, so a plan may
/// heat a room ahead but never plans it below its target. A room outside homes has no
/// preference and takes the default's band. A preference for spaces outside homes, set by those
/// who govern them — the property owner and the gateway's administrators — is left room for: it
/// would come as fields and a request of its own in a later release, never by reusing these, and
/// a client reads a room outside homes sent with no preference as taking the default.
///
/// THE BAND. From the room's effective target E (RoomClimate.effective_target_centidegrees),
/// the band in force (RoomClimate.comfort_band_low_centidegrees, comfort_band_high_centidegrees)
/// is:
///   low  = E - below, raised to the FLOOR where it falls under it, and never above E;
///   high = E + above, lowered to the inner max (InnerRoomLimits) where that is set, and never
///          below low.
/// The FLOOR is the highest of those set of: the gateway's public-health threshold (its own
/// setting, webrtc.v1.ConfigureRoomClimate); the room's outer min (OuterRoomLimits.min), at every
/// output of the room, whether or not the outer limits bind it; and, while no mode sets the room
/// back, the inner min. So a custom band reaches as far below the target as the household sets,
/// and the gateway accepts it down to the public-health floor and never lower: below is taken up
/// to 500, and the low edge stops at the FLOOR whatever it says. An outer min accepted below the
/// threshold lets a target or a setback go there (OuterRoomLimits.min_accepted_threshold_centidegrees),
/// but never lowers the FLOOR, which is the highest of the three: never a plan saving on price. A room whose effective target is at or below the FLOOR has no band below it: low is E.
/// At the outputs the outer limits bind, a plan holds within them too (OuterRoomLimits, HELD).
///
/// A price rule in SHADOW (heating.v1.PRICE_RULE_MODE_SHADOW) judges by the same band, save that
/// it may score each day against other bands as well (heating.v1.ShadowSummary), so that a
/// household sees what a choice would save before it makes one: SHADOW drives nothing.
///
/// WHO. Set by any resident of the home, household admins included
/// (webrtc.v1.SetComfortPreference): a comfort setting, as a room's target is, which the household
/// admins' inner limits still fence (THE BAND). Told to its residents only: never to service, never under a commissioning grant (commissioning.v1, GRANTS),
/// and never to the property owner or the gateway administrators, the home empty or not. Household
/// data, as the inner limits are: wiped at a handover (webrtc.v1 household.proto, WIPE), and
/// belonging to the room, or the home, while it is one: a room's is cleared when it leaves the
/// home, and a home's when its space stops being an apartment.
class ComfortPreference extends $pb.GeneratedMessage {
  factory ComfortPreference({
    ComfortPreset? preset,
    $core.int? belowTargetCentidegrees,
    $core.int? aboveTargetCentidegrees,
  }) {
    final result = create();
    if (preset != null) result.preset = preset;
    if (belowTargetCentidegrees != null)
      result.belowTargetCentidegrees = belowTargetCentidegrees;
    if (aboveTargetCentidegrees != null)
      result.aboveTargetCentidegrees = aboveTargetCentidegrees;
    return result;
  }

  ComfortPreference._();

  factory ComfortPreference.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ComfortPreference.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ComfortPreference',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..e<ComfortPreset>(1, _omitFieldNames ? '' : 'preset', $pb.PbFieldType.OE,
        defaultOrMaker: ComfortPreset.COMFORT_PRESET_UNSPECIFIED,
        valueOf: ComfortPreset.valueOf,
        enumValues: ComfortPreset.values)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'belowTargetCentidegrees',
        $pb.PbFieldType.OU3)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'aboveTargetCentidegrees',
        $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComfortPreference clone() => ComfortPreference()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ComfortPreference copyWith(void Function(ComfortPreference) updates) =>
      super.copyWith((message) => updates(message as ComfortPreference))
          as ComfortPreference;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ComfortPreference create() => ComfortPreference._();
  @$core.override
  ComfortPreference createEmptyInstance() => create();
  static $pb.PbList<ComfortPreference> createRepeated() =>
      $pb.PbList<ComfortPreference>();
  @$core.pragma('dart2js:noInline')
  static ComfortPreference getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ComfortPreference>(create);
  static ComfortPreference? _defaultInstance;

  /// Which preset. UNSPECIFIED only as the default, in a preference the gateway sends.
  @$pb.TagNumber(1)
  ComfortPreset get preset => $_getN(0);
  @$pb.TagNumber(1)
  set preset(ComfortPreset value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPreset() => $_has(0);
  @$pb.TagNumber(1)
  void clearPreset() => $_clearField(1);

  /// In centidegrees. The gateway fills both for every preset, the default included, so that a
  /// client that does not know a preset still shows its band. In a request, read on CUSTOM only
  /// and ignored on any other preset, whose values are the preset's.
  @$pb.TagNumber(2)
  $core.int get belowTargetCentidegrees => $_getIZ(1);
  @$pb.TagNumber(2)
  set belowTargetCentidegrees($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBelowTargetCentidegrees() => $_has(1);
  @$pb.TagNumber(2)
  void clearBelowTargetCentidegrees() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get aboveTargetCentidegrees => $_getIZ(2);
  @$pb.TagNumber(3)
  set aboveTargetCentidegrees($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAboveTargetCentidegrees() => $_has(2);
  @$pb.TagNumber(3)
  void clearAboveTargetCentidegrees() => $_clearField(3);
}

/// An outer bound clamping a room (RoomClimate.outer_limit_clamp).
class OuterLimitClamp extends $pb.GeneratedMessage {
  factory OuterLimitClamp({
    OuterLimitKind? limit,
    $core.int? unclampedCentidegrees,
  }) {
    final result = create();
    if (limit != null) result.limit = limit;
    if (unclampedCentidegrees != null)
      result.unclampedCentidegrees = unclampedCentidegrees;
    return result;
  }

  OuterLimitClamp._();

  factory OuterLimitClamp.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory OuterLimitClamp.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OuterLimitClamp',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..e<OuterLimitKind>(1, _omitFieldNames ? '' : 'limit', $pb.PbFieldType.OE,
        defaultOrMaker: OuterLimitKind.OUTER_LIMIT_KIND_UNSPECIFIED,
        valueOf: OuterLimitKind.valueOf,
        enumValues: OuterLimitKind.values)
    ..a<$core.int>(
        2, _omitFieldNames ? '' : 'unclampedCentidegrees', $pb.PbFieldType.OS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OuterLimitClamp clone() => OuterLimitClamp()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OuterLimitClamp copyWith(void Function(OuterLimitClamp) updates) =>
      super.copyWith((message) => updates(message as OuterLimitClamp))
          as OuterLimitClamp;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OuterLimitClamp create() => OuterLimitClamp._();
  @$core.override
  OuterLimitClamp createEmptyInstance() => create();
  static $pb.PbList<OuterLimitClamp> createRepeated() =>
      $pb.PbList<OuterLimitClamp>();
  @$core.pragma('dart2js:noInline')
  static OuterLimitClamp getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OuterLimitClamp>(create);
  static OuterLimitClamp? _defaultInstance;

  /// Which bound. An app that does not know the value shows that the building's limits clamp the
  /// room, without naming one.
  @$pb.TagNumber(1)
  OuterLimitKind get limit => $_getN(0);
  @$pb.TagNumber(1)
  set limit(OuterLimitKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasLimit() => $_has(0);
  @$pb.TagNumber(1)
  void clearLimit() => $_clearField(1);

  /// Where the room would be held without it, in centidegrees: where outputs the outer limits do
  /// not bind are held. effective_target_centidegrees is where those they bind are.
  @$pb.TagNumber(2)
  $core.int get unclampedCentidegrees => $_getIZ(1);
  @$pb.TagNumber(2)
  set unclampedCentidegrees($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasUnclampedCentidegrees() => $_has(1);
  @$pb.TagNumber(2)
  void clearUnclampedCentidegrees() => $_clearField(2);
}

/// Where any setback would stop in a room (RoomClimate.setback_floor): a fact about the house,
/// the same whether or not a mode is on, so that a household is told before it sets one.
class SetbackFloor extends $pb.GeneratedMessage {
  factory SetbackFloor({
    $core.int? centidegrees,
    ClimateExplanationKind? kind,
    $core.int? exhaustAirLimitCentidegrees,
  }) {
    final result = create();
    if (centidegrees != null) result.centidegrees = centidegrees;
    if (kind != null) result.kind = kind;
    if (exhaustAirLimitCentidegrees != null)
      result.exhaustAirLimitCentidegrees = exhaustAirLimitCentidegrees;
    return result;
  }

  SetbackFloor._();

  factory SetbackFloor.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetbackFloor.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetbackFloor',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..a<$core.int>(
        1, _omitFieldNames ? '' : 'centidegrees', $pb.PbFieldType.OS3)
    ..e<ClimateExplanationKind>(
        2, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker:
            ClimateExplanationKind.CLIMATE_EXPLANATION_KIND_UNSPECIFIED,
        valueOf: ClimateExplanationKind.valueOf,
        enumValues: ClimateExplanationKind.values)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'exhaustAirLimitCentidegrees',
        $pb.PbFieldType.OS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetbackFloor clone() => SetbackFloor()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetbackFloor copyWith(void Function(SetbackFloor) updates) =>
      super.copyWith((message) => updates(message as SetbackFloor))
          as SetbackFloor;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetbackFloor create() => SetbackFloor._();
  @$core.override
  SetbackFloor createEmptyInstance() => create();
  static $pb.PbList<SetbackFloor> createRepeated() =>
      $pb.PbList<SetbackFloor>();
  @$core.pragma('dart2js:noInline')
  static SetbackFloor getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetbackFloor>(create);
  static SetbackFloor? _defaultInstance;

  /// The lowest a setback holds the room at, in centidegrees. A room whose own target is below it
  /// is held at its target instead.
  @$pb.TagNumber(1)
  $core.int get centidegrees => $_getIZ(0);
  @$pb.TagNumber(1)
  set centidegrees($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCentidegrees() => $_has(0);
  @$pb.TagNumber(1)
  void clearCentidegrees() => $_clearField(1);

  /// Why: SETBACK_FLOOR_HEAT_SOURCE or SETBACK_FLOOR_SHARED_HEAT_SOURCE, chosen as for the room's
  /// explanations. An app that does not know the kind says that the heat source needs the room
  /// kept warmer, without saying more.
  @$pb.TagNumber(2)
  ClimateExplanationKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind(ClimateExplanationKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  /// The exhaust-air temperature below which the heat source stops, in centidegrees, as the
  /// gateway holds it for that kind of heat source. Unset where it is not known: an app then
  /// words the limit without a figure, and never works one out from centidegrees, which lies a
  /// margin above it.
  @$pb.TagNumber(3)
  $core.int get exhaustAirLimitCentidegrees => $_getIZ(2);
  @$pb.TagNumber(3)
  set exhaustAirLimitCentidegrees($core.int value) =>
      $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasExhaustAirLimitCentidegrees() => $_has(2);
  @$pb.TagNumber(3)
  void clearExhaustAirLimitCentidegrees() => $_clearField(3);
}

/// One reason a room, or a part of its heating, is where it is.
class ClimateExplanation extends $pb.GeneratedMessage {
  factory ClimateExplanation({
    ClimateExplanationKind? kind,
    ClimateExplanationSubject? subject,
    $0.Timestamp? endsAt,
    $0.Timestamp? startedAt,
    $core.int? sharePermille,
  }) {
    final result = create();
    if (kind != null) result.kind = kind;
    if (subject != null) result.subject = subject;
    if (endsAt != null) result.endsAt = endsAt;
    if (startedAt != null) result.startedAt = startedAt;
    if (sharePermille != null) result.sharePermille = sharePermille;
    return result;
  }

  ClimateExplanation._();

  factory ClimateExplanation.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ClimateExplanation.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClimateExplanation',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..e<ClimateExplanationKind>(
        1, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker:
            ClimateExplanationKind.CLIMATE_EXPLANATION_KIND_UNSPECIFIED,
        valueOf: ClimateExplanationKind.valueOf,
        enumValues: ClimateExplanationKind.values)
    ..e<ClimateExplanationSubject>(
        2, _omitFieldNames ? '' : 'subject', $pb.PbFieldType.OE,
        defaultOrMaker:
            ClimateExplanationSubject.CLIMATE_EXPLANATION_SUBJECT_UNSPECIFIED,
        valueOf: ClimateExplanationSubject.valueOf,
        enumValues: ClimateExplanationSubject.values)
    ..aOM<$0.Timestamp>(3, _omitFieldNames ? '' : 'endsAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(4, _omitFieldNames ? '' : 'startedAt',
        subBuilder: $0.Timestamp.create)
    ..a<$core.int>(
        5, _omitFieldNames ? '' : 'sharePermille', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClimateExplanation clone() => ClimateExplanation()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClimateExplanation copyWith(void Function(ClimateExplanation) updates) =>
      super.copyWith((message) => updates(message as ClimateExplanation))
          as ClimateExplanation;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ClimateExplanation create() => ClimateExplanation._();
  @$core.override
  ClimateExplanation createEmptyInstance() => create();
  static $pb.PbList<ClimateExplanation> createRepeated() =>
      $pb.PbList<ClimateExplanation>();
  @$core.pragma('dart2js:noInline')
  static ClimateExplanation getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClimateExplanation>(create);
  static ClimateExplanation? _defaultInstance;

  /// An app shows nothing for a kind it does not know, rather than guessing: a kind added
  /// later reaches an older app as nothing.
  @$pb.TagNumber(1)
  ClimateExplanationKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(ClimateExplanationKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  /// What the cause acts on. The gateway always sets it. An app shows nothing for an
  /// explanation whose subject is unspecified or unknown to it, rather than presenting it
  /// as the room's.
  @$pb.TagNumber(2)
  ClimateExplanationSubject get subject => $_getN(1);
  @$pb.TagNumber(2)
  set subject(ClimateExplanationSubject value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSubject() => $_has(1);
  @$pb.TagNumber(2)
  void clearSubject() => $_clearField(2);

  /// When the explanation stops holding. Unset: while the room's latest RoomClimate carries
  /// it. An app MUST NOT show an explanation past its ends_at, also while it cannot reach
  /// the gateway, and while it cannot reach the gateway it shows none without an ends_at:
  /// an explanation that outlives its window is a claim about the room nobody is making any
  /// more. An explanation that holds because of a leased write ends no later than that
  /// lease, after which the output is back at its lapse value whatever the gateway does.
  @$pb.TagNumber(3)
  $0.Timestamp get endsAt => $_getN(2);
  @$pb.TagNumber(3)
  set endsAt($0.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasEndsAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearEndsAt() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Timestamp ensureEndsAt() => $_ensure(2);

  /// When the cause began holding, as the gateway saw it. Set on every explanation the gateway
  /// sends; unset only from a gateway that predates this field. A cause that ends and starts
  /// again begins anew. A TIME_SHARE explanation gives when the zone was first heated by share
  /// without a break, not the current cycle's start: a cycle under another kind breaks it. A
  /// gateway restart begins any cause anew, unless the gateway kept when it started.
  @$pb.TagNumber(4)
  $0.Timestamp get startedAt => $_getN(3);
  @$pb.TagNumber(4)
  set startedAt($0.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasStartedAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartedAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Timestamp ensureStartedAt() => $_ensure(3);

  /// The share of the control cycle the zone is heated, in thousandths, 0 to 1000. Meaningful
  /// only for CLIMATE_EXPLANATION_KIND_TIME_SHARE; 0 for every other kind, and read as nothing
  /// there.
  @$pb.TagNumber(5)
  $core.int get sharePermille => $_getIZ(4);
  @$pb.TagNumber(5)
  set sharePermille($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSharePermille() => $_has(4);
  @$pb.TagNumber(5)
  void clearSharePermille() => $_clearField(5);
}

/// A mode on a home ends when whoever switched it on stops being one of its residents: a new
/// tenant does not inherit the previous one's holiday. A mode on a room ends when the room
/// joins a home, whose rooms follow the apartment's mode alone. Any other mode — one switched on by
/// someone who is not one of its residents now: who never lived there, or a member still
/// recorded with no relation — ends when the
/// home gains a resident: when anyone other than its setter, not already its resident, is
/// assigned RESIDENT on the apartment, a member recorded with no relation included, or the
/// space becomes an apartment with RESIDENT members on it other than its setter. A mode's
/// setter recorded with no relation being assigned RESIDENT ends none of their own modes;
/// being assigned SERVICE or removed ends them.
///
/// A mode set on an apartment — or, for rooms that are not in one, on their floor or
/// common area. While it is on it sets back every room below that space, except that a
/// room inside an apartment follows only its apartment's mode: a mode on a floor does not
/// reach into the flats on it. Where more than one mode could apply, the nearest enclosing
/// space's wins. A room somebody changes during the mode keeps its own target
/// (RoomClimate.overrides_mode) until the mode ends.
class ClimateMode extends $pb.GeneratedMessage {
  factory ClimateMode({
    $1.SpaceId? spaceId,
    ClimateModeKind? kind,
    $core.int? setbackCentidegrees,
    $0.Timestamp? startsAt,
    $0.Timestamp? endsAt,
    $1.UserId? setBy,
    $0.Timestamp? warmFrom,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (kind != null) result.kind = kind;
    if (setbackCentidegrees != null)
      result.setbackCentidegrees = setbackCentidegrees;
    if (startsAt != null) result.startsAt = startsAt;
    if (endsAt != null) result.endsAt = endsAt;
    if (setBy != null) result.setBy = setBy;
    if (warmFrom != null) result.warmFrom = warmFrom;
    return result;
  }

  ClimateMode._();

  factory ClimateMode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ClimateMode.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClimateMode',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..aOM<$1.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $1.SpaceId.create)
    ..e<ClimateModeKind>(2, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker: ClimateModeKind.CLIMATE_MODE_KIND_UNSPECIFIED,
        valueOf: ClimateModeKind.valueOf,
        enumValues: ClimateModeKind.values)
    ..a<$core.int>(
        3, _omitFieldNames ? '' : 'setbackCentidegrees', $pb.PbFieldType.OS3)
    ..aOM<$0.Timestamp>(4, _omitFieldNames ? '' : 'startsAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(5, _omitFieldNames ? '' : 'endsAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$1.UserId>(6, _omitFieldNames ? '' : 'setBy',
        subBuilder: $1.UserId.create)
    ..aOM<$0.Timestamp>(7, _omitFieldNames ? '' : 'warmFrom',
        subBuilder: $0.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClimateMode clone() => ClimateMode()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClimateMode copyWith(void Function(ClimateMode) updates) =>
      super.copyWith((message) => updates(message as ClimateMode))
          as ClimateMode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ClimateMode create() => ClimateMode._();
  @$core.override
  ClimateMode createEmptyInstance() => create();
  static $pb.PbList<ClimateMode> createRepeated() => $pb.PbList<ClimateMode>();
  @$core.pragma('dart2js:noInline')
  static ClimateMode getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClimateMode>(create);
  static ClimateMode? _defaultInstance;

  @$pb.TagNumber(1)
  $1.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($1.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.SpaceId ensureSpaceId() => $_ensure(0);

  @$pb.TagNumber(2)
  ClimateModeKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind(ClimateModeKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  /// The temperature every room is set back to, in centidegrees. Required while a mode is
  /// on — a mode with nothing to set back to is refused, not defaulted. Clamped in each room as
  /// OuterRoomLimits (HELD) orders, the away floor being what the building needs.
  @$pb.TagNumber(3)
  $core.int get setbackCentidegrees => $_getIZ(2);
  @$pb.TagNumber(3)
  set setbackCentidegrees($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSetbackCentidegrees() => $_has(2);
  @$pb.TagNumber(3)
  void clearSetbackCentidegrees() => $_clearField(3);

  /// HOLIDAY: when the setback begins and when the rooms are to be back at their own
  /// targets — warm by then, not starting to heat (see warm_from). AWAY: starts_at is when it
  /// was switched on; ends_at is unset. starts_at is unset when it dates from before the
  /// recipient's current residency in the home, or from a home they did not live in at the
  /// time, save to the property owner and the gateway administrators for a mode on a home while
  /// it is empty (webrtc.v1 household.proto, EMPTY HOME); an ends_at ahead is always sent.
  @$pb.TagNumber(4)
  $0.Timestamp get startsAt => $_getN(3);
  @$pb.TagNumber(4)
  set startsAt($0.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasStartsAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartsAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Timestamp ensureStartsAt() => $_ensure(3);

  @$pb.TagNumber(5)
  $0.Timestamp get endsAt => $_getN(4);
  @$pb.TagNumber(5)
  set endsAt($0.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasEndsAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearEndsAt() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Timestamp ensureEndsAt() => $_ensure(4);

  /// Who switched it on. Unset when it is withheld from the recipient: from service in a
  /// home, and from anyone when it dates from before their current residency in the home, or
  /// from a home they did not live in at the time (see access.v1.MembershipRelation). The
  /// property owner and the gateway administrators are given it for a mode on a home while it is
  /// empty, which only they can have switched on (webrtc.v1 household.proto, EMPTY HOME).
  @$pb.TagNumber(6)
  $1.UserId get setBy => $_getN(5);
  @$pb.TagNumber(6)
  set setBy($1.UserId value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasSetBy() => $_has(5);
  @$pb.TagNumber(6)
  void clearSetBy() => $_clearField(6);
  @$pb.TagNumber(6)
  $1.UserId ensureSetBy() => $_ensure(5);

  /// Read-only: filled by the gateway, ignored if sent to it. The moment the setback ends
  /// ahead of ends_at, so that the rooms are warm by ends_at. Absent when there is no
  /// lead — an AWAY mode, or one the gateway has not computed.
  @$pb.TagNumber(7)
  $0.Timestamp get warmFrom => $_getN(6);
  @$pb.TagNumber(7)
  set warmFrom($0.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasWarmFrom() => $_has(6);
  @$pb.TagNumber(7)
  void clearWarmFrom() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Timestamp ensureWarmFrom() => $_ensure(6);
}

/// Every room climate and mode a caller may see, in reply to a listing.
class RoomClimateList extends $pb.GeneratedMessage {
  factory RoomClimateList({
    $core.Iterable<RoomClimate>? rooms,
    $core.Iterable<ClimateMode>? modes,
  }) {
    final result = create();
    if (rooms != null) result.rooms.addAll(rooms);
    if (modes != null) result.modes.addAll(modes);
    return result;
  }

  RoomClimateList._();

  factory RoomClimateList.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RoomClimateList.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoomClimateList',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..pc<RoomClimate>(1, _omitFieldNames ? '' : 'rooms', $pb.PbFieldType.PM,
        subBuilder: RoomClimate.create)
    ..pc<ClimateMode>(2, _omitFieldNames ? '' : 'modes', $pb.PbFieldType.PM,
        subBuilder: ClimateMode.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomClimateList clone() => RoomClimateList()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomClimateList copyWith(void Function(RoomClimateList) updates) =>
      super.copyWith((message) => updates(message as RoomClimateList))
          as RoomClimateList;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RoomClimateList create() => RoomClimateList._();
  @$core.override
  RoomClimateList createEmptyInstance() => create();
  static $pb.PbList<RoomClimateList> createRepeated() =>
      $pb.PbList<RoomClimateList>();
  @$core.pragma('dart2js:noInline')
  static RoomClimateList getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RoomClimateList>(create);
  static RoomClimateList? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<RoomClimate> get rooms => $_getList(0);

  @$pb.TagNumber(2)
  $pb.PbList<ClimateMode> get modes => $_getList(1);
}

/// One bucket of a room's history, of the length RoomHistory.resolution names. Every reading
/// is optional: absent means nothing was known for that bucket, never zero.
///
/// An hour is made of its quarter hours, each reading as stated beside it. A reading none of
/// the hour's quarter hours knew is absent in the hour too; a mean is taken over the quarter
/// hours that knew one, and a sum likewise, so an hour partly unknown sums only what was known.
class RoomHistorySample extends $pb.GeneratedMessage {
  factory RoomHistorySample({
    $0.Timestamp? at,
    $core.int? measuredCentidegrees,
    $core.int? targetCentidegrees,
    $core.int? effectiveTargetCentidegrees,
    $core.int? valveOpenPermille,
    $core.int? valveOpenSeconds,
    $core.int? floorHeatingSeconds,
    $core.int? valveProbeCentidegrees,
    ClimateExplanationKind? dominantFloorZoneReason,
    ClimateExplanationKind? dominantRoomReason,
    $core.Iterable<ReasonTally>? reasons,
    $core.int? floorHeatingKnownSeconds,
  }) {
    final result = create();
    if (at != null) result.at = at;
    if (measuredCentidegrees != null)
      result.measuredCentidegrees = measuredCentidegrees;
    if (targetCentidegrees != null)
      result.targetCentidegrees = targetCentidegrees;
    if (effectiveTargetCentidegrees != null)
      result.effectiveTargetCentidegrees = effectiveTargetCentidegrees;
    if (valveOpenPermille != null) result.valveOpenPermille = valveOpenPermille;
    if (valveOpenSeconds != null) result.valveOpenSeconds = valveOpenSeconds;
    if (floorHeatingSeconds != null)
      result.floorHeatingSeconds = floorHeatingSeconds;
    if (valveProbeCentidegrees != null)
      result.valveProbeCentidegrees = valveProbeCentidegrees;
    if (dominantFloorZoneReason != null)
      result.dominantFloorZoneReason = dominantFloorZoneReason;
    if (dominantRoomReason != null)
      result.dominantRoomReason = dominantRoomReason;
    if (reasons != null) result.reasons.addAll(reasons);
    if (floorHeatingKnownSeconds != null)
      result.floorHeatingKnownSeconds = floorHeatingKnownSeconds;
    return result;
  }

  RoomHistorySample._();

  factory RoomHistorySample.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RoomHistorySample.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoomHistorySample',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..aOM<$0.Timestamp>(1, _omitFieldNames ? '' : 'at',
        subBuilder: $0.Timestamp.create)
    ..a<$core.int>(
        2, _omitFieldNames ? '' : 'measuredCentidegrees', $pb.PbFieldType.OS3)
    ..a<$core.int>(
        3, _omitFieldNames ? '' : 'targetCentidegrees', $pb.PbFieldType.OS3)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'effectiveTargetCentidegrees',
        $pb.PbFieldType.OS3)
    ..a<$core.int>(
        5, _omitFieldNames ? '' : 'valveOpenPermille', $pb.PbFieldType.OU3)
    ..a<$core.int>(
        6, _omitFieldNames ? '' : 'valveOpenSeconds', $pb.PbFieldType.OU3)
    ..a<$core.int>(
        7, _omitFieldNames ? '' : 'floorHeatingSeconds', $pb.PbFieldType.OU3)
    ..a<$core.int>(
        8, _omitFieldNames ? '' : 'valveProbeCentidegrees', $pb.PbFieldType.OS3)
    ..e<ClimateExplanationKind>(
        9, _omitFieldNames ? '' : 'dominantFloorZoneReason', $pb.PbFieldType.OE,
        defaultOrMaker:
            ClimateExplanationKind.CLIMATE_EXPLANATION_KIND_UNSPECIFIED,
        valueOf: ClimateExplanationKind.valueOf,
        enumValues: ClimateExplanationKind.values)
    ..e<ClimateExplanationKind>(
        10, _omitFieldNames ? '' : 'dominantRoomReason', $pb.PbFieldType.OE,
        defaultOrMaker:
            ClimateExplanationKind.CLIMATE_EXPLANATION_KIND_UNSPECIFIED,
        valueOf: ClimateExplanationKind.valueOf,
        enumValues: ClimateExplanationKind.values)
    ..pc<ReasonTally>(11, _omitFieldNames ? '' : 'reasons', $pb.PbFieldType.PM,
        subBuilder: ReasonTally.create)
    ..a<$core.int>(12, _omitFieldNames ? '' : 'floorHeatingKnownSeconds',
        $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomHistorySample clone() => RoomHistorySample()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomHistorySample copyWith(void Function(RoomHistorySample) updates) =>
      super.copyWith((message) => updates(message as RoomHistorySample))
          as RoomHistorySample;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RoomHistorySample create() => RoomHistorySample._();
  @$core.override
  RoomHistorySample createEmptyInstance() => create();
  static $pb.PbList<RoomHistorySample> createRepeated() =>
      $pb.PbList<RoomHistorySample>();
  @$core.pragma('dart2js:noInline')
  static RoomHistorySample getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RoomHistorySample>(create);
  static RoomHistorySample? _defaultInstance;

  /// The start of the bucket.
  @$pb.TagNumber(1)
  $0.Timestamp get at => $_getN(0);
  @$pb.TagNumber(1)
  set at($0.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAt() => $_has(0);
  @$pb.TagNumber(1)
  void clearAt() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Timestamp ensureAt() => $_ensure(0);

  /// The mean of the room's measured temperature over the bucket, in centidegrees. An hour:
  /// the mean of its quarter hours' means.
  @$pb.TagNumber(2)
  $core.int get measuredCentidegrees => $_getIZ(1);
  @$pb.TagNumber(2)
  set measuredCentidegrees($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMeasuredCentidegrees() => $_has(1);
  @$pb.TagNumber(2)
  void clearMeasuredCentidegrees() => $_clearField(2);

  /// RoomClimate.target_centidegrees and .effective_target_centidegrees as they were in
  /// force at the bucket's start, in centidegrees. An hour: its first quarter hour's, and so
  /// absent when that quarter hour did not know them, whatever the later ones knew.
  ///
  /// The effective target is also absent to a recipient not told it: where the room was held by
  /// a floor zone steered from another home, to anyone but the residents of the room's own home
  /// (RoomClimate.held_by_shared_floor_zone, WHO IS TOLD THE TARGET). Absent, it never says that
  /// the room had no target.
  @$pb.TagNumber(3)
  $core.int get targetCentidegrees => $_getIZ(2);
  @$pb.TagNumber(3)
  set targetCentidegrees($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTargetCentidegrees() => $_has(2);
  @$pb.TagNumber(3)
  void clearTargetCentidegrees() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get effectiveTargetCentidegrees => $_getIZ(3);
  @$pb.TagNumber(4)
  set effectiveTargetCentidegrees($core.int value) =>
      $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasEffectiveTargetCentidegrees() => $_has(3);
  @$pb.TagNumber(4)
  void clearEffectiveTargetCentidegrees() => $_clearField(4);

  /// The mean opening over the bucket across the room's valves that report one, in
  /// thousandths of fully open. Absent if none of them does. An hour: the mean of its quarter
  /// hours' means.
  @$pb.TagNumber(5)
  $core.int get valveOpenPermille => $_getIZ(4);
  @$pb.TagNumber(5)
  set valveOpenPermille($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasValveOpenPermille() => $_has(4);
  @$pb.TagNumber(5)
  void clearValveOpenPermille() => $_clearField(5);

  /// The seconds within the bucket during which any of the room's valves was open. An hour:
  /// the sum of its quarter hours', so up to 3600.
  @$pb.TagNumber(6)
  $core.int get valveOpenSeconds => $_getIZ(5);
  @$pb.TagNumber(6)
  set valveOpenSeconds($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasValveOpenSeconds() => $_has(5);
  @$pb.TagNumber(6)
  void clearValveOpenSeconds() => $_clearField(6);

  /// The seconds within the bucket during which any floor zone heating the room was heating
  /// (heating.v1.FloorZone), counted from the contact state the zone's output reports, read
  /// through its closed_value, not from what was commanded. Kept apart from the valve
  /// fields: a zone's duty and a valve's opening are different controls with different time
  /// scales. Absent where no floor zone heats the room. An hour: the sum of its quarter
  /// hours', as valve_open_seconds.
  @$pb.TagNumber(7)
  $core.int get floorHeatingSeconds => $_getIZ(6);
  @$pb.TagNumber(7)
  set floorHeatingSeconds($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasFloorHeatingSeconds() => $_has(6);
  @$pb.TagNumber(7)
  void clearFloorHeatingSeconds() => $_clearField(7);

  /// The mean over the bucket of the room's valves' own temperature probes, among the valves
  /// that report one, in centidegrees, each as the valve reports it, uncorrected. Set only for
  /// a bucket in which the room has no measured reading: never beside measured_centidegrees.
  /// An hour: set only where none of its quarter hours has a measured reading, and then the
  /// mean of its quarter hours' means.
  ///
  /// Never the room's temperature. A valve's probe sits at its radiator, so it reads warmer
  /// while the radiator heats and nearer the room while it does not. An app MUST NOT show it
  /// as the room's measured reading, and MUST say that it was taken at the valve.
  ///
  /// Read under the same rules as the rest of the sample (webrtc.v1.GetRoomHistory): whoever
  /// may not read measured_centidegrees is not sent this either.
  @$pb.TagNumber(8)
  $core.int get valveProbeCentidegrees => $_getIZ(7);
  @$pb.TagNumber(8)
  set valveProbeCentidegrees($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasValveProbeCentidegrees() => $_has(7);
  @$pb.TagNumber(8)
  void clearValveProbeCentidegrees() => $_clearField(8);

  /// A quarter hour: the kind among the FLOOR_ZONE-subject explanations held in the room that
  /// held for the most of the quarter hour's seconds, across every floor zone heating the room,
  /// HEATING_BELOW_TARGET and OFF_AT_TARGET included. Seconds are wall-clock: a kind's seconds
  /// are the union of the seconds it held on any of the room's floor zones, so at most 900 in a
  /// quarter hour, and a room heated by two zones never counts a second twice. On a tie, the
  /// kind with the lower enum value. UNSPECIFIED where none held, or no floor zone heats the
  /// room. A zone's kinds are counted only where its explanations are sent in this room
  /// (CLIMATE_EXPLANATION_SUBJECT_FLOOR_ZONE).
  @$pb.TagNumber(9)
  ClimateExplanationKind get dominantFloorZoneReason => $_getN(8);
  @$pb.TagNumber(9)
  set dominantFloorZoneReason(ClimateExplanationKind value) =>
      $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasDominantFloorZoneReason() => $_has(8);
  @$pb.TagNumber(9)
  void clearDominantFloorZoneReason() => $_clearField(9);

  /// A quarter hour: likewise, among the room's ROOM-subject explanations. UNSPECIFIED where
  /// none held.
  @$pb.TagNumber(10)
  ClimateExplanationKind get dominantRoomReason => $_getN(9);
  @$pb.TagNumber(10)
  set dominantRoomReason(ClimateExplanationKind value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasDominantRoomReason() => $_has(9);
  @$pb.TagNumber(10)
  void clearDominantRoomReason() => $_clearField(10);

  /// An hour: the exception kinds that held in it, as ReasonTally counts them, each kind once,
  /// in no particular order. Empty in a quarter hour, and in an hour where none held.
  @$pb.TagNumber(11)
  $pb.PbList<ReasonTally> get reasons => $_getList(10);

  /// The seconds within the bucket during which it was known whether any floor zone heating the room
  /// was heating: what floor_heating_seconds is a part of. Less than the whole bucket where a zone's
  /// output was not heard for part of it, or the gateway was not running. Of a room heated by several
  /// zones, those in which at least one was known. Set only beside floor_heating_seconds; unset beside
  /// it where the gateway does not say, and a client then takes the whole bucket as known. A client
  /// that shows a share divides by this and not by the bucket's length: a floor on throughout and
  /// known for a quarter of the hour was on all of what is known. Never less than
  /// floor_heating_seconds, and never 0: where nothing was known, both are absent. An hour: the sum
  /// of its quarter hours', as floor_heating_seconds; unset where any of them with
  /// floor_heating_seconds lacks it.
  @$pb.TagNumber(12)
  $core.int get floorHeatingKnownSeconds => $_getIZ(11);
  @$pb.TagNumber(12)
  set floorHeatingKnownSeconds($core.int value) =>
      $_setUnsignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasFloorHeatingKnownSeconds() => $_has(11);
  @$pb.TagNumber(12)
  void clearFloorHeatingKnownSeconds() => $_clearField(12);
}

/// How often, and for how long, one exception kind held one room's heating over a bucket
/// (RoomHistorySample, an hour) or a period (RoomReasonPeriod). Exception kinds only:
/// HEATING_BELOW_TARGET and OFF_AT_TARGET, the quiet working of on/off control, are never
/// tallied, nor is UNSPECIFIED.
///
/// A kind is tallied from the room's strip (RoomHistorySample, THE STRIP): at each moment, the
/// FLOOR_ZONE-subject kinds held in the room, across every floor zone whose explanations are
/// sent in it, where one holds, a quiet kind included; the room's own ROOM-subject kinds where
/// none does. A ROOM-subject kind in a room a floor zone heats is therefore tallied only while
/// no zone kind holds there. A kind is tallied in every quarter hour in which it held at all,
/// whether or not it was that quarter hour's dominant kind. An occurrence is a run of
/// consecutive quarter hours in which the kind held at some moment: spells within one run are
/// one occurrence, so a window aired for 7 minutes across the turn of a quarter hour, and so in
/// two quarter hours, counts once, with about 14 minutes.
///
/// ACROSS BUCKETS. A run reaching across the boundary between two buckets or periods is counted
/// in each it reaches into, and marked continued in every one but the first. Summing adjacent
/// buckets is then exact: the occurrences over them are sum(count) - sum(continued).
class ReasonTally extends $pb.GeneratedMessage {
  factory ReasonTally({
    ClimateExplanationKind? kind,
    $core.int? count,
    $core.int? seconds,
    $core.int? continued,
  }) {
    final result = create();
    if (kind != null) result.kind = kind;
    if (count != null) result.count = count;
    if (seconds != null) result.seconds = seconds;
    if (continued != null) result.continued = continued;
    return result;
  }

  ReasonTally._();

  factory ReasonTally.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ReasonTally.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReasonTally',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..e<ClimateExplanationKind>(
        1, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker:
            ClimateExplanationKind.CLIMATE_EXPLANATION_KIND_UNSPECIFIED,
        valueOf: ClimateExplanationKind.valueOf,
        enumValues: ClimateExplanationKind.values)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'count', $pb.PbFieldType.OU3)
    ..a<$core.int>(3, _omitFieldNames ? '' : 'seconds', $pb.PbFieldType.OU3)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'continued', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReasonTally clone() => ReasonTally()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReasonTally copyWith(void Function(ReasonTally) updates) =>
      super.copyWith((message) => updates(message as ReasonTally))
          as ReasonTally;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReasonTally create() => ReasonTally._();
  @$core.override
  ReasonTally createEmptyInstance() => create();
  static $pb.PbList<ReasonTally> createRepeated() => $pb.PbList<ReasonTally>();
  @$core.pragma('dart2js:noInline')
  static ReasonTally getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReasonTally>(create);
  static ReasonTally? _defaultInstance;

  @$pb.TagNumber(1)
  ClimateExplanationKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(ClimateExplanationKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  /// The occurrences that held within the bucket or period, including those continued from
  /// the one before. At least 1 in every tally given.
  @$pb.TagNumber(2)
  $core.int get count => $_getIZ(1);
  @$pb.TagNumber(2)
  set count($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCount() => $_has(1);
  @$pb.TagNumber(2)
  void clearCount() => $_clearField(2);

  /// The seconds the kind held within the bucket or period, counted as above. Wall-clock: a
  /// second in which it held on more than one floor zone counts once, so at most the bucket's or
  /// period's length.
  @$pb.TagNumber(3)
  $core.int get seconds => $_getIZ(2);
  @$pb.TagNumber(3)
  set seconds($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSeconds() => $_has(2);
  @$pb.TagNumber(3)
  void clearSeconds() => $_clearField(3);

  /// Of count, the occurrences that began in the bucket or period before this one, of the same
  /// length, whether or not that one is in the same answer. Only where the recipient may read
  /// that one: a run that began where they may not — before their residency, before the room
  /// joined their home — counts as beginning in this one, so continued tells nothing of a time
  /// they may not read.
  @$pb.TagNumber(4)
  $core.int get continued => $_getIZ(3);
  @$pb.TagNumber(4)
  set continued($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasContinued() => $_has(3);
  @$pb.TagNumber(4)
  void clearContinued() => $_clearField(4);
}

/// One period of a room's reason summary (RoomReasonSummary).
class RoomReasonPeriod extends $pb.GeneratedMessage {
  factory RoomReasonPeriod({
    $0.Timestamp? startsAt,
    $0.Timestamp? endsAt,
    $0.Timestamp? countedTo,
    $core.Iterable<ReasonTally>? reasons,
  }) {
    final result = create();
    if (startsAt != null) result.startsAt = startsAt;
    if (endsAt != null) result.endsAt = endsAt;
    if (countedTo != null) result.countedTo = countedTo;
    if (reasons != null) result.reasons.addAll(reasons);
    return result;
  }

  RoomReasonPeriod._();

  factory RoomReasonPeriod.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RoomReasonPeriod.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoomReasonPeriod',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..aOM<$0.Timestamp>(1, _omitFieldNames ? '' : 'startsAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(2, _omitFieldNames ? '' : 'endsAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(3, _omitFieldNames ? '' : 'countedTo',
        subBuilder: $0.Timestamp.create)
    ..pc<ReasonTally>(4, _omitFieldNames ? '' : 'reasons', $pb.PbFieldType.PM,
        subBuilder: ReasonTally.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomReasonPeriod clone() => RoomReasonPeriod()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomReasonPeriod copyWith(void Function(RoomReasonPeriod) updates) =>
      super.copyWith((message) => updates(message as RoomReasonPeriod))
          as RoomReasonPeriod;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RoomReasonPeriod create() => RoomReasonPeriod._();
  @$core.override
  RoomReasonPeriod createEmptyInstance() => create();
  static $pb.PbList<RoomReasonPeriod> createRepeated() =>
      $pb.PbList<RoomReasonPeriod>();
  @$core.pragma('dart2js:noInline')
  static RoomReasonPeriod getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RoomReasonPeriod>(create);
  static RoomReasonPeriod? _defaultInstance;

  /// The period, half-open: starts_at <= t < ends_at.
  @$pb.TagNumber(1)
  $0.Timestamp get startsAt => $_getN(0);
  @$pb.TagNumber(1)
  set startsAt($0.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStartsAt() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartsAt() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Timestamp ensureStartsAt() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.Timestamp get endsAt => $_getN(1);
  @$pb.TagNumber(2)
  set endsAt($0.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEndsAt() => $_has(1);
  @$pb.TagNumber(2)
  void clearEndsAt() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Timestamp ensureEndsAt() => $_ensure(1);

  /// How far the tallies reach: the end of the last quarter hour counted. Equal to ends_at for a
  /// period that has closed; earlier for the period running now, which is given as far as the
  /// quarter hours made so far.
  @$pb.TagNumber(3)
  $0.Timestamp get countedTo => $_getN(2);
  @$pb.TagNumber(3)
  set countedTo($0.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasCountedTo() => $_has(2);
  @$pb.TagNumber(3)
  void clearCountedTo() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Timestamp ensureCountedTo() => $_ensure(2);

  /// The exception kinds that held in the period, each kind once, in no particular order. Empty
  /// where none held.
  @$pb.TagNumber(4)
  $pb.PbList<ReasonTally> get reasons => $_getList(3);
}

/// REASON SUMMARIES (webrtc.v1.GetRoomReasonSummary). One room's exception reasons as tallies
/// over local days, weeks or months, cut as ClimateSummaryPeriod says, in the building's time
/// zone. Made from the room's quarter hours while it was in the home, and part of the room's
/// history (webrtc.v1 household.proto, CLIMATE HISTORY), erased with it.
///
/// Kept, as tallies after the room's quarter hours and hours are gone: days and weeks for 25
/// months, months for 60 months.
///
/// WHO SEES THEM: the residents of the home the room is in, only. Never under a commissioning
/// grant, never service, never a party outside the home, and not made for a room outside homes.
///
/// A room's reason summary at one period length, in reply to webrtc.v1.GetRoomReasonSummary.
class RoomReasonSummary extends $pb.GeneratedMessage {
  factory RoomReasonSummary({
    $1.SpaceId? roomId,
    ClimateSummaryPeriod? period,
    $0.Timestamp? keptFrom,
    $core.Iterable<RoomReasonPeriod>? periods,
  }) {
    final result = create();
    if (roomId != null) result.roomId = roomId;
    if (period != null) result.period = period;
    if (keptFrom != null) result.keptFrom = keptFrom;
    if (periods != null) result.periods.addAll(periods);
    return result;
  }

  RoomReasonSummary._();

  factory RoomReasonSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RoomReasonSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoomReasonSummary',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..aOM<$1.SpaceId>(1, _omitFieldNames ? '' : 'roomId',
        subBuilder: $1.SpaceId.create)
    ..e<ClimateSummaryPeriod>(
        2, _omitFieldNames ? '' : 'period', $pb.PbFieldType.OE,
        defaultOrMaker: ClimateSummaryPeriod.CLIMATE_SUMMARY_PERIOD_UNSPECIFIED,
        valueOf: ClimateSummaryPeriod.valueOf,
        enumValues: ClimateSummaryPeriod.values)
    ..aOM<$0.Timestamp>(3, _omitFieldNames ? '' : 'keptFrom',
        subBuilder: $0.Timestamp.create)
    ..pc<RoomReasonPeriod>(
        4, _omitFieldNames ? '' : 'periods', $pb.PbFieldType.PM,
        subBuilder: RoomReasonPeriod.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomReasonSummary clone() => RoomReasonSummary()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomReasonSummary copyWith(void Function(RoomReasonSummary) updates) =>
      super.copyWith((message) => updates(message as RoomReasonSummary))
          as RoomReasonSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RoomReasonSummary create() => RoomReasonSummary._();
  @$core.override
  RoomReasonSummary createEmptyInstance() => create();
  static $pb.PbList<RoomReasonSummary> createRepeated() =>
      $pb.PbList<RoomReasonSummary>();
  @$core.pragma('dart2js:noInline')
  static RoomReasonSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RoomReasonSummary>(create);
  static RoomReasonSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $1.SpaceId get roomId => $_getN(0);
  @$pb.TagNumber(1)
  set roomId($1.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRoomId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRoomId() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.SpaceId ensureRoomId() => $_ensure(0);

  @$pb.TagNumber(2)
  ClimateSummaryPeriod get period => $_getN(1);
  @$pb.TagNumber(2)
  set period(ClimateSummaryPeriod value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPeriod() => $_has(1);
  @$pb.TagNumber(2)
  void clearPeriod() => $_clearField(2);

  /// The start of the earliest period the gateway still holds for the room at this length that
  /// the recipient may read: no period that began before the start of their current residency,
  /// nor before the room last joined their home, is given. Always set: where none is held, it
  /// is the start of the period running now.
  @$pb.TagNumber(3)
  $0.Timestamp get keptFrom => $_getN(2);
  @$pb.TagNumber(3)
  set keptFrom($0.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasKeptFrom() => $_has(2);
  @$pb.TagNumber(3)
  void clearKeptFrom() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Timestamp ensureKeptFrom() => $_ensure(2);

  /// The periods within the requested range, in order of starts_at, the period running now
  /// last where it is within it. A period within the range not among them is one the gateway
  /// holds nothing for: no quarter hour of it was counted.
  @$pb.TagNumber(4)
  $pb.PbList<RoomReasonPeriod> get periods => $_getList(3);
}

/// A room's history at one resolution, in reply to GetRoomHistory.
///
/// A bucket is given only once the gateway has made it, never before it ends, and only where
/// all of it lies within what the recipient may read. The covered range is over bucket starts,
/// as the request's range is: a bucket is within it when covered_from <= at < covered_to. A
/// bucket within it that is not among the samples is one for which nothing is known; of any
/// other bucket this answer says nothing, and an app MUST NOT show it as empty on its account.
class RoomHistory extends $pb.GeneratedMessage {
  factory RoomHistory({
    $1.SpaceId? roomId,
    $0.Timestamp? keptFrom,
    $core.Iterable<RoomHistorySample>? samples,
    RoomHistoryResolution? resolution,
    $0.Timestamp? coveredFrom,
    $0.Timestamp? coveredTo,
  }) {
    final result = create();
    if (roomId != null) result.roomId = roomId;
    if (keptFrom != null) result.keptFrom = keptFrom;
    if (samples != null) result.samples.addAll(samples);
    if (resolution != null) result.resolution = resolution;
    if (coveredFrom != null) result.coveredFrom = coveredFrom;
    if (coveredTo != null) result.coveredTo = coveredTo;
    return result;
  }

  RoomHistory._();

  factory RoomHistory.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RoomHistory.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoomHistory',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..aOM<$1.SpaceId>(1, _omitFieldNames ? '' : 'roomId',
        subBuilder: $1.SpaceId.create)
    ..aOM<$0.Timestamp>(2, _omitFieldNames ? '' : 'keptFrom',
        subBuilder: $0.Timestamp.create)
    ..pc<RoomHistorySample>(
        3, _omitFieldNames ? '' : 'samples', $pb.PbFieldType.PM,
        subBuilder: RoomHistorySample.create)
    ..e<RoomHistoryResolution>(
        4, _omitFieldNames ? '' : 'resolution', $pb.PbFieldType.OE,
        defaultOrMaker:
            RoomHistoryResolution.ROOM_HISTORY_RESOLUTION_UNSPECIFIED,
        valueOf: RoomHistoryResolution.valueOf,
        enumValues: RoomHistoryResolution.values)
    ..aOM<$0.Timestamp>(5, _omitFieldNames ? '' : 'coveredFrom',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(6, _omitFieldNames ? '' : 'coveredTo',
        subBuilder: $0.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomHistory clone() => RoomHistory()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomHistory copyWith(void Function(RoomHistory) updates) =>
      super.copyWith((message) => updates(message as RoomHistory))
          as RoomHistory;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RoomHistory create() => RoomHistory._();
  @$core.override
  RoomHistory createEmptyInstance() => create();
  static $pb.PbList<RoomHistory> createRepeated() => $pb.PbList<RoomHistory>();
  @$core.pragma('dart2js:noInline')
  static RoomHistory getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RoomHistory>(create);
  static RoomHistory? _defaultInstance;

  @$pb.TagNumber(1)
  $1.SpaceId get roomId => $_getN(0);
  @$pb.TagNumber(1)
  set roomId($1.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRoomId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRoomId() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.SpaceId ensureRoomId() => $_ensure(0);

  /// The start of the earliest bucket the gateway still holds for this room at this resolution
  /// that the recipient may read. The request's from_time and to_time are clamped to
  /// [kept_from, now], so nothing before kept_from is ever returned. For a room in the
  /// recipient's own home it is no earlier than the start of their current residency, nor than
  /// when the room last joined their home; for any other room, no earlier than when it last
  /// left a home. How far back the room's history reaches for the recipient, whether or not
  /// this answer reaches that far. Always set: where nothing is held for the recipient at this
  /// resolution, it is no earlier than covered_to.
  ///
  /// A bucket from while the room was outside homes that holds nothing but what a floor zone
  /// steered from a home held the room at counts as not held, for every recipient: it bounds
  /// neither kept_from nor the covered range, nor counts towards what one answer gives, so that
  /// no answer tells when that home chose a target (RoomClimate.held_by_shared_floor_zone, WHO
  /// IS TOLD THE TARGET).
  @$pb.TagNumber(2)
  $0.Timestamp get keptFrom => $_getN(1);
  @$pb.TagNumber(2)
  set keptFrom($0.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKeptFrom() => $_has(1);
  @$pb.TagNumber(2)
  void clearKeptFrom() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Timestamp ensureKeptFrom() => $_ensure(1);

  /// The buckets within [covered_from, covered_to), in order of `at`.
  @$pb.TagNumber(3)
  $pb.PbList<RoomHistorySample> get samples => $_getList(2);

  /// The length of the samples' buckets. An app labels and plots them by this, never by the
  /// resolution it asked for.
  @$pb.TagNumber(4)
  RoomHistoryResolution get resolution => $_getN(3);
  @$pb.TagNumber(4)
  set resolution(RoomHistoryResolution value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasResolution() => $_has(3);
  @$pb.TagNumber(4)
  void clearResolution() => $_clearField(4);

  /// The range this answer covers, [covered_from, covered_to). Both unset only in an answer
  /// from a gateway that predates them, which caps nothing: it covers the range asked, clamped.
  ///
  /// covered_to is the request's to_time as clamped, but never later than the start of the
  /// oldest bucket at this resolution the gateway has still to make — for an hour, possibly
  /// days after it ends — so no bucket within the range is made later. The time after it may be
  /// held at a finer resolution, and an app asks for it there.
  ///
  /// covered_from is the request's from_time as clamped, unless more than 768 samples fall
  /// between it and covered_to: then the answer is capped, keeping the newest 768, and
  /// covered_from is samples[0].at. Either way it is never later than covered_to, and an answer
  /// that covers nothing has the two equal.
  ///
  /// An answer is capped exactly when covered_from is later than kept_from and than the
  /// from_time asked for, if one was. The app asks for the next page with the same from_time,
  /// this answer's resolution, and to_time = covered_from, until an answer is not capped.
  @$pb.TagNumber(5)
  $0.Timestamp get coveredFrom => $_getN(4);
  @$pb.TagNumber(5)
  set coveredFrom($0.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasCoveredFrom() => $_has(4);
  @$pb.TagNumber(5)
  void clearCoveredFrom() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Timestamp ensureCoveredFrom() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Timestamp get coveredTo => $_getN(5);
  @$pb.TagNumber(6)
  set coveredTo($0.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCoveredTo() => $_has(5);
  @$pb.TagNumber(6)
  void clearCoveredTo() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Timestamp ensureCoveredTo() => $_ensure(5);
}

/// One bucket of a heat source's history (PlantHistory), of the length PlantHistory.resolution
/// names, from its plant's readings (device.v1.HeatSourceReadings, read from
/// heating.v1.HeatingPlant.readings_device_id while that device is bound to it). Every reading
/// is optional: absent means nothing fresh was known for that bucket, never zero.
///
/// A mean or a share is weighted by time: each reading counts for as long as it held within the
/// bucket, from its report until the next, carried forward no longer than a reading stays fresh
/// (45 minutes after the time it was known current, device.v1.PropertyUpdate.timestamp); a
/// bucket whose only reading has gone stale knows nothing of it. An hour is made of its quarter
/// hours as RoomHistorySample's are: a mean of the quarter hours' means, a sum of their sums, and
/// for a last value the last one known among its quarter hours.
class PlantHistorySample extends $pb.GeneratedMessage {
  factory PlantHistorySample({
    $0.Timestamp? at,
    $core.int? outdoorCentidegrees,
    $core.int? supplyCentidegrees,
    $core.int? returnCentidegrees,
    $core.int? calculatedSupplyCentidegrees,
    $core.int? hotWaterTopCentidegrees,
    $core.int? outdoorMinCentidegrees,
    $core.int? outdoorMaxCentidegrees,
    $core.int? degreeMinutes,
    $core.int? addOnHeatWatts,
    $core.int? spaceHeatingPermille,
    $core.int? hotWaterPermille,
    $core.int? producingNothingPermille,
    $core.int? compressorRunningPermille,
    $core.int? compressorBlockedPermille,
    $core.int? alarmsBegun,
    $fixnum.Int64? meterImportedMwh,
    $core.int? lastAlarmCode,
  }) {
    final result = create();
    if (at != null) result.at = at;
    if (outdoorCentidegrees != null)
      result.outdoorCentidegrees = outdoorCentidegrees;
    if (supplyCentidegrees != null)
      result.supplyCentidegrees = supplyCentidegrees;
    if (returnCentidegrees != null)
      result.returnCentidegrees = returnCentidegrees;
    if (calculatedSupplyCentidegrees != null)
      result.calculatedSupplyCentidegrees = calculatedSupplyCentidegrees;
    if (hotWaterTopCentidegrees != null)
      result.hotWaterTopCentidegrees = hotWaterTopCentidegrees;
    if (outdoorMinCentidegrees != null)
      result.outdoorMinCentidegrees = outdoorMinCentidegrees;
    if (outdoorMaxCentidegrees != null)
      result.outdoorMaxCentidegrees = outdoorMaxCentidegrees;
    if (degreeMinutes != null) result.degreeMinutes = degreeMinutes;
    if (addOnHeatWatts != null) result.addOnHeatWatts = addOnHeatWatts;
    if (spaceHeatingPermille != null)
      result.spaceHeatingPermille = spaceHeatingPermille;
    if (hotWaterPermille != null) result.hotWaterPermille = hotWaterPermille;
    if (producingNothingPermille != null)
      result.producingNothingPermille = producingNothingPermille;
    if (compressorRunningPermille != null)
      result.compressorRunningPermille = compressorRunningPermille;
    if (compressorBlockedPermille != null)
      result.compressorBlockedPermille = compressorBlockedPermille;
    if (alarmsBegun != null) result.alarmsBegun = alarmsBegun;
    if (meterImportedMwh != null) result.meterImportedMwh = meterImportedMwh;
    if (lastAlarmCode != null) result.lastAlarmCode = lastAlarmCode;
    return result;
  }

  PlantHistorySample._();

  factory PlantHistorySample.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PlantHistorySample.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PlantHistorySample',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..aOM<$0.Timestamp>(1, _omitFieldNames ? '' : 'at',
        subBuilder: $0.Timestamp.create)
    ..a<$core.int>(
        2, _omitFieldNames ? '' : 'outdoorCentidegrees', $pb.PbFieldType.OS3)
    ..a<$core.int>(
        3, _omitFieldNames ? '' : 'supplyCentidegrees', $pb.PbFieldType.OS3)
    ..a<$core.int>(
        4, _omitFieldNames ? '' : 'returnCentidegrees', $pb.PbFieldType.OS3)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'calculatedSupplyCentidegrees',
        $pb.PbFieldType.OS3)
    ..a<$core.int>(6, _omitFieldNames ? '' : 'hotWaterTopCentidegrees',
        $pb.PbFieldType.OS3)
    ..a<$core.int>(
        7, _omitFieldNames ? '' : 'outdoorMinCentidegrees', $pb.PbFieldType.OS3)
    ..a<$core.int>(
        8, _omitFieldNames ? '' : 'outdoorMaxCentidegrees', $pb.PbFieldType.OS3)
    ..a<$core.int>(
        9, _omitFieldNames ? '' : 'degreeMinutes', $pb.PbFieldType.OS3)
    ..a<$core.int>(
        10, _omitFieldNames ? '' : 'addOnHeatWatts', $pb.PbFieldType.OU3)
    ..a<$core.int>(
        11, _omitFieldNames ? '' : 'spaceHeatingPermille', $pb.PbFieldType.OU3)
    ..a<$core.int>(
        12, _omitFieldNames ? '' : 'hotWaterPermille', $pb.PbFieldType.OU3)
    ..a<$core.int>(13, _omitFieldNames ? '' : 'producingNothingPermille',
        $pb.PbFieldType.OU3)
    ..a<$core.int>(14, _omitFieldNames ? '' : 'compressorRunningPermille',
        $pb.PbFieldType.OU3)
    ..a<$core.int>(15, _omitFieldNames ? '' : 'compressorBlockedPermille',
        $pb.PbFieldType.OU3)
    ..a<$core.int>(
        16, _omitFieldNames ? '' : 'alarmsBegun', $pb.PbFieldType.OU3)
    ..a<$fixnum.Int64>(
        17, _omitFieldNames ? '' : 'meterImportedMwh', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..a<$core.int>(
        18, _omitFieldNames ? '' : 'lastAlarmCode', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlantHistorySample clone() => PlantHistorySample()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlantHistorySample copyWith(void Function(PlantHistorySample) updates) =>
      super.copyWith((message) => updates(message as PlantHistorySample))
          as PlantHistorySample;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PlantHistorySample create() => PlantHistorySample._();
  @$core.override
  PlantHistorySample createEmptyInstance() => create();
  static $pb.PbList<PlantHistorySample> createRepeated() =>
      $pb.PbList<PlantHistorySample>();
  @$core.pragma('dart2js:noInline')
  static PlantHistorySample getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PlantHistorySample>(create);
  static PlantHistorySample? _defaultInstance;

  /// The start of the bucket.
  @$pb.TagNumber(1)
  $0.Timestamp get at => $_getN(0);
  @$pb.TagNumber(1)
  set at($0.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasAt() => $_has(0);
  @$pb.TagNumber(1)
  void clearAt() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Timestamp ensureAt() => $_ensure(0);

  /// Means over the bucket, in centidegrees, of the readings of the same names.
  @$pb.TagNumber(2)
  $core.int get outdoorCentidegrees => $_getIZ(1);
  @$pb.TagNumber(2)
  set outdoorCentidegrees($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasOutdoorCentidegrees() => $_has(1);
  @$pb.TagNumber(2)
  void clearOutdoorCentidegrees() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get supplyCentidegrees => $_getIZ(2);
  @$pb.TagNumber(3)
  set supplyCentidegrees($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSupplyCentidegrees() => $_has(2);
  @$pb.TagNumber(3)
  void clearSupplyCentidegrees() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get returnCentidegrees => $_getIZ(3);
  @$pb.TagNumber(4)
  set returnCentidegrees($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasReturnCentidegrees() => $_has(3);
  @$pb.TagNumber(4)
  void clearReturnCentidegrees() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get calculatedSupplyCentidegrees => $_getIZ(4);
  @$pb.TagNumber(5)
  set calculatedSupplyCentidegrees($core.int value) =>
      $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasCalculatedSupplyCentidegrees() => $_has(4);
  @$pb.TagNumber(5)
  void clearCalculatedSupplyCentidegrees() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get hotWaterTopCentidegrees => $_getIZ(5);
  @$pb.TagNumber(6)
  set hotWaterTopCentidegrees($core.int value) => $_setSignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasHotWaterTopCentidegrees() => $_has(5);
  @$pb.TagNumber(6)
  void clearHotWaterTopCentidegrees() => $_clearField(6);

  /// The lowest and highest outdoor reading held within the bucket, in centidegrees. An hour:
  /// the lowest and highest of its quarter hours'.
  @$pb.TagNumber(7)
  $core.int get outdoorMinCentidegrees => $_getIZ(6);
  @$pb.TagNumber(7)
  set outdoorMinCentidegrees($core.int value) => $_setSignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasOutdoorMinCentidegrees() => $_has(6);
  @$pb.TagNumber(7)
  void clearOutdoorMinCentidegrees() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get outdoorMaxCentidegrees => $_getIZ(7);
  @$pb.TagNumber(8)
  set outdoorMaxCentidegrees($core.int value) => $_setSignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasOutdoorMaxCentidegrees() => $_has(7);
  @$pb.TagNumber(8)
  void clearOutdoorMaxCentidegrees() => $_clearField(8);

  /// The last degree-minutes reading held in the bucket.
  @$pb.TagNumber(9)
  $core.int get degreeMinutes => $_getIZ(8);
  @$pb.TagNumber(9)
  set degreeMinutes($core.int value) => $_setSignedInt32(8, value);
  @$pb.TagNumber(9)
  $core.bool hasDegreeMinutes() => $_has(8);
  @$pb.TagNumber(9)
  void clearDegreeMinutes() => $_clearField(9);

  /// The mean power of the internal add-on heat over the bucket, in watts.
  @$pb.TagNumber(10)
  $core.int get addOnHeatWatts => $_getIZ(9);
  @$pb.TagNumber(10)
  set addOnHeatWatts($core.int value) => $_setUnsignedInt32(9, value);
  @$pb.TagNumber(10)
  $core.bool hasAddOnHeatWatts() => $_has(9);
  @$pb.TagNumber(10)
  void clearAddOnHeatWatts() => $_clearField(10);

  /// Shares of the bucket, in thousandths, during which the heat source reported producing
  /// space heating, producing hot water, producing nothing (device.v1.HeatSourceProduction), its
  /// compressor running, and its compressor blocked (device.v1.CompressorState). Each over the
  /// part of the bucket the reading was known for; absent where it was never known.
  @$pb.TagNumber(11)
  $core.int get spaceHeatingPermille => $_getIZ(10);
  @$pb.TagNumber(11)
  set spaceHeatingPermille($core.int value) => $_setUnsignedInt32(10, value);
  @$pb.TagNumber(11)
  $core.bool hasSpaceHeatingPermille() => $_has(10);
  @$pb.TagNumber(11)
  void clearSpaceHeatingPermille() => $_clearField(11);

  @$pb.TagNumber(12)
  $core.int get hotWaterPermille => $_getIZ(11);
  @$pb.TagNumber(12)
  set hotWaterPermille($core.int value) => $_setUnsignedInt32(11, value);
  @$pb.TagNumber(12)
  $core.bool hasHotWaterPermille() => $_has(11);
  @$pb.TagNumber(12)
  void clearHotWaterPermille() => $_clearField(12);

  @$pb.TagNumber(13)
  $core.int get producingNothingPermille => $_getIZ(12);
  @$pb.TagNumber(13)
  set producingNothingPermille($core.int value) =>
      $_setUnsignedInt32(12, value);
  @$pb.TagNumber(13)
  $core.bool hasProducingNothingPermille() => $_has(12);
  @$pb.TagNumber(13)
  void clearProducingNothingPermille() => $_clearField(13);

  @$pb.TagNumber(14)
  $core.int get compressorRunningPermille => $_getIZ(13);
  @$pb.TagNumber(14)
  set compressorRunningPermille($core.int value) =>
      $_setUnsignedInt32(13, value);
  @$pb.TagNumber(14)
  $core.bool hasCompressorRunningPermille() => $_has(13);
  @$pb.TagNumber(14)
  void clearCompressorRunningPermille() => $_clearField(14);

  @$pb.TagNumber(15)
  $core.int get compressorBlockedPermille => $_getIZ(14);
  @$pb.TagNumber(15)
  set compressorBlockedPermille($core.int value) =>
      $_setUnsignedInt32(14, value);
  @$pb.TagNumber(15)
  $core.bool hasCompressorBlockedPermille() => $_has(14);
  @$pb.TagNumber(15)
  void clearCompressorBlockedPermille() => $_clearField(15);

  /// How many times an alarm began (alarm_active turning true) within the bucket.
  @$pb.TagNumber(16)
  $core.int get alarmsBegun => $_getIZ(15);
  @$pb.TagNumber(16)
  set alarmsBegun($core.int value) => $_setUnsignedInt32(15, value);
  @$pb.TagNumber(16)
  $core.bool hasAlarmsBegun() => $_has(15);
  @$pb.TagNumber(16)
  void clearAlarmsBegun() => $_clearField(16);

  /// The energy counter of the plant's meter (heating.v1.HeatingPlant.meter) as last read in the
  /// bucket, imported, in milliwatt-hours: with the heat delivered, what a coefficient of
  /// performance is worked out from. Absent where the plant binds no meter, or where the meter was
  /// not read in the bucket.
  @$pb.TagNumber(17)
  $fixnum.Int64 get meterImportedMwh => $_getI64(16);
  @$pb.TagNumber(17)
  set meterImportedMwh($fixnum.Int64 value) => $_setInt64(16, value);
  @$pb.TagNumber(17)
  $core.bool hasMeterImportedMwh() => $_has(16);
  @$pb.TagNumber(17)
  void clearMeterImportedMwh() => $_clearField(17);

  /// The vendor's code (device.v1.HeatSourceReadings.alarm_code) last reported in the bucket
  /// while an alarm was active: a code reported a little after its alarm began is kept with the
  /// bucket it arrived in. Absent where no code was reported in the bucket while an alarm was
  /// active, or where the heat source reports none. Read only as the bucket is: never given to service, who are told of an alarm as a
  /// fault alone (device.v1.HeatSourceReadings).
  @$pb.TagNumber(18)
  $core.int get lastAlarmCode => $_getIZ(17);
  @$pb.TagNumber(18)
  set lastAlarmCode($core.int value) => $_setUnsignedInt32(17, value);
  @$pb.TagNumber(18)
  $core.bool hasLastAlarmCode() => $_has(17);
  @$pb.TagNumber(18)
  void clearLastAlarmCode() => $_clearField(18);
}

/// A heat source's history at one resolution, in reply to webrtc.v1.GetPlantHistory, read as
/// RoomHistory is: the same half-open range, kept_from, covered_from and covered_to, the same
/// cap and paging.
///
/// Whose it is is fixed when each bucket is made, by where the plant was then: a plant in a
/// home is its household's, and its buckets are read by that home's residents only, from the
/// start of their current residency, and erased with the home's wipe and its household's Clear
/// history (webrtc.v1 household.proto, WIPE; ClearClimateHistory); a plant outside homes is the
/// building's, read by the property owner and the gateway administrators. A bucket made while
/// the plant was in one place is never read as of another, wherever the plant is now.
///
/// Kept, for every plant, a home's as a building's: quarter hours for 180 days and hours for 25
/// months, so that a year's coefficient of performance can be set beside the year before. The
/// gateway's records hold no other tier for a plant.
class PlantHistory extends $pb.GeneratedMessage {
  factory PlantHistory({
    $core.String? plantId,
    $0.Timestamp? keptFrom,
    $core.Iterable<PlantHistorySample>? samples,
    RoomHistoryResolution? resolution,
    $0.Timestamp? coveredFrom,
    $0.Timestamp? coveredTo,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (keptFrom != null) result.keptFrom = keptFrom;
    if (samples != null) result.samples.addAll(samples);
    if (resolution != null) result.resolution = resolution;
    if (coveredFrom != null) result.coveredFrom = coveredFrom;
    if (coveredTo != null) result.coveredTo = coveredTo;
    return result;
  }

  PlantHistory._();

  factory PlantHistory.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PlantHistory.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PlantHistory',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..aOM<$0.Timestamp>(2, _omitFieldNames ? '' : 'keptFrom',
        subBuilder: $0.Timestamp.create)
    ..pc<PlantHistorySample>(
        3, _omitFieldNames ? '' : 'samples', $pb.PbFieldType.PM,
        subBuilder: PlantHistorySample.create)
    ..e<RoomHistoryResolution>(
        4, _omitFieldNames ? '' : 'resolution', $pb.PbFieldType.OE,
        defaultOrMaker:
            RoomHistoryResolution.ROOM_HISTORY_RESOLUTION_UNSPECIFIED,
        valueOf: RoomHistoryResolution.valueOf,
        enumValues: RoomHistoryResolution.values)
    ..aOM<$0.Timestamp>(5, _omitFieldNames ? '' : 'coveredFrom',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(6, _omitFieldNames ? '' : 'coveredTo',
        subBuilder: $0.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlantHistory clone() => PlantHistory()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlantHistory copyWith(void Function(PlantHistory) updates) =>
      super.copyWith((message) => updates(message as PlantHistory))
          as PlantHistory;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PlantHistory create() => PlantHistory._();
  @$core.override
  PlantHistory createEmptyInstance() => create();
  static $pb.PbList<PlantHistory> createRepeated() =>
      $pb.PbList<PlantHistory>();
  @$core.pragma('dart2js:noInline')
  static PlantHistory getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PlantHistory>(create);
  static PlantHistory? _defaultInstance;

  /// The plant (heating.v1.HeatingPlant.plant_id).
  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.Timestamp get keptFrom => $_getN(1);
  @$pb.TagNumber(2)
  set keptFrom($0.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKeptFrom() => $_has(1);
  @$pb.TagNumber(2)
  void clearKeptFrom() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Timestamp ensureKeptFrom() => $_ensure(1);

  @$pb.TagNumber(3)
  $pb.PbList<PlantHistorySample> get samples => $_getList(2);

  @$pb.TagNumber(4)
  RoomHistoryResolution get resolution => $_getN(3);
  @$pb.TagNumber(4)
  set resolution(RoomHistoryResolution value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasResolution() => $_has(3);
  @$pb.TagNumber(4)
  void clearResolution() => $_clearField(4);

  @$pb.TagNumber(5)
  $0.Timestamp get coveredFrom => $_getN(4);
  @$pb.TagNumber(5)
  set coveredFrom($0.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasCoveredFrom() => $_has(4);
  @$pb.TagNumber(5)
  void clearCoveredFrom() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.Timestamp ensureCoveredFrom() => $_ensure(4);

  @$pb.TagNumber(6)
  $0.Timestamp get coveredTo => $_getN(5);
  @$pb.TagNumber(6)
  set coveredTo($0.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasCoveredTo() => $_has(5);
  @$pb.TagNumber(6)
  void clearCoveredTo() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Timestamp ensureCoveredTo() => $_ensure(5);
}

/// An apartment's climate over one period.
///
/// Each room's mean is taken over the quarter hours of the period in which it was in this
/// apartment and had a value; coverage likewise counts only the quarter hours it was here,
/// and the apartment's mean is formed from the rooms' means as the summary's weighting says.
/// Every mean is optional: absent means nothing was known, never zero.
class ClimatePeriodMean extends $pb.GeneratedMessage {
  factory ClimatePeriodMean({
    $0.Timestamp? startsAt,
    $0.Timestamp? endsAt,
    $core.int? measuredCentidegrees,
    $core.int? targetCentidegrees,
    $core.int? measuredCoveragePermille,
    $core.int? targetCoveragePermille,
    $core.int? roomsMeasured,
    $core.int? rooms,
  }) {
    final result = create();
    if (startsAt != null) result.startsAt = startsAt;
    if (endsAt != null) result.endsAt = endsAt;
    if (measuredCentidegrees != null)
      result.measuredCentidegrees = measuredCentidegrees;
    if (targetCentidegrees != null)
      result.targetCentidegrees = targetCentidegrees;
    if (measuredCoveragePermille != null)
      result.measuredCoveragePermille = measuredCoveragePermille;
    if (targetCoveragePermille != null)
      result.targetCoveragePermille = targetCoveragePermille;
    if (roomsMeasured != null) result.roomsMeasured = roomsMeasured;
    if (rooms != null) result.rooms = rooms;
    return result;
  }

  ClimatePeriodMean._();

  factory ClimatePeriodMean.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ClimatePeriodMean.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClimatePeriodMean',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..aOM<$0.Timestamp>(1, _omitFieldNames ? '' : 'startsAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(2, _omitFieldNames ? '' : 'endsAt',
        subBuilder: $0.Timestamp.create)
    ..a<$core.int>(
        3, _omitFieldNames ? '' : 'measuredCentidegrees', $pb.PbFieldType.OS3)
    ..a<$core.int>(
        4, _omitFieldNames ? '' : 'targetCentidegrees', $pb.PbFieldType.OS3)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'measuredCoveragePermille',
        $pb.PbFieldType.OU3)
    ..a<$core.int>(
        6, _omitFieldNames ? '' : 'targetCoveragePermille', $pb.PbFieldType.OU3)
    ..a<$core.int>(
        7, _omitFieldNames ? '' : 'roomsMeasured', $pb.PbFieldType.OU3)
    ..a<$core.int>(8, _omitFieldNames ? '' : 'rooms', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClimatePeriodMean clone() => ClimatePeriodMean()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClimatePeriodMean copyWith(void Function(ClimatePeriodMean) updates) =>
      super.copyWith((message) => updates(message as ClimatePeriodMean))
          as ClimatePeriodMean;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ClimatePeriodMean create() => ClimatePeriodMean._();
  @$core.override
  ClimatePeriodMean createEmptyInstance() => create();
  static $pb.PbList<ClimatePeriodMean> createRepeated() =>
      $pb.PbList<ClimatePeriodMean>();
  @$core.pragma('dart2js:noInline')
  static ClimatePeriodMean getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClimatePeriodMean>(create);
  static ClimatePeriodMean? _defaultInstance;

  /// The period, half-open: starts_at <= t < ends_at.
  @$pb.TagNumber(1)
  $0.Timestamp get startsAt => $_getN(0);
  @$pb.TagNumber(1)
  set startsAt($0.Timestamp value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasStartsAt() => $_has(0);
  @$pb.TagNumber(1)
  void clearStartsAt() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.Timestamp ensureStartsAt() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.Timestamp get endsAt => $_getN(1);
  @$pb.TagNumber(2)
  set endsAt($0.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEndsAt() => $_has(1);
  @$pb.TagNumber(2)
  void clearEndsAt() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Timestamp ensureEndsAt() => $_ensure(1);

  /// The mean measured temperature, in centidegrees, taken from the building's own sensors
  /// only: in each room, the first of its building sensors that was heard. A reading from a
  /// sensor a resident owns never enters it.
  @$pb.TagNumber(3)
  $core.int get measuredCentidegrees => $_getIZ(2);
  @$pb.TagNumber(3)
  set measuredCentidegrees($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasMeasuredCentidegrees() => $_has(2);
  @$pb.TagNumber(3)
  void clearMeasuredCentidegrees() => $_clearField(3);

  /// The mean target, in centidegrees: RoomClimate.target_centidegrees — the temperature
  /// somebody asked for, not the effective target a mode set it back to, so that a
  /// setback is not reported as what the residents chose. The measured mean still falls
  /// while a home is set back; how much that reveals is governed by how long a period
  /// service may ask for (webrtc.v1.PrivacyDisclosure.climate_summary_period).
  @$pb.TagNumber(4)
  $core.int get targetCentidegrees => $_getIZ(3);
  @$pb.TagNumber(4)
  set targetCentidegrees($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasTargetCentidegrees() => $_has(3);
  @$pb.TagNumber(4)
  void clearTargetCentidegrees() => $_clearField(4);

  /// How much of the period the means rest on, in thousandths: the quarter hours with a
  /// value, summed over the apartment's rooms, divided by the quarter hours each room was in
  /// the apartment during the period, summed likewise. A room with no sensor, or one that
  /// went quiet, lowers it — a mean with low coverage describes part of the apartment, or
  /// part of the period.
  @$pb.TagNumber(5)
  $core.int get measuredCoveragePermille => $_getIZ(4);
  @$pb.TagNumber(5)
  set measuredCoveragePermille($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMeasuredCoveragePermille() => $_has(4);
  @$pb.TagNumber(5)
  void clearMeasuredCoveragePermille() => $_clearField(5);

  @$pb.TagNumber(6)
  $core.int get targetCoveragePermille => $_getIZ(5);
  @$pb.TagNumber(6)
  set targetCoveragePermille($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTargetCoveragePermille() => $_has(5);
  @$pb.TagNumber(6)
  void clearTargetCoveragePermille() => $_clearField(6);

  /// The rooms that contributed a measured value, of the rooms the apartment had at any time
  /// in the period.
  @$pb.TagNumber(7)
  $core.int get roomsMeasured => $_getIZ(6);
  @$pb.TagNumber(7)
  set roomsMeasured($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasRoomsMeasured() => $_has(6);
  @$pb.TagNumber(7)
  void clearRoomsMeasured() => $_clearField(7);

  @$pb.TagNumber(8)
  $core.int get rooms => $_getIZ(7);
  @$pb.TagNumber(8)
  set rooms($core.int value) => $_setUnsignedInt32(7, value);
  @$pb.TagNumber(8)
  $core.bool hasRooms() => $_has(7);
  @$pb.TagNumber(8)
  void clearRooms() => $_clearField(8);
}

/// An apartment's climate as means over whole periods, in reply to
/// webrtc.v1.GetApartmentClimateSummary. What a party who does not live there may know of
/// how warm it is kept — see webrtc.v1.PrivacyDisclosure.
///
/// Only CLOSED periods are given. The period running now is never included, so that a
/// summary cannot be polled into a live reading.
class ApartmentClimateSummary extends $pb.GeneratedMessage {
  factory ApartmentClimateSummary({
    $1.SpaceId? apartmentId,
    ClimateSummaryPeriod? period,
    ClimateSummaryWeighting? weighting,
    $0.Timestamp? keptFrom,
    $core.Iterable<ClimatePeriodMean>? periods,
  }) {
    final result = create();
    if (apartmentId != null) result.apartmentId = apartmentId;
    if (period != null) result.period = period;
    if (weighting != null) result.weighting = weighting;
    if (keptFrom != null) result.keptFrom = keptFrom;
    if (periods != null) result.periods.addAll(periods);
    return result;
  }

  ApartmentClimateSummary._();

  factory ApartmentClimateSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ApartmentClimateSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApartmentClimateSummary',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.climate.v1'),
      createEmptyInstance: create)
    ..aOM<$1.SpaceId>(1, _omitFieldNames ? '' : 'apartmentId',
        subBuilder: $1.SpaceId.create)
    ..e<ClimateSummaryPeriod>(
        2, _omitFieldNames ? '' : 'period', $pb.PbFieldType.OE,
        defaultOrMaker: ClimateSummaryPeriod.CLIMATE_SUMMARY_PERIOD_UNSPECIFIED,
        valueOf: ClimateSummaryPeriod.valueOf,
        enumValues: ClimateSummaryPeriod.values)
    ..e<ClimateSummaryWeighting>(
        3, _omitFieldNames ? '' : 'weighting', $pb.PbFieldType.OE,
        defaultOrMaker:
            ClimateSummaryWeighting.CLIMATE_SUMMARY_WEIGHTING_UNSPECIFIED,
        valueOf: ClimateSummaryWeighting.valueOf,
        enumValues: ClimateSummaryWeighting.values)
    ..aOM<$0.Timestamp>(4, _omitFieldNames ? '' : 'keptFrom',
        subBuilder: $0.Timestamp.create)
    ..pc<ClimatePeriodMean>(
        5, _omitFieldNames ? '' : 'periods', $pb.PbFieldType.PM,
        subBuilder: ClimatePeriodMean.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApartmentClimateSummary clone() =>
      ApartmentClimateSummary()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApartmentClimateSummary copyWith(
          void Function(ApartmentClimateSummary) updates) =>
      super.copyWith((message) => updates(message as ApartmentClimateSummary))
          as ApartmentClimateSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ApartmentClimateSummary create() => ApartmentClimateSummary._();
  @$core.override
  ApartmentClimateSummary createEmptyInstance() => create();
  static $pb.PbList<ApartmentClimateSummary> createRepeated() =>
      $pb.PbList<ApartmentClimateSummary>();
  @$core.pragma('dart2js:noInline')
  static ApartmentClimateSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ApartmentClimateSummary>(create);
  static ApartmentClimateSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $1.SpaceId get apartmentId => $_getN(0);
  @$pb.TagNumber(1)
  set apartmentId($1.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasApartmentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearApartmentId() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.SpaceId ensureApartmentId() => $_ensure(0);

  @$pb.TagNumber(2)
  ClimateSummaryPeriod get period => $_getN(1);
  @$pb.TagNumber(2)
  set period(ClimateSummaryPeriod value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPeriod() => $_has(1);
  @$pb.TagNumber(2)
  void clearPeriod() => $_clearField(2);

  @$pb.TagNumber(3)
  ClimateSummaryWeighting get weighting => $_getN(2);
  @$pb.TagNumber(3)
  set weighting(ClimateSummaryWeighting value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasWeighting() => $_has(2);
  @$pb.TagNumber(3)
  void clearWeighting() => $_clearField(3);

  /// The start of the earliest period the gateway still holds that the recipient may be
  /// given: for a resident of this apartment, no earlier than their current residency; for
  /// anyone else, of the length disclosed now, and no earlier than the first such period
  /// after it was last changed (see webrtc.v1.PrivacyDisclosure.climate_summary_period).
  @$pb.TagNumber(4)
  $0.Timestamp get keptFrom => $_getN(3);
  @$pb.TagNumber(4)
  set keptFrom($0.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasKeptFrom() => $_has(3);
  @$pb.TagNumber(4)
  void clearKeptFrom() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Timestamp ensureKeptFrom() => $_ensure(3);

  /// The periods within the requested range, in order of starts_at.
  @$pb.TagNumber(5)
  $pb.PbList<ClimatePeriodMean> get periods => $_getList(4);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
