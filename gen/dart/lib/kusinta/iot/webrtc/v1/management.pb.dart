// This is a generated file - do not edit.
//
// Generated from kusinta/iot/webrtc/v1/management.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../../../google/protobuf/timestamp.pb.dart' as $2;
import '../../access/v1/acl.pbenum.dart' as $14;
import '../../access/v1/roles.pbenum.dart' as $13;
import '../../accountlink/v1/account_link.pbenum.dart' as $15;
import '../../climate/v1/climate.pb.dart' as $5;
import '../../commissioning/v1/commissioning.pb.dart' as $8;
import '../../common/v1/types.pb.dart' as $10;
import '../../heating/v1/heating.pb.dart' as $9;
import '../../identity/v1/identity.pb.dart' as $0;
import '../../link/v1/link.pb.dart' as $4;
import '../../planning/v1/planning.pb.dart' as $6;
import '../../space/v1/space.pb.dart' as $3;
import '../../vendor/lorawan/v1/lorawan.pb.dart' as $1;
import 'household.pb.dart' as $7;
import 'invite.pb.dart' as $11;
import 'management.pbenum.dart';
import 'members.pb.dart' as $12;

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'management.pbenum.dart';

/// Creates a space. A space with no parent_space_id is top level, which is a
/// stronger request than it looks: there is no parent whose reach could authorize
/// it, so it is reserved to the gateway's administrator.
///
/// Under an apartment only a room may be created. Creating in a home is guarded as
/// UpdateSpace is, and refused whatever the caller where UpdateSpace's structure rules would
/// refuse it.
///
/// An apartment is created by the property owner or the gateway's administrators, with a name
/// that identifies it in the building (space.v1.Space.name); an empty name is INVALID_REQUEST.
class CreateSpace extends $pb.GeneratedMessage {
  factory CreateSpace({
    $10.SpaceType? spaceType,
    $core.String? name,
    $core.String? description,
    $core.int? floor,
    $0.SpaceId? parentSpaceId,
    $core.String? timeZone,
    $3.RoomType? roomType,
  }) {
    final result = create();
    if (spaceType != null) result.spaceType = spaceType;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (floor != null) result.floor = floor;
    if (parentSpaceId != null) result.parentSpaceId = parentSpaceId;
    if (timeZone != null) result.timeZone = timeZone;
    if (roomType != null) result.roomType = roomType;
    return result;
  }

  CreateSpace._();

  factory CreateSpace.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateSpace.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateSpace',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..e<$10.SpaceType>(
        1, _omitFieldNames ? '' : 'spaceType', $pb.PbFieldType.OE,
        defaultOrMaker: $10.SpaceType.SPACE_TYPE_UNSPECIFIED,
        valueOf: $10.SpaceType.valueOf,
        enumValues: $10.SpaceType.values)
    ..aOS(2, _omitFieldNames ? '' : 'name')
    ..aOS(3, _omitFieldNames ? '' : 'description')
    ..a<$core.int>(4, _omitFieldNames ? '' : 'floor', $pb.PbFieldType.O3)
    ..aOM<$0.SpaceId>(5, _omitFieldNames ? '' : 'parentSpaceId',
        subBuilder: $0.SpaceId.create)
    ..aOS(6, _omitFieldNames ? '' : 'timeZone')
    ..e<$3.RoomType>(7, _omitFieldNames ? '' : 'roomType', $pb.PbFieldType.OE,
        defaultOrMaker: $3.RoomType.ROOM_TYPE_UNSPECIFIED,
        valueOf: $3.RoomType.valueOf,
        enumValues: $3.RoomType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateSpace clone() => CreateSpace()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateSpace copyWith(void Function(CreateSpace) updates) =>
      super.copyWith((message) => updates(message as CreateSpace))
          as CreateSpace;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateSpace create() => CreateSpace._();
  @$core.override
  CreateSpace createEmptyInstance() => create();
  static $pb.PbList<CreateSpace> createRepeated() => $pb.PbList<CreateSpace>();
  @$core.pragma('dart2js:noInline')
  static CreateSpace getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateSpace>(create);
  static CreateSpace? _defaultInstance;

  @$pb.TagNumber(1)
  $10.SpaceType get spaceType => $_getN(0);
  @$pb.TagNumber(1)
  set spaceType($10.SpaceType value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceType() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceType() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get name => $_getSZ(1);
  @$pb.TagNumber(2)
  set name($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasName() => $_has(1);
  @$pb.TagNumber(2)
  void clearName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get description => $_getSZ(2);
  @$pb.TagNumber(3)
  set description($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasDescription() => $_has(2);
  @$pb.TagNumber(3)
  void clearDescription() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get floor => $_getIZ(3);
  @$pb.TagNumber(4)
  set floor($core.int value) => $_setSignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasFloor() => $_has(3);
  @$pb.TagNumber(4)
  void clearFloor() => $_clearField(4);

  @$pb.TagNumber(5)
  $0.SpaceId get parentSpaceId => $_getN(4);
  @$pb.TagNumber(5)
  set parentSpaceId($0.SpaceId value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasParentSpaceId() => $_has(4);
  @$pb.TagNumber(5)
  void clearParentSpaceId() => $_clearField(5);
  @$pb.TagNumber(5)
  $0.SpaceId ensureParentSpaceId() => $_ensure(4);

  /// An IANA time zone name, e.g. "Europe/Stockholm". Accepted only on a building — a
  /// top-level space — and refused on any other. Unset leaves it unknown.
  @$pb.TagNumber(6)
  $core.String get timeZone => $_getSZ(5);
  @$pb.TagNumber(6)
  set timeZone($core.String value) => $_setString(5, value);
  @$pb.TagNumber(6)
  $core.bool hasTimeZone() => $_has(5);
  @$pb.TagNumber(6)
  void clearTimeZone() => $_clearField(6);

  /// On a ROOM only (space.v1.Space.room_type); refused on any other type as INVALID_REQUEST.
  @$pb.TagNumber(7)
  $3.RoomType get roomType => $_getN(6);
  @$pb.TagNumber(7)
  set roomType($3.RoomType value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasRoomType() => $_has(6);
  @$pb.TagNumber(7)
  void clearRoomType() => $_clearField(7);
}

enum UpdateSpace_ParentChange { parentSpaceId, detach, notSet }

/// Changes a space in place. Changes that would take a space into or out of a home, or move
/// a home, are guarded by the gateway; a caller not allowed is refused as NOT_ENTITLED. A
/// change is refused whatever the caller if it would leave anything but a room under an
/// apartment, an apartment in a home, or — among what the caller can see — a device in two
/// homes or a link across a home's boundary. What the caller cannot see never refuses it: a
/// device a resident owns that would leave its owner's home, enter a home not theirs or sit
/// in two homes is taken out of the moving space instead — staying in its owner's home,
/// filed on the apartment, where it was in it — and any link it would carry across a
/// boundary is removed. Changing the type of a space that has members needs
/// ROLE_PROPERTY_OWNER or ROLE_GATEWAY_ADMIN, who see them, and is refused if it would
/// leave a RESIDENT membership on a room, as INVALID_REQUEST with metadata
/// {"reason": "resident_on_room"}.
///
/// An apartment keeps its type while its household data is there. A change of an apartment's
/// type is refused as FAILED_PRECONDITION with metadata {"reason": "handover_pending"} while a
/// handover of the home is under way: pending (household.proto, HANDOVER, VACANCY), confirmed
/// but its wipe not yet done, or its last residency ended and no handover recorded yet. It is
/// refused as FAILED_PRECONDITION with metadata {"reason": "home_occupied"} while any residency
/// of the home names someone: a current resident, or a past household whose data has not been
/// wiped. The home's household data goes by a handover first (household.proto, HANDOVER, WIPE),
/// never by a retype away and back. Neither refuses a change that leaves the type as it is, a
/// rename among them. Every other check is made first — who may make the change, and the
/// refusals of its shape as INVALID_REQUEST, "resident_on_room" among them — and
/// "handover_pending" before "home_occupied".
///
/// The name of an apartment is the building's identifier for it (space.v1.Space.name), and is
/// changed only by the property owner or the gateway's administrators: from anyone else, a
/// request setting it is refused whole as NOT_ENTITLED. The household names its home with
/// SetHomeName instead.
///
/// A heating record the change would leave across a home's boundary is refused or undone as
/// HEATING ACROSS A HOME says.
///
/// Every descriptive field carries explicit presence: absent means leave it alone, present
/// means set it to this — including to the empty string, which is how a description is
/// cleared.
class UpdateSpace extends $pb.GeneratedMessage {
  factory UpdateSpace({
    $0.SpaceId? spaceId,
    $10.SpaceType? spaceType,
    $core.String? name,
    $core.String? description,
    $core.int? floor,
    $0.SpaceId? parentSpaceId,
    $core.bool? detach,
    $core.String? timeZone,
    $3.RoomType? roomType,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (spaceType != null) result.spaceType = spaceType;
    if (name != null) result.name = name;
    if (description != null) result.description = description;
    if (floor != null) result.floor = floor;
    if (parentSpaceId != null) result.parentSpaceId = parentSpaceId;
    if (detach != null) result.detach = detach;
    if (timeZone != null) result.timeZone = timeZone;
    if (roomType != null) result.roomType = roomType;
    return result;
  }

  UpdateSpace._();

  factory UpdateSpace.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateSpace.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, UpdateSpace_ParentChange>
      _UpdateSpace_ParentChangeByTag = {
    6: UpdateSpace_ParentChange.parentSpaceId,
    7: UpdateSpace_ParentChange.detach,
    0: UpdateSpace_ParentChange.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateSpace',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..oo(0, [6, 7])
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..e<$10.SpaceType>(
        2, _omitFieldNames ? '' : 'spaceType', $pb.PbFieldType.OE,
        defaultOrMaker: $10.SpaceType.SPACE_TYPE_UNSPECIFIED,
        valueOf: $10.SpaceType.valueOf,
        enumValues: $10.SpaceType.values)
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..aOS(4, _omitFieldNames ? '' : 'description')
    ..a<$core.int>(5, _omitFieldNames ? '' : 'floor', $pb.PbFieldType.O3)
    ..aOM<$0.SpaceId>(6, _omitFieldNames ? '' : 'parentSpaceId',
        subBuilder: $0.SpaceId.create)
    ..aOB(7, _omitFieldNames ? '' : 'detach')
    ..aOS(8, _omitFieldNames ? '' : 'timeZone')
    ..e<$3.RoomType>(9, _omitFieldNames ? '' : 'roomType', $pb.PbFieldType.OE,
        defaultOrMaker: $3.RoomType.ROOM_TYPE_UNSPECIFIED,
        valueOf: $3.RoomType.valueOf,
        enumValues: $3.RoomType.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSpace clone() => UpdateSpace()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateSpace copyWith(void Function(UpdateSpace) updates) =>
      super.copyWith((message) => updates(message as UpdateSpace))
          as UpdateSpace;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateSpace create() => UpdateSpace._();
  @$core.override
  UpdateSpace createEmptyInstance() => create();
  static $pb.PbList<UpdateSpace> createRepeated() => $pb.PbList<UpdateSpace>();
  @$core.pragma('dart2js:noInline')
  static UpdateSpace getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateSpace>(create);
  static UpdateSpace? _defaultInstance;

  UpdateSpace_ParentChange whichParentChange() =>
      _UpdateSpace_ParentChangeByTag[$_whichOneof(0)]!;
  void clearParentChange() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  @$pb.TagNumber(2)
  $10.SpaceType get spaceType => $_getN(1);
  @$pb.TagNumber(2)
  set spaceType($10.SpaceType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSpaceType() => $_has(1);
  @$pb.TagNumber(2)
  void clearSpaceType() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get description => $_getSZ(3);
  @$pb.TagNumber(4)
  set description($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDescription() => $_has(3);
  @$pb.TagNumber(4)
  void clearDescription() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.int get floor => $_getIZ(4);
  @$pb.TagNumber(5)
  set floor($core.int value) => $_setSignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFloor() => $_has(4);
  @$pb.TagNumber(5)
  void clearFloor() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.SpaceId get parentSpaceId => $_getN(5);
  @$pb.TagNumber(6)
  set parentSpaceId($0.SpaceId value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasParentSpaceId() => $_has(5);
  @$pb.TagNumber(6)
  void clearParentSpaceId() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.SpaceId ensureParentSpaceId() => $_ensure(5);

  @$pb.TagNumber(7)
  $core.bool get detach => $_getBF(6);
  @$pb.TagNumber(7)
  set detach($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasDetach() => $_has(6);
  @$pb.TagNumber(7)
  void clearDetach() => $_clearField(7);

  /// An IANA time zone name, e.g. "Europe/Stockholm". Accepted only on a building — a
  /// top-level space — and refused on any other. Unset leaves it unchanged; the empty
  /// string clears it.
  @$pb.TagNumber(8)
  $core.String get timeZone => $_getSZ(7);
  @$pb.TagNumber(8)
  set timeZone($core.String value) => $_setString(7, value);
  @$pb.TagNumber(8)
  $core.bool hasTimeZone() => $_has(7);
  @$pb.TagNumber(8)
  void clearTimeZone() => $_clearField(8);

  /// Set: the room's type changes (UNSPECIFIED clears it). On a ROOM only.
  @$pb.TagNumber(9)
  $3.RoomType get roomType => $_getN(8);
  @$pb.TagNumber(9)
  set roomType($3.RoomType value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasRoomType() => $_has(8);
  @$pb.TagNumber(9)
  void clearRoomType() => $_clearField(9);
}

/// Deletes a space. Refused if the space still holds devices or sub-spaces unless
/// cascade is set, so that emptying a building is always something the caller
/// asked for rather than something a stale client did by accident. Deleting a home, or
/// anything in one, is guarded as UpdateSpace is, heating records included
/// (HEATING ACROSS A HOME).
///
/// Refused as FAILED_PRECONDITION with metadata {"reason": "handover_pending"}, cascade or not,
/// while a handover is under way, as UpdateSpace has it, of the home deleted or of any home
/// beneath the space: a household's records go by its wipe (household.proto, WIPE), never by a
/// deletion. Refused as FAILED_PRECONDITION with metadata {"reason": "home_occupied"}, cascade or
/// not, while any residency of the home deleted, or of any home beneath the space, names someone:
/// a current resident, or a past household whose data has not been wiped. The home's household
/// data goes by a handover first (household.proto, HANDOVER, WIPE), and no residency names a home
/// that was deleted. "handover_pending" is checked before "home_occupied".
class DeleteSpace extends $pb.GeneratedMessage {
  factory DeleteSpace({
    $0.SpaceId? spaceId,
    $core.bool? cascade,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (cascade != null) result.cascade = cascade;
    return result;
  }

  DeleteSpace._();

  factory DeleteSpace.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeleteSpace.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeleteSpace',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..aOB(2, _omitFieldNames ? '' : 'cascade')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteSpace clone() => DeleteSpace()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeleteSpace copyWith(void Function(DeleteSpace) updates) =>
      super.copyWith((message) => updates(message as DeleteSpace))
          as DeleteSpace;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeleteSpace create() => DeleteSpace._();
  @$core.override
  DeleteSpace createEmptyInstance() => create();
  static $pb.PbList<DeleteSpace> createRepeated() => $pb.PbList<DeleteSpace>();
  @$core.pragma('dart2js:noInline')
  static DeleteSpace getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeleteSpace>(create);
  static DeleteSpace? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get cascade => $_getBF(1);
  @$pb.TagNumber(2)
  set cascade($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasCascade() => $_has(1);
  @$pb.TagNumber(2)
  void clearCascade() => $_clearField(2);
}

/// Adds a user to a space, granting them reach of it and everything beneath it — except
/// that a RESIDENT membership reaches no home beneath it (see access.v1.MembershipRelation).
/// The user need not be known to the gateway beforehand — identities are minted by
/// the token issuer, and this records that one of them belongs here.
///
/// Assigning a user who is already a member changes their relation to the space.
/// RESIDENT is refused on a room; see access.v1.MembershipRelation.
///
/// HOUSEHOLD_ADMIN cannot be asked for through it: it is refused as INVALID_REQUEST, since that
/// comes only by promotion or appointment (household.proto). A RESIDENT assignment into a home
/// with no resident still makes its assignee the household admin, as the home's first resident
/// (household.proto, FIRST RESIDENT). A HOUSEHOLD_ADMIN membership is never changed through it:
/// assigning onto one is refused as FAILED_PRECONDITION with metadata {"reason":
/// "household_admin"}; DemoteHouseholdAdmin and RemoveUserFromSpace are how it ends.
///
/// A home's household approves who joins it. A property owner or an administrator who is not a
/// household admin of the home, assigning RESIDENT on an apartment someone lives in to someone
/// not already its resident, a change from another relation included, is refused as
/// FAILED_PRECONDITION with metadata {"reason": "household_approval"}: staff invite them
/// instead, and the household answers the join request (invite.proto, HOUSEHOLD-ANSWERED
/// REQUESTS). It is checked after "household_admin" and the refusals that tell a caller nothing
/// new.
///
/// Who may change who belongs to a home is restricted by the gateway; a caller not allowed is
/// refused as NOT_ENTITLED. Residents see who is filed on their home in Space.members.
///
/// A membership the caller is not told of under this user id (a residency, to anyone outside
/// its household: access.v1.MembershipRelation, RESIDENCY IDS) is never changed through it:
/// assigning onto it is refused as NOT_ENTITLED, and RemoveUserFromSpace answers as for one
/// that does not exist. user_id is never a residency id.
///
/// While a vacated handover of the home is pending, the property owner or a gateway
/// administrator assigning RESIDENT to someone outside the departing household completes it
/// first rather than being refused as "handover_pending" (household.proto, QUICK TURNOVER).
class AssignUserToSpace extends $pb.GeneratedMessage {
  factory AssignUserToSpace({
    $0.SpaceId? spaceId,
    $0.UserId? userId,
    $13.MembershipRelation? relation,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (userId != null) result.userId = userId;
    if (relation != null) result.relation = relation;
    return result;
  }

  AssignUserToSpace._();

  factory AssignUserToSpace.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AssignUserToSpace.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AssignUserToSpace',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..aOM<$0.UserId>(2, _omitFieldNames ? '' : 'userId',
        subBuilder: $0.UserId.create)
    ..e<$13.MembershipRelation>(
        4, _omitFieldNames ? '' : 'relation', $pb.PbFieldType.OE,
        defaultOrMaker: $13.MembershipRelation.MEMBERSHIP_RELATION_UNSPECIFIED,
        valueOf: $13.MembershipRelation.valueOf,
        enumValues: $13.MembershipRelation.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AssignUserToSpace clone() => AssignUserToSpace()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AssignUserToSpace copyWith(void Function(AssignUserToSpace) updates) =>
      super.copyWith((message) => updates(message as AssignUserToSpace))
          as AssignUserToSpace;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AssignUserToSpace create() => AssignUserToSpace._();
  @$core.override
  AssignUserToSpace createEmptyInstance() => create();
  static $pb.PbList<AssignUserToSpace> createRepeated() =>
      $pb.PbList<AssignUserToSpace>();
  @$core.pragma('dart2js:noInline')
  static AssignUserToSpace getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AssignUserToSpace>(create);
  static AssignUserToSpace? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.UserId get userId => $_getN(1);
  @$pb.TagNumber(2)
  set userId($0.UserId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.UserId ensureUserId() => $_ensure(1);

  /// How the user stands to the space — whether they live there or are there for the
  /// building. Required: UNSPECIFIED is refused, never defaulted. See
  /// access.v1.MembershipRelation for what each lets a member see of a home.
  @$pb.TagNumber(4)
  $13.MembershipRelation get relation => $_getN(2);
  @$pb.TagNumber(4)
  set relation($13.MembershipRelation value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasRelation() => $_has(2);
  @$pb.TagNumber(4)
  void clearRelation() => $_clearField(4);
}

/// Removes a user's membership of a space. Losing reach also drops whatever the
/// user was streaming from it, announced by LivePermissionUpdate.
///
/// Removing someone else from a home is guarded as assigning is: within the household, it is a
/// household admin's (household.proto). Anyone may remove themselves, save the last household
/// admin of a home that has other residents ("last_household_admin", household.proto, LAST
/// ADMIN, which also refuses a household admin removing another when that would leave none). A
/// membership the caller is not told of under the user id given (see AssignUserToSpace) is
/// answered as one that does not exist, and stays.
///
/// user_id may be a residency id (access.v1.MembershipRelation, RESIDENCY IDS): it then ends
/// that residency, if space_id is its home, and answers as for one that does not exist
/// otherwise. This is how a property owner or an administrator ends the residency of
/// someone who moved out.
class RemoveUserFromSpace extends $pb.GeneratedMessage {
  factory RemoveUserFromSpace({
    $0.SpaceId? spaceId,
    $0.UserId? userId,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (userId != null) result.userId = userId;
    return result;
  }

  RemoveUserFromSpace._();

  factory RemoveUserFromSpace.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RemoveUserFromSpace.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveUserFromSpace',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..aOM<$0.UserId>(2, _omitFieldNames ? '' : 'userId',
        subBuilder: $0.UserId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveUserFromSpace clone() => RemoveUserFromSpace()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveUserFromSpace copyWith(void Function(RemoveUserFromSpace) updates) =>
      super.copyWith((message) => updates(message as RemoveUserFromSpace))
          as RemoveUserFromSpace;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RemoveUserFromSpace create() => RemoveUserFromSpace._();
  @$core.override
  RemoveUserFromSpace createEmptyInstance() => create();
  static $pb.PbList<RemoveUserFromSpace> createRepeated() =>
      $pb.PbList<RemoveUserFromSpace>();
  @$core.pragma('dart2js:noInline')
  static RemoveUserFromSpace getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveUserFromSpace>(create);
  static RemoveUserFromSpace? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.UserId get userId => $_getN(1);
  @$pb.TagNumber(2)
  set userId($0.UserId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUserId() => $_has(1);
  @$pb.TagNumber(2)
  void clearUserId() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.UserId ensureUserId() => $_ensure(1);
}

/// Files a device into a space. A device may sit in several spaces at once; this
/// is additive, and filing a device where it already sits is a no-op.
///
/// Into a home go only the building's own devices and devices its residents own, and a
/// device belongs to one home at most; filing into, out of or beside a home is guarded by
/// the gateway, and within the household it is a household admin's, save a device a resident
/// owns, which its owner files (household.proto). A caller not allowed is refused as
/// NOT_ENTITLED, and filing that would leave a link the caller can see across a home's
/// boundary is refused whatever the caller; one they cannot see is removed instead. A heating
/// record left across it is refused or undone as HEATING ACROSS A HOME says.
class PlaceDeviceInSpace extends $pb.GeneratedMessage {
  factory PlaceDeviceInSpace({
    $0.DeviceId? deviceId,
    $0.SpaceId? spaceId,
  }) {
    final result = create();
    if (deviceId != null) result.deviceId = deviceId;
    if (spaceId != null) result.spaceId = spaceId;
    return result;
  }

  PlaceDeviceInSpace._();

  factory PlaceDeviceInSpace.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PlaceDeviceInSpace.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PlaceDeviceInSpace',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.DeviceId>(1, _omitFieldNames ? '' : 'deviceId',
        subBuilder: $0.DeviceId.create)
    ..aOM<$0.SpaceId>(2, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlaceDeviceInSpace clone() => PlaceDeviceInSpace()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PlaceDeviceInSpace copyWith(void Function(PlaceDeviceInSpace) updates) =>
      super.copyWith((message) => updates(message as PlaceDeviceInSpace))
          as PlaceDeviceInSpace;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PlaceDeviceInSpace create() => PlaceDeviceInSpace._();
  @$core.override
  PlaceDeviceInSpace createEmptyInstance() => create();
  static $pb.PbList<PlaceDeviceInSpace> createRepeated() =>
      $pb.PbList<PlaceDeviceInSpace>();
  @$core.pragma('dart2js:noInline')
  static PlaceDeviceInSpace getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PlaceDeviceInSpace>(create);
  static PlaceDeviceInSpace? _defaultInstance;

  @$pb.TagNumber(1)
  $0.DeviceId get deviceId => $_getN(0);
  @$pb.TagNumber(1)
  set deviceId($0.DeviceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.DeviceId ensureDeviceId() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.SpaceId get spaceId => $_getN(1);
  @$pb.TagNumber(2)
  set spaceId($0.SpaceId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSpaceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSpaceId() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.SpaceId ensureSpaceId() => $_ensure(1);
}

/// Takes a device out of one space, leaving any others intact. A device in no
/// space and with no owner is unfiled, and visible only to the administrator.
///
/// Taking a device out of a home is guarded as PlaceDeviceInSpace is, and removes its links
/// to devices still in the home; a heating record it would leave across the boundary is refused
/// or undone as HEATING ACROSS A HOME says.
class RemoveDeviceFromSpace extends $pb.GeneratedMessage {
  factory RemoveDeviceFromSpace({
    $0.DeviceId? deviceId,
    $0.SpaceId? spaceId,
  }) {
    final result = create();
    if (deviceId != null) result.deviceId = deviceId;
    if (spaceId != null) result.spaceId = spaceId;
    return result;
  }

  RemoveDeviceFromSpace._();

  factory RemoveDeviceFromSpace.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RemoveDeviceFromSpace.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveDeviceFromSpace',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.DeviceId>(1, _omitFieldNames ? '' : 'deviceId',
        subBuilder: $0.DeviceId.create)
    ..aOM<$0.SpaceId>(2, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveDeviceFromSpace clone() =>
      RemoveDeviceFromSpace()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveDeviceFromSpace copyWith(
          void Function(RemoveDeviceFromSpace) updates) =>
      super.copyWith((message) => updates(message as RemoveDeviceFromSpace))
          as RemoveDeviceFromSpace;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RemoveDeviceFromSpace create() => RemoveDeviceFromSpace._();
  @$core.override
  RemoveDeviceFromSpace createEmptyInstance() => create();
  static $pb.PbList<RemoveDeviceFromSpace> createRepeated() =>
      $pb.PbList<RemoveDeviceFromSpace>();
  @$core.pragma('dart2js:noInline')
  static RemoveDeviceFromSpace getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveDeviceFromSpace>(create);
  static RemoveDeviceFromSpace? _defaultInstance;

  @$pb.TagNumber(1)
  $0.DeviceId get deviceId => $_getN(0);
  @$pb.TagNumber(1)
  set deviceId($0.DeviceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.DeviceId ensureDeviceId() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.SpaceId get spaceId => $_getN(1);
  @$pb.TagNumber(2)
  set spaceId($0.SpaceId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSpaceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSpaceId() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.SpaceId ensureSpaceId() => $_ensure(1);
}

/// Takes ownership of a device. Ownership is reach in its own right: an owner may
/// see and control their device whatever their gateway-wide role permits, and may
/// file it into spaces they belong to, and the rooms of a home they live in — though into a
/// home only if they live there (see PlaceDeviceInSpace).
///
/// Only a RESIDENT claim makes the caller the owner. A COMPANY claim records that the
/// building owns the device, names no person, and grants the caller no reach. The gateway keeps
/// who made it for 24 hours only, for ReleaseDevice's undo, shows it to nobody, and erases it
/// then, or sooner with that person. Claims of a device in a home, or of one already claimed,
/// are restricted by the gateway. A claim, with initial_space_id or without, that would leave a
/// heating record across a home's boundary is refused or undone as HEATING ACROSS A HOME says.
///
/// WHICH CLAIM. The claim states its ownership, and the gateway never defaults it: one with
/// neither is refused as INVALID_REQUEST. A COMPANY claim is accepted only from a filing role,
/// and refused as NOT_ENTITLED from anyone else, since it would grant them nothing of the device.
/// A filing role may make either, in a home it lives in too: someone who both lives in a home
/// and files for the building (the property owner, a technician or the gateway's administrator,
/// filing the building's equipment in their own home) says which the device is, the building's
/// or their own, and nothing about the caller decides it for them. A client SHOULD ask that person, and may choose
/// for everyone else: COMPANY for a filing role outside the homes it lives in, RESIDENT for
/// anyone without one.
class ClaimDevice extends $pb.GeneratedMessage {
  factory ClaimDevice({
    $0.DeviceId? deviceId,
    $10.DeviceOwnershipType? ownership,
    $0.SpaceId? initialSpaceId,
    $core.String? possessionProof,
  }) {
    final result = create();
    if (deviceId != null) result.deviceId = deviceId;
    if (ownership != null) result.ownership = ownership;
    if (initialSpaceId != null) result.initialSpaceId = initialSpaceId;
    if (possessionProof != null) result.possessionProof = possessionProof;
    return result;
  }

  ClaimDevice._();

  factory ClaimDevice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ClaimDevice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClaimDevice',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.DeviceId>(1, _omitFieldNames ? '' : 'deviceId',
        subBuilder: $0.DeviceId.create)
    ..e<$10.DeviceOwnershipType>(
        2, _omitFieldNames ? '' : 'ownership', $pb.PbFieldType.OE,
        defaultOrMaker:
            $10.DeviceOwnershipType.DEVICE_OWNERSHIP_TYPE_UNSPECIFIED,
        valueOf: $10.DeviceOwnershipType.valueOf,
        enumValues: $10.DeviceOwnershipType.values)
    ..aOM<$0.SpaceId>(3, _omitFieldNames ? '' : 'initialSpaceId',
        subBuilder: $0.SpaceId.create)
    ..aOS(4, _omitFieldNames ? '' : 'possessionProof')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClaimDevice clone() => ClaimDevice()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClaimDevice copyWith(void Function(ClaimDevice) updates) =>
      super.copyWith((message) => updates(message as ClaimDevice))
          as ClaimDevice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ClaimDevice create() => ClaimDevice._();
  @$core.override
  ClaimDevice createEmptyInstance() => create();
  static $pb.PbList<ClaimDevice> createRepeated() => $pb.PbList<ClaimDevice>();
  @$core.pragma('dart2js:noInline')
  static ClaimDevice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClaimDevice>(create);
  static ClaimDevice? _defaultInstance;

  @$pb.TagNumber(1)
  $0.DeviceId get deviceId => $_getN(0);
  @$pb.TagNumber(1)
  set deviceId($0.DeviceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.DeviceId ensureDeviceId() => $_ensure(0);

  @$pb.TagNumber(2)
  $10.DeviceOwnershipType get ownership => $_getN(1);
  @$pb.TagNumber(2)
  set ownership($10.DeviceOwnershipType value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasOwnership() => $_has(1);
  @$pb.TagNumber(2)
  void clearOwnership() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.SpaceId get initialSpaceId => $_getN(2);
  @$pb.TagNumber(3)
  set initialSpaceId($0.SpaceId value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasInitialSpaceId() => $_has(2);
  @$pb.TagNumber(3)
  void clearInitialSpaceId() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.SpaceId ensureInitialSpaceId() => $_ensure(2);

  /// Evidence the claimant is standing at the device: the identifier printed on it,
  /// matched against DeviceDescriptor.serial_number.
  ///
  /// The match is by SUFFIX, because what a connector announces is not always the whole
  /// of what is printed and the announced value is commonly the tail of the printed one.
  /// Both sides are normalised first — lowercased, with whitespace and ASCII hyphens
  /// removed, since a label prints the value in groups and a scan does not — and the proof
  /// is accepted when what remains ends with the announced serial. Spelled out because two
  /// gateways normalising differently would accept different proofs for the same device.
  ///
  /// A serial shorter than eight characters cannot be proved at all: under a suffix rule a
  /// short one is proved by almost anything ending with it. Required precisely when the
  /// caller cannot already reach the device, which is the ordinary case for a
  /// resident claiming something they just bought — an unfiled device is invisible
  /// to them, so possession is the only thing left that can distinguish them from
  /// someone guessing ids. The administrator, who can already reach it, needs no
  /// proof. A device whose connector reports no serial can only be claimed by the
  /// administrator.
  @$pb.TagNumber(4)
  $core.String get possessionProof => $_getSZ(3);
  @$pb.TagNumber(4)
  set possessionProof($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPossessionProof() => $_has(3);
  @$pb.TagNumber(4)
  void clearPossessionProof() => $_clearField(4);
}

/// Gives up ownership. The device keeps whatever space filing it has, except that a device in a
/// home stays filed in the home alone, as one of the building's own devices there — as when its
/// owner moves out; if it has none it becomes unfiled. A device a person owns is released by
/// that person alone. One claimed for the building is released by the property owner or a
/// gateway administrator who reaches it, at any time; and, within 24 hours of the claim, by the
/// filing role who made it, while they still reach it, no heating record binds it and no asset
/// owner is recorded, so that a building claim made by mistake is undone by whoever made it.
/// Anyone else is refused as NOT_ENTITLED. A heating record the release would leave
/// across a home's boundary is undone, never refused (HEATING ACROSS A HOME).
class ReleaseDevice extends $pb.GeneratedMessage {
  factory ReleaseDevice({
    $0.DeviceId? deviceId,
  }) {
    final result = create();
    if (deviceId != null) result.deviceId = deviceId;
    return result;
  }

  ReleaseDevice._();

  factory ReleaseDevice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ReleaseDevice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReleaseDevice',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.DeviceId>(1, _omitFieldNames ? '' : 'deviceId',
        subBuilder: $0.DeviceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseDevice clone() => ReleaseDevice()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseDevice copyWith(void Function(ReleaseDevice) updates) =>
      super.copyWith((message) => updates(message as ReleaseDevice))
          as ReleaseDevice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReleaseDevice create() => ReleaseDevice._();
  @$core.override
  ReleaseDevice createEmptyInstance() => create();
  static $pb.PbList<ReleaseDevice> createRepeated() =>
      $pb.PbList<ReleaseDevice>();
  @$core.pragma('dart2js:noInline')
  static ReleaseDevice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReleaseDevice>(create);
  static ReleaseDevice? _defaultInstance;

  @$pb.TagNumber(1)
  $0.DeviceId get deviceId => $_getN(0);
  @$pb.TagNumber(1)
  set deviceId($0.DeviceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.DeviceId ensureDeviceId() => $_ensure(0);
}

enum ProvisionDevice_Credentials { lorawan, notSet }

/// Registers a device with the system that will admit it, so that it can join
/// later. For a technology where a device is enrolled as a record rather than
/// adopted during a window — see common.v1.PairingWindow for the other case, where
/// something joins a hub during a window and the arrival is attributed to the
/// caller. A LoRaWAN device has no window: it is written into a network server and
/// joins whenever it is next powered, which may be minutes, days, or never.
///
/// Answered with the ordinary ManagementAck. A provision writes a record and returns
/// nothing to show; the device itself is announced by device_added if and when it
/// joins, the same path every other device takes — which is why this adds no
/// ManagementResult arm. A new result arm is a compile error in a consumer that
/// matches the result exhaustively; a new request arm is not. What is registered and
/// has not joined is read with ListProvisionedDevices.
///
/// WHO MAY. A filing role — the property owner, a technician, the gateway's administrators —
/// and an installer under an active commissioning grant (commissioning.v1, GRANTS) covering
/// initial_space_id. Never a resident as such, and never service. Anyone else is refused as
/// NOT_ENTITLED, as is a connector_id the caller is not told of.
///
/// WHERE IT IS FILED. As StartPairing files a device that arrives during a window, and by its
/// rules, save one: initial_space_id is required of every caller. It names where the device
/// is — a room, or a common or technical space for the building's equipment — so that no
/// registered device arrives unfiled, and whoever registered it knows where it went. One
/// without it is refused as INVALID_REQUEST {"reason": "space"}; an installer names a space
/// their grant covers. The gateway keeps initial_space_id and ownership as a pending
/// registration, keyed by connector_id and the identifier in its technology's canonical form
/// (LorawanProvisioning.dev_eui), and applies it when that connector first announces a device
/// whose DeviceDescriptor.serial_number, normalised the same way, is that identifier: filed
/// into initial_space_id, owned as ownership says. The device id is the connector's to derive
/// and is not known before then. Into a home only as PlaceDeviceInSpace allows. Unset
/// ownership lets the gateway decide from the caller's role, and an ownership the caller may
/// not confer is refused (ClaimDevice, WHICH CLAIM). A pending registration holds no
/// credential, and goes with the registration (DeprovisionDevice).
///
/// Registering and owning remain distinct acts: ClaimDevice carries possession_proof, and
/// because the connector derives the device id and the serial from the identifier here, a
/// device registered without an ownership is still claimable by whoever holds it once it has
/// joined.
///
/// AN IDENTIFIER ALREADY REGISTERED. Replacing a registration is explicit, because a code is
/// easily scanned twice or typed wrong. Checked in this order, the gateway's administrators
/// excepted from the reach checks:
///   * a caller who does not reach the space an identifier's pending registration names is
///     refused as FAILED_PRECONDITION {"reason": "registration_known"}, with replace or
///     without, before anything else is said: so that they cannot tell where it is pending,
///     or whether by a registration or a device that has joined — the refusal itself says
///     the identifier is registered somewhere, which its label already discloses to whoever
///     holds the device — and an installer granted one space cannot take over a
///     registration made into another, breaking its join and moving it to theirs;
///   * without replace, a ProvisionDevice for an identifier that already has a pending
///     registration — registered, its device not yet joined — is refused as
///     FAILED_PRECONDITION {"reason": "registration_pending"}, whoever sends it. Two people
///     scanning the same device, or one request sent twice, never silently swap its key or
///     its space;
///   * with replace, it replaces the pending registration's credentials, model, space and
///     ownership: the deliberate correction of a mistyped key, without removing the
///     registration first;
///   * replace for an identifier with no pending registration, and no device that has joined
///     under it, is an ordinary registration;
///   * a device that has joined is re-keyed only deliberately, and only by one who reaches it.
///     A caller who does not reach a space it is filed in is refused as FAILED_PRECONDITION
///     {"reason": "device_known"}, with replace or without: otherwise anyone who may register
///     would silence a working device elsewhere by replacing the key it joined with. A caller
///     who reaches it, without replace, is refused as FAILED_PRECONDITION
///     {"reason": "device_joined"}, so a double send never re-keys a joined device; with
///     replace, it is re-keyed. A re-key takes effect only when the device next joins; until
///     then it keeps the session it has.
///
/// THE ROOT KEY. The credentials are handled as their technology's message says
/// (LorawanProvisioning.app_key). The gateway passes them to the connector
/// (connector.v1 RegisterDevice) and keeps them nowhere: not in a log, not in its database,
/// not in the pending registration, not in an answer, a refusal or a listing.
///
/// REFUSALS, beyond NOT_ENTITLED, each a GatewayError with metadata {"reason": ...}:
///   INVALID_REQUEST "space"
///       initial_space_id is unset (WHERE IT IS FILED);
///   INVALID_REQUEST "dev_eui", "app_key", "join_eui"
///       that field is not the hex its technology's message states;
///   INVALID_REQUEST "default_app_key"
///       a key anyone can compute from the label or that ships as a default — the identifier
///       written twice, all zeros, a vendor's published default. A key of the registering
///       party's own is set on the device first;
///   INVALID_REQUEST "model_unknown"
///       model_id is empty or none the connector states (ConnectorDescriptor.provisioning_models);
///   FAILED_PRECONDITION "registration_known", "registration_pending"
///       for an identifier pending, as AN IDENTIFIER ALREADY REGISTERED says, in that order;
///   FAILED_PRECONDITION "device_known", "device_joined"
///       for an identifier whose device has joined, likewise in that order: "device_joined"
///       tells one who may re-key it that replace is what does;
///   FAILED_PRECONDITION "identifier_taken"
///       the registry holds the identifier somewhere this connector cannot write — another
///       tenant or application — so it is neither registered nor replaced here;
///   FAILED_PRECONDITION "provisioning_unsupported"
///       the connector does not declare supports_provisioning;
///   UNAVAILABLE "connector_unavailable"
///       the connector is not connected, or was asked and did not answer in time. Where it
///       was asked, what became of the registration is not known: the registry may hold it;
///   UNAVAILABLE "registry_unavailable"
///       the connector could not reach its registry; nothing was written;
///   UNAVAILABLE "registry_outcome_unknown"
///       the connector started writing the record and could not tell whether it landed: the
///       registry may hold it;
///   INTERNAL "registry_refused"
///       the registry would not take the record.
/// A refusal adds nothing and changes nothing already held: no registration, credential or
/// pending registration is written, replaced or removed by it. The two outcomes not known are
/// the exception — "registry_outcome_unknown", and "connector_unavailable" once the connector
/// was asked: the registry may hold the key, so the gateway keeps the registration pending as
/// asked, listed (ListProvisionedDevices) and removable (DeprovisionDevice), until its device
/// joins or it is removed. The app does not hold the key to retry.
class ProvisionDevice extends $pb.GeneratedMessage {
  factory ProvisionDevice({
    $0.ConnectorId? connectorId,
    $1.LorawanProvisioning? lorawan,
    $0.SpaceId? initialSpaceId,
    $10.DeviceOwnershipType? ownership,
    $core.bool? replace,
  }) {
    final result = create();
    if (connectorId != null) result.connectorId = connectorId;
    if (lorawan != null) result.lorawan = lorawan;
    if (initialSpaceId != null) result.initialSpaceId = initialSpaceId;
    if (ownership != null) result.ownership = ownership;
    if (replace != null) result.replace = replace;
    return result;
  }

  ProvisionDevice._();

  factory ProvisionDevice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ProvisionDevice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ProvisionDevice_Credentials>
      _ProvisionDevice_CredentialsByTag = {
    2: ProvisionDevice_Credentials.lorawan,
    0: ProvisionDevice_Credentials.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProvisionDevice',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..oo(0, [2])
    ..aOM<$0.ConnectorId>(1, _omitFieldNames ? '' : 'connectorId',
        subBuilder: $0.ConnectorId.create)
    ..aOM<$1.LorawanProvisioning>(2, _omitFieldNames ? '' : 'lorawan',
        subBuilder: $1.LorawanProvisioning.create)
    ..aOM<$0.SpaceId>(3, _omitFieldNames ? '' : 'initialSpaceId',
        subBuilder: $0.SpaceId.create)
    ..e<$10.DeviceOwnershipType>(
        4, _omitFieldNames ? '' : 'ownership', $pb.PbFieldType.OE,
        defaultOrMaker:
            $10.DeviceOwnershipType.DEVICE_OWNERSHIP_TYPE_UNSPECIFIED,
        valueOf: $10.DeviceOwnershipType.valueOf,
        enumValues: $10.DeviceOwnershipType.values)
    ..aOB(5, _omitFieldNames ? '' : 'replace')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProvisionDevice clone() => ProvisionDevice()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProvisionDevice copyWith(void Function(ProvisionDevice) updates) =>
      super.copyWith((message) => updates(message as ProvisionDevice))
          as ProvisionDevice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProvisionDevice create() => ProvisionDevice._();
  @$core.override
  ProvisionDevice createEmptyInstance() => create();
  static $pb.PbList<ProvisionDevice> createRepeated() =>
      $pb.PbList<ProvisionDevice>();
  @$core.pragma('dart2js:noInline')
  static ProvisionDevice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ProvisionDevice>(create);
  static ProvisionDevice? _defaultInstance;

  ProvisionDevice_Credentials whichCredentials() =>
      _ProvisionDevice_CredentialsByTag[$_whichOneof(0)]!;
  void clearCredentials() => $_clearField($_whichOneof(0));

  /// Required, unlike a pairing window's connector target. A registration is written
  /// to one specific registry; there is no sensible "open them all and see what
  /// joins". The app names it from the connector enumeration, targeting a connector
  /// that declares ConnectorInfo.supports_provisioning.
  @$pb.TagNumber(1)
  $0.ConnectorId get connectorId => $_getN(0);
  @$pb.TagNumber(1)
  set connectorId($0.ConnectorId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasConnectorId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConnectorId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.ConnectorId ensureConnectorId() => $_ensure(0);

  @$pb.TagNumber(2)
  $1.LorawanProvisioning get lorawan => $_getN(1);
  @$pb.TagNumber(2)
  set lorawan($1.LorawanProvisioning value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLorawan() => $_has(1);
  @$pb.TagNumber(2)
  void clearLorawan() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.LorawanProvisioning ensureLorawan() => $_ensure(1);

  /// Where to file the device when it joins, and what it becomes: as StartPairing's fields of
  /// the same names, kept as a pending registration (WHERE IT IS FILED). initial_space_id is
  /// required here, unlike there.
  @$pb.TagNumber(3)
  $0.SpaceId get initialSpaceId => $_getN(2);
  @$pb.TagNumber(3)
  set initialSpaceId($0.SpaceId value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasInitialSpaceId() => $_has(2);
  @$pb.TagNumber(3)
  void clearInitialSpaceId() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.SpaceId ensureInitialSpaceId() => $_ensure(2);

  @$pb.TagNumber(4)
  $10.DeviceOwnershipType get ownership => $_getN(3);
  @$pb.TagNumber(4)
  set ownership($10.DeviceOwnershipType value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasOwnership() => $_has(3);
  @$pb.TagNumber(4)
  void clearOwnership() => $_clearField(4);

  /// Replace what is registered under the identifier, if anything is: its pending
  /// registration, or the key of a device that has joined (AN IDENTIFIER ALREADY REGISTERED).
  /// Unset, an identifier already pending is refused (registration_pending) and so is one whose
  /// device has joined (device_joined), rather than replaced. Set only where the person asked
  /// to correct a registration, never by default and never to retry a send.
  @$pb.TagNumber(5)
  $core.bool get replace => $_getBF(4);
  @$pb.TagNumber(5)
  set replace($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasReplace() => $_has(4);
  @$pb.TagNumber(5)
  void clearReplace() => $_clearField(5);
}

enum DeprovisionDevice_Identifier { lorawanDevEui, notSet }

/// Removes a registration (ProvisionDevice) from the registry that holds it, so that a device
/// registered by mistake — a mistyped identifier, a device going elsewhere — leaves no record
/// holding its key. The undo of ProvisionDevice: distinct from ReleaseDevice, which gives up
/// ownership, and RemoveDeviceFromSpace, which unfiles. Answered with ManagementAck; the
/// gateway forwards it to the connector (connector.v1 UnregisterDevice) and drops the pending
/// registration.
///
/// WHO MAY. As ProvisionDevice: a filing role, and an installer under an active grant covering
/// the space its pending registration names. Anyone else is refused as NOT_ENTITLED,
/// as is an identifier the caller is not told of.
///
/// A device in use is not removed: one that is claimed or filed anywhere is refused as
/// FAILED_PRECONDITION {"reason": "device_in_use"} until it is released and taken out of its
/// spaces (ReleaseDevice, RemoveDeviceFromSpace), so that removing a record never strands a
/// device someone relies on. A registration whose device has not joined is neither.
///
/// Refused otherwise as ProvisionDevice is: "provisioning_unsupported",
/// "connector_unavailable", "registry_unavailable", "registry_outcome_unknown",
/// "registry_refused". On any of these the pending registration is kept, so the removal can be
/// asked again. Removing an identifier the registry does not hold succeeds.
class DeprovisionDevice extends $pb.GeneratedMessage {
  factory DeprovisionDevice({
    $0.ConnectorId? connectorId,
    $core.String? lorawanDevEui,
  }) {
    final result = create();
    if (connectorId != null) result.connectorId = connectorId;
    if (lorawanDevEui != null) result.lorawanDevEui = lorawanDevEui;
    return result;
  }

  DeprovisionDevice._();

  factory DeprovisionDevice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeprovisionDevice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, DeprovisionDevice_Identifier>
      _DeprovisionDevice_IdentifierByTag = {
    2: DeprovisionDevice_Identifier.lorawanDevEui,
    0: DeprovisionDevice_Identifier.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeprovisionDevice',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..oo(0, [2])
    ..aOM<$0.ConnectorId>(1, _omitFieldNames ? '' : 'connectorId',
        subBuilder: $0.ConnectorId.create)
    ..aOS(2, _omitFieldNames ? '' : 'lorawanDevEui')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeprovisionDevice clone() => DeprovisionDevice()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeprovisionDevice copyWith(void Function(DeprovisionDevice) updates) =>
      super.copyWith((message) => updates(message as DeprovisionDevice))
          as DeprovisionDevice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeprovisionDevice create() => DeprovisionDevice._();
  @$core.override
  DeprovisionDevice createEmptyInstance() => create();
  static $pb.PbList<DeprovisionDevice> createRepeated() =>
      $pb.PbList<DeprovisionDevice>();
  @$core.pragma('dart2js:noInline')
  static DeprovisionDevice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeprovisionDevice>(create);
  static DeprovisionDevice? _defaultInstance;

  DeprovisionDevice_Identifier whichIdentifier() =>
      _DeprovisionDevice_IdentifierByTag[$_whichOneof(0)]!;
  void clearIdentifier() => $_clearField($_whichOneof(0));

  /// The connector the device was registered with.
  @$pb.TagNumber(1)
  $0.ConnectorId get connectorId => $_getN(0);
  @$pb.TagNumber(1)
  set connectorId($0.ConnectorId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasConnectorId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConnectorId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.ConnectorId ensureConnectorId() => $_ensure(0);

  /// As LorawanProvisioning.dev_eui, in its canonical form; normalised by the gateway.
  @$pb.TagNumber(2)
  $core.String get lorawanDevEui => $_getSZ(1);
  @$pb.TagNumber(2)
  set lorawanDevEui($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLorawanDevEui() => $_has(1);
  @$pb.TagNumber(2)
  void clearLorawanDevEui() => $_clearField(2);
}

/// Lists the registrations (ProvisionDevice) whose device has not yet joined, answered with
/// ProvisionedDevices. A device that never joins — a wrong key, a device not powered, one out
/// of range — is otherwise seen nowhere, and its registration can be removed only once it is
/// found (DeprovisionDevice). A registration leaves the list when its device joins or the
/// registration is removed.
///
/// To a filing role, every such registration. To an installer under an active grant, those
/// whose pending registration names a space the grant covers. Anyone else is refused as
/// NOT_ENTITLED.
class ListProvisionedDevices extends $pb.GeneratedMessage {
  factory ListProvisionedDevices() => create();

  ListProvisionedDevices._();

  factory ListProvisionedDevices.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListProvisionedDevices.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListProvisionedDevices',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProvisionedDevices clone() =>
      ListProvisionedDevices()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListProvisionedDevices copyWith(
          void Function(ListProvisionedDevices) updates) =>
      super.copyWith((message) => updates(message as ListProvisionedDevices))
          as ListProvisionedDevices;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListProvisionedDevices create() => ListProvisionedDevices._();
  @$core.override
  ListProvisionedDevices createEmptyInstance() => create();
  static $pb.PbList<ListProvisionedDevices> createRepeated() =>
      $pb.PbList<ListProvisionedDevices>();
  @$core.pragma('dart2js:noInline')
  static ListProvisionedDevices getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListProvisionedDevices>(create);
  static ListProvisionedDevices? _defaultInstance;
}

enum ProvisionedDevice_Identifier { lorawanDevEui, notSet }

/// One registration whose device has not yet joined. What identifies it and what was asked of
/// it, never a credential. Who registered it is not given.
class ProvisionedDevice extends $pb.GeneratedMessage {
  factory ProvisionedDevice({
    $0.ConnectorId? connectorId,
    $core.String? modelId,
    $0.SpaceId? initialSpaceId,
    $10.DeviceOwnershipType? ownership,
    $2.Timestamp? provisionedAt,
    $core.String? lorawanDevEui,
  }) {
    final result = create();
    if (connectorId != null) result.connectorId = connectorId;
    if (modelId != null) result.modelId = modelId;
    if (initialSpaceId != null) result.initialSpaceId = initialSpaceId;
    if (ownership != null) result.ownership = ownership;
    if (provisionedAt != null) result.provisionedAt = provisionedAt;
    if (lorawanDevEui != null) result.lorawanDevEui = lorawanDevEui;
    return result;
  }

  ProvisionedDevice._();

  factory ProvisionedDevice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ProvisionedDevice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ProvisionedDevice_Identifier>
      _ProvisionedDevice_IdentifierByTag = {
    7: ProvisionedDevice_Identifier.lorawanDevEui,
    0: ProvisionedDevice_Identifier.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProvisionedDevice',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..oo(0, [7])
    ..aOM<$0.ConnectorId>(1, _omitFieldNames ? '' : 'connectorId',
        subBuilder: $0.ConnectorId.create)
    ..aOS(3, _omitFieldNames ? '' : 'modelId')
    ..aOM<$0.SpaceId>(4, _omitFieldNames ? '' : 'initialSpaceId',
        subBuilder: $0.SpaceId.create)
    ..e<$10.DeviceOwnershipType>(
        5, _omitFieldNames ? '' : 'ownership', $pb.PbFieldType.OE,
        defaultOrMaker:
            $10.DeviceOwnershipType.DEVICE_OWNERSHIP_TYPE_UNSPECIFIED,
        valueOf: $10.DeviceOwnershipType.valueOf,
        enumValues: $10.DeviceOwnershipType.values)
    ..aOM<$2.Timestamp>(6, _omitFieldNames ? '' : 'provisionedAt',
        subBuilder: $2.Timestamp.create)
    ..aOS(7, _omitFieldNames ? '' : 'lorawanDevEui')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProvisionedDevice clone() => ProvisionedDevice()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProvisionedDevice copyWith(void Function(ProvisionedDevice) updates) =>
      super.copyWith((message) => updates(message as ProvisionedDevice))
          as ProvisionedDevice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProvisionedDevice create() => ProvisionedDevice._();
  @$core.override
  ProvisionedDevice createEmptyInstance() => create();
  static $pb.PbList<ProvisionedDevice> createRepeated() =>
      $pb.PbList<ProvisionedDevice>();
  @$core.pragma('dart2js:noInline')
  static ProvisionedDevice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ProvisionedDevice>(create);
  static ProvisionedDevice? _defaultInstance;

  ProvisionedDevice_Identifier whichIdentifier() =>
      _ProvisionedDevice_IdentifierByTag[$_whichOneof(0)]!;
  void clearIdentifier() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $0.ConnectorId get connectorId => $_getN(0);
  @$pb.TagNumber(1)
  set connectorId($0.ConnectorId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasConnectorId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConnectorId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.ConnectorId ensureConnectorId() => $_ensure(0);

  /// As registered (LorawanProvisioning.model_id).
  @$pb.TagNumber(3)
  $core.String get modelId => $_getSZ(1);
  @$pb.TagNumber(3)
  set modelId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(3)
  $core.bool hasModelId() => $_has(1);
  @$pb.TagNumber(3)
  void clearModelId() => $_clearField(3);

  /// The pending registration (ProvisionDevice, WHERE IT IS FILED): where the device will be filed.
  @$pb.TagNumber(4)
  $0.SpaceId get initialSpaceId => $_getN(2);
  @$pb.TagNumber(4)
  set initialSpaceId($0.SpaceId value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasInitialSpaceId() => $_has(2);
  @$pb.TagNumber(4)
  void clearInitialSpaceId() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.SpaceId ensureInitialSpaceId() => $_ensure(2);

  @$pb.TagNumber(5)
  $10.DeviceOwnershipType get ownership => $_getN(3);
  @$pb.TagNumber(5)
  set ownership($10.DeviceOwnershipType value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasOwnership() => $_has(3);
  @$pb.TagNumber(5)
  void clearOwnership() => $_clearField(5);

  /// When it was last registered: a re-key moves it.
  @$pb.TagNumber(6)
  $2.Timestamp get provisionedAt => $_getN(4);
  @$pb.TagNumber(6)
  set provisionedAt($2.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasProvisionedAt() => $_has(4);
  @$pb.TagNumber(6)
  void clearProvisionedAt() => $_clearField(6);
  @$pb.TagNumber(6)
  $2.Timestamp ensureProvisionedAt() => $_ensure(4);

  @$pb.TagNumber(7)
  $core.String get lorawanDevEui => $_getSZ(5);
  @$pb.TagNumber(7)
  set lorawanDevEui($core.String value) => $_setString(5, value);
  @$pb.TagNumber(7)
  $core.bool hasLorawanDevEui() => $_has(5);
  @$pb.TagNumber(7)
  void clearLorawanDevEui() => $_clearField(7);
}

/// The answer to ListProvisionedDevices.
class ProvisionedDevices extends $pb.GeneratedMessage {
  factory ProvisionedDevices({
    $core.Iterable<ProvisionedDevice>? devices,
  }) {
    final result = create();
    if (devices != null) result.devices.addAll(devices);
    return result;
  }

  ProvisionedDevices._();

  factory ProvisionedDevices.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ProvisionedDevices.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ProvisionedDevices',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..pc<ProvisionedDevice>(
        1, _omitFieldNames ? '' : 'devices', $pb.PbFieldType.PM,
        subBuilder: ProvisionedDevice.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProvisionedDevices clone() => ProvisionedDevices()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ProvisionedDevices copyWith(void Function(ProvisionedDevices) updates) =>
      super.copyWith((message) => updates(message as ProvisionedDevices))
          as ProvisionedDevices;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ProvisionedDevices create() => ProvisionedDevices._();
  @$core.override
  ProvisionedDevices createEmptyInstance() => create();
  static $pb.PbList<ProvisionedDevices> createRepeated() =>
      $pb.PbList<ProvisionedDevices>();
  @$core.pragma('dart2js:noInline')
  static ProvisionedDevices getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ProvisionedDevices>(create);
  static ProvisionedDevices? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<ProvisionedDevice> get devices => $_getList(0);
}

/// Asks for the spaces the caller can reach. Unset root_space_id means all of
/// them, which for most users is one apartment and for an administrator is the
/// building.
class ListSpaces extends $pb.GeneratedMessage {
  factory ListSpaces({
    $0.SpaceId? rootSpaceId,
  }) {
    final result = create();
    if (rootSpaceId != null) result.rootSpaceId = rootSpaceId;
    return result;
  }

  ListSpaces._();

  factory ListSpaces.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListSpaces.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListSpaces',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'rootSpaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSpaces clone() => ListSpaces()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListSpaces copyWith(void Function(ListSpaces) updates) =>
      super.copyWith((message) => updates(message as ListSpaces)) as ListSpaces;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListSpaces create() => ListSpaces._();
  @$core.override
  ListSpaces createEmptyInstance() => create();
  static $pb.PbList<ListSpaces> createRepeated() => $pb.PbList<ListSpaces>();
  @$core.pragma('dart2js:noInline')
  static ListSpaces getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListSpaces>(create);
  static ListSpaces? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get rootSpaceId => $_getN(0);
  @$pb.TagNumber(1)
  set rootSpaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRootSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRootSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureRootSpaceId() => $_ensure(0);
}

/// The spaces themselves, flat: each Space carries its own parent_space_id, so the
/// structure travels with the elements and a client rebuilds the tree from them.
/// A flat list also degrades honestly when it is truncated — a partial tree with
/// dangling parents is still readable, where a nested one would lose whole
/// subtrees.
///
/// device_ids on each Space are filtered to what the caller may see. An
/// unfiltered tree would list every device on the gateway by id, which is the
/// enumeration channel the snapshot filter exists to close. To a caller who sees a home as
/// service, what is new in it is listed as it happens and what is gone at once, its members
/// included where they are shown (see Space.members).
class SpaceTree extends $pb.GeneratedMessage {
  factory SpaceTree({
    $core.Iterable<$3.Space>? spaces,
  }) {
    final result = create();
    if (spaces != null) result.spaces.addAll(spaces);
    return result;
  }

  SpaceTree._();

  factory SpaceTree.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SpaceTree.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SpaceTree',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..pc<$3.Space>(1, _omitFieldNames ? '' : 'spaces', $pb.PbFieldType.PM,
        subBuilder: $3.Space.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SpaceTree clone() => SpaceTree()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SpaceTree copyWith(void Function(SpaceTree) updates) =>
      super.copyWith((message) => updates(message as SpaceTree)) as SpaceTree;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SpaceTree create() => SpaceTree._();
  @$core.override
  SpaceTree createEmptyInstance() => create();
  static $pb.PbList<SpaceTree> createRepeated() => $pb.PbList<SpaceTree>();
  @$core.pragma('dart2js:noInline')
  static SpaceTree getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<SpaceTree>(create);
  static SpaceTree? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$3.Space> get spaces => $_getList(0);
}

/// The answer to an operation that changes something and has nothing to return.
/// Deliberately empty: ManagementResult.in_reply_to says which request succeeded,
/// and what the change did to the caller's reach arrives on LivePermissionUpdate
/// rather than here.
class ManagementAck extends $pb.GeneratedMessage {
  factory ManagementAck() => create();

  ManagementAck._();

  factory ManagementAck.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ManagementAck.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ManagementAck',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ManagementAck clone() => ManagementAck()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ManagementAck copyWith(void Function(ManagementAck) updates) =>
      super.copyWith((message) => updates(message as ManagementAck))
          as ManagementAck;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ManagementAck create() => ManagementAck._();
  @$core.override
  ManagementAck createEmptyInstance() => create();
  static $pb.PbList<ManagementAck> createRepeated() =>
      $pb.PbList<ManagementAck>();
  @$core.pragma('dart2js:noInline')
  static ManagementAck getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ManagementAck>(create);
  static ManagementAck? _defaultInstance;
}

/// A single filing operation, app → gateway. One wrapper rather than ten payload
/// cases on AppMessage: authorization for filing depends on the target, not on the
/// message kind, so these can never be gated by a table keyed on the envelope case
/// the way device messages are. Keeping them behind one case means one place that
/// must authorize, and one refusal path that must not leak whether a target exists.
/// Links one device to another, so the sender leads the receiver. The gateway
/// resolves which underlying connections that needs and asks the connector for
/// them; a caller names two devices and what the link is for.
///
/// Authorized against both ends, and not symmetrically. Leading a device is a
/// standing grant of control over it, so the receiver requires ownership or a
/// servicing role. The sender's requirement depends on the mode: a gateway-kept
/// link only reads what the caller can already see, while a device-to-device one
/// writes configuration to the sender and spends its battery, which is a change
/// to someone else's hardware.
///
/// In a home it is the other way round: links between its devices are its residents' to
/// make, change and remove, and in an empty home (household.proto, EMPTY HOME) the property
/// owner's and the gateway administrators' who reach it; any other caller who reaches it as
/// service is refused as NOT_ENTITLED. A link between a device in a home and one outside it is
/// refused to anyone.
/// The same holds for UpdateDeviceLink and RemoveDeviceLink.
class CreateDeviceLink extends $pb.GeneratedMessage {
  factory CreateDeviceLink({
    $0.DeviceId? sender,
    $0.DeviceId? receiver,
    $4.LinkFunction? function,
    $4.LinkMode? mode,
    $4.LinkSettings? settings,
  }) {
    final result = create();
    if (sender != null) result.sender = sender;
    if (receiver != null) result.receiver = receiver;
    if (function != null) result.function = function;
    if (mode != null) result.mode = mode;
    if (settings != null) result.settings = settings;
    return result;
  }

  CreateDeviceLink._();

  factory CreateDeviceLink.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateDeviceLink.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateDeviceLink',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.DeviceId>(1, _omitFieldNames ? '' : 'sender',
        subBuilder: $0.DeviceId.create)
    ..aOM<$0.DeviceId>(2, _omitFieldNames ? '' : 'receiver',
        subBuilder: $0.DeviceId.create)
    ..e<$4.LinkFunction>(
        3, _omitFieldNames ? '' : 'function', $pb.PbFieldType.OE,
        defaultOrMaker: $4.LinkFunction.LINK_FUNCTION_UNSPECIFIED,
        valueOf: $4.LinkFunction.valueOf,
        enumValues: $4.LinkFunction.values)
    ..e<$4.LinkMode>(4, _omitFieldNames ? '' : 'mode', $pb.PbFieldType.OE,
        defaultOrMaker: $4.LinkMode.LINK_MODE_UNSPECIFIED,
        valueOf: $4.LinkMode.valueOf,
        enumValues: $4.LinkMode.values)
    ..aOM<$4.LinkSettings>(5, _omitFieldNames ? '' : 'settings',
        subBuilder: $4.LinkSettings.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDeviceLink clone() => CreateDeviceLink()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateDeviceLink copyWith(void Function(CreateDeviceLink) updates) =>
      super.copyWith((message) => updates(message as CreateDeviceLink))
          as CreateDeviceLink;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateDeviceLink create() => CreateDeviceLink._();
  @$core.override
  CreateDeviceLink createEmptyInstance() => create();
  static $pb.PbList<CreateDeviceLink> createRepeated() =>
      $pb.PbList<CreateDeviceLink>();
  @$core.pragma('dart2js:noInline')
  static CreateDeviceLink getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateDeviceLink>(create);
  static CreateDeviceLink? _defaultInstance;

  @$pb.TagNumber(1)
  $0.DeviceId get sender => $_getN(0);
  @$pb.TagNumber(1)
  set sender($0.DeviceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSender() => $_has(0);
  @$pb.TagNumber(1)
  void clearSender() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.DeviceId ensureSender() => $_ensure(0);

  @$pb.TagNumber(2)
  $0.DeviceId get receiver => $_getN(1);
  @$pb.TagNumber(2)
  set receiver($0.DeviceId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasReceiver() => $_has(1);
  @$pb.TagNumber(2)
  void clearReceiver() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.DeviceId ensureReceiver() => $_ensure(1);

  @$pb.TagNumber(3)
  $4.LinkFunction get function => $_getN(2);
  @$pb.TagNumber(3)
  set function($4.LinkFunction value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasFunction() => $_has(2);
  @$pb.TagNumber(3)
  void clearFunction() => $_clearField(3);

  /// Unset lets the gateway choose, which prefers a device-to-device link where
  /// one can be brokered: it survives a gateway outage and runs at the devices'
  /// own rate. Name one to override that.
  @$pb.TagNumber(4)
  $4.LinkMode get mode => $_getN(3);
  @$pb.TagNumber(4)
  set mode($4.LinkMode value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasMode() => $_has(3);
  @$pb.TagNumber(4)
  void clearMode() => $_clearField(4);

  /// How a gateway-kept link is to behave, set as it is made. Carried here as
  /// well as on UpdateDeviceLink so that a link does not have to exist in a
  /// configured-by-nobody state first — a soft climate link created without a
  /// target is one that holds the room at nothing until a second request
  /// arrives, and every reader would have to handle that transient forever.
  ///
  /// Unset is still allowed and still means unconfigured, since a hard link has
  /// nothing to configure and a caller may genuinely not know the target yet.
  @$pb.TagNumber(5)
  $4.LinkSettings get settings => $_getN(4);
  @$pb.TagNumber(5)
  set settings($4.LinkSettings value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSettings() => $_has(4);
  @$pb.TagNumber(5)
  void clearSettings() => $_clearField(5);
  @$pb.TagNumber(5)
  $4.LinkSettings ensureSettings() => $_ensure(4);
}

/// Removes a link. Note that on at least one vendor, removing a link disturbs the
/// receiver's own settings and the connector must repair them, so this is not the
/// no-op it appears to be.
class RemoveDeviceLink extends $pb.GeneratedMessage {
  factory RemoveDeviceLink({
    $core.String? linkId,
  }) {
    final result = create();
    if (linkId != null) result.linkId = linkId;
    return result;
  }

  RemoveDeviceLink._();

  factory RemoveDeviceLink.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RemoveDeviceLink.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveDeviceLink',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'linkId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveDeviceLink clone() => RemoveDeviceLink()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveDeviceLink copyWith(void Function(RemoveDeviceLink) updates) =>
      super.copyWith((message) => updates(message as RemoveDeviceLink))
          as RemoveDeviceLink;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RemoveDeviceLink create() => RemoveDeviceLink._();
  @$core.override
  RemoveDeviceLink createEmptyInstance() => create();
  static $pb.PbList<RemoveDeviceLink> createRepeated() =>
      $pb.PbList<RemoveDeviceLink>();
  @$core.pragma('dart2js:noInline')
  static RemoveDeviceLink getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveDeviceLink>(create);
  static RemoveDeviceLink? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get linkId => $_getSZ(0);
  @$pb.TagNumber(1)
  set linkId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLinkId() => $_has(0);
  @$pb.TagNumber(1)
  void clearLinkId() => $_clearField(1);
}

/// Changes how a gateway-kept link behaves — for a climate lead, the temperature
/// it is to hold.
///
/// Refused on a link that has nothing to configure — see LinkSettings — rather
/// than accepted as a no-op, so that a caller who has mistaken which link they
/// are holding is told.
///
/// Authorized against both ends, as creating and removing the link are: deciding
/// what temperature a room is held at is directing a device, not adjusting one,
/// so it takes ownership of the ends or a servicing role, not the permission to
/// turn a thermostat up. In a home it is its residents' instead (see CreateDeviceLink).
class UpdateDeviceLink extends $pb.GeneratedMessage {
  factory UpdateDeviceLink({
    $core.String? linkId,
    $4.LinkSettings? settings,
  }) {
    final result = create();
    if (linkId != null) result.linkId = linkId;
    if (settings != null) result.settings = settings;
    return result;
  }

  UpdateDeviceLink._();

  factory UpdateDeviceLink.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UpdateDeviceLink.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UpdateDeviceLink',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'linkId')
    ..aOM<$4.LinkSettings>(2, _omitFieldNames ? '' : 'settings',
        subBuilder: $4.LinkSettings.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDeviceLink clone() => UpdateDeviceLink()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UpdateDeviceLink copyWith(void Function(UpdateDeviceLink) updates) =>
      super.copyWith((message) => updates(message as UpdateDeviceLink))
          as UpdateDeviceLink;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UpdateDeviceLink create() => UpdateDeviceLink._();
  @$core.override
  UpdateDeviceLink createEmptyInstance() => create();
  static $pb.PbList<UpdateDeviceLink> createRepeated() =>
      $pb.PbList<UpdateDeviceLink>();
  @$core.pragma('dart2js:noInline')
  static UpdateDeviceLink getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UpdateDeviceLink>(create);
  static UpdateDeviceLink? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get linkId => $_getSZ(0);
  @$pb.TagNumber(1)
  set linkId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLinkId() => $_has(0);
  @$pb.TagNumber(1)
  void clearLinkId() => $_clearField(1);

  /// Replaces the link's settings rather than patching them: the settings of one
  /// function are few and are set together, so there is no half-update worth
  /// expressing. This is why it does not follow UpdateSpace's per-field optional
  /// shape, which exists for a message whose fields genuinely move alone.
  ///
  /// Unset is refused rather than being given a meaning. It would have to mean
  /// either "leave everything alone", making the request a no-op, or "clear the
  /// settings", which is the one thing that reads like an accident — and the
  /// wire cannot tell those two callers apart.
  @$pb.TagNumber(2)
  $4.LinkSettings get settings => $_getN(1);
  @$pb.TagNumber(2)
  set settings($4.LinkSettings value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSettings() => $_has(1);
  @$pb.TagNumber(2)
  void clearSettings() => $_clearField(2);
  @$pb.TagNumber(2)
  $4.LinkSettings ensureSettings() => $_ensure(1);
}

/// Lists links. Unset device_id lists every link among devices the caller can
/// reach; naming one narrows it to that device's own, in either direction.
///
/// A link with an end in a home reaches a caller who sees it as service with
/// DeviceLink.details_withheld set, and what that withholds unset — a new link
/// as it is made, a removed one at once — and not at all when either end is a
/// device a resident owns.
class ListDeviceLinks extends $pb.GeneratedMessage {
  factory ListDeviceLinks({
    $0.DeviceId? deviceId,
  }) {
    final result = create();
    if (deviceId != null) result.deviceId = deviceId;
    return result;
  }

  ListDeviceLinks._();

  factory ListDeviceLinks.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListDeviceLinks.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListDeviceLinks',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.DeviceId>(1, _omitFieldNames ? '' : 'deviceId',
        subBuilder: $0.DeviceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDeviceLinks clone() => ListDeviceLinks()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListDeviceLinks copyWith(void Function(ListDeviceLinks) updates) =>
      super.copyWith((message) => updates(message as ListDeviceLinks))
          as ListDeviceLinks;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListDeviceLinks create() => ListDeviceLinks._();
  @$core.override
  ListDeviceLinks createEmptyInstance() => create();
  static $pb.PbList<ListDeviceLinks> createRepeated() =>
      $pb.PbList<ListDeviceLinks>();
  @$core.pragma('dart2js:noInline')
  static ListDeviceLinks getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListDeviceLinks>(create);
  static ListDeviceLinks? _defaultInstance;

  @$pb.TagNumber(1)
  $0.DeviceId get deviceId => $_getN(0);
  @$pb.TagNumber(1)
  set deviceId($0.DeviceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.DeviceId ensureDeviceId() => $_ensure(0);
}

/// Sets the temperature a room is to be held at.
///
/// Authorized as adjusting, not directing: WRITE on the room is enough. It is the same act
/// as turning a radiator's knob; setting up what the room obeys is ConfigureRoomClimate,
/// and stays with owners, except the lock in a home.
///
/// In a home, only its residents may set it, and in an empty home the property owner and the
/// gateway administrators who reach it (household.proto, EMPTY HOME); any other caller who
/// reaches the room as service is refused as NOT_ENTITLED.
///
/// Clamped to the room's inner limits (climate.v1.InnerRoomLimits) rather than refused outside
/// them, and the clamped value is what the room's RoomClimate then reports; never to the outer
/// ones (climate.v1.OuterRoomLimits, WHAT THEY BIND).
class SetRoomTarget extends $pb.GeneratedMessage {
  factory SetRoomTarget({
    $0.SpaceId? roomId,
    $core.int? targetCentidegrees,
  }) {
    final result = create();
    if (roomId != null) result.roomId = roomId;
    if (targetCentidegrees != null)
      result.targetCentidegrees = targetCentidegrees;
    return result;
  }

  SetRoomTarget._();

  factory SetRoomTarget.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetRoomTarget.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetRoomTarget',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'roomId',
        subBuilder: $0.SpaceId.create)
    ..a<$core.int>(
        2, _omitFieldNames ? '' : 'targetCentidegrees', $pb.PbFieldType.OS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetRoomTarget clone() => SetRoomTarget()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetRoomTarget copyWith(void Function(SetRoomTarget) updates) =>
      super.copyWith((message) => updates(message as SetRoomTarget))
          as SetRoomTarget;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetRoomTarget create() => SetRoomTarget._();
  @$core.override
  SetRoomTarget createEmptyInstance() => create();
  static $pb.PbList<SetRoomTarget> createRepeated() =>
      $pb.PbList<SetRoomTarget>();
  @$core.pragma('dart2js:noInline')
  static SetRoomTarget getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetRoomTarget>(create);
  static SetRoomTarget? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get roomId => $_getN(0);
  @$pb.TagNumber(1)
  set roomId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRoomId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRoomId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureRoomId() => $_ensure(0);

  /// Unset clears the target: the room goes back to having none (NO_TARGET) and its
  /// devices to their own behaviour. With presence, so that a request that forgot the
  /// field is not read as 0 °C and clamped to the room's minimum.
  @$pb.TagNumber(2)
  $core.int get targetCentidegrees => $_getIZ(1);
  @$pb.TagNumber(2)
  set targetCentidegrees($core.int value) => $_setSignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTargetCentidegrees() => $_has(1);
  @$pb.TagNumber(2)
  void clearTargetCentidegrees() => $_clearField(2);
}

/// The sensors a room measures with, in order of preference. A message of its own so that
/// "leave the sensors alone" (unset) differs from "set" on the wire. Which sensors it orders,
/// and what set but empty means, is the request's: the building's in ConfigureRoomClimate, the
/// residents' own in SetResidentSensors (see climate.v1.RoomClimate.sensor_ids).
class RoomSensors extends $pb.GeneratedMessage {
  factory RoomSensors({
    $core.Iterable<$0.DeviceId>? sensorIds,
  }) {
    final result = create();
    if (sensorIds != null) result.sensorIds.addAll(sensorIds);
    return result;
  }

  RoomSensors._();

  factory RoomSensors.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RoomSensors.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoomSensors',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..pc<$0.DeviceId>(1, _omitFieldNames ? '' : 'sensorIds', $pb.PbFieldType.PM,
        subBuilder: $0.DeviceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomSensors clone() => RoomSensors()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomSensors copyWith(void Function(RoomSensors) updates) =>
      super.copyWith((message) => updates(message as RoomSensors))
          as RoomSensors;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RoomSensors create() => RoomSensors._();
  @$core.override
  RoomSensors createEmptyInstance() => create();
  static $pb.PbList<RoomSensors> createRepeated() => $pb.PbList<RoomSensors>();
  @$core.pragma('dart2js:noInline')
  static RoomSensors getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RoomSensors>(create);
  static RoomSensors? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$0.DeviceId> get sensorIds => $_getList(0);
}

/// A room's limits. A message of its own so that "leave the limits alone" (unset) differs
/// from "set" — and, set, an unset bound inside it removes that bound, which a bare
/// optional on the request could not say.
class RoomLimits extends $pb.GeneratedMessage {
  factory RoomLimits({
    $core.int? minCentidegrees,
    $core.int? maxCentidegrees,
  }) {
    final result = create();
    if (minCentidegrees != null) result.minCentidegrees = minCentidegrees;
    if (maxCentidegrees != null) result.maxCentidegrees = maxCentidegrees;
    return result;
  }

  RoomLimits._();

  factory RoomLimits.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RoomLimits.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoomLimits',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..a<$core.int>(
        1, _omitFieldNames ? '' : 'minCentidegrees', $pb.PbFieldType.OS3)
    ..a<$core.int>(
        2, _omitFieldNames ? '' : 'maxCentidegrees', $pb.PbFieldType.OS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomLimits clone() => RoomLimits()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomLimits copyWith(void Function(RoomLimits) updates) =>
      super.copyWith((message) => updates(message as RoomLimits)) as RoomLimits;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RoomLimits create() => RoomLimits._();
  @$core.override
  RoomLimits createEmptyInstance() => create();
  static $pb.PbList<RoomLimits> createRepeated() => $pb.PbList<RoomLimits>();
  @$core.pragma('dart2js:noInline')
  static RoomLimits getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RoomLimits>(create);
  static RoomLimits? _defaultInstance;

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

/// One bound that moves alone, for the same reason as RoomLimits: unset leaves the bound as it
/// is; set, an unset centidegrees removes it.
class RoomLimitValue extends $pb.GeneratedMessage {
  factory RoomLimitValue({
    $core.int? centidegrees,
  }) {
    final result = create();
    if (centidegrees != null) result.centidegrees = centidegrees;
    return result;
  }

  RoomLimitValue._();

  factory RoomLimitValue.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RoomLimitValue.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RoomLimitValue',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..a<$core.int>(
        1, _omitFieldNames ? '' : 'centidegrees', $pb.PbFieldType.OS3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomLimitValue clone() => RoomLimitValue()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RoomLimitValue copyWith(void Function(RoomLimitValue) updates) =>
      super.copyWith((message) => updates(message as RoomLimitValue))
          as RoomLimitValue;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RoomLimitValue create() => RoomLimitValue._();
  @$core.override
  RoomLimitValue createEmptyInstance() => create();
  static $pb.PbList<RoomLimitValue> createRepeated() =>
      $pb.PbList<RoomLimitValue>();
  @$core.pragma('dart2js:noInline')
  static RoomLimitValue getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RoomLimitValue>(create);
  static RoomLimitValue? _defaultInstance;

  @$pb.TagNumber(1)
  $core.int get centidegrees => $_getIZ(0);
  @$pb.TagNumber(1)
  set centidegrees($core.int value) => $_setSignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCentidegrees() => $_has(0);
  @$pb.TagNumber(1)
  void clearCentidegrees() => $_clearField(1);
}

/// Configures what a room obeys: its outer limits, its sensors, and whether a change made by
/// hand at one of its devices counts. Authorized as directing, because this decides what
/// everybody in the room can do, and each part by its own deciders:
///   * the outer limits — limits, away_min, move_in_target (climate.v1.OuterRoomLimits) — the
///     property owner or a gateway administrator who reaches the room, or an installer under an
///     active commissioning grant covering it (commissioning.v1, GRANTS), in a home or not. A
///     household's own limits are SetInnerRoomLimits;
///   * sensors — ROLE_PROPERTY_OWNER or a filing role. It orders only the building's own
///     sensors (see RoomClimate.sensor_ids); the residents' own are SetResidentSensors;
///   * lock_device_controls — in a home, its residents', who may send this request with nothing
///     else set, and in an empty home the property owner's and the gateway administrators' who
///     reach it (household.proto, EMPTY HOME); outside homes, ROLE_PROPERTY_OWNER's or a filing
///     role's, as the sensors are.
/// A request that sets anything its caller may not is refused whole as NOT_ENTITLED, so nothing
/// of it applies, with metadata {"field": the first such part, by its proto field name —
/// "limits", "away_min", "move_in_target", "sensors" or "lock_device_controls"}, which tells the
/// caller only what they may not set. Rollout note: outer limits were once a filing role's; a
/// filing role that is neither ROLE_PROPERTY_OWNER nor ROLE_GATEWAY_ADMIN, without a grant, is
/// now refused them, so an app offers the outer limits to those roles alone and sends sensors on
/// their own.
///
/// Each outer bound the request changes is stamped with the caller's role and the time
/// (climate.v1.OuterLimit); one set to the value it has keeps its stamp. As the outer limits
/// will stand, min above max, away_min above min or max, or move_in_target outside [min, max]
/// where those are set, is refused as INVALID_REQUEST with metadata {"reason": "limits_order"}.
/// A min changed to below the gateway's public-health threshold — its own setting, which no
/// operation in this contract changes; none while unset — needs accept_below_threshold, and is
/// refused without it as FAILED_PRECONDITION with metadata {"reason": "below_threshold",
/// "threshold_centidegrees": the threshold}. Outer limits that change so that a valve they bind
/// could not be set between them — no step of its setpoint grid, or of its own limit settings,
/// whichever is coarser, lies in [min, max], or in [away_min, max] where min is unset — are
/// refused as INVALID_REQUEST with metadata {"reason": "limits_no_setpoint",
/// "step_centidegrees": that coarsest step, as a decimal string}. It is judged only over valves
/// the caller sees, so it tells them nothing of a device hidden from them; a valve filed later,
/// or hidden from whoever set the limits, whose grid leaves no step between them is held at the
/// minimum. Limits the request leaves as they are are not judged again. In a home, limits_order
/// is judged on the room's own limits as they will be stored, and limits_no_setpoint on them as
/// read within the building's home bounds, which is what its valves are held at; a bound set
/// outside the home bounds is accepted as it is, and read within them (climate.v1
/// .OuterRoomLimits, HOME BOUNDS). Nothing in the answer to the outer limits depends
/// on the home's state — its targets, inner limits, modes, or who lives there — so setting them
/// tells the caller nothing of it; what they clamp is told to the household alone
/// (RoomClimate.outer_limit_clamp). Only the lock in the same request is decided by whether the
/// home is empty, as EMPTY HOME says.
///
/// Each field moves alone, as on UpdateSpace: unset leaves it as it is.
class ConfigureRoomClimate extends $pb.GeneratedMessage {
  factory ConfigureRoomClimate({
    $0.SpaceId? roomId,
    RoomLimits? limits,
    RoomSensors? sensors,
    $core.bool? lockDeviceControls,
    RoomLimitValue? awayMin,
    RoomLimitValue? moveInTarget,
    $core.bool? acceptBelowThreshold,
  }) {
    final result = create();
    if (roomId != null) result.roomId = roomId;
    if (limits != null) result.limits = limits;
    if (sensors != null) result.sensors = sensors;
    if (lockDeviceControls != null)
      result.lockDeviceControls = lockDeviceControls;
    if (awayMin != null) result.awayMin = awayMin;
    if (moveInTarget != null) result.moveInTarget = moveInTarget;
    if (acceptBelowThreshold != null)
      result.acceptBelowThreshold = acceptBelowThreshold;
    return result;
  }

  ConfigureRoomClimate._();

  factory ConfigureRoomClimate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ConfigureRoomClimate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConfigureRoomClimate',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'roomId',
        subBuilder: $0.SpaceId.create)
    ..aOM<RoomLimits>(2, _omitFieldNames ? '' : 'limits',
        subBuilder: RoomLimits.create)
    ..aOM<RoomSensors>(3, _omitFieldNames ? '' : 'sensors',
        subBuilder: RoomSensors.create)
    ..aOB(4, _omitFieldNames ? '' : 'lockDeviceControls')
    ..aOM<RoomLimitValue>(5, _omitFieldNames ? '' : 'awayMin',
        subBuilder: RoomLimitValue.create)
    ..aOM<RoomLimitValue>(6, _omitFieldNames ? '' : 'moveInTarget',
        subBuilder: RoomLimitValue.create)
    ..aOB(7, _omitFieldNames ? '' : 'acceptBelowThreshold')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConfigureRoomClimate clone() =>
      ConfigureRoomClimate()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConfigureRoomClimate copyWith(void Function(ConfigureRoomClimate) updates) =>
      super.copyWith((message) => updates(message as ConfigureRoomClimate))
          as ConfigureRoomClimate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ConfigureRoomClimate create() => ConfigureRoomClimate._();
  @$core.override
  ConfigureRoomClimate createEmptyInstance() => create();
  static $pb.PbList<ConfigureRoomClimate> createRepeated() =>
      $pb.PbList<ConfigureRoomClimate>();
  @$core.pragma('dart2js:noInline')
  static ConfigureRoomClimate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConfigureRoomClimate>(create);
  static ConfigureRoomClimate? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get roomId => $_getN(0);
  @$pb.TagNumber(1)
  set roomId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRoomId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRoomId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureRoomId() => $_ensure(0);

  /// The outer limits' min and max (climate.v1.OuterRoomLimits); replaces both bounds, see
  /// RoomLimits.
  @$pb.TagNumber(2)
  RoomLimits get limits => $_getN(1);
  @$pb.TagNumber(2)
  set limits(RoomLimits value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLimits() => $_has(1);
  @$pb.TagNumber(2)
  void clearLimits() => $_clearField(2);
  @$pb.TagNumber(2)
  RoomLimits ensureLimits() => $_ensure(1);

  /// Only the building's sensors filed in this room; any other — including a sensor a
  /// resident owns — is refused as INVALID_REQUEST, the same way whether or not it exists. Set
  /// but empty returns them to the default, every building temperature sensor filed in the room
  /// in filing order. The residents' own are never changed by it (SetResidentSensors).
  @$pb.TagNumber(3)
  RoomSensors get sensors => $_getN(2);
  @$pb.TagNumber(3)
  set sensors(RoomSensors value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSensors() => $_has(2);
  @$pb.TagNumber(3)
  void clearSensors() => $_clearField(3);
  @$pb.TagNumber(3)
  RoomSensors ensureSensors() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.bool get lockDeviceControls => $_getBF(3);
  @$pb.TagNumber(4)
  set lockDeviceControls($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLockDeviceControls() => $_has(3);
  @$pb.TagNumber(4)
  void clearLockDeviceControls() => $_clearField(4);

  /// The outer limits' away minimum and move-in target, each alone; see RoomLimitValue.
  @$pb.TagNumber(5)
  RoomLimitValue get awayMin => $_getN(4);
  @$pb.TagNumber(5)
  set awayMin(RoomLimitValue value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasAwayMin() => $_has(4);
  @$pb.TagNumber(5)
  void clearAwayMin() => $_clearField(5);
  @$pb.TagNumber(5)
  RoomLimitValue ensureAwayMin() => $_ensure(4);

  @$pb.TagNumber(6)
  RoomLimitValue get moveInTarget => $_getN(5);
  @$pb.TagNumber(6)
  set moveInTarget(RoomLimitValue value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasMoveInTarget() => $_has(5);
  @$pb.TagNumber(6)
  void clearMoveInTarget() => $_clearField(6);
  @$pb.TagNumber(6)
  RoomLimitValue ensureMoveInTarget() => $_ensure(5);

  /// The caller accepts a min below the public-health threshold, recorded with the bound
  /// (OuterRoomLimits.min_accepted_threshold_centidegrees). Ignored on a request that sets no
  /// such min.
  @$pb.TagNumber(7)
  $core.bool get acceptBelowThreshold => $_getBF(6);
  @$pb.TagNumber(7)
  set acceptBelowThreshold($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasAcceptBelowThreshold() => $_has(6);
  @$pb.TagNumber(7)
  void clearAcceptBelowThreshold() => $_clearField(7);
}

/// Sets a room's inner limits (climate.v1.InnerRoomLimits). Answered with ManagementAck. A
/// household admin of the home the room is in only (household.proto, HOUSEHOLD ADMIN); anyone
/// else, and a room in no home, is refused as NOT_ENTITLED — never covered by a commissioning
/// grant. min above max is refused as INVALID_REQUEST with metadata {"reason": "limits_order"}.
/// Bounds outside the outer limits are accepted as they are (climate.v1.OuterRoomLimits, HELD).
/// The room's target is clamped into the new limits.
class SetInnerRoomLimits extends $pb.GeneratedMessage {
  factory SetInnerRoomLimits({
    $0.SpaceId? roomId,
    $5.InnerRoomLimits? limits,
  }) {
    final result = create();
    if (roomId != null) result.roomId = roomId;
    if (limits != null) result.limits = limits;
    return result;
  }

  SetInnerRoomLimits._();

  factory SetInnerRoomLimits.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetInnerRoomLimits.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetInnerRoomLimits',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'roomId',
        subBuilder: $0.SpaceId.create)
    ..aOM<$5.InnerRoomLimits>(2, _omitFieldNames ? '' : 'limits',
        subBuilder: $5.InnerRoomLimits.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetInnerRoomLimits clone() => SetInnerRoomLimits()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetInnerRoomLimits copyWith(void Function(SetInnerRoomLimits) updates) =>
      super.copyWith((message) => updates(message as SetInnerRoomLimits))
          as SetInnerRoomLimits;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetInnerRoomLimits create() => SetInnerRoomLimits._();
  @$core.override
  SetInnerRoomLimits createEmptyInstance() => create();
  static $pb.PbList<SetInnerRoomLimits> createRepeated() =>
      $pb.PbList<SetInnerRoomLimits>();
  @$core.pragma('dart2js:noInline')
  static SetInnerRoomLimits getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetInnerRoomLimits>(create);
  static SetInnerRoomLimits? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get roomId => $_getN(0);
  @$pb.TagNumber(1)
  set roomId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRoomId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRoomId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureRoomId() => $_ensure(0);

  /// Replaces both bounds: a bound unset in it, or limits unset, removes them.
  @$pb.TagNumber(2)
  $5.InnerRoomLimits get limits => $_getN(1);
  @$pb.TagNumber(2)
  set limits($5.InnerRoomLimits value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLimits() => $_has(1);
  @$pb.TagNumber(2)
  void clearLimits() => $_clearField(2);
  @$pb.TagNumber(2)
  $5.InnerRoomLimits ensureLimits() => $_ensure(1);
}

/// Sets which of the residents' own sensors a room measures with, and in which order
/// (climate.v1.RoomClimate.sensor_ids). They come before the building's whatever is chosen, and
/// the building's part is never changed by it (ConfigureRoomClimate). Answered with
/// ManagementAck; the room is sent again to the home's residents (RoomClimateChanged).
///
/// A household admin of the home the room is in only (household.proto, HOUSEHOLD ADMIN), for the
/// own sensors of every resident of it. Anyone else is refused as NOT_ENTITLED: a resident who is
/// no household admin, the property owner, a gateway administrator, a technician and an
/// installer under a commissioning grant among them; so is a room in no home. In a home without
/// a household admin nobody may, and the order in force stays.
///
/// Refused whole as INVALID_REQUEST {"reason": "sensors"}, nothing of it applied, where an id is
/// not that of a sensor a resident of the home owns, filed in this room, that can measure a
/// room's temperature — one of the building's included — or is named twice: the same for every
/// cause, and whether or not the id exists. A device a resident owns that is filed in the room
/// but whose description the gateway has not heard yet is accepted; if it turns out to measure no
/// temperature, it is passed over as one filed elsewhere is.
///
/// Household data: the order is told to nobody but the home's residents
/// (RoomClimate.resident_sensors_configured), wiped at a handover, and cleared when the room joins
/// or leaves a home. Service is sent nothing of the room for it, and nobody is told who set it.
/// What others are sent because of which sensor the room measures with may still change with it,
/// and so tell that something did. Service: a link that a thermostat leads because it comes first,
/// and a floor zone reported uncontrolled when the room is left with no sensor. An installer under
/// a commissioning grant on the home (commissioning.v1, GRANTS), besides: that zone's
/// uncontrolled_since at once, never by whom (heating.v1.FloorZone.uncontrolled_by); its feature
/// blocked as commissioning.v1.BLOCK_REASON_CONTROL_ROOM_NO_SENSOR; and, while their own test of
/// the zone runs, the reading of the building's sensor coming as no resident's own is before it
/// any longer, or going as one is.
class SetResidentSensors extends $pb.GeneratedMessage {
  factory SetResidentSensors({
    $0.SpaceId? roomId,
    RoomSensors? sensors,
  }) {
    final result = create();
    if (roomId != null) result.roomId = roomId;
    if (sensors != null) result.sensors = sensors;
    return result;
  }

  SetResidentSensors._();

  factory SetResidentSensors.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetResidentSensors.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetResidentSensors',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'roomId',
        subBuilder: $0.SpaceId.create)
    ..aOM<RoomSensors>(2, _omitFieldNames ? '' : 'sensors',
        subBuilder: RoomSensors.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetResidentSensors clone() => SetResidentSensors()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetResidentSensors copyWith(void Function(SetResidentSensors) updates) =>
      super.copyWith((message) => updates(message as SetResidentSensors))
          as SetResidentSensors;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetResidentSensors create() => SetResidentSensors._();
  @$core.override
  SetResidentSensors createEmptyInstance() => create();
  static $pb.PbList<SetResidentSensors> createRepeated() =>
      $pb.PbList<SetResidentSensors>();
  @$core.pragma('dart2js:noInline')
  static SetResidentSensors getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetResidentSensors>(create);
  static SetResidentSensors? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get roomId => $_getN(0);
  @$pb.TagNumber(1)
  set roomId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRoomId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRoomId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureRoomId() => $_ensure(0);

  /// Unset: back to the default, every temperature sensor a resident owns filed in the room, in
  /// filing order. Set: exactly these, in this order, those not named left out. Set but empty:
  /// none of the residents' own, so the room measures with the building's sensors, or, where it
  /// has none, with none (climate.v1 ROOM_CLIMATE_CONDITION_NO_SENSOR); a client says so before
  /// it is sent.
  @$pb.TagNumber(2)
  RoomSensors get sensors => $_getN(1);
  @$pb.TagNumber(2)
  set sensors(RoomSensors value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSensors() => $_has(1);
  @$pb.TagNumber(2)
  void clearSensors() => $_clearField(2);
  @$pb.TagNumber(2)
  RoomSensors ensureSensors() => $_ensure(1);
}

/// Sets the comfort preference of a home or of one of its rooms (climate.v1.ComfortPreference),
/// or clears it. Answered with ManagementAck; the rooms it changes are sent again
/// (RoomClimateChanged): the room, or every room of the home that follows the home's.
///
/// Any resident of the home, household admins included, as SetRoomTarget is, an admin-less home's
/// residents among them (household.proto, ADMIN-LESS HOME): the household admins' inner limits
/// still fence the band (climate.v1.ComfortPreference, THE BAND). Anyone else is refused as
/// NOT_ENTITLED — never covered by a commissioning grant, and never the property owner's or a
/// gateway administrator's, the home empty or not; a staff member who is a resident of the home
/// sets it as a resident. A space that is neither
/// an apartment nor a room in one is refused as NOT_ENTITLED with the same metadata, so the answer
/// tells nothing of where a home is. Refused as INVALID_REQUEST with metadata {"reason":
/// "comfort_preference"} for preset UNSPECIFIED, and for CUSTOM with below_target_centidegrees
/// above 500 or above_target_centidegrees above 200. A band reaching below the public-health
/// floor is not refused: its low edge stops there (climate.v1.ComfortPreference, THE BAND).
///
/// Unset preference clears it: a room then follows its home's again, and a home goes back to the
/// default. A preference equal to the one held is acked and changes nothing.
///
/// Rollout note: a gateway that predates comfort preferences does not know this request. An app
/// offers it only to a gateway that sends RoomClimate.home_comfort_preference.
class SetComfortPreference extends $pb.GeneratedMessage {
  factory SetComfortPreference({
    $0.SpaceId? spaceId,
    $5.ComfortPreference? preference,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (preference != null) result.preference = preference;
    return result;
  }

  SetComfortPreference._();

  factory SetComfortPreference.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetComfortPreference.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetComfortPreference',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..aOM<$5.ComfortPreference>(2, _omitFieldNames ? '' : 'preference',
        subBuilder: $5.ComfortPreference.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetComfortPreference clone() =>
      SetComfortPreference()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetComfortPreference copyWith(void Function(SetComfortPreference) updates) =>
      super.copyWith((message) => updates(message as SetComfortPreference))
          as SetComfortPreference;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetComfortPreference create() => SetComfortPreference._();
  @$core.override
  SetComfortPreference createEmptyInstance() => create();
  static $pb.PbList<SetComfortPreference> createRepeated() =>
      $pb.PbList<SetComfortPreference>();
  @$core.pragma('dart2js:noInline')
  static SetComfortPreference getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetComfortPreference>(create);
  static SetComfortPreference? _defaultInstance;

  /// An apartment, or a room in one.
  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  @$pb.TagNumber(2)
  $5.ComfortPreference get preference => $_getN(1);
  @$pb.TagNumber(2)
  set preference($5.ComfortPreference value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPreference() => $_has(1);
  @$pb.TagNumber(2)
  void clearPreference() => $_clearField(2);
  @$pb.TagNumber(2)
  $5.ComfortPreference ensurePreference() => $_ensure(1);
}

/// Switches a mode on a space on, or off with kind UNSPECIFIED. WRITE on the space.
/// Switching one on needs setback_centidegrees; a mode with nothing to set back to is
/// refused. Switching one on is refused on a room inside an apartment, whose rooms follow
/// the apartment's mode alone; such a room carries none (see climate.v1.ClimateMode), and
/// switching one off there is accepted and does nothing — for those who may switch modes in
/// that home at all, which is checked first: anyone else is refused as NOT_ENTITLED.
///
/// In a home, only its residents may switch one on or off: whether a home stands empty is
/// theirs to say. A caller who reaches it as service is refused as NOT_ENTITLED — except
/// that, while the home is empty (household.proto, EMPTY HOME), ROLE_PROPERTY_OWNER or
/// ROLE_GATEWAY_ADMIN may switch one on, and switch off one that is on, so that no mode
/// outlives everyone who could end it. Any other switch-off from them — in a home that is not
/// empty, or with no mode on — is accepted and does nothing, so the answer tells them nothing of
/// whether a mode was on.
class SetClimateMode extends $pb.GeneratedMessage {
  factory SetClimateMode({
    $0.SpaceId? spaceId,
    $5.ClimateModeKind? kind,
    $core.int? setbackCentidegrees,
    $2.Timestamp? startsAt,
    $2.Timestamp? endsAt,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (kind != null) result.kind = kind;
    if (setbackCentidegrees != null)
      result.setbackCentidegrees = setbackCentidegrees;
    if (startsAt != null) result.startsAt = startsAt;
    if (endsAt != null) result.endsAt = endsAt;
    return result;
  }

  SetClimateMode._();

  factory SetClimateMode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetClimateMode.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetClimateMode',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..e<$5.ClimateModeKind>(
        2, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker: $5.ClimateModeKind.CLIMATE_MODE_KIND_UNSPECIFIED,
        valueOf: $5.ClimateModeKind.valueOf,
        enumValues: $5.ClimateModeKind.values)
    ..a<$core.int>(
        3, _omitFieldNames ? '' : 'setbackCentidegrees', $pb.PbFieldType.OS3)
    ..aOM<$2.Timestamp>(4, _omitFieldNames ? '' : 'startsAt',
        subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(5, _omitFieldNames ? '' : 'endsAt',
        subBuilder: $2.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetClimateMode clone() => SetClimateMode()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetClimateMode copyWith(void Function(SetClimateMode) updates) =>
      super.copyWith((message) => updates(message as SetClimateMode))
          as SetClimateMode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetClimateMode create() => SetClimateMode._();
  @$core.override
  SetClimateMode createEmptyInstance() => create();
  static $pb.PbList<SetClimateMode> createRepeated() =>
      $pb.PbList<SetClimateMode>();
  @$core.pragma('dart2js:noInline')
  static SetClimateMode getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetClimateMode>(create);
  static SetClimateMode? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  @$pb.TagNumber(2)
  $5.ClimateModeKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind($5.ClimateModeKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get setbackCentidegrees => $_getIZ(2);
  @$pb.TagNumber(3)
  set setbackCentidegrees($core.int value) => $_setSignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasSetbackCentidegrees() => $_has(2);
  @$pb.TagNumber(3)
  void clearSetbackCentidegrees() => $_clearField(3);

  /// HOLIDAY only; both required there. Refused on AWAY.
  @$pb.TagNumber(4)
  $2.Timestamp get startsAt => $_getN(3);
  @$pb.TagNumber(4)
  set startsAt($2.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasStartsAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearStartsAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $2.Timestamp ensureStartsAt() => $_ensure(3);

  @$pb.TagNumber(5)
  $2.Timestamp get endsAt => $_getN(4);
  @$pb.TagNumber(5)
  set endsAt($2.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasEndsAt() => $_has(4);
  @$pb.TagNumber(5)
  void clearEndsAt() => $_clearField(5);
  @$pb.TagNumber(5)
  $2.Timestamp ensureEndsAt() => $_ensure(4);
}

/// Lists the room climates and modes a caller may see. Unset root_space_id lists every
/// one the caller can reach; naming a space narrows it to that space and those below.
///
/// A caller who reaches a room inside an apartment as service gets it with
/// RoomClimate.state_withheld set — what is new as it happens, what is gone at once — and
/// gets no ClimateMode set on that apartment or its rooms; save the property owner and the
/// gateway administrators while the home is empty, who get both as for a space outside homes
/// (household.proto, EMPTY HOME).
class ListRoomClimates extends $pb.GeneratedMessage {
  factory ListRoomClimates({
    $0.SpaceId? rootSpaceId,
  }) {
    final result = create();
    if (rootSpaceId != null) result.rootSpaceId = rootSpaceId;
    return result;
  }

  ListRoomClimates._();

  factory ListRoomClimates.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListRoomClimates.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListRoomClimates',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'rootSpaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRoomClimates clone() => ListRoomClimates()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListRoomClimates copyWith(void Function(ListRoomClimates) updates) =>
      super.copyWith((message) => updates(message as ListRoomClimates))
          as ListRoomClimates;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListRoomClimates create() => ListRoomClimates._();
  @$core.override
  ListRoomClimates createEmptyInstance() => create();
  static $pb.PbList<ListRoomClimates> createRepeated() =>
      $pb.PbList<ListRoomClimates>();
  @$core.pragma('dart2js:noInline')
  static ListRoomClimates getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListRoomClimates>(create);
  static ListRoomClimates? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get rootSpaceId => $_getN(0);
  @$pb.TagNumber(1)
  set rootSpaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRootSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRootSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureRootSpaceId() => $_ensure(0);
}

/// Reads a room's history at one resolution, answered with a climate.v1.RoomHistory. Needs
/// READ on the room.
///
/// The range is half-open: a bucket is returned when from_time <= at < to_time, so
/// back-to-back windows neither repeat nor skip a bucket. Unset to_time means now; unset
/// from_time means RoomHistory.kept_from. Both are clamped to [kept_from, now]. A long range is
/// answered newest first, in capped pages (RoomHistory.covered_from).
///
/// A room in a home is readable by its residents only, and only from the start of their
/// current residency (see access.v1.MembershipRelation). A caller who reaches it as service is
/// refused as NOT_ENTITLED; one who reaches the apartment itself has
/// GetApartmentClimateSummary instead.
class GetRoomHistory extends $pb.GeneratedMessage {
  factory GetRoomHistory({
    $0.SpaceId? roomId,
    $2.Timestamp? fromTime,
    $2.Timestamp? toTime,
    $5.RoomHistoryResolution? resolution,
  }) {
    final result = create();
    if (roomId != null) result.roomId = roomId;
    if (fromTime != null) result.fromTime = fromTime;
    if (toTime != null) result.toTime = toTime;
    if (resolution != null) result.resolution = resolution;
    return result;
  }

  GetRoomHistory._();

  factory GetRoomHistory.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetRoomHistory.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetRoomHistory',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'roomId',
        subBuilder: $0.SpaceId.create)
    ..aOM<$2.Timestamp>(2, _omitFieldNames ? '' : 'fromTime',
        subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(3, _omitFieldNames ? '' : 'toTime',
        subBuilder: $2.Timestamp.create)
    ..e<$5.RoomHistoryResolution>(
        4, _omitFieldNames ? '' : 'resolution', $pb.PbFieldType.OE,
        defaultOrMaker:
            $5.RoomHistoryResolution.ROOM_HISTORY_RESOLUTION_UNSPECIFIED,
        valueOf: $5.RoomHistoryResolution.valueOf,
        enumValues: $5.RoomHistoryResolution.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetRoomHistory clone() => GetRoomHistory()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetRoomHistory copyWith(void Function(GetRoomHistory) updates) =>
      super.copyWith((message) => updates(message as GetRoomHistory))
          as GetRoomHistory;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetRoomHistory create() => GetRoomHistory._();
  @$core.override
  GetRoomHistory createEmptyInstance() => create();
  static $pb.PbList<GetRoomHistory> createRepeated() =>
      $pb.PbList<GetRoomHistory>();
  @$core.pragma('dart2js:noInline')
  static GetRoomHistory getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetRoomHistory>(create);
  static GetRoomHistory? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get roomId => $_getN(0);
  @$pb.TagNumber(1)
  set roomId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRoomId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRoomId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureRoomId() => $_ensure(0);

  @$pb.TagNumber(2)
  $2.Timestamp get fromTime => $_getN(1);
  @$pb.TagNumber(2)
  set fromTime($2.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFromTime() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromTime() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.Timestamp ensureFromTime() => $_ensure(1);

  @$pb.TagNumber(3)
  $2.Timestamp get toTime => $_getN(2);
  @$pb.TagNumber(3)
  set toTime($2.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasToTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearToTime() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.Timestamp ensureToTime() => $_ensure(2);

  /// The resolution wanted. Unset, or one the gateway does not give, and the gateway chooses
  /// from the request and the resolutions alone, never from what it holds: the finest
  /// resolution it gives that it keeps for long enough to reach back to from_time, and whose
  /// bucket length fits the span from from_time to to_time (unset: now) into no more buckets
  /// than one answer may give samples (RoomHistory.covered_from); where none does, or from_time
  /// is unset, the coarsest. How long each is kept is the gateway's, the same for every room and
  /// recipient, so the choice tells nothing of a room or of who may read it.
  @$pb.TagNumber(4)
  $5.RoomHistoryResolution get resolution => $_getN(3);
  @$pb.TagNumber(4)
  set resolution($5.RoomHistoryResolution value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasResolution() => $_has(3);
  @$pb.TagNumber(4)
  void clearResolution() => $_clearField(4);
}

/// Reads a room's exception reasons as tallies over local days, weeks or months, answered with a
/// climate.v1.RoomReasonSummary (REASON SUMMARIES there). Needs READ on the room. Refused while
/// the building's time zone (Space.time_zone) is unknown, since periods are cut at its midnights.
///
/// The range is half-open over the periods' starts: a period is returned when from_time <=
/// starts_at < to_time. Unset from_time means kept_from; unset to_time means now, so the period
/// running now is included. Both are clamped to [kept_from, now]. Every period in the range is
/// given in one answer: none is capped.
///
/// A room in a home only, read by its residents only, and only for periods that began in their
/// current residency. Anyone else — a caller who reaches the room as service, or under a
/// commissioning grant without being one of its residents — is refused as NOT_ENTITLED, as is a
/// room outside homes, with the same metadata as a room that does not exist.
class GetRoomReasonSummary extends $pb.GeneratedMessage {
  factory GetRoomReasonSummary({
    $0.SpaceId? roomId,
    $5.ClimateSummaryPeriod? period,
    $2.Timestamp? fromTime,
    $2.Timestamp? toTime,
  }) {
    final result = create();
    if (roomId != null) result.roomId = roomId;
    if (period != null) result.period = period;
    if (fromTime != null) result.fromTime = fromTime;
    if (toTime != null) result.toTime = toTime;
    return result;
  }

  GetRoomReasonSummary._();

  factory GetRoomReasonSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetRoomReasonSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetRoomReasonSummary',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'roomId',
        subBuilder: $0.SpaceId.create)
    ..e<$5.ClimateSummaryPeriod>(
        2, _omitFieldNames ? '' : 'period', $pb.PbFieldType.OE,
        defaultOrMaker:
            $5.ClimateSummaryPeriod.CLIMATE_SUMMARY_PERIOD_UNSPECIFIED,
        valueOf: $5.ClimateSummaryPeriod.valueOf,
        enumValues: $5.ClimateSummaryPeriod.values)
    ..aOM<$2.Timestamp>(3, _omitFieldNames ? '' : 'fromTime',
        subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(4, _omitFieldNames ? '' : 'toTime',
        subBuilder: $2.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetRoomReasonSummary clone() =>
      GetRoomReasonSummary()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetRoomReasonSummary copyWith(void Function(GetRoomReasonSummary) updates) =>
      super.copyWith((message) => updates(message as GetRoomReasonSummary))
          as GetRoomReasonSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetRoomReasonSummary create() => GetRoomReasonSummary._();
  @$core.override
  GetRoomReasonSummary createEmptyInstance() => create();
  static $pb.PbList<GetRoomReasonSummary> createRepeated() =>
      $pb.PbList<GetRoomReasonSummary>();
  @$core.pragma('dart2js:noInline')
  static GetRoomReasonSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetRoomReasonSummary>(create);
  static GetRoomReasonSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get roomId => $_getN(0);
  @$pb.TagNumber(1)
  set roomId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRoomId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRoomId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureRoomId() => $_ensure(0);

  /// DAY, WEEK or MONTH; unset, or one the gateway does not give, is refused as
  /// INVALID_REQUEST.
  @$pb.TagNumber(2)
  $5.ClimateSummaryPeriod get period => $_getN(1);
  @$pb.TagNumber(2)
  set period($5.ClimateSummaryPeriod value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPeriod() => $_has(1);
  @$pb.TagNumber(2)
  void clearPeriod() => $_clearField(2);

  @$pb.TagNumber(3)
  $2.Timestamp get fromTime => $_getN(2);
  @$pb.TagNumber(3)
  set fromTime($2.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasFromTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearFromTime() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.Timestamp ensureFromTime() => $_ensure(2);

  @$pb.TagNumber(4)
  $2.Timestamp get toTime => $_getN(3);
  @$pb.TagNumber(4)
  set toTime($2.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasToTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearToTime() => $_clearField(4);
  @$pb.TagNumber(4)
  $2.Timestamp ensureToTime() => $_ensure(3);
}

/// Reads a heat source's history at one resolution, answered with a climate.v1.PlantHistory, as
/// GetRoomHistory reads a room's: the same range, clamping, paging and choice of resolution.
/// Whose buckets the caller is given is as climate.v1.PlantHistory says: a home's plant to its
/// residents only, from the start of their current residency; a plant outside homes to the
/// property owner and the gateway administrators. Anyone else, and a plant that does not exist,
/// is refused as NOT_ENTITLED with the same metadata, as is a caller who reaches the home only as
/// service: a heat source's readings with their times are never service's.
class GetPlantHistory extends $pb.GeneratedMessage {
  factory GetPlantHistory({
    $core.String? plantId,
    $2.Timestamp? fromTime,
    $2.Timestamp? toTime,
    $5.RoomHistoryResolution? resolution,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (fromTime != null) result.fromTime = fromTime;
    if (toTime != null) result.toTime = toTime;
    if (resolution != null) result.resolution = resolution;
    return result;
  }

  GetPlantHistory._();

  factory GetPlantHistory.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetPlantHistory.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPlantHistory',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..aOM<$2.Timestamp>(2, _omitFieldNames ? '' : 'fromTime',
        subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(3, _omitFieldNames ? '' : 'toTime',
        subBuilder: $2.Timestamp.create)
    ..e<$5.RoomHistoryResolution>(
        4, _omitFieldNames ? '' : 'resolution', $pb.PbFieldType.OE,
        defaultOrMaker:
            $5.RoomHistoryResolution.ROOM_HISTORY_RESOLUTION_UNSPECIFIED,
        valueOf: $5.RoomHistoryResolution.valueOf,
        enumValues: $5.RoomHistoryResolution.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPlantHistory clone() => GetPlantHistory()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPlantHistory copyWith(void Function(GetPlantHistory) updates) =>
      super.copyWith((message) => updates(message as GetPlantHistory))
          as GetPlantHistory;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetPlantHistory create() => GetPlantHistory._();
  @$core.override
  GetPlantHistory createEmptyInstance() => create();
  static $pb.PbList<GetPlantHistory> createRepeated() =>
      $pb.PbList<GetPlantHistory>();
  @$core.pragma('dart2js:noInline')
  static GetPlantHistory getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPlantHistory>(create);
  static GetPlantHistory? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  @$pb.TagNumber(2)
  $2.Timestamp get fromTime => $_getN(1);
  @$pb.TagNumber(2)
  set fromTime($2.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFromTime() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromTime() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.Timestamp ensureFromTime() => $_ensure(1);

  @$pb.TagNumber(3)
  $2.Timestamp get toTime => $_getN(2);
  @$pb.TagNumber(3)
  set toTime($2.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasToTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearToTime() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.Timestamp ensureToTime() => $_ensure(2);

  @$pb.TagNumber(4)
  $5.RoomHistoryResolution get resolution => $_getN(3);
  @$pb.TagNumber(4)
  set resolution($5.RoomHistoryResolution value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasResolution() => $_has(3);
  @$pb.TagNumber(4)
  void clearResolution() => $_clearField(4);
}

/// Reads a building's planning record. Answered as BuildingPlanning.
class GetBuildingPlanning extends $pb.GeneratedMessage {
  factory GetBuildingPlanning({
    $0.SpaceId? spaceId,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    return result;
  }

  GetBuildingPlanning._();

  factory GetBuildingPlanning.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBuildingPlanning.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBuildingPlanning',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBuildingPlanning clone() => GetBuildingPlanning()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBuildingPlanning copyWith(void Function(GetBuildingPlanning) updates) =>
      super.copyWith((message) => updates(message as GetBuildingPlanning))
          as GetBuildingPlanning;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBuildingPlanning create() => GetBuildingPlanning._();
  @$core.override
  GetBuildingPlanning createEmptyInstance() => create();
  static $pb.PbList<GetBuildingPlanning> createRepeated() =>
      $pb.PbList<GetBuildingPlanning>();
  @$core.pragma('dart2js:noInline')
  static GetBuildingPlanning getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBuildingPlanning>(create);
  static GetBuildingPlanning? _defaultInstance;

  /// The building: a top-level space. Any other space is refused as INVALID_REQUEST.
  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);
}

/// Replaces a building's planning record whole. Answered as BuildingPlanning, as it now stands.
///
/// A zone and a cell together turn the building's planning inputs on: the gateway asks for
/// prices and the forecast from then on. Without either, it asks for nothing for the building,
/// and no PLANNING_INPUTS_STALE is opened for it (reporting.v1). A put without a zone and a cell
/// removes them: nothing of them is kept.
class PutBuildingPlanning extends $pb.GeneratedMessage {
  factory PutBuildingPlanning({
    $0.SpaceId? spaceId,
    $core.String? biddingZone,
    $6.ForecastCell? forecastCell,
    $core.bool? inputsOff,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (biddingZone != null) result.biddingZone = biddingZone;
    if (forecastCell != null) result.forecastCell = forecastCell;
    if (inputsOff != null) result.inputsOff = inputsOff;
    return result;
  }

  PutBuildingPlanning._();

  factory PutBuildingPlanning.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PutBuildingPlanning.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PutBuildingPlanning',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..aOS(2, _omitFieldNames ? '' : 'biddingZone')
    ..aOM<$6.ForecastCell>(3, _omitFieldNames ? '' : 'forecastCell',
        subBuilder: $6.ForecastCell.create)
    ..aOB(4, _omitFieldNames ? '' : 'inputsOff')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutBuildingPlanning clone() => PutBuildingPlanning()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutBuildingPlanning copyWith(void Function(PutBuildingPlanning) updates) =>
      super.copyWith((message) => updates(message as PutBuildingPlanning))
          as PutBuildingPlanning;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PutBuildingPlanning create() => PutBuildingPlanning._();
  @$core.override
  PutBuildingPlanning createEmptyInstance() => create();
  static $pb.PbList<PutBuildingPlanning> createRepeated() =>
      $pb.PbList<PutBuildingPlanning>();
  @$core.pragma('dart2js:noInline')
  static PutBuildingPlanning getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PutBuildingPlanning>(create);
  static PutBuildingPlanning? _defaultInstance;

  /// The building: a top-level space. Any other space is refused as INVALID_REQUEST.
  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  /// The bidding zone's short code, as planning.v1.GetPlanningInputsRequest.bidding_zone names
  /// it: "SE1" to "SE4". A client offers the zone the building's grid connection is in. Its
  /// location may suggest one, but the connection decides, and the zone is printed on the
  /// grid operator's invoice. A code the gateway does not know is refused as INVALID_REQUEST
  /// with metadata {"reason": "bidding_zone"}. Empty: none.
  @$pb.TagNumber(2)
  $core.String get biddingZone => $_getSZ(1);
  @$pb.TagNumber(2)
  set biddingZone($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBiddingZone() => $_has(1);
  @$pb.TagNumber(2)
  void clearBiddingZone() => $_clearField(2);

  /// The forecast cell's corner. A cell planning.v1.ForecastCell refuses is refused here as
  /// INVALID_REQUEST with metadata {"reason": "forecast_cell"}. Unset: none.
  @$pb.TagNumber(3)
  $6.ForecastCell get forecastCell => $_getN(2);
  @$pb.TagNumber(3)
  set forecastCell($6.ForecastCell value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasForecastCell() => $_has(2);
  @$pb.TagNumber(3)
  void clearForecastCell() => $_clearField(3);
  @$pb.TagNumber(3)
  $6.ForecastCell ensureForecastCell() => $_ensure(2);

  /// The owner's choice to keep the building's planning inputs off while both values are
  /// set: the gateway asks for nothing for the building. False, the default, leaves them on.
  @$pb.TagNumber(4)
  $core.bool get inputsOff => $_getBF(3);
  @$pb.TagNumber(4)
  set inputsOff($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasInputsOff() => $_has(3);
  @$pb.TagNumber(4)
  void clearInputsOff() => $_clearField(4);
}

/// A building's planning record, and how its inputs stand.
class BuildingPlanning extends $pb.GeneratedMessage {
  factory BuildingPlanning({
    $0.SpaceId? spaceId,
    $core.String? biddingZone,
    $6.ForecastCell? forecastCell,
    $core.bool? inputsOff,
    $2.Timestamp? pricesThrough,
    $2.Timestamp? forecastIssuedAt,
    $core.bool? stale,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (biddingZone != null) result.biddingZone = biddingZone;
    if (forecastCell != null) result.forecastCell = forecastCell;
    if (inputsOff != null) result.inputsOff = inputsOff;
    if (pricesThrough != null) result.pricesThrough = pricesThrough;
    if (forecastIssuedAt != null) result.forecastIssuedAt = forecastIssuedAt;
    if (stale != null) result.stale = stale;
    return result;
  }

  BuildingPlanning._();

  factory BuildingPlanning.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BuildingPlanning.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BuildingPlanning',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..aOS(2, _omitFieldNames ? '' : 'biddingZone')
    ..aOM<$6.ForecastCell>(3, _omitFieldNames ? '' : 'forecastCell',
        subBuilder: $6.ForecastCell.create)
    ..aOB(4, _omitFieldNames ? '' : 'inputsOff')
    ..aOM<$2.Timestamp>(5, _omitFieldNames ? '' : 'pricesThrough',
        subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(6, _omitFieldNames ? '' : 'forecastIssuedAt',
        subBuilder: $2.Timestamp.create)
    ..aOB(7, _omitFieldNames ? '' : 'stale')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BuildingPlanning clone() => BuildingPlanning()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BuildingPlanning copyWith(void Function(BuildingPlanning) updates) =>
      super.copyWith((message) => updates(message as BuildingPlanning))
          as BuildingPlanning;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BuildingPlanning create() => BuildingPlanning._();
  @$core.override
  BuildingPlanning createEmptyInstance() => create();
  static $pb.PbList<BuildingPlanning> createRepeated() =>
      $pb.PbList<BuildingPlanning>();
  @$core.pragma('dart2js:noInline')
  static BuildingPlanning getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BuildingPlanning>(create);
  static BuildingPlanning? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  /// As put. Empty, unset: none.
  @$pb.TagNumber(2)
  $core.String get biddingZone => $_getSZ(1);
  @$pb.TagNumber(2)
  set biddingZone($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasBiddingZone() => $_has(1);
  @$pb.TagNumber(2)
  void clearBiddingZone() => $_clearField(2);

  @$pb.TagNumber(3)
  $6.ForecastCell get forecastCell => $_getN(2);
  @$pb.TagNumber(3)
  set forecastCell($6.ForecastCell value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasForecastCell() => $_has(2);
  @$pb.TagNumber(3)
  void clearForecastCell() => $_clearField(3);
  @$pb.TagNumber(3)
  $6.ForecastCell ensureForecastCell() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.bool get inputsOff => $_getBF(3);
  @$pb.TagNumber(4)
  set inputsOff($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasInputsOff() => $_has(3);
  @$pb.TagNumber(4)
  void clearInputsOff() => $_clearField(4);

  /// The end of the last price interval the gateway holds for the zone without a gap from the
  /// current interval on, as the stale rule reads them. Unset where it holds no current one.
  @$pb.TagNumber(5)
  $2.Timestamp get pricesThrough => $_getN(4);
  @$pb.TagNumber(5)
  set pricesThrough($2.Timestamp value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasPricesThrough() => $_has(4);
  @$pb.TagNumber(5)
  void clearPricesThrough() => $_clearField(5);
  @$pb.TagNumber(5)
  $2.Timestamp ensurePricesThrough() => $_ensure(4);

  /// When the forecast the gateway holds for the cell was issued. Unset where it holds none.
  @$pb.TagNumber(6)
  $2.Timestamp get forecastIssuedAt => $_getN(5);
  @$pb.TagNumber(6)
  set forecastIssuedAt($2.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasForecastIssuedAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearForecastIssuedAt() => $_clearField(6);
  @$pb.TagNumber(6)
  $2.Timestamp ensureForecastIssuedAt() => $_ensure(5);

  /// Whether the building's inputs are stale, by the rule of reporting.v1
  /// PROBLEM_KIND_PLANNING_INPUTS_STALE. False while the inputs are off, or while the gateway
  /// has not yet asked for them since they were put.
  @$pb.TagNumber(7)
  $core.bool get stale => $_getBF(6);
  @$pb.TagNumber(7)
  set stale($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasStale() => $_has(6);
  @$pb.TagNumber(7)
  void clearStale() => $_clearField(7);
}

/// Reads a building's room-limit settings. Answered as BuildingRoomLimits.
class GetBuildingRoomLimits extends $pb.GeneratedMessage {
  factory GetBuildingRoomLimits({
    $0.SpaceId? spaceId,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    return result;
  }

  GetBuildingRoomLimits._();

  factory GetBuildingRoomLimits.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetBuildingRoomLimits.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetBuildingRoomLimits',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBuildingRoomLimits clone() =>
      GetBuildingRoomLimits()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetBuildingRoomLimits copyWith(
          void Function(GetBuildingRoomLimits) updates) =>
      super.copyWith((message) => updates(message as GetBuildingRoomLimits))
          as GetBuildingRoomLimits;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetBuildingRoomLimits create() => GetBuildingRoomLimits._();
  @$core.override
  GetBuildingRoomLimits createEmptyInstance() => create();
  static $pb.PbList<GetBuildingRoomLimits> createRepeated() =>
      $pb.PbList<GetBuildingRoomLimits>();
  @$core.pragma('dart2js:noInline')
  static GetBuildingRoomLimits getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetBuildingRoomLimits>(create);
  static GetBuildingRoomLimits? _defaultInstance;

  /// The building: a top-level space. Any other space is refused as INVALID_REQUEST.
  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);
}

/// Sets, changes or clears one of a building's room-limit settings, and applies it to every room
/// of its kind where asked (BUILDING ROOM LIMITS). Answered as BuildingRoomLimits, as it now
/// stands.
///
/// Each bound it changes is stamped with the caller's role and the time
/// (climate.v1.BuildingLimits); one set to the value it has keeps its stamp. Refused, changing
/// nothing and applying nothing:
///   * kind UNSPECIFIED, as INVALID_REQUEST with metadata {"reason": "kind"};
///   * min above max, as INVALID_REQUEST with metadata {"reason": "limits_order"};
///   * a min, or a max, changed to below the gateway's public-health threshold without
///     accept_below_threshold, as FAILED_PRECONDITION with metadata {"reason": "below_threshold",
///     "threshold_centidegrees": the threshold}, as ConfigureRoomClimate refuses a min. A max is
///     judged too because applying it takes the rooms' mins down with it (APPLY).
/// Nothing else is judged, the rooms it reaches least of all (BUILDING ROOM LIMITS, PRIVACY).
class SetBuildingRoomLimits extends $pb.GeneratedMessage {
  factory SetBuildingRoomLimits({
    $0.SpaceId? spaceId,
    BuildingRoomKind? kind,
    RoomLimits? limits,
    $core.bool? acceptBelowThreshold,
    $core.bool? applyToRooms,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (kind != null) result.kind = kind;
    if (limits != null) result.limits = limits;
    if (acceptBelowThreshold != null)
      result.acceptBelowThreshold = acceptBelowThreshold;
    if (applyToRooms != null) result.applyToRooms = applyToRooms;
    return result;
  }

  SetBuildingRoomLimits._();

  factory SetBuildingRoomLimits.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetBuildingRoomLimits.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetBuildingRoomLimits',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..e<BuildingRoomKind>(2, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker: BuildingRoomKind.BUILDING_ROOM_KIND_UNSPECIFIED,
        valueOf: BuildingRoomKind.valueOf,
        enumValues: BuildingRoomKind.values)
    ..aOM<RoomLimits>(3, _omitFieldNames ? '' : 'limits',
        subBuilder: RoomLimits.create)
    ..aOB(4, _omitFieldNames ? '' : 'acceptBelowThreshold')
    ..aOB(5, _omitFieldNames ? '' : 'applyToRooms')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetBuildingRoomLimits clone() =>
      SetBuildingRoomLimits()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetBuildingRoomLimits copyWith(
          void Function(SetBuildingRoomLimits) updates) =>
      super.copyWith((message) => updates(message as SetBuildingRoomLimits))
          as SetBuildingRoomLimits;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetBuildingRoomLimits create() => SetBuildingRoomLimits._();
  @$core.override
  SetBuildingRoomLimits createEmptyInstance() => create();
  static $pb.PbList<SetBuildingRoomLimits> createRepeated() =>
      $pb.PbList<SetBuildingRoomLimits>();
  @$core.pragma('dart2js:noInline')
  static SetBuildingRoomLimits getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetBuildingRoomLimits>(create);
  static SetBuildingRoomLimits? _defaultInstance;

  /// The building: a top-level space. Any other space is refused as INVALID_REQUEST.
  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  @$pb.TagNumber(2)
  BuildingRoomKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind(BuildingRoomKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  /// Replaces both bounds of the setting, see RoomLimits: a bound unset in it, or limits unset,
  /// removes it, and with neither bound the setting is cleared, which rewrites no room.
  @$pb.TagNumber(3)
  RoomLimits get limits => $_getN(2);
  @$pb.TagNumber(3)
  set limits(RoomLimits value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasLimits() => $_has(2);
  @$pb.TagNumber(3)
  void clearLimits() => $_clearField(3);
  @$pb.TagNumber(3)
  RoomLimits ensureLimits() => $_ensure(2);

  /// The caller accepts a min, or a max, below the public-health threshold, recorded with the
  /// setting (climate.v1.BuildingLimits.min_accepted_threshold_centidegrees). Ignored on a
  /// request that sets no such bound.
  @$pb.TagNumber(4)
  $core.bool get acceptBelowThreshold => $_getBF(3);
  @$pb.TagNumber(4)
  set acceptBelowThreshold($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasAcceptBelowThreshold() => $_has(3);
  @$pb.TagNumber(4)
  void clearAcceptBelowThreshold() => $_clearField(4);

  /// Also write the setting, as it then stands, into every room of its kind in the building, in
  /// the same step (BUILDING ROOM LIMITS, APPLY). Sent with the limits the setting already has, it
  /// applies them again and changes nothing of the setting.
  @$pb.TagNumber(5)
  $core.bool get applyToRooms => $_getBF(4);
  @$pb.TagNumber(5)
  set applyToRooms($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasApplyToRooms() => $_has(4);
  @$pb.TagNumber(5)
  void clearApplyToRooms() => $_clearField(5);
}

/// A building's room-limit settings.
class BuildingRoomLimits extends $pb.GeneratedMessage {
  factory BuildingRoomLimits({
    $0.SpaceId? spaceId,
    $5.BuildingLimits? homes,
    $5.BuildingLimits? commonAreas,
    $core.int? roomsApplied,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (homes != null) result.homes = homes;
    if (commonAreas != null) result.commonAreas = commonAreas;
    if (roomsApplied != null) result.roomsApplied = roomsApplied;
    return result;
  }

  BuildingRoomLimits._();

  factory BuildingRoomLimits.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BuildingRoomLimits.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BuildingRoomLimits',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..aOM<$5.BuildingLimits>(2, _omitFieldNames ? '' : 'homes',
        subBuilder: $5.BuildingLimits.create)
    ..aOM<$5.BuildingLimits>(3, _omitFieldNames ? '' : 'commonAreas',
        subBuilder: $5.BuildingLimits.create)
    ..a<$core.int>(
        4, _omitFieldNames ? '' : 'roomsApplied', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BuildingRoomLimits clone() => BuildingRoomLimits()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BuildingRoomLimits copyWith(void Function(BuildingRoomLimits) updates) =>
      super.copyWith((message) => updates(message as BuildingRoomLimits))
          as BuildingRoomLimits;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BuildingRoomLimits create() => BuildingRoomLimits._();
  @$core.override
  BuildingRoomLimits createEmptyInstance() => create();
  static $pb.PbList<BuildingRoomLimits> createRepeated() =>
      $pb.PbList<BuildingRoomLimits>();
  @$core.pragma('dart2js:noInline')
  static BuildingRoomLimits getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BuildingRoomLimits>(create);
  static BuildingRoomLimits? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  /// Each unset where the building has none.
  @$pb.TagNumber(2)
  $5.BuildingLimits get homes => $_getN(1);
  @$pb.TagNumber(2)
  set homes($5.BuildingLimits value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHomes() => $_has(1);
  @$pb.TagNumber(2)
  void clearHomes() => $_clearField(2);
  @$pb.TagNumber(2)
  $5.BuildingLimits ensureHomes() => $_ensure(1);

  @$pb.TagNumber(3)
  $5.BuildingLimits get commonAreas => $_getN(2);
  @$pb.TagNumber(3)
  set commonAreas($5.BuildingLimits value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasCommonAreas() => $_has(2);
  @$pb.TagNumber(3)
  void clearCommonAreas() => $_clearField(3);
  @$pb.TagNumber(3)
  $5.BuildingLimits ensureCommonAreas() => $_ensure(2);

  /// Set only in the answer to a request with apply_to_rooms: how many rooms the setting was
  /// written to — every room of its kind in the building, or none where the setting has no bound.
  /// Nothing per room or per home.
  @$pb.TagNumber(4)
  $core.int get roomsApplied => $_getIZ(3);
  @$pb.TagNumber(4)
  set roomsApplied($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRoomsApplied() => $_has(3);
  @$pb.TagNumber(4)
  void clearRoomsApplied() => $_clearField(4);
}

/// Reads the day-ahead prices for the bidding zone of the building a space is in, so that a
/// client can draw them. Answered as DayAheadPrices.
///
/// Given to anyone who reaches the space, residents and service included: a price is for a
/// zone, never for a home, and says nothing of anyone. Only the raw market price is answered.
/// What a household pays on top of it — the grid fee, taxes, the supplier's margin — is not
/// part of this record.
class GetDayAheadPrices extends $pb.GeneratedMessage {
  factory GetDayAheadPrices({
    $0.SpaceId? spaceId,
    $2.Timestamp? fromTime,
    $2.Timestamp? toTime,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (fromTime != null) result.fromTime = fromTime;
    if (toTime != null) result.toTime = toTime;
    return result;
  }

  GetDayAheadPrices._();

  factory GetDayAheadPrices.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetDayAheadPrices.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetDayAheadPrices',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..aOM<$2.Timestamp>(2, _omitFieldNames ? '' : 'fromTime',
        subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(3, _omitFieldNames ? '' : 'toTime',
        subBuilder: $2.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDayAheadPrices clone() => GetDayAheadPrices()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetDayAheadPrices copyWith(void Function(GetDayAheadPrices) updates) =>
      super.copyWith((message) => updates(message as GetDayAheadPrices))
          as GetDayAheadPrices;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetDayAheadPrices create() => GetDayAheadPrices._();
  @$core.override
  GetDayAheadPrices createEmptyInstance() => create();
  static $pb.PbList<GetDayAheadPrices> createRepeated() =>
      $pb.PbList<GetDayAheadPrices>();
  @$core.pragma('dart2js:noInline')
  static GetDayAheadPrices getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetDayAheadPrices>(create);
  static GetDayAheadPrices? _defaultInstance;

  /// Any space the caller reaches. Answered for the building it is in.
  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  /// [from_time, to_time). Intervals overlapping it are answered. Unset from_time: the start of
  /// the current day in the bidding zone's own time. Unset to_time: from_time plus 31 days,
  /// and no further than the last interval held; where none is held after from_time, the
  /// answer is empty. A to_time the caller sets more than 31 days after from_time, or not
  /// after it, is refused as INVALID_REQUEST with metadata {"reason": "span"}.
  @$pb.TagNumber(2)
  $2.Timestamp get fromTime => $_getN(1);
  @$pb.TagNumber(2)
  set fromTime($2.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFromTime() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromTime() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.Timestamp ensureFromTime() => $_ensure(1);

  @$pb.TagNumber(3)
  $2.Timestamp get toTime => $_getN(2);
  @$pb.TagNumber(3)
  set toTime($2.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasToTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearToTime() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.Timestamp ensureToTime() => $_ensure(2);
}

/// The prices GetDayAheadPrices asked for.
class DayAheadPrices extends $pb.GeneratedMessage {
  factory DayAheadPrices({
    $core.String? biddingZone,
    $core.Iterable<$6.PriceInterval>? prices,
    $core.Iterable<$6.ExchangeRate>? exchangeRates,
  }) {
    final result = create();
    if (biddingZone != null) result.biddingZone = biddingZone;
    if (prices != null) result.prices.addAll(prices);
    if (exchangeRates != null) result.exchangeRates.addAll(exchangeRates);
    return result;
  }

  DayAheadPrices._();

  factory DayAheadPrices.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DayAheadPrices.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DayAheadPrices',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'biddingZone')
    ..pc<$6.PriceInterval>(
        2, _omitFieldNames ? '' : 'prices', $pb.PbFieldType.PM,
        subBuilder: $6.PriceInterval.create)
    ..pc<$6.ExchangeRate>(
        3, _omitFieldNames ? '' : 'exchangeRates', $pb.PbFieldType.PM,
        subBuilder: $6.ExchangeRate.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DayAheadPrices clone() => DayAheadPrices()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DayAheadPrices copyWith(void Function(DayAheadPrices) updates) =>
      super.copyWith((message) => updates(message as DayAheadPrices))
          as DayAheadPrices;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DayAheadPrices create() => DayAheadPrices._();
  @$core.override
  DayAheadPrices createEmptyInstance() => create();
  static $pb.PbList<DayAheadPrices> createRepeated() =>
      $pb.PbList<DayAheadPrices>();
  @$core.pragma('dart2js:noInline')
  static DayAheadPrices getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DayAheadPrices>(create);
  static DayAheadPrices? _defaultInstance;

  /// The zone they are for. Empty where the building has none, and then no prices are given.
  @$pb.TagNumber(1)
  $core.String get biddingZone => $_getSZ(0);
  @$pb.TagNumber(1)
  set biddingZone($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasBiddingZone() => $_has(0);
  @$pb.TagNumber(1)
  void clearBiddingZone() => $_clearField(1);

  /// Oldest first and never overlapping, as the gateway holds them. A time no interval covers
  /// is a gap, never a price of zero, and a client draws it as one. Empty where the gateway
  /// holds none in the span.
  @$pb.TagNumber(2)
  $pb.PbList<$6.PriceInterval> get prices => $_getList(1);

  /// The reference rates a client converts the prices at, as planning.v1.ExchangeRate says:
  /// every rate the gateway holds from the day of the first price on, and the last one before
  /// it, oldest first. Empty where it holds none; a client then shows the prices in euros.
  @$pb.TagNumber(3)
  $pb.PbList<$6.ExchangeRate> get exchangeRates => $_getList(2);
}

/// Reads a space's address. Answered as SpaceAddress.
class GetSpaceAddress extends $pb.GeneratedMessage {
  factory GetSpaceAddress({
    $0.SpaceId? spaceId,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    return result;
  }

  GetSpaceAddress._();

  factory GetSpaceAddress.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetSpaceAddress.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSpaceAddress',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSpaceAddress clone() => GetSpaceAddress()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSpaceAddress copyWith(void Function(GetSpaceAddress) updates) =>
      super.copyWith((message) => updates(message as GetSpaceAddress))
          as GetSpaceAddress;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetSpaceAddress create() => GetSpaceAddress._();
  @$core.override
  GetSpaceAddress createEmptyInstance() => create();
  static $pb.PbList<GetSpaceAddress> createRepeated() =>
      $pb.PbList<GetSpaceAddress>();
  @$core.pragma('dart2js:noInline')
  static GetSpaceAddress getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSpaceAddress>(create);
  static GetSpaceAddress? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);
}

/// Replaces a space's address whole. Answered as SpaceAddress, as it now stands.
class PutSpaceAddress extends $pb.GeneratedMessage {
  factory PutSpaceAddress({
    $0.SpaceId? spaceId,
    PostalAddress? address,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (address != null) result.address = address;
    return result;
  }

  PutSpaceAddress._();

  factory PutSpaceAddress.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PutSpaceAddress.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PutSpaceAddress',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..aOM<PostalAddress>(2, _omitFieldNames ? '' : 'address',
        subBuilder: PostalAddress.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutSpaceAddress clone() => PutSpaceAddress()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutSpaceAddress copyWith(void Function(PutSpaceAddress) updates) =>
      super.copyWith((message) => updates(message as PutSpaceAddress))
          as PutSpaceAddress;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PutSpaceAddress create() => PutSpaceAddress._();
  @$core.override
  PutSpaceAddress createEmptyInstance() => create();
  static $pb.PbList<PutSpaceAddress> createRepeated() =>
      $pb.PbList<PutSpaceAddress>();
  @$core.pragma('dart2js:noInline')
  static PutSpaceAddress getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PutSpaceAddress>(create);
  static PutSpaceAddress? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  /// Unset: the address is removed, and nothing of it is kept.
  @$pb.TagNumber(2)
  PostalAddress get address => $_getN(1);
  @$pb.TagNumber(2)
  set address(PostalAddress value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAddress() => $_has(1);
  @$pb.TagNumber(2)
  void clearAddress() => $_clearField(2);
  @$pb.TagNumber(2)
  PostalAddress ensureAddress() => $_ensure(1);
}

/// A postal address, as a person writes it. Free text in each field; a field's bound counts
/// Unicode code points, not bytes or UTF-16 code units. A set address without a street, a
/// field longer than its bound, or a country that is not two capital letters is refused as
/// INVALID_REQUEST with metadata {"reason": "address"}.
class PostalAddress extends $pb.GeneratedMessage {
  factory PostalAddress({
    $core.String? street,
    $core.String? postalCode,
    $core.String? town,
    $core.String? country,
  }) {
    final result = create();
    if (street != null) result.street = street;
    if (postalCode != null) result.postalCode = postalCode;
    if (town != null) result.town = town;
    if (country != null) result.country = country;
    return result;
  }

  PostalAddress._();

  factory PostalAddress.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PostalAddress.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PostalAddress',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'street')
    ..aOS(2, _omitFieldNames ? '' : 'postalCode')
    ..aOS(3, _omitFieldNames ? '' : 'town')
    ..aOS(4, _omitFieldNames ? '' : 'country')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PostalAddress clone() => PostalAddress()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PostalAddress copyWith(void Function(PostalAddress) updates) =>
      super.copyWith((message) => updates(message as PostalAddress))
          as PostalAddress;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PostalAddress create() => PostalAddress._();
  @$core.override
  PostalAddress createEmptyInstance() => create();
  static $pb.PbList<PostalAddress> createRepeated() =>
      $pb.PbList<PostalAddress>();
  @$core.pragma('dart2js:noInline')
  static PostalAddress getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PostalAddress>(create);
  static PostalAddress? _defaultInstance;

  /// The street and number, with any entrance or flat: "Exempelgatan 1". Up to 200 characters.
  @$pb.TagNumber(1)
  $core.String get street => $_getSZ(0);
  @$pb.TagNumber(1)
  set street($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasStreet() => $_has(0);
  @$pb.TagNumber(1)
  void clearStreet() => $_clearField(1);

  /// As written locally: "123 45". Up to 16 characters. Empty: none.
  @$pb.TagNumber(2)
  $core.String get postalCode => $_getSZ(1);
  @$pb.TagNumber(2)
  set postalCode($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPostalCode() => $_has(1);
  @$pb.TagNumber(2)
  void clearPostalCode() => $_clearField(2);

  /// Up to 100 characters. Empty: none.
  @$pb.TagNumber(3)
  $core.String get town => $_getSZ(2);
  @$pb.TagNumber(3)
  set town($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasTown() => $_has(2);
  @$pb.TagNumber(3)
  void clearTown() => $_clearField(3);

  /// ISO 3166-1 alpha-2: "SE". Empty: none.
  @$pb.TagNumber(4)
  $core.String get country => $_getSZ(3);
  @$pb.TagNumber(4)
  set country($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasCountry() => $_has(3);
  @$pb.TagNumber(4)
  void clearCountry() => $_clearField(4);
}

/// A space's address.
class SpaceAddress extends $pb.GeneratedMessage {
  factory SpaceAddress({
    $0.SpaceId? spaceId,
    PostalAddress? address,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (address != null) result.address = address;
    return result;
  }

  SpaceAddress._();

  factory SpaceAddress.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SpaceAddress.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SpaceAddress',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..aOM<PostalAddress>(2, _omitFieldNames ? '' : 'address',
        subBuilder: PostalAddress.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SpaceAddress clone() => SpaceAddress()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SpaceAddress copyWith(void Function(SpaceAddress) updates) =>
      super.copyWith((message) => updates(message as SpaceAddress))
          as SpaceAddress;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SpaceAddress create() => SpaceAddress._();
  @$core.override
  SpaceAddress createEmptyInstance() => create();
  static $pb.PbList<SpaceAddress> createRepeated() =>
      $pb.PbList<SpaceAddress>();
  @$core.pragma('dart2js:noInline')
  static SpaceAddress getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SpaceAddress>(create);
  static SpaceAddress? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  /// Unset: the space has none.
  @$pb.TagNumber(2)
  PostalAddress get address => $_getN(1);
  @$pb.TagNumber(2)
  set address(PostalAddress value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAddress() => $_has(1);
  @$pb.TagNumber(2)
  void clearAddress() => $_clearField(2);
  @$pb.TagNumber(2)
  PostalAddress ensureAddress() => $_ensure(1);
}

/// What the parties who do not live in a private space learn of it — the answer to a
/// resident asking who can see what in their home, in reply to GetPrivacyDisclosure.
///
/// It states the policy, the kinds of party it applies to now and the people counted under
/// each (ServiceParty.names): a resident learns which technicians can see the battery of
/// their radiator valve. The names say who has reach, never where anyone lives.
class PrivacyDisclosure extends $pb.GeneratedMessage {
  factory PrivacyDisclosure({
    $0.SpaceId? spaceId,
    $5.ClimateSummaryPeriod? climateSummaryPeriod,
    $core.Iterable<ServiceParty>? serviceParties,
    $core.String? ownerOrganisationName,
    $core.bool? namesWithheld,
    $core.Iterable<$7.StaffAppointment>? staffAppointments,
    $core.Iterable<$8.CommissioningGrantRecord>? commissioningGrants,
    $core.Iterable<BuildingElectricityDisclosure>? buildingElectricity,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (climateSummaryPeriod != null)
      result.climateSummaryPeriod = climateSummaryPeriod;
    if (serviceParties != null) result.serviceParties.addAll(serviceParties);
    if (ownerOrganisationName != null)
      result.ownerOrganisationName = ownerOrganisationName;
    if (namesWithheld != null) result.namesWithheld = namesWithheld;
    if (staffAppointments != null)
      result.staffAppointments.addAll(staffAppointments);
    if (commissioningGrants != null)
      result.commissioningGrants.addAll(commissioningGrants);
    if (buildingElectricity != null)
      result.buildingElectricity.addAll(buildingElectricity);
    return result;
  }

  PrivacyDisclosure._();

  factory PrivacyDisclosure.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PrivacyDisclosure.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PrivacyDisclosure',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..e<$5.ClimateSummaryPeriod>(
        4, _omitFieldNames ? '' : 'climateSummaryPeriod', $pb.PbFieldType.OE,
        defaultOrMaker:
            $5.ClimateSummaryPeriod.CLIMATE_SUMMARY_PERIOD_UNSPECIFIED,
        valueOf: $5.ClimateSummaryPeriod.valueOf,
        enumValues: $5.ClimateSummaryPeriod.values)
    ..pc<ServiceParty>(
        5, _omitFieldNames ? '' : 'serviceParties', $pb.PbFieldType.PM,
        subBuilder: ServiceParty.create)
    ..aOS(6, _omitFieldNames ? '' : 'ownerOrganisationName')
    ..aOB(7, _omitFieldNames ? '' : 'namesWithheld')
    ..pc<$7.StaffAppointment>(
        8, _omitFieldNames ? '' : 'staffAppointments', $pb.PbFieldType.PM,
        subBuilder: $7.StaffAppointment.create)
    ..pc<$8.CommissioningGrantRecord>(
        9, _omitFieldNames ? '' : 'commissioningGrants', $pb.PbFieldType.PM,
        subBuilder: $8.CommissioningGrantRecord.create)
    ..pc<BuildingElectricityDisclosure>(
        10, _omitFieldNames ? '' : 'buildingElectricity', $pb.PbFieldType.PM,
        subBuilder: BuildingElectricityDisclosure.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrivacyDisclosure clone() => PrivacyDisclosure()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PrivacyDisclosure copyWith(void Function(PrivacyDisclosure) updates) =>
      super.copyWith((message) => updates(message as PrivacyDisclosure))
          as PrivacyDisclosure;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PrivacyDisclosure create() => PrivacyDisclosure._();
  @$core.override
  PrivacyDisclosure createEmptyInstance() => create();
  static $pb.PbList<PrivacyDisclosure> createRepeated() =>
      $pb.PbList<PrivacyDisclosure>();
  @$core.pragma('dart2js:noInline')
  static PrivacyDisclosure getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PrivacyDisclosure>(create);
  static PrivacyDisclosure? _defaultInstance;

  /// An apartment, or a room in one.
  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  /// How finely the space's climate is summarised for service, as means over periods of
  /// this length (climate.v1.ApartmentClimateSummary). UNSPECIFIED: no summary is given.
  /// The gateway's own setting, WEEK unless it is configured otherwise; no operation in this
  /// contract changes it. A change applies to periods that open after it: service is given
  /// no period that opened before the last change. A household's clear of its climate history
  /// (ClearClimateHistory) likewise leaves service no period from before the clear, and none
  /// until the first period that starts at or after it has closed.
  @$pb.TagNumber(4)
  $5.ClimateSummaryPeriod get climateSummaryPeriod => $_getN(1);
  @$pb.TagNumber(4)
  set climateSummaryPeriod($5.ClimateSummaryPeriod value) =>
      $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasClimateSummaryPeriod() => $_has(1);
  @$pb.TagNumber(4)
  void clearClimateSummaryPeriod() => $_clearField(4);

  /// The kinds of party who see this space, or any part of it, as service now — or would
  /// through another membership, were they not its residents — each role once, with what
  /// that role brings here. Each party is listed under every role it holds other than
  /// ROLE_RESIDENT, and sees what its entries say together; one with no other role, or whose
  /// role the gateway has not yet learnt, counts as ROLE_UNSPECIFIED. ROLE_GATEWAY_ADMIN is
  /// always listed, and ROLE_PROPERTY_OWNER whenever anyone holds it, wherever they are
  /// filed: both may file themselves on the home. So the list reads the same whether or not
  /// anyone lives in the home, and never understates who has reach or what they see. Devices a
  /// resident owns are not shown to service at all.
  @$pb.TagNumber(5)
  $pb.PbList<ServiceParty> get serviceParties => $_getList(2);

  /// The name of the organisation that owns the gateway, and so the property, as the vouched
  /// set gives it (signaling.v1.VouchedAdministrators.organisation_name); empty while the
  /// gateway holds no vouched set. Never its organisation number. SetOwnerOrganisation, which
  /// once set it, is superseded.
  @$pb.TagNumber(6)
  $core.String get ownerOrganisationName => $_getSZ(3);
  @$pb.TagNumber(6)
  set ownerOrganisationName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(6)
  $core.bool hasOwnerOrganisationName() => $_has(3);
  @$pb.TagNumber(6)
  void clearOwnerOrganisationName() => $_clearField(6);

  /// Set when ServiceParty.names are not given to this caller, so that empty lists are not
  /// read as nobody being named. Names are given to the home's own residents and to a
  /// caller holding ROLE_GATEWAY_ADMIN or ROLE_PROPERTY_OWNER, and withheld from anyone
  /// else: a technician who reaches the home learns the kinds of party, not who they are.
  @$pb.TagNumber(7)
  $core.bool get namesWithheld => $_getBF(4);
  @$pb.TagNumber(7)
  set namesWithheld($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(7)
  $core.bool hasNamesWithheld() => $_has(4);
  @$pb.TagNumber(7)
  void clearNamesWithheld() => $_clearField(7);

  /// Each staff appointment (household.proto, STAFF APPOINTMENT) of a member who lives in this
  /// home now, made during their current residency — the one that began at an appointment
  /// invite's redeem included — oldest first: whoever joins the household later learns who put
  /// its admins there. Given to the home's residents only, and so never to a caller who sees it
  /// as service: a client shows it to residents alone.
  @$pb.TagNumber(8)
  $pb.PbList<$7.StaffAppointment> get staffAppointments => $_getList(5);

  /// Each commissioning grant on this home that was granted since it was last wiped, oldest
  /// first, active ones included, and those the property owner or a gateway administrator
  /// granted while it stood empty among them (commissioning.v1, GRANTS): who held commissioning
  /// access to the home, and when. Given to the home's residents only, as staff_appointments is.
  @$pb.TagNumber(9)
  $pb.PbList<$8.CommissioningGrantRecord> get commissioningGrants =>
      $_getList(6);

  /// Each space of the building this home lies in — the building itself, or a common area in it —
  /// that has an electricity meter bound (heating.v1 ELECTRICITY METERS) or keeps electricity from
  /// one since removed, with whether its meter is said to measure the homes and how finely its
  /// readings are therefore given (heating.v1.SpaceElectricity, HOMES INSIDE): a meter that
  /// measures the homes shows something of every household it measures. Empty where there is
  /// none. Given to the home's residents only, as staff_appointments is.
  @$pb.TagNumber(10)
  $pb.PbList<BuildingElectricityDisclosure> get buildingElectricity =>
      $_getList(7);
}

/// One metered space of a home's building, as told to the home's residents (PrivacyDisclosure).
/// It names no device, reading or person.
class BuildingElectricityDisclosure extends $pb.GeneratedMessage {
  factory BuildingElectricityDisclosure({
    $core.bool? commonArea,
    $core.bool? includesHomes,
    $9.ElectricityResolution? finestResolution,
    $core.bool? liveGiven,
  }) {
    final result = create();
    if (commonArea != null) result.commonArea = commonArea;
    if (includesHomes != null) result.includesHomes = includesHomes;
    if (finestResolution != null) result.finestResolution = finestResolution;
    if (liveGiven != null) result.liveGiven = liveGiven;
    return result;
  }

  BuildingElectricityDisclosure._();

  factory BuildingElectricityDisclosure.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BuildingElectricityDisclosure.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BuildingElectricityDisclosure',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'commonArea')
    ..aOB(2, _omitFieldNames ? '' : 'includesHomes')
    ..e<$9.ElectricityResolution>(
        3, _omitFieldNames ? '' : 'finestResolution', $pb.PbFieldType.OE,
        defaultOrMaker:
            $9.ElectricityResolution.ELECTRICITY_RESOLUTION_UNSPECIFIED,
        valueOf: $9.ElectricityResolution.valueOf,
        enumValues: $9.ElectricityResolution.values)
    ..aOB(4, _omitFieldNames ? '' : 'liveGiven')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BuildingElectricityDisclosure clone() =>
      BuildingElectricityDisclosure()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BuildingElectricityDisclosure copyWith(
          void Function(BuildingElectricityDisclosure) updates) =>
      super.copyWith(
              (message) => updates(message as BuildingElectricityDisclosure))
          as BuildingElectricityDisclosure;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BuildingElectricityDisclosure create() =>
      BuildingElectricityDisclosure._();
  @$core.override
  BuildingElectricityDisclosure createEmptyInstance() => create();
  static $pb.PbList<BuildingElectricityDisclosure> createRepeated() =>
      $pb.PbList<BuildingElectricityDisclosure>();
  @$core.pragma('dart2js:noInline')
  static BuildingElectricityDisclosure getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BuildingElectricityDisclosure>(create);
  static BuildingElectricityDisclosure? _defaultInstance;

  /// Whether the space is a common area: false, the building itself.
  @$pb.TagNumber(1)
  $core.bool get commonArea => $_getBF(0);
  @$pb.TagNumber(1)
  set commonArea($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCommonArea() => $_has(0);
  @$pb.TagNumber(1)
  void clearCommonArea() => $_clearField(1);

  /// As answered (heating.v1.ElectricityMeter.includes_homes): unset, not answered, which the
  /// gateway reads as true; unset too for electricity kept with no meter bound now.
  @$pb.TagNumber(2)
  $core.bool get includesHomes => $_getBF(1);
  @$pb.TagNumber(2)
  set includesHomes($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasIncludesHomes() => $_has(1);
  @$pb.TagNumber(2)
  void clearIncludesHomes() => $_clearField(2);

  /// The finest resolution its readings over time are given at now to the property owner and the
  /// gateway administrators who reach it and live in none of the building's homes: RAW where every
  /// resolution is given, HOUR, DAY, or UNSPECIFIED where nothing over time is given. By the
  /// answer and the homes lived in now (heating.v1.SpaceElectricity, HOMES INSIDE), so it changes
  /// with either. One of them who lives in the building is given no more of the other homes than
  /// this; in a building whose only home is this one, one who lives here is given every
  /// resolution, from their own residency on.
  @$pb.TagNumber(3)
  $9.ElectricityResolution get finestResolution => $_getN(2);
  @$pb.TagNumber(3)
  set finestResolution($9.ElectricityResolution value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasFinestResolution() => $_has(2);
  @$pb.TagNumber(3)
  void clearFinestResolution() => $_clearField(3);

  /// Whether its live power, energy, current and voltage are given to anyone: false while its
  /// meter may measure the homes (HOMES INSIDE).
  @$pb.TagNumber(4)
  $core.bool get liveGiven => $_getBF(3);
  @$pb.TagNumber(4)
  set liveGiven($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasLiveGiven() => $_has(3);
  @$pb.TagNumber(4)
  void clearLiveGiven() => $_clearField(4);
}

/// One kind of party with service reach of a home, and what it sees there. Every service
/// party sees the same kinds of thing of the part of the home it reaches — a whole
/// ServiceStatus, nothing withheld from it — so signals differ between parties only in
/// LINKS, RESIDENTS and HOME_SETUP. How much of the home that part is, a room or all of it,
/// the disclosure does not say.
class ServiceParty extends $pb.GeneratedMessage {
  factory ServiceParty({
    $13.Role? role,
    $core.Iterable<$14.ServiceSignal>? signals,
    $core.Iterable<$core.String>? names,
  }) {
    final result = create();
    if (role != null) result.role = role;
    if (signals != null) result.signals.addAll(signals);
    if (names != null) result.names.addAll(names);
    return result;
  }

  ServiceParty._();

  factory ServiceParty.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ServiceParty.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ServiceParty',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..e<$13.Role>(1, _omitFieldNames ? '' : 'role', $pb.PbFieldType.OE,
        defaultOrMaker: $13.Role.ROLE_UNSPECIFIED,
        valueOf: $13.Role.valueOf,
        enumValues: $13.Role.values)
    ..pc<$14.ServiceSignal>(
        2, _omitFieldNames ? '' : 'signals', $pb.PbFieldType.KE,
        valueOf: $14.ServiceSignal.valueOf,
        enumValues: $14.ServiceSignal.values,
        defaultEnumValue: $14.ServiceSignal.SERVICE_SIGNAL_UNSPECIFIED)
    ..pPS(3, _omitFieldNames ? '' : 'names')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServiceParty clone() => ServiceParty()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ServiceParty copyWith(void Function(ServiceParty) updates) =>
      super.copyWith((message) => updates(message as ServiceParty))
          as ServiceParty;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ServiceParty create() => ServiceParty._();
  @$core.override
  ServiceParty createEmptyInstance() => create();
  static $pb.PbList<ServiceParty> createRepeated() =>
      $pb.PbList<ServiceParty>();
  @$core.pragma('dart2js:noInline')
  static ServiceParty getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ServiceParty>(create);
  static ServiceParty? _defaultInstance;

  @$pb.TagNumber(1)
  $13.Role get role => $_getN(0);
  @$pb.TagNumber(1)
  set role($13.Role value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRole() => $_has(0);
  @$pb.TagNumber(1)
  void clearRole() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$14.ServiceSignal> get signals => $_getList(1);

  /// Each person counted under this role, by the name they gave their account
  /// (AppTokenClaims.name), once each: everyone holding ROLE_GATEWAY_ADMIN or
  /// ROLE_PROPERTY_OWNER, every vouched administrator included whether or not the gateway has
  /// seen their token, and everyone else counted here by a SERVICE membership. A person counted
  /// under several roles is named under each. An empty string stands for a person whose name
  /// the gateway has not learnt, so the list is as long as the number of people. Self-chosen,
  /// so the app shows it as the name they gave rather than as a verified identity. Empty for
  /// every party when PrivacyDisclosure.names_withheld is set.
  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get names => $_getList(2);
}

/// Asks what the parties who do not live in a space learn of it, answered with a
/// PrivacyDisclosure. For an apartment or a room in one, and refused on any other
/// space. Needs READ on the space.
class GetPrivacyDisclosure extends $pb.GeneratedMessage {
  factory GetPrivacyDisclosure({
    $0.SpaceId? spaceId,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    return result;
  }

  GetPrivacyDisclosure._();

  factory GetPrivacyDisclosure.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetPrivacyDisclosure.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetPrivacyDisclosure',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPrivacyDisclosure clone() =>
      GetPrivacyDisclosure()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetPrivacyDisclosure copyWith(void Function(GetPrivacyDisclosure) updates) =>
      super.copyWith((message) => updates(message as GetPrivacyDisclosure))
          as GetPrivacyDisclosure;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetPrivacyDisclosure create() => GetPrivacyDisclosure._();
  @$core.override
  GetPrivacyDisclosure createEmptyInstance() => create();
  static $pb.PbList<GetPrivacyDisclosure> createRepeated() =>
      $pb.PbList<GetPrivacyDisclosure>();
  @$core.pragma('dart2js:noInline')
  static GetPrivacyDisclosure getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetPrivacyDisclosure>(create);
  static GetPrivacyDisclosure? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);
}

/// Reads an apartment's climate as means over whole periods, answered with a
/// climate.v1.ApartmentClimateSummary. Needs READ on the apartment itself. Refused on a
/// space that is not an apartment, and while the building's time zone (Space.time_zone) is
/// unknown, since periods are cut at its midnights.
///
/// The range is half-open over the periods' starts: a period is returned when from_time <=
/// starts_at < to_time. Unset from_time means kept_from; unset to_time means now. Both are
/// clamped to [kept_from, the start of the period running now — or now, if none is] (see
/// ApartmentClimateSummary).
class GetApartmentClimateSummary extends $pb.GeneratedMessage {
  factory GetApartmentClimateSummary({
    $0.SpaceId? apartmentId,
    $5.ClimateSummaryPeriod? period,
    $2.Timestamp? fromTime,
    $2.Timestamp? toTime,
  }) {
    final result = create();
    if (apartmentId != null) result.apartmentId = apartmentId;
    if (period != null) result.period = period;
    if (fromTime != null) result.fromTime = fromTime;
    if (toTime != null) result.toTime = toTime;
    return result;
  }

  GetApartmentClimateSummary._();

  factory GetApartmentClimateSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetApartmentClimateSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetApartmentClimateSummary',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'apartmentId',
        subBuilder: $0.SpaceId.create)
    ..e<$5.ClimateSummaryPeriod>(
        2, _omitFieldNames ? '' : 'period', $pb.PbFieldType.OE,
        defaultOrMaker:
            $5.ClimateSummaryPeriod.CLIMATE_SUMMARY_PERIOD_UNSPECIFIED,
        valueOf: $5.ClimateSummaryPeriod.valueOf,
        enumValues: $5.ClimateSummaryPeriod.values)
    ..aOM<$2.Timestamp>(3, _omitFieldNames ? '' : 'fromTime',
        subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(4, _omitFieldNames ? '' : 'toTime',
        subBuilder: $2.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetApartmentClimateSummary clone() =>
      GetApartmentClimateSummary()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetApartmentClimateSummary copyWith(
          void Function(GetApartmentClimateSummary) updates) =>
      super.copyWith(
              (message) => updates(message as GetApartmentClimateSummary))
          as GetApartmentClimateSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetApartmentClimateSummary create() => GetApartmentClimateSummary._();
  @$core.override
  GetApartmentClimateSummary createEmptyInstance() => create();
  static $pb.PbList<GetApartmentClimateSummary> createRepeated() =>
      $pb.PbList<GetApartmentClimateSummary>();
  @$core.pragma('dart2js:noInline')
  static GetApartmentClimateSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetApartmentClimateSummary>(create);
  static GetApartmentClimateSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get apartmentId => $_getN(0);
  @$pb.TagNumber(1)
  set apartmentId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasApartmentId() => $_has(0);
  @$pb.TagNumber(1)
  void clearApartmentId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureApartmentId() => $_ensure(0);

  /// Unset asks for the period the apartment's privacy disclosure names
  /// (PrivacyDisclosure.climate_summary_period), or weeks when it names none. Anyone but the
  /// apartment's residents may ask for that period only, and is refused as NOT_ENTITLED for
  /// any other or when it names none. Its residents may ask for any, and are given only
  /// periods that began in their current residency.
  @$pb.TagNumber(2)
  $5.ClimateSummaryPeriod get period => $_getN(1);
  @$pb.TagNumber(2)
  set period($5.ClimateSummaryPeriod value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasPeriod() => $_has(1);
  @$pb.TagNumber(2)
  void clearPeriod() => $_clearField(2);

  @$pb.TagNumber(3)
  $2.Timestamp get fromTime => $_getN(2);
  @$pb.TagNumber(3)
  set fromTime($2.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasFromTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearFromTime() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.Timestamp ensureFromTime() => $_ensure(2);

  @$pb.TagNumber(4)
  $2.Timestamp get toTime => $_getN(3);
  @$pb.TagNumber(4)
  set toTime($2.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasToTime() => $_has(3);
  @$pb.TagNumber(4)
  void clearToTime() => $_clearField(4);
  @$pb.TagNumber(4)
  $2.Timestamp ensureToTime() => $_ensure(3);
}

/// Asks the gateway to have a connector re-initialise its backend connection: reconnect to
/// its radio central or network server. Meant to be offered while a
/// reporting.v1.PROBLEM_KIND_CONNECTOR_ERROR is open for the connector — its
/// ConnectorDescriptor.backend_health is FAILING — and only for a connector listed in
/// ConnectorsAnnounced. A request for a connector that is not listed is refused, as
/// CONNECTOR_OFFLINE or UNKNOWN_CONNECTOR below. For a listed one it is accepted whatever its
/// health, since re-initialising a healthy backend is harmless.
///
/// Authorized against the caller's role alone, as StartPairing is: a connector is not a
/// target the caller reaches the way a space is. ROLE_TECHNICIAN and ROLE_GATEWAY_ADMIN may
/// ask; anyone else is refused as NOT_ENTITLED, before the connector is looked up, so the
/// refusal says nothing of which connectors exist.
///
/// The gateway forwards it as connector.v1.ReinitializeBackend and answers once the
/// connector has: with ManagementAck when the attempt was made. That says the attempt
/// finished, not that it worked. Whether it worked is the connector's backend health, and
/// when that changed the gateway pushes it in ConnectorsAnnounced before the ack. One
/// request at a time per connector.
///
/// So a failure found only by attempting — credentials the backend rejects, a backend that
/// does not answer — is not a refusal. It arrives as a ManagementAck, with the backend
/// health it left (FAILING, e.g. with AUTH_FAILED, UNREACHABLE or BACKEND_ERROR) already
/// pushed: after the ack, the app reads ConnectorDescriptor.backend_health for the outcome,
/// and a FAILING health there means the reconnect did not help. The app handles any reason
/// there, one its schema does not know included. No push precedes the ack when the attempt
/// left health as it was; the descriptor the app holds is then still the outcome.
///
/// A refusal is a GatewayError whose metadata "reason" says which, as CommandError.metadata
/// describes, and whose "detail" is a sentence the app may show. The app branches on
/// "reason" for this operation; the code is only the fallback for a reason it does not know,
/// since GatewayErrorCode is too coarse to say what to do here. The role refusal above is
/// the code NOT_ENTITLED alone, with no "reason"; the reasons are for a caller who may ask:
///   "UNKNOWN_CONNECTOR"    UNAVAILABLE. The gateway does not track a connector by that id:
///                          it never had one, or has stopped tracking it. Not a client bug:
///                          the list the app holds may be stale.
///   "CONNECTOR_OFFLINE"    UNAVAILABLE. A connector the gateway tracks, whose stream to the
///                          gateway is down now, before or while the request was
///                          outstanding; that is CONNECTOR_OFFLINE, and a reconnect of its
///                          backend cannot help it.
///   "NOT_SUPPORTED"        FAILED_PRECONDITION. The connector does not declare
///                          ConnectorDescriptor.supports_backend_reinitialize, or declared it
///                          and answered that it has nothing to re-initialise. Not a client
///                          bug, and not worth retrying as is.
///   "ALREADY_IN_PROGRESS"  UNAVAILABLE. A reconnect of this connector is outstanding, from
///                          this caller or another. It ends within 60 seconds of being
///                          asked, answered or timed out; retry after that. Only the caller
///                          who asked is answered, but a change of health it causes reaches
///                          every session in ConnectorsAnnounced.
///   "TIMED_OUT"            UNAVAILABLE. The connector did not answer within the gateway's
///                          deadline. The attempt may still finish, and its outcome still
///                          arrives as backend health.
///   "REINITIALIZE_FAILED"  The connector could not attempt it at all
///                          (connector.v1.REINITIALIZE_OUTCOME_FAILED, or an outcome the
///                          gateway's schema does not know, read as FAILED). The code
///                          depends on the reason: FAILED_PRECONDITION when it is
///                          MISCONFIGURED, which needs a person to correct the connector's
///                          configuration before asking again can help; UNAVAILABLE for
///                          any other — INTERNAL, UNSPECIFIED, a value the gateway does not
///                          know — since a retry may work. Rejected credentials are never
///                          this: they are found by attempting, and come back as an ack
///                          (see above). metadata "backend_failure" is always set: the
///                          common.v1.BackendFailureReason by its enum name, e.g.
///                          "BACKEND_FAILURE_REASON_MISCONFIGURED". A reason that is
///                          UNSPECIFIED, or a value the gateway's schema does not know, is
///                          sent as "BACKEND_FAILURE_REASON_BACKEND_ERROR", as
///                          BackendFailureReason has it; an app reading a name its own
///                          schema does not know treats it as BACKEND_ERROR too.
/// The connector's own detail is never in a refusal; GatewayError.message is the gateway's.
class ReconnectConnector extends $pb.GeneratedMessage {
  factory ReconnectConnector({
    $0.ConnectorId? connectorId,
  }) {
    final result = create();
    if (connectorId != null) result.connectorId = connectorId;
    return result;
  }

  ReconnectConnector._();

  factory ReconnectConnector.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ReconnectConnector.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReconnectConnector',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.ConnectorId>(1, _omitFieldNames ? '' : 'connectorId',
        subBuilder: $0.ConnectorId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReconnectConnector clone() => ReconnectConnector()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReconnectConnector copyWith(void Function(ReconnectConnector) updates) =>
      super.copyWith((message) => updates(message as ReconnectConnector))
          as ReconnectConnector;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReconnectConnector create() => ReconnectConnector._();
  @$core.override
  ReconnectConnector createEmptyInstance() => create();
  static $pb.PbList<ReconnectConnector> createRepeated() =>
      $pb.PbList<ReconnectConnector>();
  @$core.pragma('dart2js:noInline')
  static ReconnectConnector getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReconnectConnector>(create);
  static ReconnectConnector? _defaultInstance;

  /// As ConnectorDescriptor.connector_id, and the id a CONNECTOR_ERROR problem's subject
  /// names (reporting.v1.ProblemSubject.connector_id).
  @$pb.TagNumber(1)
  $0.ConnectorId get connectorId => $_getN(0);
  @$pb.TagNumber(1)
  set connectorId($0.ConnectorId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasConnectorId() => $_has(0);
  @$pb.TagNumber(1)
  void clearConnectorId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.ConnectorId ensureConnectorId() => $_ensure(0);
}

/// Lists the heating records (heating.v1) a caller may see under a space: unset
/// root_space_id lists every one the caller can reach. Answered with a HeatingLayout.
class ListHeating extends $pb.GeneratedMessage {
  factory ListHeating({
    $0.SpaceId? rootSpaceId,
  }) {
    final result = create();
    if (rootSpaceId != null) result.rootSpaceId = rootSpaceId;
    return result;
  }

  ListHeating._();

  factory ListHeating.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListHeating.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListHeating',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'rootSpaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHeating clone() => ListHeating()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHeating copyWith(void Function(ListHeating) updates) =>
      super.copyWith((message) => updates(message as ListHeating))
          as ListHeating;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListHeating create() => ListHeating._();
  @$core.override
  ListHeating createEmptyInstance() => create();
  static $pb.PbList<ListHeating> createRepeated() => $pb.PbList<ListHeating>();
  @$core.pragma('dart2js:noInline')
  static ListHeating getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListHeating>(create);
  static ListHeating? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get rootSpaceId => $_getN(0);
  @$pb.TagNumber(1)
  set rootSpaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRootSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRootSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureRootSpaceId() => $_ensure(0);
}

/// Creates a plant (empty plant_id) or replaces one. Answered with the HeatingRecord as
/// stored. The puts of heating records refuse, with metadata "reason":
///
///   INVALID_REQUEST
///   "ZONE_CONTROL_ROOM"     a floor zone whose control room is unset, not a room, or on the
///                           other side of a home's boundary from its rooms: outside the home
///                           they lie in, or in a home while they lie outside homes. It need
///                           not be one of its rooms (heating.v1 FloorZone.control_room_id).
///   "ZONE_ROOMS_ACROSS_HOMES" a floor zone with rooms in two homes, or in a home and outside
///                           homes.
///   "ZONE_AREA_SHARES"      a floor zone with a room listed twice, a share of 0, or shares
///                           that do not sum to 1000.
///   "ROOM_OUTSIDE_PLANT"    a zone room, or its control room, outside its plant's space;
///                           metadata "room_id" names it.
///   "ZONE_NOT_ON_FLOOR"     a floor zone on a circuit that is not a floor circuit.
///   "SG_READY_HALF_BOUND"   one SG Ready input bound without the other.
///   "CONTROL_EMPTY"         a plant control that binds no input.
///   "NO_ENDPOINT"           an attribute on the Matter branch with no endpoint_id.
///   "WINDOWS_IN_PUT"        a comfort load put with windows (see SetComfortWindows).
///
///   FAILED_PRECONDITION
///   "STALE_REVISION"        the record changed since the revision the request names.
///   "CHILDREN_INVALID"      a plant or circuit put that would leave a record under it
///                           invalid: a circuit with zones no longer a floor circuit, or a
///                           space or plant change leaving a zone's room or control room
///                           outside its plant.
///   "OUTPUT_BOUND_TWICE"    an output already bound in another role or record.
///   "OUTPUT_NOT_LEASED"     an output whose write its producer does not state as leased.
///   "REST_STATE"            an output whose lapse value, read through closed_value, does not
///                           leave the contact where its role rests.
///   "METER_BOUND_TWICE"     a meter endpoint that would be both a plant's meter and named by a
///                           space's meter, or named by two spaces' meters (heating.v1
///                           ELECTRICITY METERS).
///   "SPACE_METERED"         a space's second meter (PutElectricityMeter).
///   "TEST_RUNNING"          a put that would change what a running commissioning test drives
///                           or judges: an output binding of a record whose output it drives,
///                           or a floor zone's rooms, control room or circuit while a test runs
///                           on the zone or on a circuit it leaves or joins (PUMP_ALL_ZONES_OFF). metadata "record_id"
///                           names the test's record. A name, an area share or a supply cap
///                           may change meanwhile.
///
/// A refusal about one binding names it in metadata "field", by its proto field name:
/// "sg_ready_block", "sg_ready_boost", "add_on_heater_block", "hot_water_block",
/// "curve_adjustment", "meter", "output", "supply_probe", "return_probe", "phase_endpoint_ids".
///
/// A device or room the caller cannot reach, a parent it may not use (see heating.v1) and an
/// id that does not exist are all refused as NOT_ENTITLED with the same metadata, so no answer
/// tells one from another. HAS_CHILDREN, CHILDREN_INVALID and OUTPUT_BOUND_TWICE may count
/// records the caller cannot see — a zone in a home under a circuit outside it. That one bit
/// is accepted, as it is for the members listing; their metadata never names or counts such
/// a record.
class PutHeatingPlant extends $pb.GeneratedMessage {
  factory PutHeatingPlant({
    $9.HeatingPlant? plant,
  }) {
    final result = create();
    if (plant != null) result.plant = plant;
    return result;
  }

  PutHeatingPlant._();

  factory PutHeatingPlant.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PutHeatingPlant.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PutHeatingPlant',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$9.HeatingPlant>(1, _omitFieldNames ? '' : 'plant',
        subBuilder: $9.HeatingPlant.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutHeatingPlant clone() => PutHeatingPlant()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutHeatingPlant copyWith(void Function(PutHeatingPlant) updates) =>
      super.copyWith((message) => updates(message as PutHeatingPlant))
          as PutHeatingPlant;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PutHeatingPlant create() => PutHeatingPlant._();
  @$core.override
  PutHeatingPlant createEmptyInstance() => create();
  static $pb.PbList<PutHeatingPlant> createRepeated() =>
      $pb.PbList<PutHeatingPlant>();
  @$core.pragma('dart2js:noInline')
  static PutHeatingPlant getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PutHeatingPlant>(create);
  static PutHeatingPlant? _defaultInstance;

  @$pb.TagNumber(1)
  $9.HeatingPlant get plant => $_getN(0);
  @$pb.TagNumber(1)
  set plant($9.HeatingPlant value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPlant() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlant() => $_clearField(1);
  @$pb.TagNumber(1)
  $9.HeatingPlant ensurePlant() => $_ensure(0);
}

/// Creates or replaces a circuit of a plant; as PutHeatingPlant.
class PutHeatingCircuit extends $pb.GeneratedMessage {
  factory PutHeatingCircuit({
    $9.HeatingCircuit? circuit,
  }) {
    final result = create();
    if (circuit != null) result.circuit = circuit;
    return result;
  }

  PutHeatingCircuit._();

  factory PutHeatingCircuit.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PutHeatingCircuit.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PutHeatingCircuit',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$9.HeatingCircuit>(1, _omitFieldNames ? '' : 'circuit',
        subBuilder: $9.HeatingCircuit.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutHeatingCircuit clone() => PutHeatingCircuit()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutHeatingCircuit copyWith(void Function(PutHeatingCircuit) updates) =>
      super.copyWith((message) => updates(message as PutHeatingCircuit))
          as PutHeatingCircuit;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PutHeatingCircuit create() => PutHeatingCircuit._();
  @$core.override
  PutHeatingCircuit createEmptyInstance() => create();
  static $pb.PbList<PutHeatingCircuit> createRepeated() =>
      $pb.PbList<PutHeatingCircuit>();
  @$core.pragma('dart2js:noInline')
  static PutHeatingCircuit getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PutHeatingCircuit>(create);
  static PutHeatingCircuit? _defaultInstance;

  @$pb.TagNumber(1)
  $9.HeatingCircuit get circuit => $_getN(0);
  @$pb.TagNumber(1)
  set circuit($9.HeatingCircuit value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCircuit() => $_has(0);
  @$pb.TagNumber(1)
  void clearCircuit() => $_clearField(1);
  @$pb.TagNumber(1)
  $9.HeatingCircuit ensureCircuit() => $_ensure(0);
}

/// Creates or replaces a floor zone of a floor circuit; as PutHeatingPlant.
///
/// While a home is empty (household.proto, EMPTY HOME), the property owner and the gateway
/// administrators who reach it may change which of its rooms a stored floor zone of the home
/// heats, and so bring a zone left uncontrolled back under control (heating.v1, UNCONTROLLED
/// ZONES). From them, only a stored zone's rooms and control_room_id may change, its rooms and
/// control room staying in that home. Any other change from them — its output, its circuit, its name — a new
/// zone, and removing one (RemoveHeatingRecord) are refused as NOT_ENTITLED, the same answer as
/// for a zone out of reach. A caller not given the home's zones is refused NOT_ENTITLED first.
/// For one given the zone, a put naming a revision the zone has moved on from is refused as
/// FAILED_PRECONDITION "STALE_REVISION" before any of the changes above is judged, so a racing
/// put is told to re-read. It ends at MOVE-IN (household.proto), and the zone mapping they left
/// is kept: MOVE-IN's reset does not touch heating records.
class PutFloorZone extends $pb.GeneratedMessage {
  factory PutFloorZone({
    $9.FloorZone? zone,
  }) {
    final result = create();
    if (zone != null) result.zone = zone;
    return result;
  }

  PutFloorZone._();

  factory PutFloorZone.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PutFloorZone.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PutFloorZone',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$9.FloorZone>(1, _omitFieldNames ? '' : 'zone',
        subBuilder: $9.FloorZone.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutFloorZone clone() => PutFloorZone()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutFloorZone copyWith(void Function(PutFloorZone) updates) =>
      super.copyWith((message) => updates(message as PutFloorZone))
          as PutFloorZone;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PutFloorZone create() => PutFloorZone._();
  @$core.override
  PutFloorZone createEmptyInstance() => create();
  static $pb.PbList<PutFloorZone> createRepeated() =>
      $pb.PbList<PutFloorZone>();
  @$core.pragma('dart2js:noInline')
  static PutFloorZone getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PutFloorZone>(create);
  static PutFloorZone? _defaultInstance;

  @$pb.TagNumber(1)
  $9.FloorZone get zone => $_getN(0);
  @$pb.TagNumber(1)
  set zone($9.FloorZone value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasZone() => $_has(0);
  @$pb.TagNumber(1)
  void clearZone() => $_clearField(1);
  @$pb.TagNumber(1)
  $9.FloorZone ensureZone() => $_ensure(0);
}

/// Creates or replaces a comfort load's room, name and output, keeping its windows; as
/// PutHeatingPlant.
class PutComfortLoad extends $pb.GeneratedMessage {
  factory PutComfortLoad({
    $9.ComfortLoad? comfortLoad,
  }) {
    final result = create();
    if (comfortLoad != null) result.comfortLoad = comfortLoad;
    return result;
  }

  PutComfortLoad._();

  factory PutComfortLoad.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PutComfortLoad.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PutComfortLoad',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$9.ComfortLoad>(1, _omitFieldNames ? '' : 'comfortLoad',
        subBuilder: $9.ComfortLoad.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutComfortLoad clone() => PutComfortLoad()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutComfortLoad copyWith(void Function(PutComfortLoad) updates) =>
      super.copyWith((message) => updates(message as PutComfortLoad))
          as PutComfortLoad;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PutComfortLoad create() => PutComfortLoad._();
  @$core.override
  PutComfortLoad createEmptyInstance() => create();
  static $pb.PbList<PutComfortLoad> createRepeated() =>
      $pb.PbList<PutComfortLoad>();
  @$core.pragma('dart2js:noInline')
  static PutComfortLoad getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PutComfortLoad>(create);
  static PutComfortLoad? _defaultInstance;

  @$pb.TagNumber(1)
  $9.ComfortLoad get comfortLoad => $_getN(0);
  @$pb.TagNumber(1)
  set comfortLoad($9.ComfortLoad value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasComfortLoad() => $_has(0);
  @$pb.TagNumber(1)
  void clearComfortLoad() => $_clearField(1);
  @$pb.TagNumber(1)
  $9.ComfortLoad ensureComfortLoad() => $_ensure(0);
}

/// Creates a space's electricity meter (empty meter_id) or replaces one; as PutHeatingPlant, and
/// as heating.v1 ELECTRICITY METERS says. Refused as INVALID_REQUEST with metadata "reason"
/// "METER_SPACE" for a space that is not an apartment, a top-level space or a common area,
/// "NO_ENDPOINT" for endpoint_id 0, "PHASES" for a list of phases it does not allow, and
/// "INCLUDES_HOMES" for includes_homes set on a home's meter. A replacement may name another
/// space, device or endpoint: the readings kept stay with the space they were kept for
/// (heating.v1.SpaceElectricity). A replacement that changes includes_homes alone corrects the
/// answer (heating.v1 ELECTRICITY METERS, HOMES INSIDE) and begins no new run of the counters.
class PutElectricityMeter extends $pb.GeneratedMessage {
  factory PutElectricityMeter({
    $9.ElectricityMeter? meter,
  }) {
    final result = create();
    if (meter != null) result.meter = meter;
    return result;
  }

  PutElectricityMeter._();

  factory PutElectricityMeter.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PutElectricityMeter.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PutElectricityMeter',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$9.ElectricityMeter>(1, _omitFieldNames ? '' : 'meter',
        subBuilder: $9.ElectricityMeter.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutElectricityMeter clone() => PutElectricityMeter()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutElectricityMeter copyWith(void Function(PutElectricityMeter) updates) =>
      super.copyWith((message) => updates(message as PutElectricityMeter))
          as PutElectricityMeter;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PutElectricityMeter create() => PutElectricityMeter._();
  @$core.override
  PutElectricityMeter createEmptyInstance() => create();
  static $pb.PbList<PutElectricityMeter> createRepeated() =>
      $pb.PbList<PutElectricityMeter>();
  @$core.pragma('dart2js:noInline')
  static PutElectricityMeter getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PutElectricityMeter>(create);
  static PutElectricityMeter? _defaultInstance;

  @$pb.TagNumber(1)
  $9.ElectricityMeter get meter => $_getN(0);
  @$pb.TagNumber(1)
  set meter($9.ElectricityMeter value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasMeter() => $_has(0);
  @$pb.TagNumber(1)
  void clearMeter() => $_clearField(1);
  @$pb.TagNumber(1)
  $9.ElectricityMeter ensureMeter() => $_ensure(0);
}

/// Reads a space's electricity at one resolution, answered with a heating.v1.SpaceElectricity.
/// The range, clamping and paging are GetRoomHistory's. Unset resolution, and one the gateway does
/// not give, it chooses as GetRoomHistory says among QUARTER_HOUR and HOUR alone: RAW and DAY are
/// given only when asked for. Where heating.v1.SpaceElectricity (HOMES INSIDE) gives a building's
/// or a common area's samples more coarsely, a finer resolution, asked for or chosen, is answered
/// at the finest it allows.
///
/// Who is given it is as heating.v1.SpaceElectricity (WHOSE) says, by what the space is now: a
/// home's to its residents only, from the start of their current residency; a building's or a
/// common area's to the property owner and the gateway administrators who reach it. Anyone else, a space that is
/// none of these, and a space that does not exist are all refused as NOT_ENTITLED with the same
/// metadata. Whoever may read it is answered whether or not a meter is bound, with no samples where
/// none is kept, and is still answered for what was kept after its meter is removed.
class GetSpaceElectricity extends $pb.GeneratedMessage {
  factory GetSpaceElectricity({
    $0.SpaceId? spaceId,
    $2.Timestamp? fromTime,
    $2.Timestamp? toTime,
    $9.ElectricityResolution? resolution,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (fromTime != null) result.fromTime = fromTime;
    if (toTime != null) result.toTime = toTime;
    if (resolution != null) result.resolution = resolution;
    return result;
  }

  GetSpaceElectricity._();

  factory GetSpaceElectricity.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetSpaceElectricity.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetSpaceElectricity',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..aOM<$2.Timestamp>(2, _omitFieldNames ? '' : 'fromTime',
        subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(3, _omitFieldNames ? '' : 'toTime',
        subBuilder: $2.Timestamp.create)
    ..e<$9.ElectricityResolution>(
        4, _omitFieldNames ? '' : 'resolution', $pb.PbFieldType.OE,
        defaultOrMaker:
            $9.ElectricityResolution.ELECTRICITY_RESOLUTION_UNSPECIFIED,
        valueOf: $9.ElectricityResolution.valueOf,
        enumValues: $9.ElectricityResolution.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSpaceElectricity clone() => GetSpaceElectricity()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetSpaceElectricity copyWith(void Function(GetSpaceElectricity) updates) =>
      super.copyWith((message) => updates(message as GetSpaceElectricity))
          as GetSpaceElectricity;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetSpaceElectricity create() => GetSpaceElectricity._();
  @$core.override
  GetSpaceElectricity createEmptyInstance() => create();
  static $pb.PbList<GetSpaceElectricity> createRepeated() =>
      $pb.PbList<GetSpaceElectricity>();
  @$core.pragma('dart2js:noInline')
  static GetSpaceElectricity getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetSpaceElectricity>(create);
  static GetSpaceElectricity? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);

  @$pb.TagNumber(2)
  $2.Timestamp get fromTime => $_getN(1);
  @$pb.TagNumber(2)
  set fromTime($2.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFromTime() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromTime() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.Timestamp ensureFromTime() => $_ensure(1);

  @$pb.TagNumber(3)
  $2.Timestamp get toTime => $_getN(2);
  @$pb.TagNumber(3)
  set toTime($2.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasToTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearToTime() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.Timestamp ensureToTime() => $_ensure(2);

  @$pb.TagNumber(4)
  $9.ElectricityResolution get resolution => $_getN(3);
  @$pb.TagNumber(4)
  set resolution($9.ElectricityResolution value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasResolution() => $_has(3);
  @$pb.TagNumber(4)
  void clearResolution() => $_clearField(4);
}

/// Removes a heating record by its id, naming the revision it removes. Refused as
/// FAILED_PRECONDITION with metadata "reason" "STALE_REVISION" when it changed since, and
/// "HAS_CHILDREN" while records lie under it — a plant's circuits, a circuit's zones — so
/// nothing is removed that the caller did not name, and "TEST_RUNNING" while a running
/// commissioning test drives one of its outputs or judges it: a zone under its own test or
/// its circuit's PUMP_ALL_ZONES_OFF, a circuit while a test runs on it or on one of its
/// zones, a plant while a test runs on one of its outputs; metadata "record_id" names the
/// test's record. Removing it would change what the test's verdict covers while it runs.
/// Its outputs are returned to rest at once
/// (see heating.v1). Acked. An empty home's floor zone is not removed by the property owner or
/// the gateway administrators who are given it: NOT_ENTITLED, as PutFloorZone says.
class RemoveHeatingRecord extends $pb.GeneratedMessage {
  factory RemoveHeatingRecord({
    $core.String? id,
    $fixnum.Int64? revision,
  }) {
    final result = create();
    if (id != null) result.id = id;
    if (revision != null) result.revision = revision;
    return result;
  }

  RemoveHeatingRecord._();

  factory RemoveHeatingRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RemoveHeatingRecord.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveHeatingRecord',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'id')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveHeatingRecord clone() => RemoveHeatingRecord()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveHeatingRecord copyWith(void Function(RemoveHeatingRecord) updates) =>
      super.copyWith((message) => updates(message as RemoveHeatingRecord))
          as RemoveHeatingRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RemoveHeatingRecord create() => RemoveHeatingRecord._();
  @$core.override
  RemoveHeatingRecord createEmptyInstance() => create();
  static $pb.PbList<RemoveHeatingRecord> createRepeated() =>
      $pb.PbList<RemoveHeatingRecord>();
  @$core.pragma('dart2js:noInline')
  static RemoveHeatingRecord getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveHeatingRecord>(create);
  static RemoveHeatingRecord? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get id => $_getSZ(0);
  @$pb.TagNumber(1)
  set id($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasId() => $_has(0);
  @$pb.TagNumber(1)
  void clearId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get revision => $_getI64(1);
  @$pb.TagNumber(2)
  set revision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearRevision() => $_clearField(2);
}

/// Replaces a comfort load's windows: a resident's setting, apart from the binding and its
/// revision. Answered with the HeatingRecord as stored. Refused as FAILED_PRECONDITION
/// "STALE_REVISION" when windows_revision is set and the windows changed since, and as
/// INVALID_REQUEST "WINDOW" for a window that ComfortWindow does not allow or more than 16.
/// From an installer under a commissioning grant, NOT_ENTITLED.
class SetComfortWindows extends $pb.GeneratedMessage {
  factory SetComfortWindows({
    $core.String? comfortLoadId,
    $core.Iterable<$9.ComfortWindow>? windows,
    $fixnum.Int64? windowsRevision,
  }) {
    final result = create();
    if (comfortLoadId != null) result.comfortLoadId = comfortLoadId;
    if (windows != null) result.windows.addAll(windows);
    if (windowsRevision != null) result.windowsRevision = windowsRevision;
    return result;
  }

  SetComfortWindows._();

  factory SetComfortWindows.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetComfortWindows.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetComfortWindows',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'comfortLoadId')
    ..pc<$9.ComfortWindow>(
        2, _omitFieldNames ? '' : 'windows', $pb.PbFieldType.PM,
        subBuilder: $9.ComfortWindow.create)
    ..a<$fixnum.Int64>(
        3, _omitFieldNames ? '' : 'windowsRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetComfortWindows clone() => SetComfortWindows()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetComfortWindows copyWith(void Function(SetComfortWindows) updates) =>
      super.copyWith((message) => updates(message as SetComfortWindows))
          as SetComfortWindows;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetComfortWindows create() => SetComfortWindows._();
  @$core.override
  SetComfortWindows createEmptyInstance() => create();
  static $pb.PbList<SetComfortWindows> createRepeated() =>
      $pb.PbList<SetComfortWindows>();
  @$core.pragma('dart2js:noInline')
  static SetComfortWindows getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetComfortWindows>(create);
  static SetComfortWindows? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get comfortLoadId => $_getSZ(0);
  @$pb.TagNumber(1)
  set comfortLoadId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasComfortLoadId() => $_has(0);
  @$pb.TagNumber(1)
  void clearComfortLoadId() => $_clearField(1);

  @$pb.TagNumber(2)
  $pb.PbList<$9.ComfortWindow> get windows => $_getList(1);

  /// The ComfortLoad.windows_revision these windows replace. Unset: whatever is stored.
  @$pb.TagNumber(3)
  $fixnum.Int64 get windowsRevision => $_getI64(2);
  @$pb.TagNumber(3)
  set windowsRevision($fixnum.Int64 value) => $_setInt64(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWindowsRevision() => $_has(2);
  @$pb.TagNumber(3)
  void clearWindowsRevision() => $_clearField(3);
}

/// Switches one price rule of a plant Off, to Shadow or Live (heating.v1 PRICE RULES), recording
/// the change with its setter and time (heating.v1.PriceRuleChange). Answered with the
/// HeatingRecord of the plant as stored. A mode equal to the rule's mode now is answered the same
/// and records nothing.
///
/// For a plant in a home, its household admins and an installer under a commissioning grant
/// covering the home; for one outside homes, the property owner, the gateway's administrators who
/// reach its space and an installer under a commissioning grant covering it (heating.v1, WHO
/// SWITCHES THEM). Anyone else — a resident who is not a household admin, service, a home's
/// plant to staff — and a plant that does not exist, are refused as NOT_ENTITLED with the same
/// metadata. Refused, with metadata "reason":
///
///   INVALID_REQUEST
///   "price_rule"          rule UNSPECIFIED, or one the gateway does not run for this plant (not
///                         listed in HeatingPlant.price_rules).
///   "price_rule_mode"     mode UNSPECIFIED.
///
///   FAILED_PRECONDITION
///   "STALE_REVISION"      price_rules_revision is set and the plant's rules changed since.
///   "rule_input_unbound"  LIVE for a rule whose input the plant does not bind: metadata "field"
///                         names it by its proto field name, "add_on_heater_block" for
///                         ADD_ON_HEATER_BLOCK; for HOT_WATER, the input of each lever LIVE would
///                         drive, "hot_water_block" for the windows ("hot_water.rule_windows" not
///                         false), then "add_on_heater_block" for the add-on hold
///                         ("hot_water.rule_add_on_hold" not false and
///                         "plant.add_on_block_covers_hot_water" true, commissioning.v1), the first
///                         unbound named, and refused only where neither lever is left (one
///                         left is named as commissioning.v1 LIVE HOLDS "rule_lever_undriven"); for
///                         FLOOR_PRE_HEAT and FLOOR_TIME_SHARE, no floor zone of the plant
///                         binds an output, and "field" is "output". SHADOW and OFF need no input bound.
///   "rule_not_drivable"   LIVE for a rule the gateway does not yet drive (it decides it in shadow
///                         only); SHADOW and OFF are taken. Checked before rule_input_unbound,
///                         since binding an input would not help.
///   "rule_input_untested" LIVE for a rule whose bound input holds no current pass of
///                         OUTPUT_LEASE (commissioning.v1.TEST_KIND_OUTPUT_LEASE) on the output it
///                         is bound to now, since the gateway would drive nothing: metadata "field"
///                         as for rule_input_unbound. Checked after rule_not_drivable and
///                         rule_input_unbound. SHADOW and OFF need no pass. A rule already LIVE
///                         whose pass stops being current stays LIVE and drives nothing until a
///                         new pass is held.
///   "rule_periodic_increase_unknown"
///                         LIVE for HOT_WATER, or for ADD_ON_HEATER_BLOCK on a plant not known to
///                         have no hot-water tank, while the heat source's periodic increase is not
///                         known (heating.v1 PRICE_RULE_HOT_WATER), since the rule would drive
///                         nothing: metadata "key" names the first commissioning.v1 key neither
///                         reported nor answered with a value, of "hot_water.heated_by_heat_source"
///                         (for ADD_ON_HEATER_BLOCK, and for HOT_WATER, where no tank is reported or
///                         bound and the question is not answered with a value),
///                         "hot_water.periodic_increase",
///                         "hot_water.periodic_increase_interval_days" and
///                         "hot_water.periodic_increase_start_minute" in that order. Checked after
///                         rule_input_untested. "hot_water.periodic_increase" false, reported or
///                         answered, is an answer and lets LIVE through. SHADOW and OFF need it not.
///                         A rule already LIVE whose periodic increase stops being known stays LIVE
///                         and drives nothing until it is known again, the plant's feature status
///                         naming the keys as needs. The rule's readiness names it beside its gates,
///                         with the same reason and metadata (commissioning.v1
///                         PriceRuleReadiness.live_holds).
///   "rule_own_price_function"
///                         LIVE for a rule steered by price (any but FLOOR_TIME_SHARE) while the
///                         heat source's own price function is not answered off
///                         ("plant.own_price_function" false, commissioning.v1), since it and
///                         the rule would fight or stack: metadata "key" names
///                         "plant.own_price_function", and "state" is "on" where it is answered
///                         true and "unknown" where it is not answered with a value, so that a
///                         client names the step: turning it off at the heat source, or answering
///                         it. Checked after rule_periodic_increase_unknown. SHADOW and OFF need it
///                         not, and a rule's readiness is not changed by it: the rule's readiness
///                         names it beside its gates, with the same reason and metadata
///                         (commissioning.v1 PriceRuleReadiness.live_holds). A rule already LIVE
///                         whose answer stops being false stays LIVE and drives nothing until it is
///                         false again, its readiness naming the hold, and the plant's feature
///                         status naming the key as a need while it is unknown.
///   "rule_hot_water_floor_unanswered"
///                         LIVE for HOT_WATER while "hot_water.block_floor_centidegrees"
///                         (commissioning.v1) is not answered with a value, since the floor the
///                         rule holds the tank above is the home's choice, never the gateway's:
///                         metadata "key" names it. Checked after rule_own_price_function. SHADOW
///                         and OFF need it not: SHADOW runs on the gateway's value and says so
///                         (heating.v1.HotWaterScheduleScore.floor_answered). The rule's readiness
///                         names it beside its gates (commissioning.v1 LIVE HOLDS), and the plant's
///                         feature status names the key as a need while the rule is LIVE. A rule
///                         already LIVE whose floor stops being answered stays LIVE and drives
///                         nothing until it is answered again.
///
/// Switching a rule from LIVE ends its blocks under way (heating.v1.HEAT_BLOCK_END_RULE_SWITCHED)
/// and writes the lapse value of each input it held, at once, as at unbinding, save an input
/// another rule LIVE and not held off still holds (add_on_heater_block, which
/// PRICE_RULE_HOT_WATER and PRICE_RULE_ADD_ON_HEATER_BLOCK share), which stays held. Switching to LIVE
/// drives nothing the plant may not be driven by (heating.v1.PRICE_RULE_MODE_LIVE).
///
/// Rollout note: a gateway that predates price rules sends HeatingPlant.price_rules empty, and an
/// app offers no switch to it.
class SetPriceRuleMode extends $pb.GeneratedMessage {
  factory SetPriceRuleMode({
    $core.String? plantId,
    $9.PriceRule? rule,
    $9.PriceRuleMode? mode,
    $fixnum.Int64? priceRulesRevision,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (rule != null) result.rule = rule;
    if (mode != null) result.mode = mode;
    if (priceRulesRevision != null)
      result.priceRulesRevision = priceRulesRevision;
    return result;
  }

  SetPriceRuleMode._();

  factory SetPriceRuleMode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetPriceRuleMode.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetPriceRuleMode',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..e<$9.PriceRule>(2, _omitFieldNames ? '' : 'rule', $pb.PbFieldType.OE,
        defaultOrMaker: $9.PriceRule.PRICE_RULE_UNSPECIFIED,
        valueOf: $9.PriceRule.valueOf,
        enumValues: $9.PriceRule.values)
    ..e<$9.PriceRuleMode>(3, _omitFieldNames ? '' : 'mode', $pb.PbFieldType.OE,
        defaultOrMaker: $9.PriceRuleMode.PRICE_RULE_MODE_UNSPECIFIED,
        valueOf: $9.PriceRuleMode.valueOf,
        enumValues: $9.PriceRuleMode.values)
    ..a<$fixnum.Int64>(
        4, _omitFieldNames ? '' : 'priceRulesRevision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPriceRuleMode clone() => SetPriceRuleMode()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetPriceRuleMode copyWith(void Function(SetPriceRuleMode) updates) =>
      super.copyWith((message) => updates(message as SetPriceRuleMode))
          as SetPriceRuleMode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetPriceRuleMode create() => SetPriceRuleMode._();
  @$core.override
  SetPriceRuleMode createEmptyInstance() => create();
  static $pb.PbList<SetPriceRuleMode> createRepeated() =>
      $pb.PbList<SetPriceRuleMode>();
  @$core.pragma('dart2js:noInline')
  static SetPriceRuleMode getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetPriceRuleMode>(create);
  static SetPriceRuleMode? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  @$pb.TagNumber(2)
  $9.PriceRule get rule => $_getN(1);
  @$pb.TagNumber(2)
  set rule($9.PriceRule value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRule() => $_has(1);
  @$pb.TagNumber(2)
  void clearRule() => $_clearField(2);

  @$pb.TagNumber(3)
  $9.PriceRuleMode get mode => $_getN(2);
  @$pb.TagNumber(3)
  set mode($9.PriceRuleMode value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasMode() => $_has(2);
  @$pb.TagNumber(3)
  void clearMode() => $_clearField(3);

  /// The HeatingPlant.price_rules_revision this change is made against. Unset: whatever is
  /// stored.
  @$pb.TagNumber(4)
  $fixnum.Int64 get priceRulesRevision => $_getI64(3);
  @$pb.TagNumber(4)
  set priceRulesRevision($fixnum.Int64 value) => $_setInt64(3, value);
  @$pb.TagNumber(4)
  $core.bool hasPriceRulesRevision() => $_has(3);
  @$pb.TagNumber(4)
  void clearPriceRulesRevision() => $_clearField(4);
}

/// Releases a plant's heat blocks by hand (heating.v1 HEAT BLOCKS), or ends or changes the hold
/// a release set. Answered with the plant's HeatBlockStatus as it now stands, and recorded
/// (heating.v1.HeatBlockRelease) with its maker and time.
///
/// With hold_off_minutes above 0: every LIVE block of the plant under way ends
/// (heating.v1.HEAT_BLOCK_END_RELEASED), the lapse value of each input it held is written at once,
/// as at unbinding, and the plant's blocking rules start no LIVE block until hold_off_minutes from
/// now. A hold already running is replaced, sooner or later. It needs no block under way: a hold
/// set ahead keeps the next from starting. It never shortens what a compressor block's release
/// keeps released (commissioning.v1, BLOCKS ON A COMPRESSOR). SHADOW rules are not held: they
/// drive nothing. It also stops an output hold under way on the plant (commissioning.v1 OUTPUT
/// HOLDS), and none starts until hold_off_minutes from now; with one under way the release is taken
/// whether or not a rule is LIVE. With rule set, this goes only for an output hold on an input that
/// rule holds.
///
/// With hold_off_minutes 0: a hold a release set ends at once, never an output hold, and blocks may
/// start again as the rules plan them; with none running, acked as it stands and recorded nothing.
/// So a release made by mistake is undone.
///
/// Who may:
///   * a plant in a home — the home's own heat source: any resident of the home, household
///     admins included. Nobody else: not service, not the property owner or the gateway
///     administrators, not an installer under a commissioning grant;
///   * a plant outside homes — a building's shared heat source: the property owner, the gateway's
///     administrators and technicians who reach the plant's space. Not a resident as such: a
///     household on a shared plant moves its rooms' comfort instead (SetComfortPreference,
///     SetRoomTarget).
/// Anyone else, and a plant that does not exist, are refused as NOT_ENTITLED with the same
/// metadata. Refused as INVALID_REQUEST with metadata {"reason": "hold_off_minutes"} for a value
/// that is not a whole number of quarter hours or is above 1440, and as FAILED_PRECONDITION with
/// metadata {"reason": "no_live_block_rule"} where hold_off_minutes is above 0, no blocking
/// rule of the plant is LIVE (heating.v1.PriceRule) and no output hold is under way: nothing would
/// be held.
///
/// With rule set, the release is of that rule alone: only its blocks under way end, only it is
/// held off, and the plant's other blocking rules run on; refused as INVALID_REQUEST with metadata
/// {"reason": "rule"} for a rule that is not a blocking rule run for the plant, and
/// "no_live_block_rule" is judged by that rule alone: refused where it is not LIVE and no output
/// hold is under way on an input it holds. HOT WATER NOW is a release of
/// PRICE_RULE_HOT_WATER, both its holds, of which an app offers 120 minutes; an app says that the
/// tank may then charge on the compressor alone while PRICE_RULE_ADD_ON_HEATER_BLOCK holds the
/// add-on. Recorded with the rule
/// (heating.v1.HeatBlockRelease.rule) and shown as any release is, so that whoever sees the plant's
/// blocks sees who asked for it and until when. A hold of one rule and a hold of every rule run side
/// by side (heating.v1.HeatBlockStatus.hold, rule_holds), each replaced, or ended with
/// hold_off_minutes 0, only by a release of its own scope: a rule is held off while either holds
/// it, so HOT WATER NOW never shortens nor narrows a hold of every rule. Where the plant's other
/// rules hold an input the released rule shares (add_on_heater_block, which PRICE_RULE_HOT_WATER and
/// PRICE_RULE_ADD_ON_HEATER_BLOCK both drive), the input stays held while any rule not held off
/// holds it.
///
/// Rollout note: a gateway that predates rule drops it and releases every rule. An app offers HOT
/// WATER NOW only to a gateway that answers GetHotWaterBusyTimes, whose release honours it.
class ReleaseHeatBlock extends $pb.GeneratedMessage {
  factory ReleaseHeatBlock({
    $core.String? plantId,
    $core.int? holdOffMinutes,
    $9.PriceRule? rule,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (holdOffMinutes != null) result.holdOffMinutes = holdOffMinutes;
    if (rule != null) result.rule = rule;
    return result;
  }

  ReleaseHeatBlock._();

  factory ReleaseHeatBlock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ReleaseHeatBlock.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReleaseHeatBlock',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..a<$core.int>(
        2, _omitFieldNames ? '' : 'holdOffMinutes', $pb.PbFieldType.OU3)
    ..e<$9.PriceRule>(3, _omitFieldNames ? '' : 'rule', $pb.PbFieldType.OE,
        defaultOrMaker: $9.PriceRule.PRICE_RULE_UNSPECIFIED,
        valueOf: $9.PriceRule.valueOf,
        enumValues: $9.PriceRule.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseHeatBlock clone() => ReleaseHeatBlock()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReleaseHeatBlock copyWith(void Function(ReleaseHeatBlock) updates) =>
      super.copyWith((message) => updates(message as ReleaseHeatBlock))
          as ReleaseHeatBlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReleaseHeatBlock create() => ReleaseHeatBlock._();
  @$core.override
  ReleaseHeatBlock createEmptyInstance() => create();
  static $pb.PbList<ReleaseHeatBlock> createRepeated() =>
      $pb.PbList<ReleaseHeatBlock>();
  @$core.pragma('dart2js:noInline')
  static ReleaseHeatBlock getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReleaseHeatBlock>(create);
  static ReleaseHeatBlock? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  /// How long to hold blocks off, in minutes: 0, or 15 to 1440 in whole quarter hours.
  @$pb.TagNumber(2)
  $core.int get holdOffMinutes => $_getIZ(1);
  @$pb.TagNumber(2)
  set holdOffMinutes($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasHoldOffMinutes() => $_has(1);
  @$pb.TagNumber(2)
  void clearHoldOffMinutes() => $_clearField(2);

  /// The rule released alone. UNSPECIFIED: every blocking rule of the plant.
  @$pb.TagNumber(3)
  $9.PriceRule get rule => $_getN(2);
  @$pb.TagNumber(3)
  set rule($9.PriceRule value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasRule() => $_has(2);
  @$pb.TagNumber(3)
  void clearRule() => $_clearField(3);
}

/// Lists how the blocks of each plant the caller is given them for (heating.v1, WHO SEES THEM)
/// stand now, under a space: unset root_space_id lists every one the caller reaches. Answered
/// with a heating.v1.HeatBlockStatuses: a plant whose blocks the caller is not given is left
/// out, never refused, so the list tells nothing of the plants left out.
class ListHeatBlockStatus extends $pb.GeneratedMessage {
  factory ListHeatBlockStatus({
    $0.SpaceId? rootSpaceId,
  }) {
    final result = create();
    if (rootSpaceId != null) result.rootSpaceId = rootSpaceId;
    return result;
  }

  ListHeatBlockStatus._();

  factory ListHeatBlockStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListHeatBlockStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListHeatBlockStatus',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'rootSpaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHeatBlockStatus clone() => ListHeatBlockStatus()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHeatBlockStatus copyWith(void Function(ListHeatBlockStatus) updates) =>
      super.copyWith((message) => updates(message as ListHeatBlockStatus))
          as ListHeatBlockStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListHeatBlockStatus create() => ListHeatBlockStatus._();
  @$core.override
  ListHeatBlockStatus createEmptyInstance() => create();
  static $pb.PbList<ListHeatBlockStatus> createRepeated() =>
      $pb.PbList<ListHeatBlockStatus>();
  @$core.pragma('dart2js:noInline')
  static ListHeatBlockStatus getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListHeatBlockStatus>(create);
  static ListHeatBlockStatus? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get rootSpaceId => $_getN(0);
  @$pb.TagNumber(1)
  set rootSpaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRootSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRootSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureRootSpaceId() => $_ensure(0);
}

/// Reads a plant's blocks, releases and changes of mode over a range, answered with a
/// heating.v1.HeatBlockHistory. Given as heating.v1 WHO SEES THEM says: a home's plant to its
/// residents only, from the start of their current residency; a plant outside homes to the
/// property owner, the gateway's administrators and technicians who reach its space. Anyone else,
/// and a plant that does not exist, are refused as NOT_ENTITLED with the same metadata.
///
/// [from_time, to_time): a block is answered where it started in it, a release or a change where
/// it was made in it. Both are clamped to [kept_from, now]. Unset to_time: now. Unset from_time:
/// 31 days before to_time. A range longer than 31 days is refused as INVALID_REQUEST with
/// metadata {"reason": "span"}; an app pages back with the next range ending at this one's start.
class GetHeatBlockHistory extends $pb.GeneratedMessage {
  factory GetHeatBlockHistory({
    $core.String? plantId,
    $2.Timestamp? fromTime,
    $2.Timestamp? toTime,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (fromTime != null) result.fromTime = fromTime;
    if (toTime != null) result.toTime = toTime;
    return result;
  }

  GetHeatBlockHistory._();

  factory GetHeatBlockHistory.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetHeatBlockHistory.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetHeatBlockHistory',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..aOM<$2.Timestamp>(2, _omitFieldNames ? '' : 'fromTime',
        subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(3, _omitFieldNames ? '' : 'toTime',
        subBuilder: $2.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHeatBlockHistory clone() => GetHeatBlockHistory()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHeatBlockHistory copyWith(void Function(GetHeatBlockHistory) updates) =>
      super.copyWith((message) => updates(message as GetHeatBlockHistory))
          as GetHeatBlockHistory;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetHeatBlockHistory create() => GetHeatBlockHistory._();
  @$core.override
  GetHeatBlockHistory createEmptyInstance() => create();
  static $pb.PbList<GetHeatBlockHistory> createRepeated() =>
      $pb.PbList<GetHeatBlockHistory>();
  @$core.pragma('dart2js:noInline')
  static GetHeatBlockHistory getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetHeatBlockHistory>(create);
  static GetHeatBlockHistory? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  @$pb.TagNumber(2)
  $2.Timestamp get fromTime => $_getN(1);
  @$pb.TagNumber(2)
  set fromTime($2.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasFromTime() => $_has(1);
  @$pb.TagNumber(2)
  void clearFromTime() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.Timestamp ensureFromTime() => $_ensure(1);

  @$pb.TagNumber(3)
  $2.Timestamp get toTime => $_getN(2);
  @$pb.TagNumber(3)
  set toTime($2.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasToTime() => $_has(2);
  @$pb.TagNumber(3)
  void clearToTime() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.Timestamp ensureToTime() => $_ensure(2);
}

/// Reads what a home's price rules would have saved, and cost in comfort, under each comfort band
/// the gateway scores (heating.v1.ShadowSummary), so that the household can choose its comfort
/// preference. The home's residents only: anyone else — service, the property owner, the
/// gateway's administrators, an installer under a commissioning grant, a resident of another
/// home — and a space that is not an apartment, are refused as NOT_ENTITLED with the same
/// metadata.
///
/// Dates are the building's local dates, as ISO 8601 calendar dates (YYYY-MM-DD), half-open:
/// [from_date, to_date). Both are clamped to [ShadowSummary.kept_from, today]. Unset to_date:
/// today, so the last day given is the last one scored. Unset from_date: 31 days before to_date.
/// A range longer than 93 days is refused as INVALID_REQUEST with metadata {"reason": "span"},
/// and a date that is not a calendar date with {"reason": "date"}. Unset rule: every rule.
class GetShadowSummary extends $pb.GeneratedMessage {
  factory GetShadowSummary({
    $0.SpaceId? homeId,
    $9.PriceRule? rule,
    $core.String? fromDate,
    $core.String? toDate,
  }) {
    final result = create();
    if (homeId != null) result.homeId = homeId;
    if (rule != null) result.rule = rule;
    if (fromDate != null) result.fromDate = fromDate;
    if (toDate != null) result.toDate = toDate;
    return result;
  }

  GetShadowSummary._();

  factory GetShadowSummary.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetShadowSummary.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetShadowSummary',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'homeId',
        subBuilder: $0.SpaceId.create)
    ..e<$9.PriceRule>(2, _omitFieldNames ? '' : 'rule', $pb.PbFieldType.OE,
        defaultOrMaker: $9.PriceRule.PRICE_RULE_UNSPECIFIED,
        valueOf: $9.PriceRule.valueOf,
        enumValues: $9.PriceRule.values)
    ..aOS(3, _omitFieldNames ? '' : 'fromDate')
    ..aOS(4, _omitFieldNames ? '' : 'toDate')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetShadowSummary clone() => GetShadowSummary()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetShadowSummary copyWith(void Function(GetShadowSummary) updates) =>
      super.copyWith((message) => updates(message as GetShadowSummary))
          as GetShadowSummary;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetShadowSummary create() => GetShadowSummary._();
  @$core.override
  GetShadowSummary createEmptyInstance() => create();
  static $pb.PbList<GetShadowSummary> createRepeated() =>
      $pb.PbList<GetShadowSummary>();
  @$core.pragma('dart2js:noInline')
  static GetShadowSummary getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetShadowSummary>(create);
  static GetShadowSummary? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get homeId => $_getN(0);
  @$pb.TagNumber(1)
  set homeId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHomeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearHomeId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureHomeId() => $_ensure(0);

  @$pb.TagNumber(2)
  $9.PriceRule get rule => $_getN(1);
  @$pb.TagNumber(2)
  set rule($9.PriceRule value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRule() => $_has(1);
  @$pb.TagNumber(2)
  void clearRule() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get fromDate => $_getSZ(2);
  @$pb.TagNumber(3)
  set fromDate($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasFromDate() => $_has(2);
  @$pb.TagNumber(3)
  void clearFromDate() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get toDate => $_getSZ(3);
  @$pb.TagNumber(4)
  set toDate($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasToDate() => $_has(3);
  @$pb.TagNumber(4)
  void clearToDate() => $_clearField(4);
}

/// Reads a payer's energy price adder (heating.v1 ENERGY PRICE ADDER), answered with a
/// heating.v1.EnergyPriceAdder. A home's: to its residents only. A plant outside homes': to the
/// property owner and the gateway's administrators who reach its space. Anyone else — service on a
/// home, an installer under a commissioning grant, a technician — a home or plant that does not
/// exist, and a home_id that is not an apartment, are refused as NOT_ENTITLED with the same
/// metadata. A home's own plant (heating.v1 ENERGY PRICE ADDER) is priced with its home's adder: one
/// named by a resident of that home is refused as INVALID_REQUEST with metadata {"reason":
/// "payer"}, and a client names the home; so is a request naming neither.
///
/// Rollout note: a gateway that predates the adder does not know this request or
/// SetEnergyPriceAdder. An app offers a home's adder only to a gateway whose shadow days state a
/// price basis (heating.v1.ShadowDay.price_basis), and a plant's only once this request is answered
/// with an adder.
class GetEnergyPriceAdder extends $pb.GeneratedMessage {
  factory GetEnergyPriceAdder({
    $9.EnergyPricePayer? payer,
  }) {
    final result = create();
    if (payer != null) result.payer = payer;
    return result;
  }

  GetEnergyPriceAdder._();

  factory GetEnergyPriceAdder.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetEnergyPriceAdder.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetEnergyPriceAdder',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$9.EnergyPricePayer>(1, _omitFieldNames ? '' : 'payer',
        subBuilder: $9.EnergyPricePayer.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEnergyPriceAdder clone() => GetEnergyPriceAdder()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetEnergyPriceAdder copyWith(void Function(GetEnergyPriceAdder) updates) =>
      super.copyWith((message) => updates(message as GetEnergyPriceAdder))
          as GetEnergyPriceAdder;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetEnergyPriceAdder create() => GetEnergyPriceAdder._();
  @$core.override
  GetEnergyPriceAdder createEmptyInstance() => create();
  static $pb.PbList<GetEnergyPriceAdder> createRepeated() =>
      $pb.PbList<GetEnergyPriceAdder>();
  @$core.pragma('dart2js:noInline')
  static GetEnergyPriceAdder getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetEnergyPriceAdder>(create);
  static GetEnergyPriceAdder? _defaultInstance;

  @$pb.TagNumber(1)
  $9.EnergyPricePayer get payer => $_getN(0);
  @$pb.TagNumber(1)
  set payer($9.EnergyPricePayer value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPayer() => $_has(0);
  @$pb.TagNumber(1)
  void clearPayer() => $_clearField(1);
  @$pb.TagNumber(1)
  $9.EnergyPricePayer ensurePayer() => $_ensure(0);
}

/// States a payer's energy price adder, or resets it to the gateway's default (heating.v1 ENERGY
/// PRICE ADDER). Answered with the heating.v1.EnergyPriceAdder as it now stands. It prices the days
/// scored from now on, never one already kept (heating.v1 PRICE BASIS).
///
/// A home's: its household admins only. A plant outside homes': the property owner and the
/// gateway's administrators who reach its space. Anyone else — a resident who is not a household
/// admin, service, an installer under a commissioning grant, a technician — and a home or plant
/// that does not exist, are refused as NOT_ENTITLED with the same metadata, as is a home_id that is
/// not an apartment. A resident who is not a household admin is refused so whether they name the
/// home or the home's own plant. Refused, with metadata "reason", in this order:
///
///   INVALID_REQUEST
///   "payer"            neither named, or a home's own plant, named by one who may set the home's.
///
///   FAILED_PRECONDITION
///   "no_price_area"    micro_per_kwh set, and the building has no price area, or one whose
///                      country the gateway holds no terms for (EnergyPriceAdder.terms unset):
///                      nothing to state it in.
///
///   INVALID_REQUEST
///   "currency"         micro_per_kwh set and currency not the adder's
///                      (EnergyPriceAdder.terms.currency).
///   "value"            micro_per_kwh above EnergyPriceAdder.terms.adder_max_micro_per_kwh.
///
/// A value equal to the one in force, and a reset where the default is in force or no adder
/// applies, are answered as it stands and change nothing. A building's price area moved to another
/// country takes its payers' adders back to the default, in the new currency.
class SetEnergyPriceAdder extends $pb.GeneratedMessage {
  factory SetEnergyPriceAdder({
    $9.EnergyPricePayer? payer,
    $core.int? microPerKwh,
    $core.String? currency,
  }) {
    final result = create();
    if (payer != null) result.payer = payer;
    if (microPerKwh != null) result.microPerKwh = microPerKwh;
    if (currency != null) result.currency = currency;
    return result;
  }

  SetEnergyPriceAdder._();

  factory SetEnergyPriceAdder.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetEnergyPriceAdder.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetEnergyPriceAdder',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$9.EnergyPricePayer>(1, _omitFieldNames ? '' : 'payer',
        subBuilder: $9.EnergyPricePayer.create)
    ..a<$core.int>(2, _omitFieldNames ? '' : 'microPerKwh', $pb.PbFieldType.OU3)
    ..aOS(3, _omitFieldNames ? '' : 'currency')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetEnergyPriceAdder clone() => SetEnergyPriceAdder()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetEnergyPriceAdder copyWith(void Function(SetEnergyPriceAdder) updates) =>
      super.copyWith((message) => updates(message as SetEnergyPriceAdder))
          as SetEnergyPriceAdder;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetEnergyPriceAdder create() => SetEnergyPriceAdder._();
  @$core.override
  SetEnergyPriceAdder createEmptyInstance() => create();
  static $pb.PbList<SetEnergyPriceAdder> createRepeated() =>
      $pb.PbList<SetEnergyPriceAdder>();
  @$core.pragma('dart2js:noInline')
  static SetEnergyPriceAdder getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetEnergyPriceAdder>(create);
  static SetEnergyPriceAdder? _defaultInstance;

  @$pb.TagNumber(1)
  $9.EnergyPricePayer get payer => $_getN(0);
  @$pb.TagNumber(1)
  set payer($9.EnergyPricePayer value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasPayer() => $_has(0);
  @$pb.TagNumber(1)
  void clearPayer() => $_clearField(1);
  @$pb.TagNumber(1)
  $9.EnergyPricePayer ensurePayer() => $_ensure(0);

  /// The adder, as heating.v1.EnergyPriceAdder.micro_per_kwh says. Unset: reset to the gateway's
  /// default. 0 is a value: no grid fee or markup per kWh.
  @$pb.TagNumber(2)
  $core.int get microPerKwh => $_getIZ(1);
  @$pb.TagNumber(2)
  set microPerKwh($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMicroPerKwh() => $_has(1);
  @$pb.TagNumber(2)
  void clearMicroPerKwh() => $_clearField(2);

  /// The currency micro_per_kwh is in, as ISO 4217 names it: the adder's own
  /// (EnergyPriceAdder.terms.currency), so that a value is never read in a currency it was not
  /// meant in. Ignored on a reset.
  @$pb.TagNumber(3)
  $core.String get currency => $_getSZ(2);
  @$pb.TagNumber(3)
  set currency($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasCurrency() => $_has(2);
  @$pb.TagNumber(3)
  void clearCurrency() => $_clearField(3);
}

enum GetHeatCurveView_Subject { plantId, homeId, notSet }

/// Reads a heat source's curve against what its zones draw (heating.v1 HEAT CURVE), answered with
/// heating.v1.HeatCurveViews, given as heating.v1 HEAT CURVE (WHO SEES IT) says.
///
///   plant_id  one view, of that plant: to its household admins and an installer under a
///             commissioning grant covering it, a home's other residents with figures withheld,
///             for a plant in a home; to the property owner and the gateway's administrators who
///             reach its space, and an installer under a commissioning grant covering it, for a
///             plant outside homes.
///   home_id   the home's residents only: a view of each of the home's own plants, as plant_id
///             gives it to them, and of each plant outside homes whose curve one of the home's
///             zones limits in some band, with figures withheld and only the bands it limits
///             given a limit. A plant outside homes that it limits in no band is not listed, nor
///             is any plant whose curve another home limits.
///
/// Anyone else — service, a technician as such, a resident naming a plant outside homes, an
/// installer naming a home — a plant or home that does not exist, and a home_id that is not an
/// apartment, are refused as NOT_ENTITLED with the same metadata. Neither set is refused as
/// INVALID_REQUEST with metadata {"reason": "subject"}.
class GetHeatCurveView extends $pb.GeneratedMessage {
  factory GetHeatCurveView({
    $core.String? plantId,
    $0.SpaceId? homeId,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (homeId != null) result.homeId = homeId;
    return result;
  }

  GetHeatCurveView._();

  factory GetHeatCurveView.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetHeatCurveView.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, GetHeatCurveView_Subject>
      _GetHeatCurveView_SubjectByTag = {
    1: GetHeatCurveView_Subject.plantId,
    2: GetHeatCurveView_Subject.homeId,
    0: GetHeatCurveView_Subject.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetHeatCurveView',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..oo(0, [1, 2])
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..aOM<$0.SpaceId>(2, _omitFieldNames ? '' : 'homeId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHeatCurveView clone() => GetHeatCurveView()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHeatCurveView copyWith(void Function(GetHeatCurveView) updates) =>
      super.copyWith((message) => updates(message as GetHeatCurveView))
          as GetHeatCurveView;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetHeatCurveView create() => GetHeatCurveView._();
  @$core.override
  GetHeatCurveView createEmptyInstance() => create();
  static $pb.PbList<GetHeatCurveView> createRepeated() =>
      $pb.PbList<GetHeatCurveView>();
  @$core.pragma('dart2js:noInline')
  static GetHeatCurveView getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetHeatCurveView>(create);
  static GetHeatCurveView? _defaultInstance;

  GetHeatCurveView_Subject whichSubject() =>
      _GetHeatCurveView_SubjectByTag[$_whichOneof(0)]!;
  void clearSubject() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.SpaceId get homeId => $_getN(1);
  @$pb.TagNumber(2)
  set homeId($0.SpaceId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasHomeId() => $_has(1);
  @$pb.TagNumber(2)
  void clearHomeId() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.SpaceId ensureHomeId() => $_ensure(1);
}

/// Applies a plant's heat curve suggestion, or its preview (heating.v1 HEAT CURVE, APPLYING,
/// PREVIEW), answered with heating.v1.HeatCurveViews: the plant's view, as GetHeatCurveView by
/// plant_id gives it, with the apply as its last_applied. Only those heating.v1 HEAT CURVE (WHO
/// APPLIES IT) names; anyone else, and a plant that does not exist, are refused as NOT_ENTITLED
/// with the same metadata. Refused as FAILED_PRECONDITION with metadata:
///   {"reason": "suggestion_changed"}  suggestion_id is neither the plant's suggestion nor its
///                                     preview as it stands: a client reads the view again and
///                                     shows what changed;
///   {"reason": "not_writable"}        mode WRITTEN where the heat source takes no write of the
///                                     suggestion's or the preview's settings
///                                     (HeatCurveSuggestion.writable, HeatCurvePreview.writable);
///   {"reason": "nothing_to_revert"}   revert where no apply has settings to set back.
/// A mode other than WRITTEN or BY_HAND is refused as INVALID_REQUEST with metadata
/// {"reason": "mode"}. A write the heat source does not take is refused as UNAVAILABLE with
/// metadata {"reason": "write_failed"}, and nothing is recorded as applied. Applying a declined
/// suggestion withdraws its decline.
class ApplyHeatCurve extends $pb.GeneratedMessage {
  factory ApplyHeatCurve({
    $core.String? plantId,
    $core.String? suggestionId,
    $9.HeatCurveApplyMode? mode,
    $core.bool? revert,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (suggestionId != null) result.suggestionId = suggestionId;
    if (mode != null) result.mode = mode;
    if (revert != null) result.revert = revert;
    return result;
  }

  ApplyHeatCurve._();

  factory ApplyHeatCurve.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ApplyHeatCurve.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ApplyHeatCurve',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..aOS(2, _omitFieldNames ? '' : 'suggestionId')
    ..e<$9.HeatCurveApplyMode>(
        3, _omitFieldNames ? '' : 'mode', $pb.PbFieldType.OE,
        defaultOrMaker: $9.HeatCurveApplyMode.HEAT_CURVE_APPLY_MODE_UNSPECIFIED,
        valueOf: $9.HeatCurveApplyMode.valueOf,
        enumValues: $9.HeatCurveApplyMode.values)
    ..aOB(4, _omitFieldNames ? '' : 'revert')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApplyHeatCurve clone() => ApplyHeatCurve()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ApplyHeatCurve copyWith(void Function(ApplyHeatCurve) updates) =>
      super.copyWith((message) => updates(message as ApplyHeatCurve))
          as ApplyHeatCurve;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ApplyHeatCurve create() => ApplyHeatCurve._();
  @$core.override
  ApplyHeatCurve createEmptyInstance() => create();
  static $pb.PbList<ApplyHeatCurve> createRepeated() =>
      $pb.PbList<ApplyHeatCurve>();
  @$core.pragma('dart2js:noInline')
  static ApplyHeatCurve getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ApplyHeatCurve>(create);
  static ApplyHeatCurve? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  /// The suggestion applied, as the view gave it (HeatCurveSuggestion.suggestion_id), or the
  /// preview (HeatCurvePreview.preview_id). Ignored with revert.
  @$pb.TagNumber(2)
  $core.String get suggestionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set suggestionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSuggestionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSuggestionId() => $_clearField(2);

  /// WRITTEN writes it to the heat source; BY_HAND confirms it was set by hand there.
  @$pb.TagNumber(3)
  $9.HeatCurveApplyMode get mode => $_getN(2);
  @$pb.TagNumber(3)
  set mode($9.HeatCurveApplyMode value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasMode() => $_has(2);
  @$pb.TagNumber(3)
  void clearMode() => $_clearField(3);

  /// Sets back the settings the last apply replaced (HeatCurveApplied.settings_before), in mode,
  /// as a correction: recorded as an apply of its own.
  @$pb.TagNumber(4)
  $core.bool get revert => $_getBF(3);
  @$pb.TagNumber(4)
  set revert($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRevert() => $_has(3);
  @$pb.TagNumber(4)
  void clearRevert() => $_clearField(4);
}

/// Declines a plant's heat curve suggestion, or withdraws a decline (heating.v1 HEAT CURVE,
/// SUGGESTION), answered with heating.v1.HeatCurveViews as ApplyHeatCurve is. Entitled and refused
/// as ApplyHeatCurve is, suggestion_changed included. A room-target suggestion
/// (heating.v1.HeatCurveRoomTargetSuggestion) is declined the same way, by its suggestion_id, by
/// the residents of the home its room lies in alone (heating.v1 HEAT CURVE, ROOM TARGETS), and
/// answered with the views their home's reading gives them. One naming a room-target suggestion
/// the caller may not see is answered as one naming an id that is not the plant's
/// (suggestion_changed), so that the refusal says nothing of whether it exists. A preview is
/// never declined: one naming a preview_id (heating.v1.HeatCurvePreview) is answered as
/// suggestion_changed too. Declining a declined suggestion, and withdrawing a decline that is not
/// there, change nothing and are answered as it stands.
class DeclineHeatCurve extends $pb.GeneratedMessage {
  factory DeclineHeatCurve({
    $core.String? plantId,
    $core.String? suggestionId,
    $core.bool? withdraw,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (suggestionId != null) result.suggestionId = suggestionId;
    if (withdraw != null) result.withdraw = withdraw;
    return result;
  }

  DeclineHeatCurve._();

  factory DeclineHeatCurve.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeclineHeatCurve.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeclineHeatCurve',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..aOS(2, _omitFieldNames ? '' : 'suggestionId')
    ..aOB(3, _omitFieldNames ? '' : 'withdraw')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeclineHeatCurve clone() => DeclineHeatCurve()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeclineHeatCurve copyWith(void Function(DeclineHeatCurve) updates) =>
      super.copyWith((message) => updates(message as DeclineHeatCurve))
          as DeclineHeatCurve;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeclineHeatCurve create() => DeclineHeatCurve._();
  @$core.override
  DeclineHeatCurve createEmptyInstance() => create();
  static $pb.PbList<DeclineHeatCurve> createRepeated() =>
      $pb.PbList<DeclineHeatCurve>();
  @$core.pragma('dart2js:noInline')
  static DeclineHeatCurve getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeclineHeatCurve>(create);
  static DeclineHeatCurve? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  /// The suggestion declined, as the view gave it (HeatCurveSuggestion.suggestion_id).
  @$pb.TagNumber(2)
  $core.String get suggestionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set suggestionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSuggestionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSuggestionId() => $_clearField(2);

  /// false declines; true withdraws the decline, so that the suggestion is open again.
  @$pb.TagNumber(3)
  $core.bool get withdraw => $_getBF(2);
  @$pb.TagNumber(3)
  set withdraw($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWithdraw() => $_has(2);
  @$pb.TagNumber(3)
  void clearWithdraw() => $_clearField(3);
}

/// Keeps the heat source as it is against its hot-water add-on finding, or withdraws that
/// (heating.v1 HEAT CURVE, HOT-WATER ADD-ON, KEPT), answered with
/// heating.v1.HeatCurveViews: the plant's view, as GetHeatCurveView by plant_id gives it. Only a
/// home's plant's household admins (access.v1.MEMBERSHIP_RELATION_HOUSEHOLD_ADMIN), and a plant
/// outside homes' owner organisation: the property owner and the gateway's administrators who reach
/// its space. Anyone else, an installer under a grant included, and a plant that does not exist,
/// are refused as NOT_ENTITLED with the same metadata. An empty plant_id or finding_id is refused
/// as INVALID_REQUEST with metadata {"reason": "plant_id"} or {"reason": "finding_id"}. A
/// finding_id that is not the plant's finding as it stands is refused as FAILED_PRECONDITION with
/// metadata {"reason": "finding_changed"}, save a withdraw, which changes nothing and is answered
/// as it stands. Keeping a kept finding again keeps it from then, as a new household's keep;
/// withdrawing where none is kept changes nothing.
class KeepHotWaterAddOnFinding extends $pb.GeneratedMessage {
  factory KeepHotWaterAddOnFinding({
    $core.String? plantId,
    $core.String? findingId,
    $core.bool? withdraw,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (findingId != null) result.findingId = findingId;
    if (withdraw != null) result.withdraw = withdraw;
    return result;
  }

  KeepHotWaterAddOnFinding._();

  factory KeepHotWaterAddOnFinding.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory KeepHotWaterAddOnFinding.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'KeepHotWaterAddOnFinding',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..aOS(2, _omitFieldNames ? '' : 'findingId')
    ..aOB(3, _omitFieldNames ? '' : 'withdraw')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeepHotWaterAddOnFinding clone() =>
      KeepHotWaterAddOnFinding()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  KeepHotWaterAddOnFinding copyWith(
          void Function(KeepHotWaterAddOnFinding) updates) =>
      super.copyWith((message) => updates(message as KeepHotWaterAddOnFinding))
          as KeepHotWaterAddOnFinding;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static KeepHotWaterAddOnFinding create() => KeepHotWaterAddOnFinding._();
  @$core.override
  KeepHotWaterAddOnFinding createEmptyInstance() => create();
  static $pb.PbList<KeepHotWaterAddOnFinding> createRepeated() =>
      $pb.PbList<KeepHotWaterAddOnFinding>();
  @$core.pragma('dart2js:noInline')
  static KeepHotWaterAddOnFinding getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<KeepHotWaterAddOnFinding>(create);
  static KeepHotWaterAddOnFinding? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  /// The finding, as the view gave it (heating.v1.HeatCurveHotWaterAddOn.finding_id).
  @$pb.TagNumber(2)
  $core.String get findingId => $_getSZ(1);
  @$pb.TagNumber(2)
  set findingId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFindingId() => $_has(1);
  @$pb.TagNumber(2)
  void clearFindingId() => $_clearField(2);

  /// false keeps the heat source as it is; true withdraws that, so that the finding is told
  /// again.
  @$pb.TagNumber(3)
  $core.bool get withdraw => $_getBF(2);
  @$pb.TagNumber(3)
  set withdraw($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWithdraw() => $_has(2);
  @$pb.TagNumber(3)
  void clearWithdraw() => $_clearField(3);
}

/// Sets a plant's automatic savings on or off (heating.v1 HEAT CURVE, AUTOMATIC SAVINGS),
/// answered with heating.v1.HeatCurveViews as ApplyHeatCurve is. Entitled and refused as
/// ApplyHeatCurve is; automatic_savings UNSPECIFIED is refused as INVALID_REQUEST with metadata
/// {"reason": "automatic_savings"}. Setting it to what it is changes nothing and is answered as
/// it stands. Turning it off undoes no apply already made; ApplyHeatCurve.revert does.
class SetHeatCurveAutomaticSavings extends $pb.GeneratedMessage {
  factory SetHeatCurveAutomaticSavings({
    $core.String? plantId,
    $9.HeatCurveAutomaticSavings? automaticSavings,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (automaticSavings != null) result.automaticSavings = automaticSavings;
    return result;
  }

  SetHeatCurveAutomaticSavings._();

  factory SetHeatCurveAutomaticSavings.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetHeatCurveAutomaticSavings.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetHeatCurveAutomaticSavings',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..e<$9.HeatCurveAutomaticSavings>(
        2, _omitFieldNames ? '' : 'automaticSavings', $pb.PbFieldType.OE,
        defaultOrMaker: $9
            .HeatCurveAutomaticSavings.HEAT_CURVE_AUTOMATIC_SAVINGS_UNSPECIFIED,
        valueOf: $9.HeatCurveAutomaticSavings.valueOf,
        enumValues: $9.HeatCurveAutomaticSavings.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetHeatCurveAutomaticSavings clone() =>
      SetHeatCurveAutomaticSavings()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetHeatCurveAutomaticSavings copyWith(
          void Function(SetHeatCurveAutomaticSavings) updates) =>
      super.copyWith(
              (message) => updates(message as SetHeatCurveAutomaticSavings))
          as SetHeatCurveAutomaticSavings;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetHeatCurveAutomaticSavings create() =>
      SetHeatCurveAutomaticSavings._();
  @$core.override
  SetHeatCurveAutomaticSavings createEmptyInstance() => create();
  static $pb.PbList<SetHeatCurveAutomaticSavings> createRepeated() =>
      $pb.PbList<SetHeatCurveAutomaticSavings>();
  @$core.pragma('dart2js:noInline')
  static SetHeatCurveAutomaticSavings getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetHeatCurveAutomaticSavings>(create);
  static SetHeatCurveAutomaticSavings? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  @$pb.TagNumber(2)
  $9.HeatCurveAutomaticSavings get automaticSavings => $_getN(1);
  @$pb.TagNumber(2)
  set automaticSavings($9.HeatCurveAutomaticSavings value) =>
      $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAutomaticSavings() => $_has(1);
  @$pb.TagNumber(2)
  void clearAutomaticSavings() => $_clearField(2);
}

/// Sets a plant's update mode (heating.v1 HEAT CURVE, UPDATES), answered with
/// heating.v1.HeatCurveViews as ApplyHeatCurve is. Entitled and refused as ApplyHeatCurve is;
/// update_mode UNSPECIFIED is refused as INVALID_REQUEST with metadata {"reason": "update_mode"},
/// and ONCE_PER_SEASON where the plant's heating season cannot be told (HEATING SEASON) as
/// FAILED_PRECONDITION with metadata {"reason": "season_unknown"}. Setting it to what it is
/// changes nothing and is answered as it stands; setting it back is its correction. A change of
/// mode undoes no apply already made, and drops no suggestion already open.
class SetHeatCurveUpdateMode extends $pb.GeneratedMessage {
  factory SetHeatCurveUpdateMode({
    $core.String? plantId,
    $9.HeatCurveUpdateMode? updateMode,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (updateMode != null) result.updateMode = updateMode;
    return result;
  }

  SetHeatCurveUpdateMode._();

  factory SetHeatCurveUpdateMode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetHeatCurveUpdateMode.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetHeatCurveUpdateMode',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..e<$9.HeatCurveUpdateMode>(
        2, _omitFieldNames ? '' : 'updateMode', $pb.PbFieldType.OE,
        defaultOrMaker:
            $9.HeatCurveUpdateMode.HEAT_CURVE_UPDATE_MODE_UNSPECIFIED,
        valueOf: $9.HeatCurveUpdateMode.valueOf,
        enumValues: $9.HeatCurveUpdateMode.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetHeatCurveUpdateMode clone() =>
      SetHeatCurveUpdateMode()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetHeatCurveUpdateMode copyWith(
          void Function(SetHeatCurveUpdateMode) updates) =>
      super.copyWith((message) => updates(message as SetHeatCurveUpdateMode))
          as SetHeatCurveUpdateMode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetHeatCurveUpdateMode create() => SetHeatCurveUpdateMode._();
  @$core.override
  SetHeatCurveUpdateMode createEmptyInstance() => create();
  static $pb.PbList<SetHeatCurveUpdateMode> createRepeated() =>
      $pb.PbList<SetHeatCurveUpdateMode>();
  @$core.pragma('dart2js:noInline')
  static SetHeatCurveUpdateMode getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetHeatCurveUpdateMode>(create);
  static SetHeatCurveUpdateMode? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  @$pb.TagNumber(2)
  $9.HeatCurveUpdateMode get updateMode => $_getN(1);
  @$pb.TagNumber(2)
  set updateMode($9.HeatCurveUpdateMode value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUpdateMode() => $_has(1);
  @$pb.TagNumber(2)
  void clearUpdateMode() => $_clearField(2);
}

/// Hands a plant's open heat curve suggestion to a technician, or withdraws the hand-over
/// (heating.v1 HEAT CURVE, HAND-OVER), answered with heating.v1.HeatCurveViews as ApplyHeatCurve
/// is. Only the owner organisation of a plant outside homes: the property owner and the gateway's
/// administrators who reach its space. Anyone else, a plant in a home, and a plant that does not
/// exist, are refused as NOT_ENTITLED with the same metadata. Refused as FAILED_PRECONDITION with
/// metadata:
///   {"reason": "suggestion_changed"}      suggestion_id is not the plant's suggestion as it
///                                         stands, as for ApplyHeatCurve;
///   {"reason": "technician_not_granted"}  technician holds no active commissioning grant
///                                         covering the plant's space.
/// Handing it to the technician it is handed to, withdrawing a hand-over that is not there, and
/// withdrawing one whose suggestion_id is no longer the plant's suggestion (the hand-over ended
/// with it), change nothing and are answered as it stands.
class HandHeatCurveSuggestion extends $pb.GeneratedMessage {
  factory HandHeatCurveSuggestion({
    $core.String? plantId,
    $core.String? suggestionId,
    $0.UserId? technician,
    $core.bool? withdraw,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (suggestionId != null) result.suggestionId = suggestionId;
    if (technician != null) result.technician = technician;
    if (withdraw != null) result.withdraw = withdraw;
    return result;
  }

  HandHeatCurveSuggestion._();

  factory HandHeatCurveSuggestion.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory HandHeatCurveSuggestion.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HandHeatCurveSuggestion',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..aOS(2, _omitFieldNames ? '' : 'suggestionId')
    ..aOM<$0.UserId>(3, _omitFieldNames ? '' : 'technician',
        subBuilder: $0.UserId.create)
    ..aOB(4, _omitFieldNames ? '' : 'withdraw')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HandHeatCurveSuggestion clone() =>
      HandHeatCurveSuggestion()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HandHeatCurveSuggestion copyWith(
          void Function(HandHeatCurveSuggestion) updates) =>
      super.copyWith((message) => updates(message as HandHeatCurveSuggestion))
          as HandHeatCurveSuggestion;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static HandHeatCurveSuggestion create() => HandHeatCurveSuggestion._();
  @$core.override
  HandHeatCurveSuggestion createEmptyInstance() => create();
  static $pb.PbList<HandHeatCurveSuggestion> createRepeated() =>
      $pb.PbList<HandHeatCurveSuggestion>();
  @$core.pragma('dart2js:noInline')
  static HandHeatCurveSuggestion getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HandHeatCurveSuggestion>(create);
  static HandHeatCurveSuggestion? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  /// The suggestion handed, as the view gave it (heating.v1.HeatCurveSuggestion.suggestion_id).
  @$pb.TagNumber(2)
  $core.String get suggestionId => $_getSZ(1);
  @$pb.TagNumber(2)
  set suggestionId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSuggestionId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSuggestionId() => $_clearField(2);

  /// The technician it is handed to. Ignored with withdraw.
  @$pb.TagNumber(3)
  $0.UserId get technician => $_getN(2);
  @$pb.TagNumber(3)
  set technician($0.UserId value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTechnician() => $_has(2);
  @$pb.TagNumber(3)
  void clearTechnician() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.UserId ensureTechnician() => $_ensure(2);

  /// Withdraws the hand-over: the suggestion is handed to no one.
  @$pb.TagNumber(4)
  $core.bool get withdraw => $_getBF(3);
  @$pb.TagNumber(4)
  set withdraw($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWithdraw() => $_has(3);
  @$pb.TagNumber(4)
  void clearWithdraw() => $_clearField(4);
}

/// Asks for a nonce to link one home's account at a third-party service
/// (accountlink.v1.AccountLinkNonce). Only a household admin of the home
/// (access.v1.MEMBERSHIP_RELATION_HOUSEHOLD_ADMIN) is issued one; anyone else is refused as
/// NOT_ENTITLED, as is a home the caller cannot reach. A service this gateway does not
/// support is refused as INVALID_REQUEST. A gateway that cannot hold linked accounts right now
/// — its key for sealing them is missing or is not the one its stored links were sealed with —
/// refuses as UNAVAILABLE with metadata {"reason": "account_links_off"}; nothing is linked until
/// that is put right on the gateway.
class RequestAccountLinkNonce extends $pb.GeneratedMessage {
  factory RequestAccountLinkNonce({
    $0.SpaceId? homeId,
    $15.LinkedService? service,
  }) {
    final result = create();
    if (homeId != null) result.homeId = homeId;
    if (service != null) result.service = service;
    return result;
  }

  RequestAccountLinkNonce._();

  factory RequestAccountLinkNonce.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestAccountLinkNonce.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestAccountLinkNonce',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'homeId',
        subBuilder: $0.SpaceId.create)
    ..e<$15.LinkedService>(
        2, _omitFieldNames ? '' : 'service', $pb.PbFieldType.OE,
        defaultOrMaker: $15.LinkedService.LINKED_SERVICE_UNSPECIFIED,
        valueOf: $15.LinkedService.valueOf,
        enumValues: $15.LinkedService.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestAccountLinkNonce clone() =>
      RequestAccountLinkNonce()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestAccountLinkNonce copyWith(
          void Function(RequestAccountLinkNonce) updates) =>
      super.copyWith((message) => updates(message as RequestAccountLinkNonce))
          as RequestAccountLinkNonce;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestAccountLinkNonce create() => RequestAccountLinkNonce._();
  @$core.override
  RequestAccountLinkNonce createEmptyInstance() => create();
  static $pb.PbList<RequestAccountLinkNonce> createRepeated() =>
      $pb.PbList<RequestAccountLinkNonce>();
  @$core.pragma('dart2js:noInline')
  static RequestAccountLinkNonce getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestAccountLinkNonce>(create);
  static RequestAccountLinkNonce? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get homeId => $_getN(0);
  @$pb.TagNumber(1)
  set homeId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHomeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearHomeId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureHomeId() => $_ensure(0);

  @$pb.TagNumber(2)
  $15.LinkedService get service => $_getN(1);
  @$pb.TagNumber(2)
  set service($15.LinkedService value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasService() => $_has(1);
  @$pb.TagNumber(2)
  void clearService() => $_clearField(2);
}

/// Lists a home's linked accounts and their status, answered with an AccountLinks. Given to
/// the home's residents, and to the departing household while a vacated handover of the home is
/// pending (household.proto, VACANCY); anyone else is refused as NOT_ENTITLED.
class ListAccountLinks extends $pb.GeneratedMessage {
  factory ListAccountLinks({
    $0.SpaceId? homeId,
  }) {
    final result = create();
    if (homeId != null) result.homeId = homeId;
    return result;
  }

  ListAccountLinks._();

  factory ListAccountLinks.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListAccountLinks.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListAccountLinks',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'homeId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAccountLinks clone() => ListAccountLinks()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListAccountLinks copyWith(void Function(ListAccountLinks) updates) =>
      super.copyWith((message) => updates(message as ListAccountLinks))
          as ListAccountLinks;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListAccountLinks create() => ListAccountLinks._();
  @$core.override
  ListAccountLinks createEmptyInstance() => create();
  static $pb.PbList<ListAccountLinks> createRepeated() =>
      $pb.PbList<ListAccountLinks>();
  @$core.pragma('dart2js:noInline')
  static ListAccountLinks getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListAccountLinks>(create);
  static ListAccountLinks? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get homeId => $_getN(0);
  @$pb.TagNumber(1)
  set homeId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHomeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearHomeId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureHomeId() => $_ensure(0);
}

/// Unlinks a home's account at one service: the gateway reads no more through it and revokes
/// it (accountlink.v1.RevokeToken). A household admin of the home only; anyone else is refused
/// as NOT_ENTITLED. A service with no link is acked all the same. Acked.
class UnlinkAccount extends $pb.GeneratedMessage {
  factory UnlinkAccount({
    $0.SpaceId? homeId,
    $15.LinkedService? service,
  }) {
    final result = create();
    if (homeId != null) result.homeId = homeId;
    if (service != null) result.service = service;
    return result;
  }

  UnlinkAccount._();

  factory UnlinkAccount.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UnlinkAccount.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnlinkAccount',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'homeId',
        subBuilder: $0.SpaceId.create)
    ..e<$15.LinkedService>(
        2, _omitFieldNames ? '' : 'service', $pb.PbFieldType.OE,
        defaultOrMaker: $15.LinkedService.LINKED_SERVICE_UNSPECIFIED,
        valueOf: $15.LinkedService.valueOf,
        enumValues: $15.LinkedService.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnlinkAccount clone() => UnlinkAccount()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnlinkAccount copyWith(void Function(UnlinkAccount) updates) =>
      super.copyWith((message) => updates(message as UnlinkAccount))
          as UnlinkAccount;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UnlinkAccount create() => UnlinkAccount._();
  @$core.override
  UnlinkAccount createEmptyInstance() => create();
  static $pb.PbList<UnlinkAccount> createRepeated() =>
      $pb.PbList<UnlinkAccount>();
  @$core.pragma('dart2js:noInline')
  static UnlinkAccount getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnlinkAccount>(create);
  static UnlinkAccount? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get homeId => $_getN(0);
  @$pb.TagNumber(1)
  set homeId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHomeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearHomeId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureHomeId() => $_ensure(0);

  @$pb.TagNumber(2)
  $15.LinkedService get service => $_getN(1);
  @$pb.TagNumber(2)
  set service($15.LinkedService value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasService() => $_has(1);
  @$pb.TagNumber(2)
  void clearService() => $_clearField(2);
}

/// Lists a space's commissioning (commissioning.v1): for a home, its facts, tests and feature
/// states; for a space outside homes, its facts and the tests on records there. Answered
/// with a CommissioningProfile, filtered as commissioning.v1 says. A home asked by a caller
/// who is not given its commissioning is refused as NOT_ENTITLED.
class ListCommissioning extends $pb.GeneratedMessage {
  factory ListCommissioning({
    $0.SpaceId? spaceId,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    return result;
  }

  ListCommissioning._();

  factory ListCommissioning.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListCommissioning.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCommissioning',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommissioning clone() => ListCommissioning()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommissioning copyWith(void Function(ListCommissioning) updates) =>
      super.copyWith((message) => updates(message as ListCommissioning))
          as ListCommissioning;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListCommissioning create() => ListCommissioning._();
  @$core.override
  ListCommissioning createEmptyInstance() => create();
  static $pb.PbList<ListCommissioning> createRepeated() =>
      $pb.PbList<ListCommissioning>();
  @$core.pragma('dart2js:noInline')
  static ListCommissioning getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCommissioning>(create);
  static ListCommissioning? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);
}

/// Creates a fact (empty fact_id) or replaces one. Answered with the CommissioningRecord as
/// stored. The gateway sets answerer, necessity, feature, topic and provenance, save
/// provenance.evidence, which the caller states. Refused with metadata "reason":
///
///   INVALID_REQUEST
///   "UNKNOWN_KEY"       a key the gateway's catalogue does not hold.
///   "VALUE_TYPE"        a value of another type than the key takes, a value outside the
///                       key's closed list or range or listed twice, unknown false, or no
///                       answer.
///   "SUBJECT"           a record_id that is not a heating record within space_id, or a key
///                       that is not about that kind of space or record.
///   "ANSWERER"          a key the caller's party does not answer.
///   "EVIDENCE"          evidence the caller's party may not give, or less than the key
///                       requires.
///   "TEMPLATE_VERSION"  a new or changed deviates_from naming a template or version the
///                       home's template never was, or set on a home that follows no
///                       template. One carried over unchanged from the stored fact is kept,
///                       even after the home moved to another template.
///
///   FAILED_PRECONDITION
///   "STALE_REVISION"    the fact changed since the revision the request names.
///   "FACT_EXISTS"       a create for a space, record and key that already have a fact;
///                       metadata "fact_id" names it. One answer per key: an answer over
///                       a house fact replaces that fact, and a create over a fact held
///                       but not given is its next revision (commissioning.v1, HOUSE FACTS
///                       AND HOUSEHOLD DATA).
///   "HOUSE_FACT"        a household's "don't know" over a house fact that answers the key.
///   "SET_BY_TEST"       a key only a test sets.
///   "REPORTED"          a key whose value the heat source reports, while the reading
///                       stands (commissioning.v1, PERIODIC INCREASE); metadata "key"
///                       names it.
///
/// A space or record the caller cannot reach, and a fact_id that does not exist, are refused
/// as NOT_ENTITLED with the same metadata.
class PutCommissioningFact extends $pb.GeneratedMessage {
  factory PutCommissioningFact({
    $8.CommissioningFact? fact,
  }) {
    final result = create();
    if (fact != null) result.fact = fact;
    return result;
  }

  PutCommissioningFact._();

  factory PutCommissioningFact.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PutCommissioningFact.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PutCommissioningFact',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$8.CommissioningFact>(1, _omitFieldNames ? '' : 'fact',
        subBuilder: $8.CommissioningFact.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutCommissioningFact clone() =>
      PutCommissioningFact()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutCommissioningFact copyWith(void Function(PutCommissioningFact) updates) =>
      super.copyWith((message) => updates(message as PutCommissioningFact))
          as PutCommissioningFact;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PutCommissioningFact create() => PutCommissioningFact._();
  @$core.override
  PutCommissioningFact createEmptyInstance() => create();
  static $pb.PbList<PutCommissioningFact> createRepeated() =>
      $pb.PbList<PutCommissioningFact>();
  @$core.pragma('dart2js:noInline')
  static PutCommissioningFact getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PutCommissioningFact>(create);
  static PutCommissioningFact? _defaultInstance;

  @$pb.TagNumber(1)
  $8.CommissioningFact get fact => $_getN(0);
  @$pb.TagNumber(1)
  set fact($8.CommissioningFact value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFact() => $_has(0);
  @$pb.TagNumber(1)
  void clearFact() => $_clearField(1);
  @$pb.TagNumber(1)
  $8.CommissioningFact ensureFact() => $_ensure(0);
}

/// Removes a fact by its id, naming the revision it removes; as PutCommissioningFact. A fact
/// set by a test is replaced only by running it again: refused as FAILED_PRECONDITION
/// "SET_BY_TEST". A household removing its answer over a house fact brings the house fact back
/// in force, as the fact's next revision; an installer's removal removes both; a house fact no
/// answer of the household's stands over is not the household's to remove: refused as
/// FAILED_PRECONDITION "HOUSE_FACT" (commissioning.v1, HOUSE FACTS AND HOUSEHOLD DATA). Acked.
class RemoveCommissioningFact extends $pb.GeneratedMessage {
  factory RemoveCommissioningFact({
    $core.String? factId,
    $fixnum.Int64? revision,
  }) {
    final result = create();
    if (factId != null) result.factId = factId;
    if (revision != null) result.revision = revision;
    return result;
  }

  RemoveCommissioningFact._();

  factory RemoveCommissioningFact.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RemoveCommissioningFact.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveCommissioningFact',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'factId')
    ..a<$fixnum.Int64>(
        2, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveCommissioningFact clone() =>
      RemoveCommissioningFact()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveCommissioningFact copyWith(
          void Function(RemoveCommissioningFact) updates) =>
      super.copyWith((message) => updates(message as RemoveCommissioningFact))
          as RemoveCommissioningFact;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RemoveCommissioningFact create() => RemoveCommissioningFact._();
  @$core.override
  RemoveCommissioningFact createEmptyInstance() => create();
  static $pb.PbList<RemoveCommissioningFact> createRepeated() =>
      $pb.PbList<RemoveCommissioningFact>();
  @$core.pragma('dart2js:noInline')
  static RemoveCommissioningFact getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveCommissioningFact>(create);
  static RemoveCommissioningFact? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get factId => $_getSZ(0);
  @$pb.TagNumber(1)
  set factId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearFactId() => $_clearField(1);

  @$pb.TagNumber(2)
  $fixnum.Int64 get revision => $_getI64(1);
  @$pb.TagNumber(2)
  set revision($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasRevision() => $_has(1);
  @$pb.TagNumber(2)
  void clearRevision() => $_clearField(2);
}

/// Creates a house template (empty template_id) or replaces one, naming the version it
/// replaces. From the property owner or the gateway's administrators, reaching the building;
/// anyone else is refused as NOT_ENTITLED. Answered with the CommissioningRecord as stored.
/// Refused as FAILED_PRECONDITION "STALE_REVISION" when the template changed since, as
/// INVALID_REQUEST "UNKNOWN_KEY" or "VALUE_TYPE" as PutCommissioningFact, and as
/// INVALID_REQUEST "EVIDENCE" for a key a template may not answer (commissioning.v1,
/// TEMPLATES); metadata "key" names it.
class PutHouseTemplate extends $pb.GeneratedMessage {
  factory PutHouseTemplate({
    $8.HouseTemplate? template,
  }) {
    final result = create();
    if (template != null) result.template = template;
    return result;
  }

  PutHouseTemplate._();

  factory PutHouseTemplate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PutHouseTemplate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PutHouseTemplate',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$8.HouseTemplate>(1, _omitFieldNames ? '' : 'template',
        subBuilder: $8.HouseTemplate.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutHouseTemplate clone() => PutHouseTemplate()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PutHouseTemplate copyWith(void Function(PutHouseTemplate) updates) =>
      super.copyWith((message) => updates(message as PutHouseTemplate))
          as PutHouseTemplate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PutHouseTemplate create() => PutHouseTemplate._();
  @$core.override
  PutHouseTemplate createEmptyInstance() => create();
  static $pb.PbList<PutHouseTemplate> createRepeated() =>
      $pb.PbList<PutHouseTemplate>();
  @$core.pragma('dart2js:noInline')
  static PutHouseTemplate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PutHouseTemplate>(create);
  static PutHouseTemplate? _defaultInstance;

  @$pb.TagNumber(1)
  $8.HouseTemplate get template => $_getN(0);
  @$pb.TagNumber(1)
  set template($8.HouseTemplate value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTemplate() => $_has(0);
  @$pb.TagNumber(1)
  void clearTemplate() => $_clearField(1);
  @$pb.TagNumber(1)
  $8.HouseTemplate ensureTemplate() => $_ensure(0);
}

/// Says which house template a home follows; an empty template_id, none. From the property
/// owner or the gateway's administrators; anyone else is refused as NOT_ENTITLED. A template
/// of another building is refused as INVALID_REQUEST "TEMPLATE_BUILDING". Deviations recorded
/// against another template stay, naming the version they were recorded against. Acked.
class SetHomeTemplate extends $pb.GeneratedMessage {
  factory SetHomeTemplate({
    $0.SpaceId? homeId,
    $core.String? templateId,
  }) {
    final result = create();
    if (homeId != null) result.homeId = homeId;
    if (templateId != null) result.templateId = templateId;
    return result;
  }

  SetHomeTemplate._();

  factory SetHomeTemplate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetHomeTemplate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetHomeTemplate',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'homeId',
        subBuilder: $0.SpaceId.create)
    ..aOS(2, _omitFieldNames ? '' : 'templateId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetHomeTemplate clone() => SetHomeTemplate()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetHomeTemplate copyWith(void Function(SetHomeTemplate) updates) =>
      super.copyWith((message) => updates(message as SetHomeTemplate))
          as SetHomeTemplate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetHomeTemplate create() => SetHomeTemplate._();
  @$core.override
  SetHomeTemplate createEmptyInstance() => create();
  static $pb.PbList<SetHomeTemplate> createRepeated() =>
      $pb.PbList<SetHomeTemplate>();
  @$core.pragma('dart2js:noInline')
  static SetHomeTemplate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetHomeTemplate>(create);
  static SetHomeTemplate? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get homeId => $_getN(0);
  @$pb.TagNumber(1)
  set homeId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHomeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearHomeId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureHomeId() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.String get templateId => $_getSZ(1);
  @$pb.TagNumber(2)
  set templateId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasTemplateId() => $_has(1);
  @$pb.TagNumber(2)
  void clearTemplateId() => $_clearField(2);
}

/// Starts a commissioning test (commissioning.v1.TestKind) on a heating record, answered with
/// the CommissioningRecord of the test, RUNNING. Its changes of state, the start included,
/// are pushed (GatewayMessage.commissioning_test), save the start to the session that
/// started it, which has it as the reply. Run by whoever may bind the outputs it drives
/// (heating.v1); PUMP_ALL_ZONES_OFF by an installer under a commissioning grant only. Refused
/// with metadata "reason":
///
///   INVALID_REQUEST
///   "TEST_SUBJECT"      a kind that does not run on that record; for OUTPUT_LEASE and
///                       OUTPUT_HOLD a binding field that is empty or not a bound output of it,
///                       and for OUTPUT_HOLD one that is neither "add_on_heater_block" nor
///                       "hot_water_block"; for the other kinds, a binding field that is not
///                       empty.
///   "HOLD_MINUTES"      OUTPUT_HOLD with hold_minutes not a whole number of quarter hours, or
///                       fewer or more than the gateway allows on that input: metadata
///                       "min_minutes" and "max_minutes" say what it allows, which a client words
///                       rather than a number of its own. Also hold_minutes set for another kind,
///                       without them.
///
///   FAILED_PRECONDITION
///   "TEST_RUNNING"      a test already drives one of its outputs; for OUTPUT_HOLD also a test on
///                       another output of the device, or another output hold on the plant; and for
///                       any other kind an output hold on an output of the device.
///   "SG_READY_ORDER"    OUTPUT_LEASE on one SG Ready input while a running test drives the
///                       other input of the same plant, in either order: both held away from
///                       rest is a state of the heat pump no test asks for. metadata "field"
///                       names the input the running test drives.
///   "LAST_HEATING_ZONE" OUTPUT_LEASE or ZONE_EFFECT on a floor zone's output that would leave
///                       its circuit no zone heating: the zone is the circuit's only one, or
///                       every other zone of the circuit has its output driven by a running
///                       test. A zone with no bound output counts as heating. Not refused once
///                       the circuit's "floor.pump_tolerates_all_zones_off" is true
///                       (commissioning.v1). metadata "record_id" names the zone.
///   "ZONES_SWITCHING_ON" OUTPUT_LEASE or ZONE_EFFECT on a floor zone while the circuit's
///                       zones driven by running or starting tests of those kinds already
///                       number its "floor.max_zones_switching_on" (commissioning.v1): their
///                       leases would end together and their actuators open at once.
///                       metadata "record_id" names the circuit.
///   "NEEDS_PASS"        ZONE_EFFECT, PUMP_ALL_ZONES_OFF or OUTPUT_HOLD on outputs without a
///                       current OUTPUT_LEASE pass; metadata "record_id" names one.
///   "OUTPUT_NOT_LEASED" an output its producer does not state as leased, with a lapse value
///                       at rest (heating.v1), so no test could leave it at rest.
///   "READ_LATENCY"      OUTPUT_LEASE on an output whose producer does not state its reads
///                       REAL_TIME: a pass judged against a guessed latency is none.
///   "LEASE_BOUNDS"      OUTPUT_LEASE on an output whose lease bounds admit no lease of 60
///                       seconds to 5 minutes, so the test could not end by its ends_at; or
///                       OUTPUT_HOLD on one that cannot be held on leases as short as
///                       commissioning.v1 OUTPUT HOLDS asks, one that renews none among them.
///
///   FAILED_PRECONDITION, for OUTPUT_HOLD alone (commissioning.v1 OUTPUT HOLDS). Judged after the
///   reasons above, in this order, the first that holds: how the plant is set up, what ran on it,
///   the heat source, and last what is read of the homes at that moment. A caller is told the first
///   of them that they may be told, and "HOLD_NOT_NOW" only where there is none: a cause not told
///   never hides one that is, which would otherwise come and go with it.
///   "HOLD_NEEDS_ANSWER" a fact it is bounded by is not answered with a value, whatever its
///                       "Unknown" says: metadata "key" names the first of
///                       "hot_water.heated_by_heat_source", where the heat source reports no tank
///                       and none is known by hot_water_block, "plant.own_price_function",
///                       "plant.max_block_minutes" and, for hot_water_block or a plant with a tank,
///                       "hot_water.block_floor_centidegrees" and what is not known of the periodic
///                       increase: "hot_water.periodic_increase", its "_interval_days" and
///                       "_start_minute".
///   "HOLD_OVER_CAP"     hold_minutes above "plant.max_block_minutes": metadata "max_minutes", that
///                       cap rounded down to whole quarter hours.
///   "HOLD_OWN_PRICE_FUNCTION" the heat source's own price function is answered on.
///   "HOLD_ONLY_HEAT"    the add-on heater is the plant's only heat, by the kind of its heat source.
///   "HOLD_NOTICE"       an installer asks for one in a home, and the gateway has no connection to
///                       send the notice that it started (reporting.v1
///                       NOTICE_KIND_OUTPUT_HOLD_STARTED), without which none starts. It speaks of
///                       the connection alone, never of whom the notice is for. The connection is
///                       judged here; where only the sending fails, after all else was judged, this
///                       is the answer until the gateway has had its connection again, and nothing
///                       below is judged meanwhile. So asking again and again, told to nobody,
///                       shows nothing of the home.
///   "HOLD_RESTING"      the input rests after its last hold or LIVE block, or the output of one is
///                       not yet seen at rest; or its blocks are held off by a release; or a LIVE
///                       block is under way that together with the hold would pass
///                       "plant.max_block_minutes"; or, for hot_water_block, sg_ready_block is held
///                       or rests.
///                       Where the output of an earlier hold is not yet seen at rest, metadata
///                       "field" names its input and "state" is "not_seen_at_rest": the relay is to
///                       be checked on site. To an installer in a home, only where the hold is one
///                       they are given.
///   "HOLD_DAY_FULL"     as many holds and LIVE blocks as a day allows have run, counted as
///                       commissioning.v1 OUTPUT HOLDS says.
///   "HOLD_ALARM"        the heat source has an alarm, or had one in the last two hours.
///   "HOLD_READING_MISSING" a reading that guards it is not there: metadata "reading" names the first
///                       of "alarm_active", "compressor_state", "hot_water_top_centidegrees"
///                       (device.v1.HeatSourceReadings), "room_temperature", "producing" and
///                       "hot_water_usual_stop", and "state" is "never" where the plant has not
///                       reported it, "not_heard" where it has. Judged last, with the tank, and so
///                       "HOLD_NOT_NOW" to whoever is not told what is read of the homes:
///                       "room_temperature" "not_heard" (no room is heard with a target in force),
///                       "producing" "not_heard" and "hot_water_usual_stop". "producing"
///                       (device.v1.HeatSourceReadings) is about whether the tank is being charged,
///                       while the day the increase runs on is not known. "not_heard": not known
///                       yet. It takes two hours without a charge after the gateway starts or the
///                       reading was away, also where the heat source says what it produces, so it
///                       does not mean that the heat source is silent now. "never": the heat source
///                       reports neither what it produces nor "hot_water_charging_centidegrees", so
///                       it cannot be told; this is told to every caller, and judged after the
///                       periodic increase's schedule. "hot_water_usual_stop": how hot a usual
///                       charge leaves the tank is neither reported nor learnt yet. A plant that has
///                       a tank its heat source has never reported a temperature of misses
///                       "hot_water_top_centidegrees" as "never". That is judged straight after
///                       "hot_water.heated_by_heat_source" and before the other keys of
///                       HOLD_NEEDS_ANSWER, so that nothing is asked in vain, and is told to every
///                       caller. A client that does not know a name says that a reading is missing.
///   "HOLD_PERIODIC_INCREASE" the heat source's periodic increase falls, by its schedule, within the
///                       hold or the two hours after it, or its hours are kept clear as the day it
///                       runs on is not known. Judged last of all, with the tank: an increase that
///                       was due and is not yet seen done; a tank hotter than a usual charge leaves
///                       it, whatever the schedule says; and while the day the increase runs on is
///                       not known, a charge that may be it, and for hot_water_block any charge of
///                       the tank, whenever it began. A charge that has rested for less than two
///                       hours still counts.
///   "HOLD_COMPRESSOR"   the compressor is blocked, or, for the add-on heater, stopped, or the heat
///                       source is set to run on its add-on heat alone; or, for the hot water, the
///                       compressor started less than 6 minutes ago.
///   "HOLD_ROOM_COLD"    for the add-on heater, a room the plant heats is already under its target:
///                       metadata "room_id" names it to a resident of the home alone.
///   "HOLD_TANK_LOW"     the tank is not far enough above its floor.
///   "HOLD_NOT_NOW"      a cause not told to this caller. To an installer in a home, and to anyone
///                       for a plant outside homes that fewer than three homes share:
///                       HOLD_COMPRESSOR, HOLD_ROOM_COLD, HOLD_TANK_LOW, HOLD_READING_MISSING for
///                       "producing" and "room_temperature" where they are "not_heard" and for
///                       "hot_water_usual_stop", and HOLD_PERIODIC_INCREASE save where it is near by
///                       its schedule. To an installer in a home also HOLD_RESTING, save for the
///                       rest of a hold they are given; and HOLD_DAY_FULL, save where holds they are
///                       given fill the day alone.
///
/// A client words a "HOLD_" reason it does not know as "can't start now". A gateway that predates
/// OUTPUT_HOLD refuses the kind as INVALID_REQUEST "TEST_SUBJECT" on either input.
///
/// A record the caller cannot reach is refused as NOT_ENTITLED.
class RunCommissioningTest extends $pb.GeneratedMessage {
  factory RunCommissioningTest({
    $8.TestKind? kind,
    $8.BindingRef? binding,
    $core.int? holdMinutes,
  }) {
    final result = create();
    if (kind != null) result.kind = kind;
    if (binding != null) result.binding = binding;
    if (holdMinutes != null) result.holdMinutes = holdMinutes;
    return result;
  }

  RunCommissioningTest._();

  factory RunCommissioningTest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RunCommissioningTest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RunCommissioningTest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..e<$8.TestKind>(1, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker: $8.TestKind.TEST_KIND_UNSPECIFIED,
        valueOf: $8.TestKind.valueOf,
        enumValues: $8.TestKind.values)
    ..aOM<$8.BindingRef>(4, _omitFieldNames ? '' : 'binding',
        subBuilder: $8.BindingRef.create)
    ..a<$core.int>(5, _omitFieldNames ? '' : 'holdMinutes', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RunCommissioningTest clone() =>
      RunCommissioningTest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RunCommissioningTest copyWith(void Function(RunCommissioningTest) updates) =>
      super.copyWith((message) => updates(message as RunCommissioningTest))
          as RunCommissioningTest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RunCommissioningTest create() => RunCommissioningTest._();
  @$core.override
  RunCommissioningTest createEmptyInstance() => create();
  static $pb.PbList<RunCommissioningTest> createRepeated() =>
      $pb.PbList<RunCommissioningTest>();
  @$core.pragma('dart2js:noInline')
  static RunCommissioningTest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RunCommissioningTest>(create);
  static RunCommissioningTest? _defaultInstance;

  @$pb.TagNumber(1)
  $8.TestKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind($8.TestKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  /// binding.field for OUTPUT_LEASE and OUTPUT_HOLD only.
  @$pb.TagNumber(4)
  $8.BindingRef get binding => $_getN(1);
  @$pb.TagNumber(4)
  set binding($8.BindingRef value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasBinding() => $_has(1);
  @$pb.TagNumber(4)
  void clearBinding() => $_clearField(4);
  @$pb.TagNumber(4)
  $8.BindingRef ensureBinding() => $_ensure(1);

  /// For OUTPUT_HOLD, how long to hold: in whole quarter hours, at least 15, or the more that
  /// hot_water_block may need, and at most what the gateway allows ("HOLD_MINUTES"). 0 for every
  /// other kind.
  @$pb.TagNumber(5)
  $core.int get holdMinutes => $_getIZ(2);
  @$pb.TagNumber(5)
  set holdMinutes($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(5)
  $core.bool hasHoldMinutes() => $_has(2);
  @$pb.TagNumber(5)
  void clearHoldMinutes() => $_clearField(5);
}

/// Ends a running test. verdict ABORTED stops any test, from whoever started it or may run
/// it, and an OUTPUT_HOLD also from any resident of the home, or, for a plant outside homes, a
/// technician who reaches its space; PASSED or FAILED concludes a PUMP_ALL_ZONES_OFF test, from
/// an installer under a commissioning grant only, until the test's conclude_by. Any other
/// verdict, or PASSED or FAILED on another kind, is refused as INVALID_REQUEST "VERDICT". Its
/// outputs return to their normal control at once, floor zones switching on no faster than
/// "floor.max_zones_switching_on" allows. Answered with the CommissioningRecord of the test, or
/// acked to a caller who may stop it but is not given the test. A test that has ended is refused
/// as FAILED_PRECONDITION "TEST_ENDED".
class ConcludeCommissioningTest extends $pb.GeneratedMessage {
  factory ConcludeCommissioningTest({
    $core.String? testId,
    $8.TestState? verdict,
  }) {
    final result = create();
    if (testId != null) result.testId = testId;
    if (verdict != null) result.verdict = verdict;
    return result;
  }

  ConcludeCommissioningTest._();

  factory ConcludeCommissioningTest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ConcludeCommissioningTest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConcludeCommissioningTest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'testId')
    ..e<$8.TestState>(2, _omitFieldNames ? '' : 'verdict', $pb.PbFieldType.OE,
        defaultOrMaker: $8.TestState.TEST_STATE_UNSPECIFIED,
        valueOf: $8.TestState.valueOf,
        enumValues: $8.TestState.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConcludeCommissioningTest clone() =>
      ConcludeCommissioningTest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConcludeCommissioningTest copyWith(
          void Function(ConcludeCommissioningTest) updates) =>
      super.copyWith((message) => updates(message as ConcludeCommissioningTest))
          as ConcludeCommissioningTest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ConcludeCommissioningTest create() => ConcludeCommissioningTest._();
  @$core.override
  ConcludeCommissioningTest createEmptyInstance() => create();
  static $pb.PbList<ConcludeCommissioningTest> createRepeated() =>
      $pb.PbList<ConcludeCommissioningTest>();
  @$core.pragma('dart2js:noInline')
  static ConcludeCommissioningTest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConcludeCommissioningTest>(create);
  static ConcludeCommissioningTest? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get testId => $_getSZ(0);
  @$pb.TagNumber(1)
  set testId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $8.TestState get verdict => $_getN(1);
  @$pb.TagNumber(2)
  set verdict($8.TestState value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasVerdict() => $_has(1);
  @$pb.TagNumber(2)
  void clearVerdict() => $_clearField(2);
}

/// Lists whether each home under a space is set up (commissioning.v1.HomeSetup): unset
/// root_space_id, every home the caller reaches. For the property owner and the gateway's
/// administrators, and for a household admin for its own homes alone: unset root_space_id,
/// the homes it administers; a root that is not one of them, or holds others, is refused as
/// NOT_ENTITLED, as anyone else is. Answered with a HomeSetups; rooms_with_questions only on the
/// caller's own homes, fit_question_open on every home listed.
class ListHomeSetups extends $pb.GeneratedMessage {
  factory ListHomeSetups({
    $0.SpaceId? rootSpaceId,
  }) {
    final result = create();
    if (rootSpaceId != null) result.rootSpaceId = rootSpaceId;
    return result;
  }

  ListHomeSetups._();

  factory ListHomeSetups.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListHomeSetups.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListHomeSetups',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'rootSpaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHomeSetups clone() => ListHomeSetups()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListHomeSetups copyWith(void Function(ListHomeSetups) updates) =>
      super.copyWith((message) => updates(message as ListHomeSetups))
          as ListHomeSetups;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListHomeSetups create() => ListHomeSetups._();
  @$core.override
  ListHomeSetups createEmptyInstance() => create();
  static $pb.PbList<ListHomeSetups> createRepeated() =>
      $pb.PbList<ListHomeSetups>();
  @$core.pragma('dart2js:noInline')
  static ListHomeSetups getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListHomeSetups>(create);
  static ListHomeSetups? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get rootSpaceId => $_getN(0);
  @$pb.TagNumber(1)
  set rootSpaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRootSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRootSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureRootSpaceId() => $_ensure(0);
}

/// Asks for a commissioning grant on one space (commissioning.v1, GRANTS), answered with the
/// CommissioningGrant, REQUESTED. From a caller holding ROLE_TECHNICIAN who reaches the space;
/// anyone else, and a space they do not reach, is refused as NOT_ENTITLED. A room in a home is
/// INVALID_REQUEST with metadata {"reason": "grant_space"}: a home is granted whole. Asking
/// again while one of the caller's is requested or granted on the space answers that one.
///
/// Accepted on any home the caller reaches, whether or not anyone could answer it: it lapses
/// unanswered where nobody does, so the answer tells the installer nothing of whether anyone
/// lives there. A caller who lives in the home is refused as FAILED_PRECONDITION with metadata
/// {"reason": "installer_lives_here"}, which tells them nothing they do not know.
class RequestCommissioningGrant extends $pb.GeneratedMessage {
  factory RequestCommissioningGrant({
    $0.SpaceId? spaceId,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    return result;
  }

  RequestCommissioningGrant._();

  factory RequestCommissioningGrant.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RequestCommissioningGrant.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RequestCommissioningGrant',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestCommissioningGrant clone() =>
      RequestCommissioningGrant()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RequestCommissioningGrant copyWith(
          void Function(RequestCommissioningGrant) updates) =>
      super.copyWith((message) => updates(message as RequestCommissioningGrant))
          as RequestCommissioningGrant;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RequestCommissioningGrant create() => RequestCommissioningGrant._();
  @$core.override
  RequestCommissioningGrant createEmptyInstance() => create();
  static $pb.PbList<RequestCommissioningGrant> createRepeated() =>
      $pb.PbList<RequestCommissioningGrant>();
  @$core.pragma('dart2js:noInline')
  static RequestCommissioningGrant getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RequestCommissioningGrant>(create);
  static RequestCommissioningGrant? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get spaceId => $_getN(0);
  @$pb.TagNumber(1)
  set spaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureSpaceId() => $_ensure(0);
}

/// Answers a requested commissioning grant, answered with the CommissioningGrant as stored when
/// granted, and with ManagementAck when declined, which ends it. From a household admin of the
/// home, or for a space outside homes or an empty home (household.proto, EMPTY HOME) the
/// property owner or a gateway administrator who reaches it; anyone else, and a grant_id that is
/// not requested on a space the caller may answer for, is refused as NOT_ENTITLED, so that no
/// grant id can be probed. So is a grant that names the caller as its installer, whoever they
/// are (commissioning.v1, GRANTS).
///
/// Granting needs ends_at after starts_at, no more than 14 days after it, and starts_at no
/// later than 30 days from now; otherwise INVALID_REQUEST with metadata
/// {"reason": "grant_period"}. An answered grant is not answered again: to change its time,
/// end it and let the installer ask anew.
class AnswerCommissioningGrant extends $pb.GeneratedMessage {
  factory AnswerCommissioningGrant({
    $core.String? grantId,
    $core.bool? accept,
    $2.Timestamp? startsAt,
    $2.Timestamp? endsAt,
  }) {
    final result = create();
    if (grantId != null) result.grantId = grantId;
    if (accept != null) result.accept = accept;
    if (startsAt != null) result.startsAt = startsAt;
    if (endsAt != null) result.endsAt = endsAt;
    return result;
  }

  AnswerCommissioningGrant._();

  factory AnswerCommissioningGrant.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AnswerCommissioningGrant.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnswerCommissioningGrant',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'grantId')
    ..aOB(2, _omitFieldNames ? '' : 'accept')
    ..aOM<$2.Timestamp>(3, _omitFieldNames ? '' : 'startsAt',
        subBuilder: $2.Timestamp.create)
    ..aOM<$2.Timestamp>(4, _omitFieldNames ? '' : 'endsAt',
        subBuilder: $2.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnswerCommissioningGrant clone() =>
      AnswerCommissioningGrant()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnswerCommissioningGrant copyWith(
          void Function(AnswerCommissioningGrant) updates) =>
      super.copyWith((message) => updates(message as AnswerCommissioningGrant))
          as AnswerCommissioningGrant;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AnswerCommissioningGrant create() => AnswerCommissioningGrant._();
  @$core.override
  AnswerCommissioningGrant createEmptyInstance() => create();
  static $pb.PbList<AnswerCommissioningGrant> createRepeated() =>
      $pb.PbList<AnswerCommissioningGrant>();
  @$core.pragma('dart2js:noInline')
  static AnswerCommissioningGrant getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AnswerCommissioningGrant>(create);
  static AnswerCommissioningGrant? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get grantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set grantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGrantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearGrantId() => $_clearField(1);

  /// true grants; false declines.
  @$pb.TagNumber(2)
  $core.bool get accept => $_getBF(1);
  @$pb.TagNumber(2)
  set accept($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccept() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccept() => $_clearField(2);

  /// When it is active. Unset starts_at: now. Ignored when declining.
  @$pb.TagNumber(3)
  $2.Timestamp get startsAt => $_getN(2);
  @$pb.TagNumber(3)
  set startsAt($2.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasStartsAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearStartsAt() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.Timestamp ensureStartsAt() => $_ensure(2);

  @$pb.TagNumber(4)
  $2.Timestamp get endsAt => $_getN(3);
  @$pb.TagNumber(4)
  set endsAt($2.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasEndsAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearEndsAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $2.Timestamp ensureEndsAt() => $_ensure(3);
}

/// Ends a commissioning grant at once, requested or granted. Answered with ManagementAck. From
/// the installer it names, from whoever may answer it, and from nobody else: anyone else, and a
/// grant_id they are not listed, is refused as NOT_ENTITLED.
class EndCommissioningGrant extends $pb.GeneratedMessage {
  factory EndCommissioningGrant({
    $core.String? grantId,
  }) {
    final result = create();
    if (grantId != null) result.grantId = grantId;
    return result;
  }

  EndCommissioningGrant._();

  factory EndCommissioningGrant.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory EndCommissioningGrant.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EndCommissioningGrant',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'grantId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EndCommissioningGrant clone() =>
      EndCommissioningGrant()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EndCommissioningGrant copyWith(
          void Function(EndCommissioningGrant) updates) =>
      super.copyWith((message) => updates(message as EndCommissioningGrant))
          as EndCommissioningGrant;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EndCommissioningGrant create() => EndCommissioningGrant._();
  @$core.override
  EndCommissioningGrant createEmptyInstance() => create();
  static $pb.PbList<EndCommissioningGrant> createRepeated() =>
      $pb.PbList<EndCommissioningGrant>();
  @$core.pragma('dart2js:noInline')
  static EndCommissioningGrant getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EndCommissioningGrant>(create);
  static EndCommissioningGrant? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get grantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set grantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGrantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearGrantId() => $_clearField(1);
}

/// Lists the commissioning grants that have not ended on a space and those below it, answered
/// with CommissioningGrants: a home's to its residents, and an empty home's (household.proto,
/// EMPTY HOME) to the property owner and the gateway administrators who reach it, as one on a
/// space outside homes is; to an installer, their own.
/// Unset root_space_id lists every one the caller may be listed. Anyone may ask; nobody is
/// refused, and a caller listed none gets none.
class ListCommissioningGrants extends $pb.GeneratedMessage {
  factory ListCommissioningGrants({
    $0.SpaceId? rootSpaceId,
  }) {
    final result = create();
    if (rootSpaceId != null) result.rootSpaceId = rootSpaceId;
    return result;
  }

  ListCommissioningGrants._();

  factory ListCommissioningGrants.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListCommissioningGrants.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListCommissioningGrants',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'rootSpaceId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommissioningGrants clone() =>
      ListCommissioningGrants()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListCommissioningGrants copyWith(
          void Function(ListCommissioningGrants) updates) =>
      super.copyWith((message) => updates(message as ListCommissioningGrants))
          as ListCommissioningGrants;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListCommissioningGrants create() => ListCommissioningGrants._();
  @$core.override
  ListCommissioningGrants createEmptyInstance() => create();
  static $pb.PbList<ListCommissioningGrants> createRepeated() =>
      $pb.PbList<ListCommissioningGrants>();
  @$core.pragma('dart2js:noInline')
  static ListCommissioningGrants getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ListCommissioningGrants>(create);
  static ListCommissioningGrants? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get rootSpaceId => $_getN(0);
  @$pb.TagNumber(1)
  set rootSpaceId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasRootSpaceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRootSpaceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureRootSpaceId() => $_ensure(0);
}

/// Sets who owns one of the building's own devices as an asset (common.v1.AssetOwner), and
/// with it whether a room's outer limits can bind the device (climate.v1.OuterRoomLimits), and
/// nobody's access. Answered with ManagementAck. From the property owner or a gateway
/// administrator who reaches the device; anyone else is refused as NOT_ENTITLED. Unset
/// asset_owner clears it, as does one with neither owner set.
///
/// Refused as INVALID_REQUEST with metadata "reason":
///   "owned_by_resident"  a device a person owns outright (common.v1.DeviceOwnershipType
///                        RESIDENT), which has no asset owner.
///   "asset_owner"        owner_organisation false, or a household_home_id that is not an
///                        apartment.
///
/// A household's asset keeps naming its home if the home's space is changed or deleted, until
/// it is set again: who owns what after a home is split or merged is decided here, not by the
/// change.
class SetAssetOwner extends $pb.GeneratedMessage {
  factory SetAssetOwner({
    $0.DeviceId? deviceId,
    $10.AssetOwner? assetOwner,
  }) {
    final result = create();
    if (deviceId != null) result.deviceId = deviceId;
    if (assetOwner != null) result.assetOwner = assetOwner;
    return result;
  }

  SetAssetOwner._();

  factory SetAssetOwner.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetAssetOwner.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetAssetOwner',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.DeviceId>(1, _omitFieldNames ? '' : 'deviceId',
        subBuilder: $0.DeviceId.create)
    ..aOM<$10.AssetOwner>(2, _omitFieldNames ? '' : 'assetOwner',
        subBuilder: $10.AssetOwner.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetAssetOwner clone() => SetAssetOwner()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetAssetOwner copyWith(void Function(SetAssetOwner) updates) =>
      super.copyWith((message) => updates(message as SetAssetOwner))
          as SetAssetOwner;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetAssetOwner create() => SetAssetOwner._();
  @$core.override
  SetAssetOwner createEmptyInstance() => create();
  static $pb.PbList<SetAssetOwner> createRepeated() =>
      $pb.PbList<SetAssetOwner>();
  @$core.pragma('dart2js:noInline')
  static SetAssetOwner getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetAssetOwner>(create);
  static SetAssetOwner? _defaultInstance;

  @$pb.TagNumber(1)
  $0.DeviceId get deviceId => $_getN(0);
  @$pb.TagNumber(1)
  set deviceId($0.DeviceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasDeviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearDeviceId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.DeviceId ensureDeviceId() => $_ensure(0);

  @$pb.TagNumber(2)
  $10.AssetOwner get assetOwner => $_getN(1);
  @$pb.TagNumber(2)
  set assetOwner($10.AssetOwner value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasAssetOwner() => $_has(1);
  @$pb.TagNumber(2)
  void clearAssetOwner() => $_clearField(2);
  @$pb.TagNumber(2)
  $10.AssetOwner ensureAssetOwner() => $_ensure(1);
}

/// Reads the gateway's settings. Answered as GatewaySettings. From a holder of
/// access.v1.ROLE_GATEWAY_ADMIN only; anyone else is refused as NOT_ENTITLED.
class GetGatewaySettings extends $pb.GeneratedMessage {
  factory GetGatewaySettings() => create();

  GetGatewaySettings._();

  factory GetGatewaySettings.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetGatewaySettings.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetGatewaySettings',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGatewaySettings clone() => GetGatewaySettings()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetGatewaySettings copyWith(void Function(GetGatewaySettings) updates) =>
      super.copyWith((message) => updates(message as GetGatewaySettings))
          as GetGatewaySettings;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetGatewaySettings create() => GetGatewaySettings._();
  @$core.override
  GetGatewaySettings createEmptyInstance() => create();
  static $pb.PbList<GetGatewaySettings> createRepeated() =>
      $pb.PbList<GetGatewaySettings>();
  @$core.pragma('dart2js:noInline')
  static GetGatewaySettings getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetGatewaySettings>(create);
  static GetGatewaySettings? _defaultInstance;
}

/// Sets, changes or clears the language the gateway asks makers' texts in
/// (GatewaySettings.maker_text_language). Answered as GatewaySettings, as they now stand. From a
/// holder of access.v1.ROLE_GATEWAY_ADMIN only; anyone else is refused as NOT_ENTITLED.
///
/// A language that is not a well-formed BCP 47 tag, is longer than 35 characters, or holds
/// anything but ASCII letters, digits and hyphens, is refused as INVALID_REQUEST with metadata
/// {"reason": "language"}, changing nothing. A gateway keeps a tag in its canonical case
/// ("sv-se" is kept as "sv-SE"). A change reaches the connectors at once
/// (connector.v1.CredentialsUpdate.maker_text_language), for every link they hold.
class SetMakerTextLanguage extends $pb.GeneratedMessage {
  factory SetMakerTextLanguage({
    $core.String? language,
  }) {
    final result = create();
    if (language != null) result.language = language;
    return result;
  }

  SetMakerTextLanguage._();

  factory SetMakerTextLanguage.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetMakerTextLanguage.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetMakerTextLanguage',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'language')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMakerTextLanguage clone() =>
      SetMakerTextLanguage()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetMakerTextLanguage copyWith(void Function(SetMakerTextLanguage) updates) =>
      super.copyWith((message) => updates(message as SetMakerTextLanguage))
          as SetMakerTextLanguage;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetMakerTextLanguage create() => SetMakerTextLanguage._();
  @$core.override
  SetMakerTextLanguage createEmptyInstance() => create();
  static $pb.PbList<SetMakerTextLanguage> createRepeated() =>
      $pb.PbList<SetMakerTextLanguage>();
  @$core.pragma('dart2js:noInline')
  static SetMakerTextLanguage getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetMakerTextLanguage>(create);
  static SetMakerTextLanguage? _defaultInstance;

  /// The tag, such as "sv-SE". Empty clears it, as GatewaySettings.maker_text_language says.
  @$pb.TagNumber(1)
  $core.String get language => $_getSZ(0);
  @$pb.TagNumber(1)
  set language($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLanguage() => $_has(0);
  @$pb.TagNumber(1)
  void clearLanguage() => $_clearField(1);
}

/// The gateway's settings.
class GatewaySettings extends $pb.GeneratedMessage {
  factory GatewaySettings({
    $core.String? makerTextLanguage,
  }) {
    final result = create();
    if (makerTextLanguage != null) result.makerTextLanguage = makerTextLanguage;
    return result;
  }

  GatewaySettings._();

  factory GatewaySettings.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GatewaySettings.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GatewaySettings',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'makerTextLanguage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GatewaySettings clone() => GatewaySettings()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GatewaySettings copyWith(void Function(GatewaySettings) updates) =>
      super.copyWith((message) => updates(message as GatewaySettings))
          as GatewaySettings;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GatewaySettings create() => GatewaySettings._();
  @$core.override
  GatewaySettings createEmptyInstance() => create();
  static $pb.PbList<GatewaySettings> createRepeated() =>
      $pb.PbList<GatewaySettings>();
  @$core.pragma('dart2js:noInline')
  static GatewaySettings getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GatewaySettings>(create);
  static GatewaySettings? _defaultInstance;

  /// The language the gateway asks makers' texts in (such as
  /// device.v1.HeatSourceReadings.alarm_header), as a BCP 47 tag in its canonical case. Both
  /// the household and service read the maker's texts in it; a client cannot translate them.
  /// Empty: none is set, and they are asked for in "en-GB".
  @$pb.TagNumber(1)
  $core.String get makerTextLanguage => $_getSZ(0);
  @$pb.TagNumber(1)
  set makerTextLanguage($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMakerTextLanguage() => $_has(0);
  @$pb.TagNumber(1)
  void clearMakerTextLanguage() => $_clearField(1);
}

/// Reads a home's floor backup holds (heating.v1 FLOOR BACKUP HOLDS), answered with
/// heating.v1.FloorBackupHolds. Only those heating.v1 FLOOR BACKUP HOLDS (WHO SEES IT) names: the
/// home's household admins, and a technician under a commissioning grant that covers the home
/// while it runs. Anyone else, a home that does not exist, and a home_id that is not an
/// apartment, are refused as NOT_ENTITLED with the same metadata. Unset home_id is refused as
/// INVALID_REQUEST with metadata {"reason": "home_id"}.
class GetFloorBackupHolds extends $pb.GeneratedMessage {
  factory GetFloorBackupHolds({
    $0.SpaceId? homeId,
  }) {
    final result = create();
    if (homeId != null) result.homeId = homeId;
    return result;
  }

  GetFloorBackupHolds._();

  factory GetFloorBackupHolds.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetFloorBackupHolds.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetFloorBackupHolds',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'homeId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFloorBackupHolds clone() => GetFloorBackupHolds()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetFloorBackupHolds copyWith(void Function(GetFloorBackupHolds) updates) =>
      super.copyWith((message) => updates(message as GetFloorBackupHolds))
          as GetFloorBackupHolds;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetFloorBackupHolds create() => GetFloorBackupHolds._();
  @$core.override
  GetFloorBackupHolds createEmptyInstance() => create();
  static $pb.PbList<GetFloorBackupHolds> createRepeated() =>
      $pb.PbList<GetFloorBackupHolds>();
  @$core.pragma('dart2js:noInline')
  static GetFloorBackupHolds getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetFloorBackupHolds>(create);
  static GetFloorBackupHolds? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get homeId => $_getN(0);
  @$pb.TagNumber(1)
  set homeId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHomeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearHomeId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureHomeId() => $_ensure(0);
}

/// Ends the floor backup hold of a zone's control room (heating.v1 FLOOR BACKUP HOLDS, RESET),
/// answered with the home's heating.v1.FloorBackupHolds as they then stand. Who may: as
/// GetFloorBackupHolds; anyone else, and a home or a zone that does not exist or is not the
/// home's, are refused as NOT_ENTITLED with the same metadata. Unset home_id or an empty zone_id
/// are refused as INVALID_REQUEST with metadata {"reason": "home_id"} or {"reason": "zone_id"}.
/// A zone whose control room is not held is answered as the holds stand, and nothing is
/// recorded: a reset sent twice, or after the hold ended by itself, changes nothing.
class ResetFloorBackupHold extends $pb.GeneratedMessage {
  factory ResetFloorBackupHold({
    $0.SpaceId? homeId,
    $core.String? zoneId,
  }) {
    final result = create();
    if (homeId != null) result.homeId = homeId;
    if (zoneId != null) result.zoneId = zoneId;
    return result;
  }

  ResetFloorBackupHold._();

  factory ResetFloorBackupHold.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ResetFloorBackupHold.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ResetFloorBackupHold',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'homeId',
        subBuilder: $0.SpaceId.create)
    ..aOS(2, _omitFieldNames ? '' : 'zoneId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResetFloorBackupHold clone() =>
      ResetFloorBackupHold()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ResetFloorBackupHold copyWith(void Function(ResetFloorBackupHold) updates) =>
      super.copyWith((message) => updates(message as ResetFloorBackupHold))
          as ResetFloorBackupHold;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ResetFloorBackupHold create() => ResetFloorBackupHold._();
  @$core.override
  ResetFloorBackupHold createEmptyInstance() => create();
  static $pb.PbList<ResetFloorBackupHold> createRepeated() =>
      $pb.PbList<ResetFloorBackupHold>();
  @$core.pragma('dart2js:noInline')
  static ResetFloorBackupHold getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ResetFloorBackupHold>(create);
  static ResetFloorBackupHold? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get homeId => $_getN(0);
  @$pb.TagNumber(1)
  set homeId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHomeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearHomeId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureHomeId() => $_ensure(0);

  /// A zone of the hold (FloorBackupHold.zone_ids): the hold of its control room ends, for every
  /// zone it holds.
  @$pb.TagNumber(2)
  $core.String get zoneId => $_getSZ(1);
  @$pb.TagNumber(2)
  set zoneId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasZoneId() => $_has(1);
  @$pb.TagNumber(2)
  void clearZoneId() => $_clearField(2);
}

/// Puts an open plan's advice aside, or withdraws that (commissioning.v1 OPEN PLAN, NOT NOW),
/// answered with the home's commissioning.v1.CommissioningProfile as ListCommissioning gives it to
/// the caller. Only a household admin of the home (access.v1.MEMBERSHIP_RELATION_HOUSEHOLD_ADMIN);
/// anyone else, and a home that does not exist, are refused as NOT_ENTITLED with the same
/// metadata. Unset home_id or an empty advice_id are refused as INVALID_REQUEST with metadata
/// {"reason": "home_id"} or {"reason": "advice_id"}. An advice_id that is not one of the home's
/// advices as they stand is refused as FAILED_PRECONDITION with metadata
/// {"reason": "advice_changed"}, save a withdraw, which changes nothing and is answered as it
/// stands. Putting aside an advice put aside, and withdrawing where none is, change nothing.
class DeferOpenPlanAdvice extends $pb.GeneratedMessage {
  factory DeferOpenPlanAdvice({
    $0.SpaceId? homeId,
    $core.String? adviceId,
    $core.bool? withdraw,
  }) {
    final result = create();
    if (homeId != null) result.homeId = homeId;
    if (adviceId != null) result.adviceId = adviceId;
    if (withdraw != null) result.withdraw = withdraw;
    return result;
  }

  DeferOpenPlanAdvice._();

  factory DeferOpenPlanAdvice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeferOpenPlanAdvice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeferOpenPlanAdvice',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'homeId',
        subBuilder: $0.SpaceId.create)
    ..aOS(2, _omitFieldNames ? '' : 'adviceId')
    ..aOB(3, _omitFieldNames ? '' : 'withdraw')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeferOpenPlanAdvice clone() => DeferOpenPlanAdvice()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeferOpenPlanAdvice copyWith(void Function(DeferOpenPlanAdvice) updates) =>
      super.copyWith((message) => updates(message as DeferOpenPlanAdvice))
          as DeferOpenPlanAdvice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeferOpenPlanAdvice create() => DeferOpenPlanAdvice._();
  @$core.override
  DeferOpenPlanAdvice createEmptyInstance() => create();
  static $pb.PbList<DeferOpenPlanAdvice> createRepeated() =>
      $pb.PbList<DeferOpenPlanAdvice>();
  @$core.pragma('dart2js:noInline')
  static DeferOpenPlanAdvice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeferOpenPlanAdvice>(create);
  static DeferOpenPlanAdvice? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get homeId => $_getN(0);
  @$pb.TagNumber(1)
  set homeId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHomeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearHomeId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureHomeId() => $_ensure(0);

  /// The advice, as the profile gave it (commissioning.v1.OpenPlanAdvice.advice_id).
  @$pb.TagNumber(2)
  $core.String get adviceId => $_getSZ(1);
  @$pb.TagNumber(2)
  set adviceId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAdviceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAdviceId() => $_clearField(2);

  /// false puts it aside; true withdraws that, so that the advice is shown again.
  @$pb.TagNumber(3)
  $core.bool get withdraw => $_getBF(2);
  @$pb.TagNumber(3)
  set withdraw($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasWithdraw() => $_has(2);
  @$pb.TagNumber(3)
  void clearWithdraw() => $_clearField(3);
}

/// Hands an open plan's advice to a technician, or withdraws the hand-over (commissioning.v1 OPEN
/// PLAN, HAND-OVER), answered with the home's commissioning.v1.CommissioningProfile as
/// ListCommissioning gives it to the caller. Entitled and refused as DeferOpenPlanAdvice is,
/// advice_changed included. Without withdraw, an unset technician is refused as INVALID_REQUEST
/// with metadata {"reason": "technician"}, and one who holds no active commissioning grant
/// covering the home as FAILED_PRECONDITION with metadata {"reason": "technician_not_granted"}. Handing it to the technician it is handed to, and withdrawing a hand-over
/// that is not there, change nothing and are answered as it stands.
class HandOpenPlanAdvice extends $pb.GeneratedMessage {
  factory HandOpenPlanAdvice({
    $0.SpaceId? homeId,
    $core.String? adviceId,
    $0.UserId? technician,
    $core.bool? withdraw,
  }) {
    final result = create();
    if (homeId != null) result.homeId = homeId;
    if (adviceId != null) result.adviceId = adviceId;
    if (technician != null) result.technician = technician;
    if (withdraw != null) result.withdraw = withdraw;
    return result;
  }

  HandOpenPlanAdvice._();

  factory HandOpenPlanAdvice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory HandOpenPlanAdvice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HandOpenPlanAdvice',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'homeId',
        subBuilder: $0.SpaceId.create)
    ..aOS(2, _omitFieldNames ? '' : 'adviceId')
    ..aOM<$0.UserId>(3, _omitFieldNames ? '' : 'technician',
        subBuilder: $0.UserId.create)
    ..aOB(4, _omitFieldNames ? '' : 'withdraw')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HandOpenPlanAdvice clone() => HandOpenPlanAdvice()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HandOpenPlanAdvice copyWith(void Function(HandOpenPlanAdvice) updates) =>
      super.copyWith((message) => updates(message as HandOpenPlanAdvice))
          as HandOpenPlanAdvice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static HandOpenPlanAdvice create() => HandOpenPlanAdvice._();
  @$core.override
  HandOpenPlanAdvice createEmptyInstance() => create();
  static $pb.PbList<HandOpenPlanAdvice> createRepeated() =>
      $pb.PbList<HandOpenPlanAdvice>();
  @$core.pragma('dart2js:noInline')
  static HandOpenPlanAdvice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HandOpenPlanAdvice>(create);
  static HandOpenPlanAdvice? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get homeId => $_getN(0);
  @$pb.TagNumber(1)
  set homeId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHomeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearHomeId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureHomeId() => $_ensure(0);

  /// The advice, as the profile gave it (commissioning.v1.OpenPlanAdvice.advice_id).
  @$pb.TagNumber(2)
  $core.String get adviceId => $_getSZ(1);
  @$pb.TagNumber(2)
  set adviceId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAdviceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearAdviceId() => $_clearField(2);

  /// The technician it is handed to. Ignored with withdraw.
  @$pb.TagNumber(3)
  $0.UserId get technician => $_getN(2);
  @$pb.TagNumber(3)
  set technician($0.UserId value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTechnician() => $_has(2);
  @$pb.TagNumber(3)
  void clearTechnician() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.UserId ensureTechnician() => $_ensure(2);

  /// Withdraws the hand-over: the advice is handed to no one.
  @$pb.TagNumber(4)
  $core.bool get withdraw => $_getBF(3);
  @$pb.TagNumber(4)
  set withdraw($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasWithdraw() => $_has(3);
  @$pb.TagNumber(4)
  void clearWithdraw() => $_clearField(4);
}

/// Reads a home's heat sources' holidays (heating.v1 HEAT SOURCE HOLIDAY), answered with
/// heating.v1.HeatSourceHolidays. Only a household admin of the home
/// (access.v1.MEMBERSHIP_RELATION_HOUSEHOLD_ADMIN). Anyone else, a technician under a commissioning
/// grant included, a home that does not exist, and a home_id that is not an apartment, are refused
/// as NOT_ENTITLED with the same metadata. Unset home_id is refused as INVALID_REQUEST with
/// metadata {"reason": "home_id"}.
class GetHeatSourceHolidays extends $pb.GeneratedMessage {
  factory GetHeatSourceHolidays({
    $0.SpaceId? homeId,
  }) {
    final result = create();
    if (homeId != null) result.homeId = homeId;
    return result;
  }

  GetHeatSourceHolidays._();

  factory GetHeatSourceHolidays.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetHeatSourceHolidays.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetHeatSourceHolidays',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'homeId',
        subBuilder: $0.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHeatSourceHolidays clone() =>
      GetHeatSourceHolidays()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHeatSourceHolidays copyWith(
          void Function(GetHeatSourceHolidays) updates) =>
      super.copyWith((message) => updates(message as GetHeatSourceHolidays))
          as GetHeatSourceHolidays;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetHeatSourceHolidays create() => GetHeatSourceHolidays._();
  @$core.override
  GetHeatSourceHolidays createEmptyInstance() => create();
  static $pb.PbList<GetHeatSourceHolidays> createRepeated() =>
      $pb.PbList<GetHeatSourceHolidays>();
  @$core.pragma('dart2js:noInline')
  static GetHeatSourceHolidays getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetHeatSourceHolidays>(create);
  static GetHeatSourceHolidays? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get homeId => $_getN(0);
  @$pb.TagNumber(1)
  set homeId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHomeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearHomeId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureHomeId() => $_ensure(0);
}

/// Answers whether a plant's heat source is in its own holiday mode, or withdraws the answer
/// (heating.v1 HEAT SOURCE HOLIDAY, ANSWERED), answered with the home's
/// heating.v1.HeatSourceHolidays as they then stand. Who may: as GetHeatSourceHolidays; anyone
/// else, and a home or a plant that does not exist or is not the home's own, are refused as
/// NOT_ENTITLED with the same metadata. Refused as INVALID_REQUEST, with metadata {"reason": ...}:
/// "home_id" and "plant_id", unset or empty; "answer", UNSPECIFIED without withdraw; "ends_at",
/// with YES unset, not in the future, or more than 180 days on; "starts_at", with YES not before
/// ends_at, or more than 7 days before the earlier of now and HeatSourceHoliday.noticed_since,
/// unless it is the start of the YES in force. NO where no holiday is noticed and
/// no YES stands is refused as FAILED_PRECONDITION with metadata {"reason": "not_noticed"}; where a
/// YES stands and none is noticed, it withdraws the YES. An answer replaces the one in force.
/// Withdrawing where none is changes nothing.
class AnswerHeatSourceHoliday extends $pb.GeneratedMessage {
  factory AnswerHeatSourceHoliday({
    $0.SpaceId? homeId,
    $core.String? plantId,
    $9.HeatSourceHolidayAnswer? answer,
    $2.Timestamp? endsAt,
    $core.bool? withdraw,
    $2.Timestamp? startsAt,
  }) {
    final result = create();
    if (homeId != null) result.homeId = homeId;
    if (plantId != null) result.plantId = plantId;
    if (answer != null) result.answer = answer;
    if (endsAt != null) result.endsAt = endsAt;
    if (withdraw != null) result.withdraw = withdraw;
    if (startsAt != null) result.startsAt = startsAt;
    return result;
  }

  AnswerHeatSourceHoliday._();

  factory AnswerHeatSourceHoliday.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory AnswerHeatSourceHoliday.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'AnswerHeatSourceHoliday',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOM<$0.SpaceId>(1, _omitFieldNames ? '' : 'homeId',
        subBuilder: $0.SpaceId.create)
    ..aOS(2, _omitFieldNames ? '' : 'plantId')
    ..e<$9.HeatSourceHolidayAnswer>(
        3, _omitFieldNames ? '' : 'answer', $pb.PbFieldType.OE,
        defaultOrMaker:
            $9.HeatSourceHolidayAnswer.HEAT_SOURCE_HOLIDAY_ANSWER_UNSPECIFIED,
        valueOf: $9.HeatSourceHolidayAnswer.valueOf,
        enumValues: $9.HeatSourceHolidayAnswer.values)
    ..aOM<$2.Timestamp>(4, _omitFieldNames ? '' : 'endsAt',
        subBuilder: $2.Timestamp.create)
    ..aOB(5, _omitFieldNames ? '' : 'withdraw')
    ..aOM<$2.Timestamp>(6, _omitFieldNames ? '' : 'startsAt',
        subBuilder: $2.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnswerHeatSourceHoliday clone() =>
      AnswerHeatSourceHoliday()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  AnswerHeatSourceHoliday copyWith(
          void Function(AnswerHeatSourceHoliday) updates) =>
      super.copyWith((message) => updates(message as AnswerHeatSourceHoliday))
          as AnswerHeatSourceHoliday;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static AnswerHeatSourceHoliday create() => AnswerHeatSourceHoliday._();
  @$core.override
  AnswerHeatSourceHoliday createEmptyInstance() => create();
  static $pb.PbList<AnswerHeatSourceHoliday> createRepeated() =>
      $pb.PbList<AnswerHeatSourceHoliday>();
  @$core.pragma('dart2js:noInline')
  static AnswerHeatSourceHoliday getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<AnswerHeatSourceHoliday>(create);
  static AnswerHeatSourceHoliday? _defaultInstance;

  @$pb.TagNumber(1)
  $0.SpaceId get homeId => $_getN(0);
  @$pb.TagNumber(1)
  set homeId($0.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHomeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearHomeId() => $_clearField(1);
  @$pb.TagNumber(1)
  $0.SpaceId ensureHomeId() => $_ensure(0);

  /// heating.v1.HeatingPlant.plant_id, of a plant of the home's own.
  @$pb.TagNumber(2)
  $core.String get plantId => $_getSZ(1);
  @$pb.TagNumber(2)
  set plantId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasPlantId() => $_has(1);
  @$pb.TagNumber(2)
  void clearPlantId() => $_clearField(2);

  /// Ignored with withdraw.
  @$pb.TagNumber(3)
  $9.HeatSourceHolidayAnswer get answer => $_getN(2);
  @$pb.TagNumber(3)
  set answer($9.HeatSourceHolidayAnswer value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasAnswer() => $_has(2);
  @$pb.TagNumber(3)
  void clearAnswer() => $_clearField(3);

  /// YES: when the heat source's holiday ends, as set at the heat source. Ignored otherwise.
  @$pb.TagNumber(4)
  $2.Timestamp get endsAt => $_getN(3);
  @$pb.TagNumber(4)
  set endsAt($2.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasEndsAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearEndsAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $2.Timestamp ensureEndsAt() => $_ensure(3);

  /// Withdraws the answer in force.
  @$pb.TagNumber(5)
  $core.bool get withdraw => $_getBF(4);
  @$pb.TagNumber(5)
  set withdraw($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasWithdraw() => $_has(4);
  @$pb.TagNumber(5)
  void clearWithdraw() => $_clearField(5);

  /// YES: when the heat source's holiday started, or starts. Unset: the start of the YES in force,
  /// else HeatSourceHoliday.noticed_since, else now. Ignored otherwise.
  @$pb.TagNumber(6)
  $2.Timestamp get startsAt => $_getN(5);
  @$pb.TagNumber(6)
  set startsAt($2.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasStartsAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearStartsAt() => $_clearField(6);
  @$pb.TagNumber(6)
  $2.Timestamp ensureStartsAt() => $_ensure(5);
}

/// Reads a plant's hot-water busy times (heating.v1 HOT-WATER BUSY TIMES), answered with a
/// heating.v1.HotWaterBusyTimes. Given as heating.v1 HOT-WATER BUSY TIMES, WHO SEES THEM, says: a
/// home's own plant to its residents only; a plant outside homes to the property owner and the
/// gateway's administrators who reach its space, as the building's aggregate. Anyone else — service,
/// an installer under a commissioning grant, a technician, a resident of another home, a resident
/// on a plant outside homes — and a plant that does not exist, are refused as NOT_ENTITLED with
/// the same metadata. A plant the gateway plans no hot water for (one that is not a heat pump's, or
/// reports no tank) is answered with no busy times, withheld LEARNING.
class GetHotWaterBusyTimes extends $pb.GeneratedMessage {
  factory GetHotWaterBusyTimes({
    $core.String? plantId,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    return result;
  }

  GetHotWaterBusyTimes._();

  factory GetHotWaterBusyTimes.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GetHotWaterBusyTimes.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GetHotWaterBusyTimes',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHotWaterBusyTimes clone() =>
      GetHotWaterBusyTimes()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GetHotWaterBusyTimes copyWith(void Function(GetHotWaterBusyTimes) updates) =>
      super.copyWith((message) => updates(message as GetHotWaterBusyTimes))
          as GetHotWaterBusyTimes;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GetHotWaterBusyTimes create() => GetHotWaterBusyTimes._();
  @$core.override
  GetHotWaterBusyTimes createEmptyInstance() => create();
  static $pb.PbList<GetHotWaterBusyTimes> createRepeated() =>
      $pb.PbList<GetHotWaterBusyTimes>();
  @$core.pragma('dart2js:noInline')
  static GetHotWaterBusyTimes getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GetHotWaterBusyTimes>(create);
  static GetHotWaterBusyTimes? _defaultInstance;

  /// heating.v1.HeatingPlant.plant_id.
  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);
}

/// Sets the busy times of the weekdays named, or takes weekdays back to what is learnt (heating.v1
/// HOT-WATER BUSY TIMES, CORRECTED), answered with the plant's heating.v1.HotWaterBusyTimes as they
/// then stand. Who may: as GetHotWaterBusyTimes, any resident of the home for a home's own plant.
/// Each weekday in weekdays takes the busy times given that start on it, none included, in place of
/// what is learnt and of any set before; each in learnt_weekdays goes back to what is learnt; any
/// other weekday is left as it stands. Refused as INVALID_REQUEST, with metadata {"reason": ...}:
/// "weekdays", a bit above Sunday's, or a weekday in both masks; "busy_time", a busy time starting on
/// a weekday not in weekdays, not in whole quarter hours, ending after its day's midnight, longer
/// than 4 hours, or overlapping another; "count", more than 4 busy times starting on one weekday.
/// Refused as FAILED_PRECONDITION with metadata {"reason": "revision"} where revision is set and is
/// not the one stored.
class SetHotWaterBusyTimes extends $pb.GeneratedMessage {
  factory SetHotWaterBusyTimes({
    $core.String? plantId,
    $core.int? weekdays,
    $core.int? learntWeekdays,
    $core.Iterable<$9.ComfortWindow>? busyTimes,
    $fixnum.Int64? revision,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (weekdays != null) result.weekdays = weekdays;
    if (learntWeekdays != null) result.learntWeekdays = learntWeekdays;
    if (busyTimes != null) result.busyTimes.addAll(busyTimes);
    if (revision != null) result.revision = revision;
    return result;
  }

  SetHotWaterBusyTimes._();

  factory SetHotWaterBusyTimes.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SetHotWaterBusyTimes.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SetHotWaterBusyTimes',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'weekdays', $pb.PbFieldType.OU3)
    ..a<$core.int>(
        3, _omitFieldNames ? '' : 'learntWeekdays', $pb.PbFieldType.OU3)
    ..pc<$9.ComfortWindow>(
        4, _omitFieldNames ? '' : 'busyTimes', $pb.PbFieldType.PM,
        subBuilder: $9.ComfortWindow.create)
    ..a<$fixnum.Int64>(
        5, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetHotWaterBusyTimes clone() =>
      SetHotWaterBusyTimes()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SetHotWaterBusyTimes copyWith(void Function(SetHotWaterBusyTimes) updates) =>
      super.copyWith((message) => updates(message as SetHotWaterBusyTimes))
          as SetHotWaterBusyTimes;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SetHotWaterBusyTimes create() => SetHotWaterBusyTimes._();
  @$core.override
  SetHotWaterBusyTimes createEmptyInstance() => create();
  static $pb.PbList<SetHotWaterBusyTimes> createRepeated() =>
      $pb.PbList<SetHotWaterBusyTimes>();
  @$core.pragma('dart2js:noInline')
  static SetHotWaterBusyTimes getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SetHotWaterBusyTimes>(create);
  static SetHotWaterBusyTimes? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  /// The weekdays set, and those taken back to what is learnt, as
  /// heating.v1.ComfortWindow.weekdays encodes them.
  @$pb.TagNumber(2)
  $core.int get weekdays => $_getIZ(1);
  @$pb.TagNumber(2)
  set weekdays($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasWeekdays() => $_has(1);
  @$pb.TagNumber(2)
  void clearWeekdays() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.int get learntWeekdays => $_getIZ(2);
  @$pb.TagNumber(3)
  set learntWeekdays($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasLearntWeekdays() => $_has(2);
  @$pb.TagNumber(3)
  void clearLearntWeekdays() => $_clearField(3);

  /// The busy times of weekdays.
  @$pb.TagNumber(4)
  $pb.PbList<$9.ComfortWindow> get busyTimes => $_getList(3);

  /// The heating.v1.HotWaterBusyTimes.revision this change is made against. Unset: whatever is
  /// stored.
  @$pb.TagNumber(5)
  $fixnum.Int64 get revision => $_getI64(4);
  @$pb.TagNumber(5)
  set revision($fixnum.Int64 value) => $_setInt64(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRevision() => $_has(4);
  @$pb.TagNumber(5)
  void clearRevision() => $_clearField(5);
}

/// Clears a plant's busy times, set and learnt, so that they are learnt anew from the quarter hours
/// kept after it (heating.v1 HOT-WATER BUSY TIMES, CORRECTED). Erasure, final by design: the app
/// says so before it. Answered with the plant's heating.v1.HotWaterBusyTimes as they then stand.
/// Who may: for a home's own plant its household admins (access.v1.MEMBERSHIP_RELATION_HOUSEHOLD_ADMIN),
/// as for the rest of the home's climate history (household.proto, ClearClimateHistory); for a
/// plant outside homes, as GetHotWaterBusyTimes. Anyone else, a resident who is not a household
/// admin included, is refused as NOT_ENTITLED with the same metadata.
class ClearHotWaterBusyTimes extends $pb.GeneratedMessage {
  factory ClearHotWaterBusyTimes({
    $core.String? plantId,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    return result;
  }

  ClearHotWaterBusyTimes._();

  factory ClearHotWaterBusyTimes.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ClearHotWaterBusyTimes.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ClearHotWaterBusyTimes',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearHotWaterBusyTimes clone() =>
      ClearHotWaterBusyTimes()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ClearHotWaterBusyTimes copyWith(
          void Function(ClearHotWaterBusyTimes) updates) =>
      super.copyWith((message) => updates(message as ClearHotWaterBusyTimes))
          as ClearHotWaterBusyTimes;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ClearHotWaterBusyTimes create() => ClearHotWaterBusyTimes._();
  @$core.override
  ClearHotWaterBusyTimes createEmptyInstance() => create();
  static $pb.PbList<ClearHotWaterBusyTimes> createRepeated() =>
      $pb.PbList<ClearHotWaterBusyTimes>();
  @$core.pragma('dart2js:noInline')
  static ClearHotWaterBusyTimes getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ClearHotWaterBusyTimes>(create);
  static ClearHotWaterBusyTimes? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);
}

enum ManagementRequest_Request {
  createSpace,
  updateSpace,
  deleteSpace,
  assignUserToSpace,
  removeUserFromSpace,
  placeDeviceInSpace,
  removeDeviceFromSpace,
  claimDevice,
  releaseDevice,
  listSpaces,
  createDeviceLink,
  removeDeviceLink,
  listDeviceLinks,
  updateDeviceLink,
  provisionDevice,
  setRoomTarget,
  configureRoomClimate,
  setClimateMode,
  listRoomClimates,
  getRoomHistory,
  getPrivacyDisclosure,
  getApartmentClimateSummary,
  reconnectConnector,
  createInvite,
  resendInvite,
  revokeInvite,
  markInviteEmailSent,
  listSpaceInvites,
  approveJoinRequest,
  denyJoinRequest,
  listGatewayMembers,
  setMemberRole,
  removeFromGateway,
  setAccessUntil,
  setOwnerOrganisation,
  requestPromotion,
  answerPromotion,
  listPromotionRequests,
  listHeating,
  putHeatingPlant,
  putHeatingCircuit,
  putFloorZone,
  putComfortLoad,
  removeHeatingRecord,
  setComfortWindows,
  requestAccountLinkNonce,
  listAccountLinks,
  unlinkAccount,
  listCommissioning,
  putCommissioningFact,
  removeCommissioningFact,
  putHouseTemplate,
  setHomeTemplate,
  runCommissioningTest,
  concludeCommissioningTest,
  listHomeSetups,
  requestCommissioningGrant,
  answerCommissioningGrant,
  endCommissioningGrant,
  listCommissioningGrants,
  setAssetOwner,
  demoteHouseholdAdmin,
  startHouseholdHandover,
  confirmHouseholdHandover,
  cancelHouseholdHandover,
  listHouseholdHandovers,
  exportHouseholdData,
  setHomeName,
  clearClimateHistory,
  setInnerRoomLimits,
  getPlantHistory,
  getBuildingPlanning,
  putBuildingPlanning,
  getDayAheadPrices,
  getSpaceAddress,
  putSpaceAddress,
  setComfortPreference,
  setPriceRuleMode,
  releaseHeatBlock,
  listHeatBlockStatus,
  getHeatBlockHistory,
  getShadowSummary,
  getEnergyPriceAdder,
  setEnergyPriceAdder,
  getHeatCurveView,
  deprovisionDevice,
  listProvisionedDevices,
  applyHeatCurve,
  declineHeatCurve,
  setHeatCurveAutomaticSavings,
  handHeatCurveSuggestion,
  setHeatCurveUpdateMode,
  getBuildingRoomLimits,
  setBuildingRoomLimits,
  getRoomReasonSummary,
  putElectricityMeter,
  getSpaceElectricity,
  getGatewaySettings,
  setMakerTextLanguage,
  getFloorBackupHolds,
  resetFloorBackupHold,
  deferOpenPlanAdvice,
  handOpenPlanAdvice,
  keepHotWaterAddOnFinding,
  getHeatSourceHolidays,
  answerHeatSourceHoliday,
  getHotWaterBusyTimes,
  setHotWaterBusyTimes,
  clearHotWaterBusyTimes,
  setResidentSensors,
  notSet
}

class ManagementRequest extends $pb.GeneratedMessage {
  factory ManagementRequest({
    CreateSpace? createSpace,
    UpdateSpace? updateSpace,
    DeleteSpace? deleteSpace,
    AssignUserToSpace? assignUserToSpace,
    RemoveUserFromSpace? removeUserFromSpace,
    PlaceDeviceInSpace? placeDeviceInSpace,
    RemoveDeviceFromSpace? removeDeviceFromSpace,
    ClaimDevice? claimDevice,
    ReleaseDevice? releaseDevice,
    ListSpaces? listSpaces,
    CreateDeviceLink? createDeviceLink,
    RemoveDeviceLink? removeDeviceLink,
    ListDeviceLinks? listDeviceLinks,
    UpdateDeviceLink? updateDeviceLink,
    ProvisionDevice? provisionDevice,
    SetRoomTarget? setRoomTarget,
    ConfigureRoomClimate? configureRoomClimate,
    SetClimateMode? setClimateMode,
    ListRoomClimates? listRoomClimates,
    GetRoomHistory? getRoomHistory,
    GetPrivacyDisclosure? getPrivacyDisclosure,
    GetApartmentClimateSummary? getApartmentClimateSummary,
    ReconnectConnector? reconnectConnector,
    $11.CreateInvite? createInvite,
    $11.ResendInvite? resendInvite,
    $11.RevokeInvite? revokeInvite,
    $11.MarkInviteEmailSent? markInviteEmailSent,
    $11.ListSpaceInvites? listSpaceInvites,
    $11.ApproveJoinRequest? approveJoinRequest,
    $11.DenyJoinRequest? denyJoinRequest,
    $12.ListGatewayMembers? listGatewayMembers,
    $12.SetMemberRole? setMemberRole,
    $12.RemoveFromGateway? removeFromGateway,
    $12.SetAccessUntil? setAccessUntil,
    @$core.Deprecated('This field is deprecated.')
    $12.SetOwnerOrganisation? setOwnerOrganisation,
    $12.RequestPromotion? requestPromotion,
    $12.AnswerPromotion? answerPromotion,
    $12.ListPromotionRequests? listPromotionRequests,
    ListHeating? listHeating,
    PutHeatingPlant? putHeatingPlant,
    PutHeatingCircuit? putHeatingCircuit,
    PutFloorZone? putFloorZone,
    PutComfortLoad? putComfortLoad,
    RemoveHeatingRecord? removeHeatingRecord,
    SetComfortWindows? setComfortWindows,
    RequestAccountLinkNonce? requestAccountLinkNonce,
    ListAccountLinks? listAccountLinks,
    UnlinkAccount? unlinkAccount,
    ListCommissioning? listCommissioning,
    PutCommissioningFact? putCommissioningFact,
    RemoveCommissioningFact? removeCommissioningFact,
    PutHouseTemplate? putHouseTemplate,
    SetHomeTemplate? setHomeTemplate,
    RunCommissioningTest? runCommissioningTest,
    ConcludeCommissioningTest? concludeCommissioningTest,
    ListHomeSetups? listHomeSetups,
    RequestCommissioningGrant? requestCommissioningGrant,
    AnswerCommissioningGrant? answerCommissioningGrant,
    EndCommissioningGrant? endCommissioningGrant,
    ListCommissioningGrants? listCommissioningGrants,
    SetAssetOwner? setAssetOwner,
    $7.DemoteHouseholdAdmin? demoteHouseholdAdmin,
    $7.StartHouseholdHandover? startHouseholdHandover,
    $7.ConfirmHouseholdHandover? confirmHouseholdHandover,
    $7.CancelHouseholdHandover? cancelHouseholdHandover,
    $7.ListHouseholdHandovers? listHouseholdHandovers,
    $7.ExportHouseholdData? exportHouseholdData,
    $7.SetHomeName? setHomeName,
    $7.ClearClimateHistory? clearClimateHistory,
    SetInnerRoomLimits? setInnerRoomLimits,
    GetPlantHistory? getPlantHistory,
    GetBuildingPlanning? getBuildingPlanning,
    PutBuildingPlanning? putBuildingPlanning,
    GetDayAheadPrices? getDayAheadPrices,
    GetSpaceAddress? getSpaceAddress,
    PutSpaceAddress? putSpaceAddress,
    SetComfortPreference? setComfortPreference,
    SetPriceRuleMode? setPriceRuleMode,
    ReleaseHeatBlock? releaseHeatBlock,
    ListHeatBlockStatus? listHeatBlockStatus,
    GetHeatBlockHistory? getHeatBlockHistory,
    GetShadowSummary? getShadowSummary,
    GetEnergyPriceAdder? getEnergyPriceAdder,
    SetEnergyPriceAdder? setEnergyPriceAdder,
    GetHeatCurveView? getHeatCurveView,
    DeprovisionDevice? deprovisionDevice,
    ListProvisionedDevices? listProvisionedDevices,
    ApplyHeatCurve? applyHeatCurve,
    DeclineHeatCurve? declineHeatCurve,
    SetHeatCurveAutomaticSavings? setHeatCurveAutomaticSavings,
    HandHeatCurveSuggestion? handHeatCurveSuggestion,
    SetHeatCurveUpdateMode? setHeatCurveUpdateMode,
    GetBuildingRoomLimits? getBuildingRoomLimits,
    SetBuildingRoomLimits? setBuildingRoomLimits,
    GetRoomReasonSummary? getRoomReasonSummary,
    PutElectricityMeter? putElectricityMeter,
    GetSpaceElectricity? getSpaceElectricity,
    GetGatewaySettings? getGatewaySettings,
    SetMakerTextLanguage? setMakerTextLanguage,
    GetFloorBackupHolds? getFloorBackupHolds,
    ResetFloorBackupHold? resetFloorBackupHold,
    DeferOpenPlanAdvice? deferOpenPlanAdvice,
    HandOpenPlanAdvice? handOpenPlanAdvice,
    KeepHotWaterAddOnFinding? keepHotWaterAddOnFinding,
    GetHeatSourceHolidays? getHeatSourceHolidays,
    AnswerHeatSourceHoliday? answerHeatSourceHoliday,
    GetHotWaterBusyTimes? getHotWaterBusyTimes,
    SetHotWaterBusyTimes? setHotWaterBusyTimes,
    ClearHotWaterBusyTimes? clearHotWaterBusyTimes,
    SetResidentSensors? setResidentSensors,
  }) {
    final result = create();
    if (createSpace != null) result.createSpace = createSpace;
    if (updateSpace != null) result.updateSpace = updateSpace;
    if (deleteSpace != null) result.deleteSpace = deleteSpace;
    if (assignUserToSpace != null) result.assignUserToSpace = assignUserToSpace;
    if (removeUserFromSpace != null)
      result.removeUserFromSpace = removeUserFromSpace;
    if (placeDeviceInSpace != null)
      result.placeDeviceInSpace = placeDeviceInSpace;
    if (removeDeviceFromSpace != null)
      result.removeDeviceFromSpace = removeDeviceFromSpace;
    if (claimDevice != null) result.claimDevice = claimDevice;
    if (releaseDevice != null) result.releaseDevice = releaseDevice;
    if (listSpaces != null) result.listSpaces = listSpaces;
    if (createDeviceLink != null) result.createDeviceLink = createDeviceLink;
    if (removeDeviceLink != null) result.removeDeviceLink = removeDeviceLink;
    if (listDeviceLinks != null) result.listDeviceLinks = listDeviceLinks;
    if (updateDeviceLink != null) result.updateDeviceLink = updateDeviceLink;
    if (provisionDevice != null) result.provisionDevice = provisionDevice;
    if (setRoomTarget != null) result.setRoomTarget = setRoomTarget;
    if (configureRoomClimate != null)
      result.configureRoomClimate = configureRoomClimate;
    if (setClimateMode != null) result.setClimateMode = setClimateMode;
    if (listRoomClimates != null) result.listRoomClimates = listRoomClimates;
    if (getRoomHistory != null) result.getRoomHistory = getRoomHistory;
    if (getPrivacyDisclosure != null)
      result.getPrivacyDisclosure = getPrivacyDisclosure;
    if (getApartmentClimateSummary != null)
      result.getApartmentClimateSummary = getApartmentClimateSummary;
    if (reconnectConnector != null)
      result.reconnectConnector = reconnectConnector;
    if (createInvite != null) result.createInvite = createInvite;
    if (resendInvite != null) result.resendInvite = resendInvite;
    if (revokeInvite != null) result.revokeInvite = revokeInvite;
    if (markInviteEmailSent != null)
      result.markInviteEmailSent = markInviteEmailSent;
    if (listSpaceInvites != null) result.listSpaceInvites = listSpaceInvites;
    if (approveJoinRequest != null)
      result.approveJoinRequest = approveJoinRequest;
    if (denyJoinRequest != null) result.denyJoinRequest = denyJoinRequest;
    if (listGatewayMembers != null)
      result.listGatewayMembers = listGatewayMembers;
    if (setMemberRole != null) result.setMemberRole = setMemberRole;
    if (removeFromGateway != null) result.removeFromGateway = removeFromGateway;
    if (setAccessUntil != null) result.setAccessUntil = setAccessUntil;
    if (setOwnerOrganisation != null)
      result.setOwnerOrganisation = setOwnerOrganisation;
    if (requestPromotion != null) result.requestPromotion = requestPromotion;
    if (answerPromotion != null) result.answerPromotion = answerPromotion;
    if (listPromotionRequests != null)
      result.listPromotionRequests = listPromotionRequests;
    if (listHeating != null) result.listHeating = listHeating;
    if (putHeatingPlant != null) result.putHeatingPlant = putHeatingPlant;
    if (putHeatingCircuit != null) result.putHeatingCircuit = putHeatingCircuit;
    if (putFloorZone != null) result.putFloorZone = putFloorZone;
    if (putComfortLoad != null) result.putComfortLoad = putComfortLoad;
    if (removeHeatingRecord != null)
      result.removeHeatingRecord = removeHeatingRecord;
    if (setComfortWindows != null) result.setComfortWindows = setComfortWindows;
    if (requestAccountLinkNonce != null)
      result.requestAccountLinkNonce = requestAccountLinkNonce;
    if (listAccountLinks != null) result.listAccountLinks = listAccountLinks;
    if (unlinkAccount != null) result.unlinkAccount = unlinkAccount;
    if (listCommissioning != null) result.listCommissioning = listCommissioning;
    if (putCommissioningFact != null)
      result.putCommissioningFact = putCommissioningFact;
    if (removeCommissioningFact != null)
      result.removeCommissioningFact = removeCommissioningFact;
    if (putHouseTemplate != null) result.putHouseTemplate = putHouseTemplate;
    if (setHomeTemplate != null) result.setHomeTemplate = setHomeTemplate;
    if (runCommissioningTest != null)
      result.runCommissioningTest = runCommissioningTest;
    if (concludeCommissioningTest != null)
      result.concludeCommissioningTest = concludeCommissioningTest;
    if (listHomeSetups != null) result.listHomeSetups = listHomeSetups;
    if (requestCommissioningGrant != null)
      result.requestCommissioningGrant = requestCommissioningGrant;
    if (answerCommissioningGrant != null)
      result.answerCommissioningGrant = answerCommissioningGrant;
    if (endCommissioningGrant != null)
      result.endCommissioningGrant = endCommissioningGrant;
    if (listCommissioningGrants != null)
      result.listCommissioningGrants = listCommissioningGrants;
    if (setAssetOwner != null) result.setAssetOwner = setAssetOwner;
    if (demoteHouseholdAdmin != null)
      result.demoteHouseholdAdmin = demoteHouseholdAdmin;
    if (startHouseholdHandover != null)
      result.startHouseholdHandover = startHouseholdHandover;
    if (confirmHouseholdHandover != null)
      result.confirmHouseholdHandover = confirmHouseholdHandover;
    if (cancelHouseholdHandover != null)
      result.cancelHouseholdHandover = cancelHouseholdHandover;
    if (listHouseholdHandovers != null)
      result.listHouseholdHandovers = listHouseholdHandovers;
    if (exportHouseholdData != null)
      result.exportHouseholdData = exportHouseholdData;
    if (setHomeName != null) result.setHomeName = setHomeName;
    if (clearClimateHistory != null)
      result.clearClimateHistory = clearClimateHistory;
    if (setInnerRoomLimits != null)
      result.setInnerRoomLimits = setInnerRoomLimits;
    if (getPlantHistory != null) result.getPlantHistory = getPlantHistory;
    if (getBuildingPlanning != null)
      result.getBuildingPlanning = getBuildingPlanning;
    if (putBuildingPlanning != null)
      result.putBuildingPlanning = putBuildingPlanning;
    if (getDayAheadPrices != null) result.getDayAheadPrices = getDayAheadPrices;
    if (getSpaceAddress != null) result.getSpaceAddress = getSpaceAddress;
    if (putSpaceAddress != null) result.putSpaceAddress = putSpaceAddress;
    if (setComfortPreference != null)
      result.setComfortPreference = setComfortPreference;
    if (setPriceRuleMode != null) result.setPriceRuleMode = setPriceRuleMode;
    if (releaseHeatBlock != null) result.releaseHeatBlock = releaseHeatBlock;
    if (listHeatBlockStatus != null)
      result.listHeatBlockStatus = listHeatBlockStatus;
    if (getHeatBlockHistory != null)
      result.getHeatBlockHistory = getHeatBlockHistory;
    if (getShadowSummary != null) result.getShadowSummary = getShadowSummary;
    if (getEnergyPriceAdder != null)
      result.getEnergyPriceAdder = getEnergyPriceAdder;
    if (setEnergyPriceAdder != null)
      result.setEnergyPriceAdder = setEnergyPriceAdder;
    if (getHeatCurveView != null) result.getHeatCurveView = getHeatCurveView;
    if (deprovisionDevice != null) result.deprovisionDevice = deprovisionDevice;
    if (listProvisionedDevices != null)
      result.listProvisionedDevices = listProvisionedDevices;
    if (applyHeatCurve != null) result.applyHeatCurve = applyHeatCurve;
    if (declineHeatCurve != null) result.declineHeatCurve = declineHeatCurve;
    if (setHeatCurveAutomaticSavings != null)
      result.setHeatCurveAutomaticSavings = setHeatCurveAutomaticSavings;
    if (handHeatCurveSuggestion != null)
      result.handHeatCurveSuggestion = handHeatCurveSuggestion;
    if (setHeatCurveUpdateMode != null)
      result.setHeatCurveUpdateMode = setHeatCurveUpdateMode;
    if (getBuildingRoomLimits != null)
      result.getBuildingRoomLimits = getBuildingRoomLimits;
    if (setBuildingRoomLimits != null)
      result.setBuildingRoomLimits = setBuildingRoomLimits;
    if (getRoomReasonSummary != null)
      result.getRoomReasonSummary = getRoomReasonSummary;
    if (putElectricityMeter != null)
      result.putElectricityMeter = putElectricityMeter;
    if (getSpaceElectricity != null)
      result.getSpaceElectricity = getSpaceElectricity;
    if (getGatewaySettings != null)
      result.getGatewaySettings = getGatewaySettings;
    if (setMakerTextLanguage != null)
      result.setMakerTextLanguage = setMakerTextLanguage;
    if (getFloorBackupHolds != null)
      result.getFloorBackupHolds = getFloorBackupHolds;
    if (resetFloorBackupHold != null)
      result.resetFloorBackupHold = resetFloorBackupHold;
    if (deferOpenPlanAdvice != null)
      result.deferOpenPlanAdvice = deferOpenPlanAdvice;
    if (handOpenPlanAdvice != null)
      result.handOpenPlanAdvice = handOpenPlanAdvice;
    if (keepHotWaterAddOnFinding != null)
      result.keepHotWaterAddOnFinding = keepHotWaterAddOnFinding;
    if (getHeatSourceHolidays != null)
      result.getHeatSourceHolidays = getHeatSourceHolidays;
    if (answerHeatSourceHoliday != null)
      result.answerHeatSourceHoliday = answerHeatSourceHoliday;
    if (getHotWaterBusyTimes != null)
      result.getHotWaterBusyTimes = getHotWaterBusyTimes;
    if (setHotWaterBusyTimes != null)
      result.setHotWaterBusyTimes = setHotWaterBusyTimes;
    if (clearHotWaterBusyTimes != null)
      result.clearHotWaterBusyTimes = clearHotWaterBusyTimes;
    if (setResidentSensors != null)
      result.setResidentSensors = setResidentSensors;
    return result;
  }

  ManagementRequest._();

  factory ManagementRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ManagementRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ManagementRequest_Request>
      _ManagementRequest_RequestByTag = {
    1: ManagementRequest_Request.createSpace,
    2: ManagementRequest_Request.updateSpace,
    3: ManagementRequest_Request.deleteSpace,
    4: ManagementRequest_Request.assignUserToSpace,
    5: ManagementRequest_Request.removeUserFromSpace,
    6: ManagementRequest_Request.placeDeviceInSpace,
    7: ManagementRequest_Request.removeDeviceFromSpace,
    8: ManagementRequest_Request.claimDevice,
    9: ManagementRequest_Request.releaseDevice,
    10: ManagementRequest_Request.listSpaces,
    11: ManagementRequest_Request.createDeviceLink,
    12: ManagementRequest_Request.removeDeviceLink,
    13: ManagementRequest_Request.listDeviceLinks,
    14: ManagementRequest_Request.updateDeviceLink,
    15: ManagementRequest_Request.provisionDevice,
    16: ManagementRequest_Request.setRoomTarget,
    17: ManagementRequest_Request.configureRoomClimate,
    18: ManagementRequest_Request.setClimateMode,
    19: ManagementRequest_Request.listRoomClimates,
    20: ManagementRequest_Request.getRoomHistory,
    21: ManagementRequest_Request.getPrivacyDisclosure,
    22: ManagementRequest_Request.getApartmentClimateSummary,
    23: ManagementRequest_Request.reconnectConnector,
    24: ManagementRequest_Request.createInvite,
    25: ManagementRequest_Request.resendInvite,
    26: ManagementRequest_Request.revokeInvite,
    27: ManagementRequest_Request.markInviteEmailSent,
    28: ManagementRequest_Request.listSpaceInvites,
    29: ManagementRequest_Request.approveJoinRequest,
    30: ManagementRequest_Request.denyJoinRequest,
    31: ManagementRequest_Request.listGatewayMembers,
    32: ManagementRequest_Request.setMemberRole,
    33: ManagementRequest_Request.removeFromGateway,
    34: ManagementRequest_Request.setAccessUntil,
    35: ManagementRequest_Request.setOwnerOrganisation,
    36: ManagementRequest_Request.requestPromotion,
    37: ManagementRequest_Request.answerPromotion,
    38: ManagementRequest_Request.listPromotionRequests,
    39: ManagementRequest_Request.listHeating,
    40: ManagementRequest_Request.putHeatingPlant,
    41: ManagementRequest_Request.putHeatingCircuit,
    42: ManagementRequest_Request.putFloorZone,
    43: ManagementRequest_Request.putComfortLoad,
    44: ManagementRequest_Request.removeHeatingRecord,
    45: ManagementRequest_Request.setComfortWindows,
    46: ManagementRequest_Request.requestAccountLinkNonce,
    47: ManagementRequest_Request.listAccountLinks,
    48: ManagementRequest_Request.unlinkAccount,
    49: ManagementRequest_Request.listCommissioning,
    50: ManagementRequest_Request.putCommissioningFact,
    51: ManagementRequest_Request.removeCommissioningFact,
    52: ManagementRequest_Request.putHouseTemplate,
    53: ManagementRequest_Request.setHomeTemplate,
    54: ManagementRequest_Request.runCommissioningTest,
    55: ManagementRequest_Request.concludeCommissioningTest,
    56: ManagementRequest_Request.listHomeSetups,
    57: ManagementRequest_Request.requestCommissioningGrant,
    58: ManagementRequest_Request.answerCommissioningGrant,
    59: ManagementRequest_Request.endCommissioningGrant,
    60: ManagementRequest_Request.listCommissioningGrants,
    61: ManagementRequest_Request.setAssetOwner,
    62: ManagementRequest_Request.demoteHouseholdAdmin,
    63: ManagementRequest_Request.startHouseholdHandover,
    64: ManagementRequest_Request.confirmHouseholdHandover,
    65: ManagementRequest_Request.cancelHouseholdHandover,
    66: ManagementRequest_Request.listHouseholdHandovers,
    67: ManagementRequest_Request.exportHouseholdData,
    68: ManagementRequest_Request.setHomeName,
    69: ManagementRequest_Request.clearClimateHistory,
    70: ManagementRequest_Request.setInnerRoomLimits,
    71: ManagementRequest_Request.getPlantHistory,
    72: ManagementRequest_Request.getBuildingPlanning,
    73: ManagementRequest_Request.putBuildingPlanning,
    74: ManagementRequest_Request.getDayAheadPrices,
    75: ManagementRequest_Request.getSpaceAddress,
    76: ManagementRequest_Request.putSpaceAddress,
    77: ManagementRequest_Request.setComfortPreference,
    78: ManagementRequest_Request.setPriceRuleMode,
    79: ManagementRequest_Request.releaseHeatBlock,
    80: ManagementRequest_Request.listHeatBlockStatus,
    81: ManagementRequest_Request.getHeatBlockHistory,
    82: ManagementRequest_Request.getShadowSummary,
    83: ManagementRequest_Request.getEnergyPriceAdder,
    84: ManagementRequest_Request.setEnergyPriceAdder,
    85: ManagementRequest_Request.getHeatCurveView,
    86: ManagementRequest_Request.deprovisionDevice,
    87: ManagementRequest_Request.listProvisionedDevices,
    88: ManagementRequest_Request.applyHeatCurve,
    89: ManagementRequest_Request.declineHeatCurve,
    90: ManagementRequest_Request.setHeatCurveAutomaticSavings,
    91: ManagementRequest_Request.handHeatCurveSuggestion,
    92: ManagementRequest_Request.setHeatCurveUpdateMode,
    93: ManagementRequest_Request.getBuildingRoomLimits,
    94: ManagementRequest_Request.setBuildingRoomLimits,
    95: ManagementRequest_Request.getRoomReasonSummary,
    96: ManagementRequest_Request.putElectricityMeter,
    97: ManagementRequest_Request.getSpaceElectricity,
    98: ManagementRequest_Request.getGatewaySettings,
    99: ManagementRequest_Request.setMakerTextLanguage,
    100: ManagementRequest_Request.getFloorBackupHolds,
    101: ManagementRequest_Request.resetFloorBackupHold,
    102: ManagementRequest_Request.deferOpenPlanAdvice,
    103: ManagementRequest_Request.handOpenPlanAdvice,
    104: ManagementRequest_Request.keepHotWaterAddOnFinding,
    105: ManagementRequest_Request.getHeatSourceHolidays,
    106: ManagementRequest_Request.answerHeatSourceHoliday,
    107: ManagementRequest_Request.getHotWaterBusyTimes,
    108: ManagementRequest_Request.setHotWaterBusyTimes,
    109: ManagementRequest_Request.clearHotWaterBusyTimes,
    110: ManagementRequest_Request.setResidentSensors,
    0: ManagementRequest_Request.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ManagementRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.webrtc.v1'),
      createEmptyInstance: create)
    ..oo(0, [
      1,
      2,
      3,
      4,
      5,
      6,
      7,
      8,
      9,
      10,
      11,
      12,
      13,
      14,
      15,
      16,
      17,
      18,
      19,
      20,
      21,
      22,
      23,
      24,
      25,
      26,
      27,
      28,
      29,
      30,
      31,
      32,
      33,
      34,
      35,
      36,
      37,
      38,
      39,
      40,
      41,
      42,
      43,
      44,
      45,
      46,
      47,
      48,
      49,
      50,
      51,
      52,
      53,
      54,
      55,
      56,
      57,
      58,
      59,
      60,
      61,
      62,
      63,
      64,
      65,
      66,
      67,
      68,
      69,
      70,
      71,
      72,
      73,
      74,
      75,
      76,
      77,
      78,
      79,
      80,
      81,
      82,
      83,
      84,
      85,
      86,
      87,
      88,
      89,
      90,
      91,
      92,
      93,
      94,
      95,
      96,
      97,
      98,
      99,
      100,
      101,
      102,
      103,
      104,
      105,
      106,
      107,
      108,
      109,
      110
    ])
    ..aOM<CreateSpace>(1, _omitFieldNames ? '' : 'createSpace',
        subBuilder: CreateSpace.create)
    ..aOM<UpdateSpace>(2, _omitFieldNames ? '' : 'updateSpace',
        subBuilder: UpdateSpace.create)
    ..aOM<DeleteSpace>(3, _omitFieldNames ? '' : 'deleteSpace',
        subBuilder: DeleteSpace.create)
    ..aOM<AssignUserToSpace>(4, _omitFieldNames ? '' : 'assignUserToSpace',
        subBuilder: AssignUserToSpace.create)
    ..aOM<RemoveUserFromSpace>(5, _omitFieldNames ? '' : 'removeUserFromSpace',
        subBuilder: RemoveUserFromSpace.create)
    ..aOM<PlaceDeviceInSpace>(6, _omitFieldNames ? '' : 'placeDeviceInSpace',
        subBuilder: PlaceDeviceInSpace.create)
    ..aOM<RemoveDeviceFromSpace>(
        7, _omitFieldNames ? '' : 'removeDeviceFromSpace',
        subBuilder: RemoveDeviceFromSpace.create)
    ..aOM<ClaimDevice>(8, _omitFieldNames ? '' : 'claimDevice',
        subBuilder: ClaimDevice.create)
    ..aOM<ReleaseDevice>(9, _omitFieldNames ? '' : 'releaseDevice',
        subBuilder: ReleaseDevice.create)
    ..aOM<ListSpaces>(10, _omitFieldNames ? '' : 'listSpaces',
        subBuilder: ListSpaces.create)
    ..aOM<CreateDeviceLink>(11, _omitFieldNames ? '' : 'createDeviceLink',
        subBuilder: CreateDeviceLink.create)
    ..aOM<RemoveDeviceLink>(12, _omitFieldNames ? '' : 'removeDeviceLink',
        subBuilder: RemoveDeviceLink.create)
    ..aOM<ListDeviceLinks>(13, _omitFieldNames ? '' : 'listDeviceLinks',
        subBuilder: ListDeviceLinks.create)
    ..aOM<UpdateDeviceLink>(14, _omitFieldNames ? '' : 'updateDeviceLink',
        subBuilder: UpdateDeviceLink.create)
    ..aOM<ProvisionDevice>(15, _omitFieldNames ? '' : 'provisionDevice',
        subBuilder: ProvisionDevice.create)
    ..aOM<SetRoomTarget>(16, _omitFieldNames ? '' : 'setRoomTarget',
        subBuilder: SetRoomTarget.create)
    ..aOM<ConfigureRoomClimate>(
        17, _omitFieldNames ? '' : 'configureRoomClimate',
        subBuilder: ConfigureRoomClimate.create)
    ..aOM<SetClimateMode>(18, _omitFieldNames ? '' : 'setClimateMode',
        subBuilder: SetClimateMode.create)
    ..aOM<ListRoomClimates>(19, _omitFieldNames ? '' : 'listRoomClimates',
        subBuilder: ListRoomClimates.create)
    ..aOM<GetRoomHistory>(20, _omitFieldNames ? '' : 'getRoomHistory',
        subBuilder: GetRoomHistory.create)
    ..aOM<GetPrivacyDisclosure>(
        21, _omitFieldNames ? '' : 'getPrivacyDisclosure',
        subBuilder: GetPrivacyDisclosure.create)
    ..aOM<GetApartmentClimateSummary>(
        22, _omitFieldNames ? '' : 'getApartmentClimateSummary',
        subBuilder: GetApartmentClimateSummary.create)
    ..aOM<ReconnectConnector>(23, _omitFieldNames ? '' : 'reconnectConnector',
        subBuilder: ReconnectConnector.create)
    ..aOM<$11.CreateInvite>(24, _omitFieldNames ? '' : 'createInvite',
        subBuilder: $11.CreateInvite.create)
    ..aOM<$11.ResendInvite>(25, _omitFieldNames ? '' : 'resendInvite',
        subBuilder: $11.ResendInvite.create)
    ..aOM<$11.RevokeInvite>(26, _omitFieldNames ? '' : 'revokeInvite',
        subBuilder: $11.RevokeInvite.create)
    ..aOM<$11.MarkInviteEmailSent>(
        27, _omitFieldNames ? '' : 'markInviteEmailSent',
        subBuilder: $11.MarkInviteEmailSent.create)
    ..aOM<$11.ListSpaceInvites>(28, _omitFieldNames ? '' : 'listSpaceInvites',
        subBuilder: $11.ListSpaceInvites.create)
    ..aOM<$11.ApproveJoinRequest>(
        29, _omitFieldNames ? '' : 'approveJoinRequest',
        subBuilder: $11.ApproveJoinRequest.create)
    ..aOM<$11.DenyJoinRequest>(30, _omitFieldNames ? '' : 'denyJoinRequest',
        subBuilder: $11.DenyJoinRequest.create)
    ..aOM<$12.ListGatewayMembers>(
        31, _omitFieldNames ? '' : 'listGatewayMembers',
        subBuilder: $12.ListGatewayMembers.create)
    ..aOM<$12.SetMemberRole>(32, _omitFieldNames ? '' : 'setMemberRole',
        subBuilder: $12.SetMemberRole.create)
    ..aOM<$12.RemoveFromGateway>(33, _omitFieldNames ? '' : 'removeFromGateway',
        subBuilder: $12.RemoveFromGateway.create)
    ..aOM<$12.SetAccessUntil>(34, _omitFieldNames ? '' : 'setAccessUntil',
        subBuilder: $12.SetAccessUntil.create)
    ..aOM<$12.SetOwnerOrganisation>(
        35, _omitFieldNames ? '' : 'setOwnerOrganisation',
        subBuilder: $12.SetOwnerOrganisation.create)
    ..aOM<$12.RequestPromotion>(36, _omitFieldNames ? '' : 'requestPromotion',
        subBuilder: $12.RequestPromotion.create)
    ..aOM<$12.AnswerPromotion>(37, _omitFieldNames ? '' : 'answerPromotion',
        subBuilder: $12.AnswerPromotion.create)
    ..aOM<$12.ListPromotionRequests>(
        38, _omitFieldNames ? '' : 'listPromotionRequests',
        subBuilder: $12.ListPromotionRequests.create)
    ..aOM<ListHeating>(39, _omitFieldNames ? '' : 'listHeating',
        subBuilder: ListHeating.create)
    ..aOM<PutHeatingPlant>(40, _omitFieldNames ? '' : 'putHeatingPlant',
        subBuilder: PutHeatingPlant.create)
    ..aOM<PutHeatingCircuit>(41, _omitFieldNames ? '' : 'putHeatingCircuit',
        subBuilder: PutHeatingCircuit.create)
    ..aOM<PutFloorZone>(42, _omitFieldNames ? '' : 'putFloorZone',
        subBuilder: PutFloorZone.create)
    ..aOM<PutComfortLoad>(43, _omitFieldNames ? '' : 'putComfortLoad',
        subBuilder: PutComfortLoad.create)
    ..aOM<RemoveHeatingRecord>(44, _omitFieldNames ? '' : 'removeHeatingRecord',
        subBuilder: RemoveHeatingRecord.create)
    ..aOM<SetComfortWindows>(45, _omitFieldNames ? '' : 'setComfortWindows',
        subBuilder: SetComfortWindows.create)
    ..aOM<RequestAccountLinkNonce>(
        46, _omitFieldNames ? '' : 'requestAccountLinkNonce',
        subBuilder: RequestAccountLinkNonce.create)
    ..aOM<ListAccountLinks>(47, _omitFieldNames ? '' : 'listAccountLinks',
        subBuilder: ListAccountLinks.create)
    ..aOM<UnlinkAccount>(48, _omitFieldNames ? '' : 'unlinkAccount',
        subBuilder: UnlinkAccount.create)
    ..aOM<ListCommissioning>(49, _omitFieldNames ? '' : 'listCommissioning',
        subBuilder: ListCommissioning.create)
    ..aOM<PutCommissioningFact>(
        50, _omitFieldNames ? '' : 'putCommissioningFact',
        subBuilder: PutCommissioningFact.create)
    ..aOM<RemoveCommissioningFact>(
        51, _omitFieldNames ? '' : 'removeCommissioningFact',
        subBuilder: RemoveCommissioningFact.create)
    ..aOM<PutHouseTemplate>(52, _omitFieldNames ? '' : 'putHouseTemplate',
        subBuilder: PutHouseTemplate.create)
    ..aOM<SetHomeTemplate>(53, _omitFieldNames ? '' : 'setHomeTemplate',
        subBuilder: SetHomeTemplate.create)
    ..aOM<RunCommissioningTest>(
        54, _omitFieldNames ? '' : 'runCommissioningTest',
        subBuilder: RunCommissioningTest.create)
    ..aOM<ConcludeCommissioningTest>(
        55, _omitFieldNames ? '' : 'concludeCommissioningTest',
        subBuilder: ConcludeCommissioningTest.create)
    ..aOM<ListHomeSetups>(56, _omitFieldNames ? '' : 'listHomeSetups',
        subBuilder: ListHomeSetups.create)
    ..aOM<RequestCommissioningGrant>(
        57, _omitFieldNames ? '' : 'requestCommissioningGrant',
        subBuilder: RequestCommissioningGrant.create)
    ..aOM<AnswerCommissioningGrant>(
        58, _omitFieldNames ? '' : 'answerCommissioningGrant',
        subBuilder: AnswerCommissioningGrant.create)
    ..aOM<EndCommissioningGrant>(
        59, _omitFieldNames ? '' : 'endCommissioningGrant',
        subBuilder: EndCommissioningGrant.create)
    ..aOM<ListCommissioningGrants>(
        60, _omitFieldNames ? '' : 'listCommissioningGrants',
        subBuilder: ListCommissioningGrants.create)
    ..aOM<SetAssetOwner>(61, _omitFieldNames ? '' : 'setAssetOwner',
        subBuilder: SetAssetOwner.create)
    ..aOM<$7.DemoteHouseholdAdmin>(
        62, _omitFieldNames ? '' : 'demoteHouseholdAdmin',
        subBuilder: $7.DemoteHouseholdAdmin.create)
    ..aOM<$7.StartHouseholdHandover>(
        63, _omitFieldNames ? '' : 'startHouseholdHandover',
        subBuilder: $7.StartHouseholdHandover.create)
    ..aOM<$7.ConfirmHouseholdHandover>(
        64, _omitFieldNames ? '' : 'confirmHouseholdHandover',
        subBuilder: $7.ConfirmHouseholdHandover.create)
    ..aOM<$7.CancelHouseholdHandover>(
        65, _omitFieldNames ? '' : 'cancelHouseholdHandover',
        subBuilder: $7.CancelHouseholdHandover.create)
    ..aOM<$7.ListHouseholdHandovers>(
        66, _omitFieldNames ? '' : 'listHouseholdHandovers',
        subBuilder: $7.ListHouseholdHandovers.create)
    ..aOM<$7.ExportHouseholdData>(
        67, _omitFieldNames ? '' : 'exportHouseholdData',
        subBuilder: $7.ExportHouseholdData.create)
    ..aOM<$7.SetHomeName>(68, _omitFieldNames ? '' : 'setHomeName',
        subBuilder: $7.SetHomeName.create)
    ..aOM<$7.ClearClimateHistory>(
        69, _omitFieldNames ? '' : 'clearClimateHistory',
        subBuilder: $7.ClearClimateHistory.create)
    ..aOM<SetInnerRoomLimits>(70, _omitFieldNames ? '' : 'setInnerRoomLimits',
        subBuilder: SetInnerRoomLimits.create)
    ..aOM<GetPlantHistory>(71, _omitFieldNames ? '' : 'getPlantHistory',
        subBuilder: GetPlantHistory.create)
    ..aOM<GetBuildingPlanning>(72, _omitFieldNames ? '' : 'getBuildingPlanning',
        subBuilder: GetBuildingPlanning.create)
    ..aOM<PutBuildingPlanning>(73, _omitFieldNames ? '' : 'putBuildingPlanning',
        subBuilder: PutBuildingPlanning.create)
    ..aOM<GetDayAheadPrices>(74, _omitFieldNames ? '' : 'getDayAheadPrices',
        subBuilder: GetDayAheadPrices.create)
    ..aOM<GetSpaceAddress>(75, _omitFieldNames ? '' : 'getSpaceAddress',
        subBuilder: GetSpaceAddress.create)
    ..aOM<PutSpaceAddress>(76, _omitFieldNames ? '' : 'putSpaceAddress',
        subBuilder: PutSpaceAddress.create)
    ..aOM<SetComfortPreference>(
        77, _omitFieldNames ? '' : 'setComfortPreference',
        subBuilder: SetComfortPreference.create)
    ..aOM<SetPriceRuleMode>(78, _omitFieldNames ? '' : 'setPriceRuleMode',
        subBuilder: SetPriceRuleMode.create)
    ..aOM<ReleaseHeatBlock>(79, _omitFieldNames ? '' : 'releaseHeatBlock',
        subBuilder: ReleaseHeatBlock.create)
    ..aOM<ListHeatBlockStatus>(80, _omitFieldNames ? '' : 'listHeatBlockStatus',
        subBuilder: ListHeatBlockStatus.create)
    ..aOM<GetHeatBlockHistory>(81, _omitFieldNames ? '' : 'getHeatBlockHistory',
        subBuilder: GetHeatBlockHistory.create)
    ..aOM<GetShadowSummary>(82, _omitFieldNames ? '' : 'getShadowSummary',
        subBuilder: GetShadowSummary.create)
    ..aOM<GetEnergyPriceAdder>(83, _omitFieldNames ? '' : 'getEnergyPriceAdder',
        subBuilder: GetEnergyPriceAdder.create)
    ..aOM<SetEnergyPriceAdder>(84, _omitFieldNames ? '' : 'setEnergyPriceAdder',
        subBuilder: SetEnergyPriceAdder.create)
    ..aOM<GetHeatCurveView>(85, _omitFieldNames ? '' : 'getHeatCurveView',
        subBuilder: GetHeatCurveView.create)
    ..aOM<DeprovisionDevice>(86, _omitFieldNames ? '' : 'deprovisionDevice',
        subBuilder: DeprovisionDevice.create)
    ..aOM<ListProvisionedDevices>(
        87, _omitFieldNames ? '' : 'listProvisionedDevices',
        subBuilder: ListProvisionedDevices.create)
    ..aOM<ApplyHeatCurve>(88, _omitFieldNames ? '' : 'applyHeatCurve',
        subBuilder: ApplyHeatCurve.create)
    ..aOM<DeclineHeatCurve>(89, _omitFieldNames ? '' : 'declineHeatCurve',
        subBuilder: DeclineHeatCurve.create)
    ..aOM<SetHeatCurveAutomaticSavings>(
        90, _omitFieldNames ? '' : 'setHeatCurveAutomaticSavings',
        subBuilder: SetHeatCurveAutomaticSavings.create)
    ..aOM<HandHeatCurveSuggestion>(
        91, _omitFieldNames ? '' : 'handHeatCurveSuggestion',
        subBuilder: HandHeatCurveSuggestion.create)
    ..aOM<SetHeatCurveUpdateMode>(
        92, _omitFieldNames ? '' : 'setHeatCurveUpdateMode',
        subBuilder: SetHeatCurveUpdateMode.create)
    ..aOM<GetBuildingRoomLimits>(
        93, _omitFieldNames ? '' : 'getBuildingRoomLimits',
        subBuilder: GetBuildingRoomLimits.create)
    ..aOM<SetBuildingRoomLimits>(
        94, _omitFieldNames ? '' : 'setBuildingRoomLimits',
        subBuilder: SetBuildingRoomLimits.create)
    ..aOM<GetRoomReasonSummary>(
        95, _omitFieldNames ? '' : 'getRoomReasonSummary',
        subBuilder: GetRoomReasonSummary.create)
    ..aOM<PutElectricityMeter>(96, _omitFieldNames ? '' : 'putElectricityMeter',
        subBuilder: PutElectricityMeter.create)
    ..aOM<GetSpaceElectricity>(97, _omitFieldNames ? '' : 'getSpaceElectricity',
        subBuilder: GetSpaceElectricity.create)
    ..aOM<GetGatewaySettings>(98, _omitFieldNames ? '' : 'getGatewaySettings',
        subBuilder: GetGatewaySettings.create)
    ..aOM<SetMakerTextLanguage>(
        99, _omitFieldNames ? '' : 'setMakerTextLanguage',
        subBuilder: SetMakerTextLanguage.create)
    ..aOM<GetFloorBackupHolds>(
        100, _omitFieldNames ? '' : 'getFloorBackupHolds',
        subBuilder: GetFloorBackupHolds.create)
    ..aOM<ResetFloorBackupHold>(
        101, _omitFieldNames ? '' : 'resetFloorBackupHold',
        subBuilder: ResetFloorBackupHold.create)
    ..aOM<DeferOpenPlanAdvice>(
        102, _omitFieldNames ? '' : 'deferOpenPlanAdvice',
        subBuilder: DeferOpenPlanAdvice.create)
    ..aOM<HandOpenPlanAdvice>(103, _omitFieldNames ? '' : 'handOpenPlanAdvice',
        subBuilder: HandOpenPlanAdvice.create)
    ..aOM<KeepHotWaterAddOnFinding>(
        104, _omitFieldNames ? '' : 'keepHotWaterAddOnFinding',
        subBuilder: KeepHotWaterAddOnFinding.create)
    ..aOM<GetHeatSourceHolidays>(
        105, _omitFieldNames ? '' : 'getHeatSourceHolidays',
        subBuilder: GetHeatSourceHolidays.create)
    ..aOM<AnswerHeatSourceHoliday>(
        106, _omitFieldNames ? '' : 'answerHeatSourceHoliday',
        subBuilder: AnswerHeatSourceHoliday.create)
    ..aOM<GetHotWaterBusyTimes>(
        107, _omitFieldNames ? '' : 'getHotWaterBusyTimes',
        subBuilder: GetHotWaterBusyTimes.create)
    ..aOM<SetHotWaterBusyTimes>(
        108, _omitFieldNames ? '' : 'setHotWaterBusyTimes',
        subBuilder: SetHotWaterBusyTimes.create)
    ..aOM<ClearHotWaterBusyTimes>(
        109, _omitFieldNames ? '' : 'clearHotWaterBusyTimes',
        subBuilder: ClearHotWaterBusyTimes.create)
    ..aOM<SetResidentSensors>(110, _omitFieldNames ? '' : 'setResidentSensors',
        subBuilder: SetResidentSensors.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ManagementRequest clone() => ManagementRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ManagementRequest copyWith(void Function(ManagementRequest) updates) =>
      super.copyWith((message) => updates(message as ManagementRequest))
          as ManagementRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ManagementRequest create() => ManagementRequest._();
  @$core.override
  ManagementRequest createEmptyInstance() => create();
  static $pb.PbList<ManagementRequest> createRepeated() =>
      $pb.PbList<ManagementRequest>();
  @$core.pragma('dart2js:noInline')
  static ManagementRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ManagementRequest>(create);
  static ManagementRequest? _defaultInstance;

  ManagementRequest_Request whichRequest() =>
      _ManagementRequest_RequestByTag[$_whichOneof(0)]!;
  void clearRequest() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  CreateSpace get createSpace => $_getN(0);
  @$pb.TagNumber(1)
  set createSpace(CreateSpace value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasCreateSpace() => $_has(0);
  @$pb.TagNumber(1)
  void clearCreateSpace() => $_clearField(1);
  @$pb.TagNumber(1)
  CreateSpace ensureCreateSpace() => $_ensure(0);

  @$pb.TagNumber(2)
  UpdateSpace get updateSpace => $_getN(1);
  @$pb.TagNumber(2)
  set updateSpace(UpdateSpace value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasUpdateSpace() => $_has(1);
  @$pb.TagNumber(2)
  void clearUpdateSpace() => $_clearField(2);
  @$pb.TagNumber(2)
  UpdateSpace ensureUpdateSpace() => $_ensure(1);

  @$pb.TagNumber(3)
  DeleteSpace get deleteSpace => $_getN(2);
  @$pb.TagNumber(3)
  set deleteSpace(DeleteSpace value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasDeleteSpace() => $_has(2);
  @$pb.TagNumber(3)
  void clearDeleteSpace() => $_clearField(3);
  @$pb.TagNumber(3)
  DeleteSpace ensureDeleteSpace() => $_ensure(2);

  @$pb.TagNumber(4)
  AssignUserToSpace get assignUserToSpace => $_getN(3);
  @$pb.TagNumber(4)
  set assignUserToSpace(AssignUserToSpace value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasAssignUserToSpace() => $_has(3);
  @$pb.TagNumber(4)
  void clearAssignUserToSpace() => $_clearField(4);
  @$pb.TagNumber(4)
  AssignUserToSpace ensureAssignUserToSpace() => $_ensure(3);

  @$pb.TagNumber(5)
  RemoveUserFromSpace get removeUserFromSpace => $_getN(4);
  @$pb.TagNumber(5)
  set removeUserFromSpace(RemoveUserFromSpace value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasRemoveUserFromSpace() => $_has(4);
  @$pb.TagNumber(5)
  void clearRemoveUserFromSpace() => $_clearField(5);
  @$pb.TagNumber(5)
  RemoveUserFromSpace ensureRemoveUserFromSpace() => $_ensure(4);

  @$pb.TagNumber(6)
  PlaceDeviceInSpace get placeDeviceInSpace => $_getN(5);
  @$pb.TagNumber(6)
  set placeDeviceInSpace(PlaceDeviceInSpace value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasPlaceDeviceInSpace() => $_has(5);
  @$pb.TagNumber(6)
  void clearPlaceDeviceInSpace() => $_clearField(6);
  @$pb.TagNumber(6)
  PlaceDeviceInSpace ensurePlaceDeviceInSpace() => $_ensure(5);

  @$pb.TagNumber(7)
  RemoveDeviceFromSpace get removeDeviceFromSpace => $_getN(6);
  @$pb.TagNumber(7)
  set removeDeviceFromSpace(RemoveDeviceFromSpace value) =>
      $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasRemoveDeviceFromSpace() => $_has(6);
  @$pb.TagNumber(7)
  void clearRemoveDeviceFromSpace() => $_clearField(7);
  @$pb.TagNumber(7)
  RemoveDeviceFromSpace ensureRemoveDeviceFromSpace() => $_ensure(6);

  @$pb.TagNumber(8)
  ClaimDevice get claimDevice => $_getN(7);
  @$pb.TagNumber(8)
  set claimDevice(ClaimDevice value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasClaimDevice() => $_has(7);
  @$pb.TagNumber(8)
  void clearClaimDevice() => $_clearField(8);
  @$pb.TagNumber(8)
  ClaimDevice ensureClaimDevice() => $_ensure(7);

  @$pb.TagNumber(9)
  ReleaseDevice get releaseDevice => $_getN(8);
  @$pb.TagNumber(9)
  set releaseDevice(ReleaseDevice value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasReleaseDevice() => $_has(8);
  @$pb.TagNumber(9)
  void clearReleaseDevice() => $_clearField(9);
  @$pb.TagNumber(9)
  ReleaseDevice ensureReleaseDevice() => $_ensure(8);

  @$pb.TagNumber(10)
  ListSpaces get listSpaces => $_getN(9);
  @$pb.TagNumber(10)
  set listSpaces(ListSpaces value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasListSpaces() => $_has(9);
  @$pb.TagNumber(10)
  void clearListSpaces() => $_clearField(10);
  @$pb.TagNumber(10)
  ListSpaces ensureListSpaces() => $_ensure(9);

  @$pb.TagNumber(11)
  CreateDeviceLink get createDeviceLink => $_getN(10);
  @$pb.TagNumber(11)
  set createDeviceLink(CreateDeviceLink value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasCreateDeviceLink() => $_has(10);
  @$pb.TagNumber(11)
  void clearCreateDeviceLink() => $_clearField(11);
  @$pb.TagNumber(11)
  CreateDeviceLink ensureCreateDeviceLink() => $_ensure(10);

  @$pb.TagNumber(12)
  RemoveDeviceLink get removeDeviceLink => $_getN(11);
  @$pb.TagNumber(12)
  set removeDeviceLink(RemoveDeviceLink value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasRemoveDeviceLink() => $_has(11);
  @$pb.TagNumber(12)
  void clearRemoveDeviceLink() => $_clearField(12);
  @$pb.TagNumber(12)
  RemoveDeviceLink ensureRemoveDeviceLink() => $_ensure(11);

  @$pb.TagNumber(13)
  ListDeviceLinks get listDeviceLinks => $_getN(12);
  @$pb.TagNumber(13)
  set listDeviceLinks(ListDeviceLinks value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasListDeviceLinks() => $_has(12);
  @$pb.TagNumber(13)
  void clearListDeviceLinks() => $_clearField(13);
  @$pb.TagNumber(13)
  ListDeviceLinks ensureListDeviceLinks() => $_ensure(12);

  @$pb.TagNumber(14)
  UpdateDeviceLink get updateDeviceLink => $_getN(13);
  @$pb.TagNumber(14)
  set updateDeviceLink(UpdateDeviceLink value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasUpdateDeviceLink() => $_has(13);
  @$pb.TagNumber(14)
  void clearUpdateDeviceLink() => $_clearField(14);
  @$pb.TagNumber(14)
  UpdateDeviceLink ensureUpdateDeviceLink() => $_ensure(13);

  @$pb.TagNumber(15)
  ProvisionDevice get provisionDevice => $_getN(14);
  @$pb.TagNumber(15)
  set provisionDevice(ProvisionDevice value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasProvisionDevice() => $_has(14);
  @$pb.TagNumber(15)
  void clearProvisionDevice() => $_clearField(15);
  @$pb.TagNumber(15)
  ProvisionDevice ensureProvisionDevice() => $_ensure(14);

  @$pb.TagNumber(16)
  SetRoomTarget get setRoomTarget => $_getN(15);
  @$pb.TagNumber(16)
  set setRoomTarget(SetRoomTarget value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasSetRoomTarget() => $_has(15);
  @$pb.TagNumber(16)
  void clearSetRoomTarget() => $_clearField(16);
  @$pb.TagNumber(16)
  SetRoomTarget ensureSetRoomTarget() => $_ensure(15);

  @$pb.TagNumber(17)
  ConfigureRoomClimate get configureRoomClimate => $_getN(16);
  @$pb.TagNumber(17)
  set configureRoomClimate(ConfigureRoomClimate value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasConfigureRoomClimate() => $_has(16);
  @$pb.TagNumber(17)
  void clearConfigureRoomClimate() => $_clearField(17);
  @$pb.TagNumber(17)
  ConfigureRoomClimate ensureConfigureRoomClimate() => $_ensure(16);

  @$pb.TagNumber(18)
  SetClimateMode get setClimateMode => $_getN(17);
  @$pb.TagNumber(18)
  set setClimateMode(SetClimateMode value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasSetClimateMode() => $_has(17);
  @$pb.TagNumber(18)
  void clearSetClimateMode() => $_clearField(18);
  @$pb.TagNumber(18)
  SetClimateMode ensureSetClimateMode() => $_ensure(17);

  @$pb.TagNumber(19)
  ListRoomClimates get listRoomClimates => $_getN(18);
  @$pb.TagNumber(19)
  set listRoomClimates(ListRoomClimates value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasListRoomClimates() => $_has(18);
  @$pb.TagNumber(19)
  void clearListRoomClimates() => $_clearField(19);
  @$pb.TagNumber(19)
  ListRoomClimates ensureListRoomClimates() => $_ensure(18);

  @$pb.TagNumber(20)
  GetRoomHistory get getRoomHistory => $_getN(19);
  @$pb.TagNumber(20)
  set getRoomHistory(GetRoomHistory value) => $_setField(20, value);
  @$pb.TagNumber(20)
  $core.bool hasGetRoomHistory() => $_has(19);
  @$pb.TagNumber(20)
  void clearGetRoomHistory() => $_clearField(20);
  @$pb.TagNumber(20)
  GetRoomHistory ensureGetRoomHistory() => $_ensure(19);

  @$pb.TagNumber(21)
  GetPrivacyDisclosure get getPrivacyDisclosure => $_getN(20);
  @$pb.TagNumber(21)
  set getPrivacyDisclosure(GetPrivacyDisclosure value) => $_setField(21, value);
  @$pb.TagNumber(21)
  $core.bool hasGetPrivacyDisclosure() => $_has(20);
  @$pb.TagNumber(21)
  void clearGetPrivacyDisclosure() => $_clearField(21);
  @$pb.TagNumber(21)
  GetPrivacyDisclosure ensureGetPrivacyDisclosure() => $_ensure(20);

  @$pb.TagNumber(22)
  GetApartmentClimateSummary get getApartmentClimateSummary => $_getN(21);
  @$pb.TagNumber(22)
  set getApartmentClimateSummary(GetApartmentClimateSummary value) =>
      $_setField(22, value);
  @$pb.TagNumber(22)
  $core.bool hasGetApartmentClimateSummary() => $_has(21);
  @$pb.TagNumber(22)
  void clearGetApartmentClimateSummary() => $_clearField(22);
  @$pb.TagNumber(22)
  GetApartmentClimateSummary ensureGetApartmentClimateSummary() => $_ensure(21);

  @$pb.TagNumber(23)
  ReconnectConnector get reconnectConnector => $_getN(22);
  @$pb.TagNumber(23)
  set reconnectConnector(ReconnectConnector value) => $_setField(23, value);
  @$pb.TagNumber(23)
  $core.bool hasReconnectConnector() => $_has(22);
  @$pb.TagNumber(23)
  void clearReconnectConnector() => $_clearField(23);
  @$pb.TagNumber(23)
  ReconnectConnector ensureReconnectConnector() => $_ensure(22);

  /// Invites; see invite.proto.
  @$pb.TagNumber(24)
  $11.CreateInvite get createInvite => $_getN(23);
  @$pb.TagNumber(24)
  set createInvite($11.CreateInvite value) => $_setField(24, value);
  @$pb.TagNumber(24)
  $core.bool hasCreateInvite() => $_has(23);
  @$pb.TagNumber(24)
  void clearCreateInvite() => $_clearField(24);
  @$pb.TagNumber(24)
  $11.CreateInvite ensureCreateInvite() => $_ensure(23);

  @$pb.TagNumber(25)
  $11.ResendInvite get resendInvite => $_getN(24);
  @$pb.TagNumber(25)
  set resendInvite($11.ResendInvite value) => $_setField(25, value);
  @$pb.TagNumber(25)
  $core.bool hasResendInvite() => $_has(24);
  @$pb.TagNumber(25)
  void clearResendInvite() => $_clearField(25);
  @$pb.TagNumber(25)
  $11.ResendInvite ensureResendInvite() => $_ensure(24);

  @$pb.TagNumber(26)
  $11.RevokeInvite get revokeInvite => $_getN(25);
  @$pb.TagNumber(26)
  set revokeInvite($11.RevokeInvite value) => $_setField(26, value);
  @$pb.TagNumber(26)
  $core.bool hasRevokeInvite() => $_has(25);
  @$pb.TagNumber(26)
  void clearRevokeInvite() => $_clearField(26);
  @$pb.TagNumber(26)
  $11.RevokeInvite ensureRevokeInvite() => $_ensure(25);

  @$pb.TagNumber(27)
  $11.MarkInviteEmailSent get markInviteEmailSent => $_getN(26);
  @$pb.TagNumber(27)
  set markInviteEmailSent($11.MarkInviteEmailSent value) =>
      $_setField(27, value);
  @$pb.TagNumber(27)
  $core.bool hasMarkInviteEmailSent() => $_has(26);
  @$pb.TagNumber(27)
  void clearMarkInviteEmailSent() => $_clearField(27);
  @$pb.TagNumber(27)
  $11.MarkInviteEmailSent ensureMarkInviteEmailSent() => $_ensure(26);

  @$pb.TagNumber(28)
  $11.ListSpaceInvites get listSpaceInvites => $_getN(27);
  @$pb.TagNumber(28)
  set listSpaceInvites($11.ListSpaceInvites value) => $_setField(28, value);
  @$pb.TagNumber(28)
  $core.bool hasListSpaceInvites() => $_has(27);
  @$pb.TagNumber(28)
  void clearListSpaceInvites() => $_clearField(28);
  @$pb.TagNumber(28)
  $11.ListSpaceInvites ensureListSpaceInvites() => $_ensure(27);

  @$pb.TagNumber(29)
  $11.ApproveJoinRequest get approveJoinRequest => $_getN(28);
  @$pb.TagNumber(29)
  set approveJoinRequest($11.ApproveJoinRequest value) => $_setField(29, value);
  @$pb.TagNumber(29)
  $core.bool hasApproveJoinRequest() => $_has(28);
  @$pb.TagNumber(29)
  void clearApproveJoinRequest() => $_clearField(29);
  @$pb.TagNumber(29)
  $11.ApproveJoinRequest ensureApproveJoinRequest() => $_ensure(28);

  @$pb.TagNumber(30)
  $11.DenyJoinRequest get denyJoinRequest => $_getN(29);
  @$pb.TagNumber(30)
  set denyJoinRequest($11.DenyJoinRequest value) => $_setField(30, value);
  @$pb.TagNumber(30)
  $core.bool hasDenyJoinRequest() => $_has(29);
  @$pb.TagNumber(30)
  void clearDenyJoinRequest() => $_clearField(30);
  @$pb.TagNumber(30)
  $11.DenyJoinRequest ensureDenyJoinRequest() => $_ensure(29);

  /// Members; see members.proto.
  @$pb.TagNumber(31)
  $12.ListGatewayMembers get listGatewayMembers => $_getN(30);
  @$pb.TagNumber(31)
  set listGatewayMembers($12.ListGatewayMembers value) => $_setField(31, value);
  @$pb.TagNumber(31)
  $core.bool hasListGatewayMembers() => $_has(30);
  @$pb.TagNumber(31)
  void clearListGatewayMembers() => $_clearField(31);
  @$pb.TagNumber(31)
  $12.ListGatewayMembers ensureListGatewayMembers() => $_ensure(30);

  @$pb.TagNumber(32)
  $12.SetMemberRole get setMemberRole => $_getN(31);
  @$pb.TagNumber(32)
  set setMemberRole($12.SetMemberRole value) => $_setField(32, value);
  @$pb.TagNumber(32)
  $core.bool hasSetMemberRole() => $_has(31);
  @$pb.TagNumber(32)
  void clearSetMemberRole() => $_clearField(32);
  @$pb.TagNumber(32)
  $12.SetMemberRole ensureSetMemberRole() => $_ensure(31);

  @$pb.TagNumber(33)
  $12.RemoveFromGateway get removeFromGateway => $_getN(32);
  @$pb.TagNumber(33)
  set removeFromGateway($12.RemoveFromGateway value) => $_setField(33, value);
  @$pb.TagNumber(33)
  $core.bool hasRemoveFromGateway() => $_has(32);
  @$pb.TagNumber(33)
  void clearRemoveFromGateway() => $_clearField(33);
  @$pb.TagNumber(33)
  $12.RemoveFromGateway ensureRemoveFromGateway() => $_ensure(32);

  @$pb.TagNumber(34)
  $12.SetAccessUntil get setAccessUntil => $_getN(33);
  @$pb.TagNumber(34)
  set setAccessUntil($12.SetAccessUntil value) => $_setField(34, value);
  @$pb.TagNumber(34)
  $core.bool hasSetAccessUntil() => $_has(33);
  @$pb.TagNumber(34)
  void clearSetAccessUntil() => $_clearField(34);
  @$pb.TagNumber(34)
  $12.SetAccessUntil ensureSetAccessUntil() => $_ensure(33);

  /// Superseded, and refused as INVALID_REQUEST; see SetOwnerOrganisation.
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(35)
  $12.SetOwnerOrganisation get setOwnerOrganisation => $_getN(34);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(35)
  set setOwnerOrganisation($12.SetOwnerOrganisation value) =>
      $_setField(35, value);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(35)
  $core.bool hasSetOwnerOrganisation() => $_has(34);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(35)
  void clearSetOwnerOrganisation() => $_clearField(35);
  @$core.Deprecated('This field is deprecated.')
  @$pb.TagNumber(35)
  $12.SetOwnerOrganisation ensureSetOwnerOrganisation() => $_ensure(34);

  /// Promotion requests; see members.proto.
  @$pb.TagNumber(36)
  $12.RequestPromotion get requestPromotion => $_getN(35);
  @$pb.TagNumber(36)
  set requestPromotion($12.RequestPromotion value) => $_setField(36, value);
  @$pb.TagNumber(36)
  $core.bool hasRequestPromotion() => $_has(35);
  @$pb.TagNumber(36)
  void clearRequestPromotion() => $_clearField(36);
  @$pb.TagNumber(36)
  $12.RequestPromotion ensureRequestPromotion() => $_ensure(35);

  @$pb.TagNumber(37)
  $12.AnswerPromotion get answerPromotion => $_getN(36);
  @$pb.TagNumber(37)
  set answerPromotion($12.AnswerPromotion value) => $_setField(37, value);
  @$pb.TagNumber(37)
  $core.bool hasAnswerPromotion() => $_has(36);
  @$pb.TagNumber(37)
  void clearAnswerPromotion() => $_clearField(37);
  @$pb.TagNumber(37)
  $12.AnswerPromotion ensureAnswerPromotion() => $_ensure(36);

  @$pb.TagNumber(38)
  $12.ListPromotionRequests get listPromotionRequests => $_getN(37);
  @$pb.TagNumber(38)
  set listPromotionRequests($12.ListPromotionRequests value) =>
      $_setField(38, value);
  @$pb.TagNumber(38)
  $core.bool hasListPromotionRequests() => $_has(37);
  @$pb.TagNumber(38)
  void clearListPromotionRequests() => $_clearField(38);
  @$pb.TagNumber(38)
  $12.ListPromotionRequests ensureListPromotionRequests() => $_ensure(37);

  /// Heating records; see heating.v1.
  @$pb.TagNumber(39)
  ListHeating get listHeating => $_getN(38);
  @$pb.TagNumber(39)
  set listHeating(ListHeating value) => $_setField(39, value);
  @$pb.TagNumber(39)
  $core.bool hasListHeating() => $_has(38);
  @$pb.TagNumber(39)
  void clearListHeating() => $_clearField(39);
  @$pb.TagNumber(39)
  ListHeating ensureListHeating() => $_ensure(38);

  @$pb.TagNumber(40)
  PutHeatingPlant get putHeatingPlant => $_getN(39);
  @$pb.TagNumber(40)
  set putHeatingPlant(PutHeatingPlant value) => $_setField(40, value);
  @$pb.TagNumber(40)
  $core.bool hasPutHeatingPlant() => $_has(39);
  @$pb.TagNumber(40)
  void clearPutHeatingPlant() => $_clearField(40);
  @$pb.TagNumber(40)
  PutHeatingPlant ensurePutHeatingPlant() => $_ensure(39);

  @$pb.TagNumber(41)
  PutHeatingCircuit get putHeatingCircuit => $_getN(40);
  @$pb.TagNumber(41)
  set putHeatingCircuit(PutHeatingCircuit value) => $_setField(41, value);
  @$pb.TagNumber(41)
  $core.bool hasPutHeatingCircuit() => $_has(40);
  @$pb.TagNumber(41)
  void clearPutHeatingCircuit() => $_clearField(41);
  @$pb.TagNumber(41)
  PutHeatingCircuit ensurePutHeatingCircuit() => $_ensure(40);

  @$pb.TagNumber(42)
  PutFloorZone get putFloorZone => $_getN(41);
  @$pb.TagNumber(42)
  set putFloorZone(PutFloorZone value) => $_setField(42, value);
  @$pb.TagNumber(42)
  $core.bool hasPutFloorZone() => $_has(41);
  @$pb.TagNumber(42)
  void clearPutFloorZone() => $_clearField(42);
  @$pb.TagNumber(42)
  PutFloorZone ensurePutFloorZone() => $_ensure(41);

  @$pb.TagNumber(43)
  PutComfortLoad get putComfortLoad => $_getN(42);
  @$pb.TagNumber(43)
  set putComfortLoad(PutComfortLoad value) => $_setField(43, value);
  @$pb.TagNumber(43)
  $core.bool hasPutComfortLoad() => $_has(42);
  @$pb.TagNumber(43)
  void clearPutComfortLoad() => $_clearField(43);
  @$pb.TagNumber(43)
  PutComfortLoad ensurePutComfortLoad() => $_ensure(42);

  @$pb.TagNumber(44)
  RemoveHeatingRecord get removeHeatingRecord => $_getN(43);
  @$pb.TagNumber(44)
  set removeHeatingRecord(RemoveHeatingRecord value) => $_setField(44, value);
  @$pb.TagNumber(44)
  $core.bool hasRemoveHeatingRecord() => $_has(43);
  @$pb.TagNumber(44)
  void clearRemoveHeatingRecord() => $_clearField(44);
  @$pb.TagNumber(44)
  RemoveHeatingRecord ensureRemoveHeatingRecord() => $_ensure(43);

  @$pb.TagNumber(45)
  SetComfortWindows get setComfortWindows => $_getN(44);
  @$pb.TagNumber(45)
  set setComfortWindows(SetComfortWindows value) => $_setField(45, value);
  @$pb.TagNumber(45)
  $core.bool hasSetComfortWindows() => $_has(44);
  @$pb.TagNumber(45)
  void clearSetComfortWindows() => $_clearField(45);
  @$pb.TagNumber(45)
  SetComfortWindows ensureSetComfortWindows() => $_ensure(44);

  @$pb.TagNumber(46)
  RequestAccountLinkNonce get requestAccountLinkNonce => $_getN(45);
  @$pb.TagNumber(46)
  set requestAccountLinkNonce(RequestAccountLinkNonce value) =>
      $_setField(46, value);
  @$pb.TagNumber(46)
  $core.bool hasRequestAccountLinkNonce() => $_has(45);
  @$pb.TagNumber(46)
  void clearRequestAccountLinkNonce() => $_clearField(46);
  @$pb.TagNumber(46)
  RequestAccountLinkNonce ensureRequestAccountLinkNonce() => $_ensure(45);

  @$pb.TagNumber(47)
  ListAccountLinks get listAccountLinks => $_getN(46);
  @$pb.TagNumber(47)
  set listAccountLinks(ListAccountLinks value) => $_setField(47, value);
  @$pb.TagNumber(47)
  $core.bool hasListAccountLinks() => $_has(46);
  @$pb.TagNumber(47)
  void clearListAccountLinks() => $_clearField(47);
  @$pb.TagNumber(47)
  ListAccountLinks ensureListAccountLinks() => $_ensure(46);

  @$pb.TagNumber(48)
  UnlinkAccount get unlinkAccount => $_getN(47);
  @$pb.TagNumber(48)
  set unlinkAccount(UnlinkAccount value) => $_setField(48, value);
  @$pb.TagNumber(48)
  $core.bool hasUnlinkAccount() => $_has(47);
  @$pb.TagNumber(48)
  void clearUnlinkAccount() => $_clearField(48);
  @$pb.TagNumber(48)
  UnlinkAccount ensureUnlinkAccount() => $_ensure(47);

  /// Commissioning; see commissioning.v1.
  @$pb.TagNumber(49)
  ListCommissioning get listCommissioning => $_getN(48);
  @$pb.TagNumber(49)
  set listCommissioning(ListCommissioning value) => $_setField(49, value);
  @$pb.TagNumber(49)
  $core.bool hasListCommissioning() => $_has(48);
  @$pb.TagNumber(49)
  void clearListCommissioning() => $_clearField(49);
  @$pb.TagNumber(49)
  ListCommissioning ensureListCommissioning() => $_ensure(48);

  @$pb.TagNumber(50)
  PutCommissioningFact get putCommissioningFact => $_getN(49);
  @$pb.TagNumber(50)
  set putCommissioningFact(PutCommissioningFact value) => $_setField(50, value);
  @$pb.TagNumber(50)
  $core.bool hasPutCommissioningFact() => $_has(49);
  @$pb.TagNumber(50)
  void clearPutCommissioningFact() => $_clearField(50);
  @$pb.TagNumber(50)
  PutCommissioningFact ensurePutCommissioningFact() => $_ensure(49);

  @$pb.TagNumber(51)
  RemoveCommissioningFact get removeCommissioningFact => $_getN(50);
  @$pb.TagNumber(51)
  set removeCommissioningFact(RemoveCommissioningFact value) =>
      $_setField(51, value);
  @$pb.TagNumber(51)
  $core.bool hasRemoveCommissioningFact() => $_has(50);
  @$pb.TagNumber(51)
  void clearRemoveCommissioningFact() => $_clearField(51);
  @$pb.TagNumber(51)
  RemoveCommissioningFact ensureRemoveCommissioningFact() => $_ensure(50);

  @$pb.TagNumber(52)
  PutHouseTemplate get putHouseTemplate => $_getN(51);
  @$pb.TagNumber(52)
  set putHouseTemplate(PutHouseTemplate value) => $_setField(52, value);
  @$pb.TagNumber(52)
  $core.bool hasPutHouseTemplate() => $_has(51);
  @$pb.TagNumber(52)
  void clearPutHouseTemplate() => $_clearField(52);
  @$pb.TagNumber(52)
  PutHouseTemplate ensurePutHouseTemplate() => $_ensure(51);

  @$pb.TagNumber(53)
  SetHomeTemplate get setHomeTemplate => $_getN(52);
  @$pb.TagNumber(53)
  set setHomeTemplate(SetHomeTemplate value) => $_setField(53, value);
  @$pb.TagNumber(53)
  $core.bool hasSetHomeTemplate() => $_has(52);
  @$pb.TagNumber(53)
  void clearSetHomeTemplate() => $_clearField(53);
  @$pb.TagNumber(53)
  SetHomeTemplate ensureSetHomeTemplate() => $_ensure(52);

  @$pb.TagNumber(54)
  RunCommissioningTest get runCommissioningTest => $_getN(53);
  @$pb.TagNumber(54)
  set runCommissioningTest(RunCommissioningTest value) => $_setField(54, value);
  @$pb.TagNumber(54)
  $core.bool hasRunCommissioningTest() => $_has(53);
  @$pb.TagNumber(54)
  void clearRunCommissioningTest() => $_clearField(54);
  @$pb.TagNumber(54)
  RunCommissioningTest ensureRunCommissioningTest() => $_ensure(53);

  @$pb.TagNumber(55)
  ConcludeCommissioningTest get concludeCommissioningTest => $_getN(54);
  @$pb.TagNumber(55)
  set concludeCommissioningTest(ConcludeCommissioningTest value) =>
      $_setField(55, value);
  @$pb.TagNumber(55)
  $core.bool hasConcludeCommissioningTest() => $_has(54);
  @$pb.TagNumber(55)
  void clearConcludeCommissioningTest() => $_clearField(55);
  @$pb.TagNumber(55)
  ConcludeCommissioningTest ensureConcludeCommissioningTest() => $_ensure(54);

  @$pb.TagNumber(56)
  ListHomeSetups get listHomeSetups => $_getN(55);
  @$pb.TagNumber(56)
  set listHomeSetups(ListHomeSetups value) => $_setField(56, value);
  @$pb.TagNumber(56)
  $core.bool hasListHomeSetups() => $_has(55);
  @$pb.TagNumber(56)
  void clearListHomeSetups() => $_clearField(56);
  @$pb.TagNumber(56)
  ListHomeSetups ensureListHomeSetups() => $_ensure(55);

  /// Commissioning grants; see commissioning.v1, GRANTS.
  @$pb.TagNumber(57)
  RequestCommissioningGrant get requestCommissioningGrant => $_getN(56);
  @$pb.TagNumber(57)
  set requestCommissioningGrant(RequestCommissioningGrant value) =>
      $_setField(57, value);
  @$pb.TagNumber(57)
  $core.bool hasRequestCommissioningGrant() => $_has(56);
  @$pb.TagNumber(57)
  void clearRequestCommissioningGrant() => $_clearField(57);
  @$pb.TagNumber(57)
  RequestCommissioningGrant ensureRequestCommissioningGrant() => $_ensure(56);

  @$pb.TagNumber(58)
  AnswerCommissioningGrant get answerCommissioningGrant => $_getN(57);
  @$pb.TagNumber(58)
  set answerCommissioningGrant(AnswerCommissioningGrant value) =>
      $_setField(58, value);
  @$pb.TagNumber(58)
  $core.bool hasAnswerCommissioningGrant() => $_has(57);
  @$pb.TagNumber(58)
  void clearAnswerCommissioningGrant() => $_clearField(58);
  @$pb.TagNumber(58)
  AnswerCommissioningGrant ensureAnswerCommissioningGrant() => $_ensure(57);

  @$pb.TagNumber(59)
  EndCommissioningGrant get endCommissioningGrant => $_getN(58);
  @$pb.TagNumber(59)
  set endCommissioningGrant(EndCommissioningGrant value) =>
      $_setField(59, value);
  @$pb.TagNumber(59)
  $core.bool hasEndCommissioningGrant() => $_has(58);
  @$pb.TagNumber(59)
  void clearEndCommissioningGrant() => $_clearField(59);
  @$pb.TagNumber(59)
  EndCommissioningGrant ensureEndCommissioningGrant() => $_ensure(58);

  @$pb.TagNumber(60)
  ListCommissioningGrants get listCommissioningGrants => $_getN(59);
  @$pb.TagNumber(60)
  set listCommissioningGrants(ListCommissioningGrants value) =>
      $_setField(60, value);
  @$pb.TagNumber(60)
  $core.bool hasListCommissioningGrants() => $_has(59);
  @$pb.TagNumber(60)
  void clearListCommissioningGrants() => $_clearField(60);
  @$pb.TagNumber(60)
  ListCommissioningGrants ensureListCommissioningGrants() => $_ensure(59);

  @$pb.TagNumber(61)
  SetAssetOwner get setAssetOwner => $_getN(60);
  @$pb.TagNumber(61)
  set setAssetOwner(SetAssetOwner value) => $_setField(61, value);
  @$pb.TagNumber(61)
  $core.bool hasSetAssetOwner() => $_has(60);
  @$pb.TagNumber(61)
  void clearSetAssetOwner() => $_clearField(61);
  @$pb.TagNumber(61)
  SetAssetOwner ensureSetAssetOwner() => $_ensure(60);

  /// The household; see household.proto.
  @$pb.TagNumber(62)
  $7.DemoteHouseholdAdmin get demoteHouseholdAdmin => $_getN(61);
  @$pb.TagNumber(62)
  set demoteHouseholdAdmin($7.DemoteHouseholdAdmin value) =>
      $_setField(62, value);
  @$pb.TagNumber(62)
  $core.bool hasDemoteHouseholdAdmin() => $_has(61);
  @$pb.TagNumber(62)
  void clearDemoteHouseholdAdmin() => $_clearField(62);
  @$pb.TagNumber(62)
  $7.DemoteHouseholdAdmin ensureDemoteHouseholdAdmin() => $_ensure(61);

  @$pb.TagNumber(63)
  $7.StartHouseholdHandover get startHouseholdHandover => $_getN(62);
  @$pb.TagNumber(63)
  set startHouseholdHandover($7.StartHouseholdHandover value) =>
      $_setField(63, value);
  @$pb.TagNumber(63)
  $core.bool hasStartHouseholdHandover() => $_has(62);
  @$pb.TagNumber(63)
  void clearStartHouseholdHandover() => $_clearField(63);
  @$pb.TagNumber(63)
  $7.StartHouseholdHandover ensureStartHouseholdHandover() => $_ensure(62);

  @$pb.TagNumber(64)
  $7.ConfirmHouseholdHandover get confirmHouseholdHandover => $_getN(63);
  @$pb.TagNumber(64)
  set confirmHouseholdHandover($7.ConfirmHouseholdHandover value) =>
      $_setField(64, value);
  @$pb.TagNumber(64)
  $core.bool hasConfirmHouseholdHandover() => $_has(63);
  @$pb.TagNumber(64)
  void clearConfirmHouseholdHandover() => $_clearField(64);
  @$pb.TagNumber(64)
  $7.ConfirmHouseholdHandover ensureConfirmHouseholdHandover() => $_ensure(63);

  @$pb.TagNumber(65)
  $7.CancelHouseholdHandover get cancelHouseholdHandover => $_getN(64);
  @$pb.TagNumber(65)
  set cancelHouseholdHandover($7.CancelHouseholdHandover value) =>
      $_setField(65, value);
  @$pb.TagNumber(65)
  $core.bool hasCancelHouseholdHandover() => $_has(64);
  @$pb.TagNumber(65)
  void clearCancelHouseholdHandover() => $_clearField(65);
  @$pb.TagNumber(65)
  $7.CancelHouseholdHandover ensureCancelHouseholdHandover() => $_ensure(64);

  @$pb.TagNumber(66)
  $7.ListHouseholdHandovers get listHouseholdHandovers => $_getN(65);
  @$pb.TagNumber(66)
  set listHouseholdHandovers($7.ListHouseholdHandovers value) =>
      $_setField(66, value);
  @$pb.TagNumber(66)
  $core.bool hasListHouseholdHandovers() => $_has(65);
  @$pb.TagNumber(66)
  void clearListHouseholdHandovers() => $_clearField(66);
  @$pb.TagNumber(66)
  $7.ListHouseholdHandovers ensureListHouseholdHandovers() => $_ensure(65);

  @$pb.TagNumber(67)
  $7.ExportHouseholdData get exportHouseholdData => $_getN(66);
  @$pb.TagNumber(67)
  set exportHouseholdData($7.ExportHouseholdData value) =>
      $_setField(67, value);
  @$pb.TagNumber(67)
  $core.bool hasExportHouseholdData() => $_has(66);
  @$pb.TagNumber(67)
  void clearExportHouseholdData() => $_clearField(67);
  @$pb.TagNumber(67)
  $7.ExportHouseholdData ensureExportHouseholdData() => $_ensure(66);

  @$pb.TagNumber(68)
  $7.SetHomeName get setHomeName => $_getN(67);
  @$pb.TagNumber(68)
  set setHomeName($7.SetHomeName value) => $_setField(68, value);
  @$pb.TagNumber(68)
  $core.bool hasSetHomeName() => $_has(67);
  @$pb.TagNumber(68)
  void clearSetHomeName() => $_clearField(68);
  @$pb.TagNumber(68)
  $7.SetHomeName ensureSetHomeName() => $_ensure(67);

  @$pb.TagNumber(69)
  $7.ClearClimateHistory get clearClimateHistory => $_getN(68);
  @$pb.TagNumber(69)
  set clearClimateHistory($7.ClearClimateHistory value) =>
      $_setField(69, value);
  @$pb.TagNumber(69)
  $core.bool hasClearClimateHistory() => $_has(68);
  @$pb.TagNumber(69)
  void clearClearClimateHistory() => $_clearField(69);
  @$pb.TagNumber(69)
  $7.ClearClimateHistory ensureClearClimateHistory() => $_ensure(68);

  @$pb.TagNumber(70)
  SetInnerRoomLimits get setInnerRoomLimits => $_getN(69);
  @$pb.TagNumber(70)
  set setInnerRoomLimits(SetInnerRoomLimits value) => $_setField(70, value);
  @$pb.TagNumber(70)
  $core.bool hasSetInnerRoomLimits() => $_has(69);
  @$pb.TagNumber(70)
  void clearSetInnerRoomLimits() => $_clearField(70);
  @$pb.TagNumber(70)
  SetInnerRoomLimits ensureSetInnerRoomLimits() => $_ensure(69);

  @$pb.TagNumber(71)
  GetPlantHistory get getPlantHistory => $_getN(70);
  @$pb.TagNumber(71)
  set getPlantHistory(GetPlantHistory value) => $_setField(71, value);
  @$pb.TagNumber(71)
  $core.bool hasGetPlantHistory() => $_has(70);
  @$pb.TagNumber(71)
  void clearGetPlantHistory() => $_clearField(71);
  @$pb.TagNumber(71)
  GetPlantHistory ensureGetPlantHistory() => $_ensure(70);

  /// Building planning; see BUILDING PLANNING.
  @$pb.TagNumber(72)
  GetBuildingPlanning get getBuildingPlanning => $_getN(71);
  @$pb.TagNumber(72)
  set getBuildingPlanning(GetBuildingPlanning value) => $_setField(72, value);
  @$pb.TagNumber(72)
  $core.bool hasGetBuildingPlanning() => $_has(71);
  @$pb.TagNumber(72)
  void clearGetBuildingPlanning() => $_clearField(72);
  @$pb.TagNumber(72)
  GetBuildingPlanning ensureGetBuildingPlanning() => $_ensure(71);

  @$pb.TagNumber(73)
  PutBuildingPlanning get putBuildingPlanning => $_getN(72);
  @$pb.TagNumber(73)
  set putBuildingPlanning(PutBuildingPlanning value) => $_setField(73, value);
  @$pb.TagNumber(73)
  $core.bool hasPutBuildingPlanning() => $_has(72);
  @$pb.TagNumber(73)
  void clearPutBuildingPlanning() => $_clearField(73);
  @$pb.TagNumber(73)
  PutBuildingPlanning ensurePutBuildingPlanning() => $_ensure(72);

  @$pb.TagNumber(74)
  GetDayAheadPrices get getDayAheadPrices => $_getN(73);
  @$pb.TagNumber(74)
  set getDayAheadPrices(GetDayAheadPrices value) => $_setField(74, value);
  @$pb.TagNumber(74)
  $core.bool hasGetDayAheadPrices() => $_has(73);
  @$pb.TagNumber(74)
  void clearGetDayAheadPrices() => $_clearField(74);
  @$pb.TagNumber(74)
  GetDayAheadPrices ensureGetDayAheadPrices() => $_ensure(73);

  /// A building's or a home's street address; see SPACE ADDRESS.
  @$pb.TagNumber(75)
  GetSpaceAddress get getSpaceAddress => $_getN(74);
  @$pb.TagNumber(75)
  set getSpaceAddress(GetSpaceAddress value) => $_setField(75, value);
  @$pb.TagNumber(75)
  $core.bool hasGetSpaceAddress() => $_has(74);
  @$pb.TagNumber(75)
  void clearGetSpaceAddress() => $_clearField(75);
  @$pb.TagNumber(75)
  GetSpaceAddress ensureGetSpaceAddress() => $_ensure(74);

  @$pb.TagNumber(76)
  PutSpaceAddress get putSpaceAddress => $_getN(75);
  @$pb.TagNumber(76)
  set putSpaceAddress(PutSpaceAddress value) => $_setField(76, value);
  @$pb.TagNumber(76)
  $core.bool hasPutSpaceAddress() => $_has(75);
  @$pb.TagNumber(76)
  void clearPutSpaceAddress() => $_clearField(76);
  @$pb.TagNumber(76)
  PutSpaceAddress ensurePutSpaceAddress() => $_ensure(75);

  /// A household's comfort preference; see climate.v1.ComfortPreference.
  @$pb.TagNumber(77)
  SetComfortPreference get setComfortPreference => $_getN(76);
  @$pb.TagNumber(77)
  set setComfortPreference(SetComfortPreference value) => $_setField(77, value);
  @$pb.TagNumber(77)
  $core.bool hasSetComfortPreference() => $_has(76);
  @$pb.TagNumber(77)
  void clearSetComfortPreference() => $_clearField(77);
  @$pb.TagNumber(77)
  SetComfortPreference ensureSetComfortPreference() => $_ensure(76);

  /// Price rules and heat blocks; see heating.v1 PRICE RULES.
  @$pb.TagNumber(78)
  SetPriceRuleMode get setPriceRuleMode => $_getN(77);
  @$pb.TagNumber(78)
  set setPriceRuleMode(SetPriceRuleMode value) => $_setField(78, value);
  @$pb.TagNumber(78)
  $core.bool hasSetPriceRuleMode() => $_has(77);
  @$pb.TagNumber(78)
  void clearSetPriceRuleMode() => $_clearField(78);
  @$pb.TagNumber(78)
  SetPriceRuleMode ensureSetPriceRuleMode() => $_ensure(77);

  @$pb.TagNumber(79)
  ReleaseHeatBlock get releaseHeatBlock => $_getN(78);
  @$pb.TagNumber(79)
  set releaseHeatBlock(ReleaseHeatBlock value) => $_setField(79, value);
  @$pb.TagNumber(79)
  $core.bool hasReleaseHeatBlock() => $_has(78);
  @$pb.TagNumber(79)
  void clearReleaseHeatBlock() => $_clearField(79);
  @$pb.TagNumber(79)
  ReleaseHeatBlock ensureReleaseHeatBlock() => $_ensure(78);

  @$pb.TagNumber(80)
  ListHeatBlockStatus get listHeatBlockStatus => $_getN(79);
  @$pb.TagNumber(80)
  set listHeatBlockStatus(ListHeatBlockStatus value) => $_setField(80, value);
  @$pb.TagNumber(80)
  $core.bool hasListHeatBlockStatus() => $_has(79);
  @$pb.TagNumber(80)
  void clearListHeatBlockStatus() => $_clearField(80);
  @$pb.TagNumber(80)
  ListHeatBlockStatus ensureListHeatBlockStatus() => $_ensure(79);

  @$pb.TagNumber(81)
  GetHeatBlockHistory get getHeatBlockHistory => $_getN(80);
  @$pb.TagNumber(81)
  set getHeatBlockHistory(GetHeatBlockHistory value) => $_setField(81, value);
  @$pb.TagNumber(81)
  $core.bool hasGetHeatBlockHistory() => $_has(80);
  @$pb.TagNumber(81)
  void clearGetHeatBlockHistory() => $_clearField(81);
  @$pb.TagNumber(81)
  GetHeatBlockHistory ensureGetHeatBlockHistory() => $_ensure(80);

  @$pb.TagNumber(82)
  GetShadowSummary get getShadowSummary => $_getN(81);
  @$pb.TagNumber(82)
  set getShadowSummary(GetShadowSummary value) => $_setField(82, value);
  @$pb.TagNumber(82)
  $core.bool hasGetShadowSummary() => $_has(81);
  @$pb.TagNumber(82)
  void clearGetShadowSummary() => $_clearField(82);
  @$pb.TagNumber(82)
  GetShadowSummary ensureGetShadowSummary() => $_ensure(81);

  /// A payer's energy price adder; see heating.v1 ENERGY PRICE ADDER.
  @$pb.TagNumber(83)
  GetEnergyPriceAdder get getEnergyPriceAdder => $_getN(82);
  @$pb.TagNumber(83)
  set getEnergyPriceAdder(GetEnergyPriceAdder value) => $_setField(83, value);
  @$pb.TagNumber(83)
  $core.bool hasGetEnergyPriceAdder() => $_has(82);
  @$pb.TagNumber(83)
  void clearGetEnergyPriceAdder() => $_clearField(83);
  @$pb.TagNumber(83)
  GetEnergyPriceAdder ensureGetEnergyPriceAdder() => $_ensure(82);

  @$pb.TagNumber(84)
  SetEnergyPriceAdder get setEnergyPriceAdder => $_getN(83);
  @$pb.TagNumber(84)
  set setEnergyPriceAdder(SetEnergyPriceAdder value) => $_setField(84, value);
  @$pb.TagNumber(84)
  $core.bool hasSetEnergyPriceAdder() => $_has(83);
  @$pb.TagNumber(84)
  void clearSetEnergyPriceAdder() => $_clearField(84);
  @$pb.TagNumber(84)
  SetEnergyPriceAdder ensureSetEnergyPriceAdder() => $_ensure(83);

  /// A heat source's curve against its zones; see heating.v1 HEAT CURVE.
  @$pb.TagNumber(85)
  GetHeatCurveView get getHeatCurveView => $_getN(84);
  @$pb.TagNumber(85)
  set getHeatCurveView(GetHeatCurveView value) => $_setField(85, value);
  @$pb.TagNumber(85)
  $core.bool hasGetHeatCurveView() => $_has(84);
  @$pb.TagNumber(85)
  void clearGetHeatCurveView() => $_clearField(85);
  @$pb.TagNumber(85)
  GetHeatCurveView ensureGetHeatCurveView() => $_ensure(84);

  /// Removing a registration made by mistake, and seeing those not yet joined; see
  /// DeprovisionDevice and ListProvisionedDevices.
  @$pb.TagNumber(86)
  DeprovisionDevice get deprovisionDevice => $_getN(85);
  @$pb.TagNumber(86)
  set deprovisionDevice(DeprovisionDevice value) => $_setField(86, value);
  @$pb.TagNumber(86)
  $core.bool hasDeprovisionDevice() => $_has(85);
  @$pb.TagNumber(86)
  void clearDeprovisionDevice() => $_clearField(86);
  @$pb.TagNumber(86)
  DeprovisionDevice ensureDeprovisionDevice() => $_ensure(85);

  @$pb.TagNumber(87)
  ListProvisionedDevices get listProvisionedDevices => $_getN(86);
  @$pb.TagNumber(87)
  set listProvisionedDevices(ListProvisionedDevices value) =>
      $_setField(87, value);
  @$pb.TagNumber(87)
  $core.bool hasListProvisionedDevices() => $_has(86);
  @$pb.TagNumber(87)
  void clearListProvisionedDevices() => $_clearField(87);
  @$pb.TagNumber(87)
  ListProvisionedDevices ensureListProvisionedDevices() => $_ensure(86);

  /// Applying or declining a heat curve suggestion; see heating.v1 HEAT CURVE, APPLYING.
  @$pb.TagNumber(88)
  ApplyHeatCurve get applyHeatCurve => $_getN(87);
  @$pb.TagNumber(88)
  set applyHeatCurve(ApplyHeatCurve value) => $_setField(88, value);
  @$pb.TagNumber(88)
  $core.bool hasApplyHeatCurve() => $_has(87);
  @$pb.TagNumber(88)
  void clearApplyHeatCurve() => $_clearField(88);
  @$pb.TagNumber(88)
  ApplyHeatCurve ensureApplyHeatCurve() => $_ensure(87);

  @$pb.TagNumber(89)
  DeclineHeatCurve get declineHeatCurve => $_getN(88);
  @$pb.TagNumber(89)
  set declineHeatCurve(DeclineHeatCurve value) => $_setField(89, value);
  @$pb.TagNumber(89)
  $core.bool hasDeclineHeatCurve() => $_has(88);
  @$pb.TagNumber(89)
  void clearDeclineHeatCurve() => $_clearField(89);
  @$pb.TagNumber(89)
  DeclineHeatCurve ensureDeclineHeatCurve() => $_ensure(88);

  @$pb.TagNumber(90)
  SetHeatCurveAutomaticSavings get setHeatCurveAutomaticSavings => $_getN(89);
  @$pb.TagNumber(90)
  set setHeatCurveAutomaticSavings(SetHeatCurveAutomaticSavings value) =>
      $_setField(90, value);
  @$pb.TagNumber(90)
  $core.bool hasSetHeatCurveAutomaticSavings() => $_has(89);
  @$pb.TagNumber(90)
  void clearSetHeatCurveAutomaticSavings() => $_clearField(90);
  @$pb.TagNumber(90)
  SetHeatCurveAutomaticSavings ensureSetHeatCurveAutomaticSavings() =>
      $_ensure(89);

  /// Handing a heat curve suggestion to a technician; see heating.v1 HEAT CURVE, HAND-OVER.
  @$pb.TagNumber(91)
  HandHeatCurveSuggestion get handHeatCurveSuggestion => $_getN(90);
  @$pb.TagNumber(91)
  set handHeatCurveSuggestion(HandHeatCurveSuggestion value) =>
      $_setField(91, value);
  @$pb.TagNumber(91)
  $core.bool hasHandHeatCurveSuggestion() => $_has(90);
  @$pb.TagNumber(91)
  void clearHandHeatCurveSuggestion() => $_clearField(91);
  @$pb.TagNumber(91)
  HandHeatCurveSuggestion ensureHandHeatCurveSuggestion() => $_ensure(90);

  /// When a lower heat curve is suggested; see heating.v1 HEAT CURVE, UPDATES.
  @$pb.TagNumber(92)
  SetHeatCurveUpdateMode get setHeatCurveUpdateMode => $_getN(91);
  @$pb.TagNumber(92)
  set setHeatCurveUpdateMode(SetHeatCurveUpdateMode value) =>
      $_setField(92, value);
  @$pb.TagNumber(92)
  $core.bool hasSetHeatCurveUpdateMode() => $_has(91);
  @$pb.TagNumber(92)
  void clearSetHeatCurveUpdateMode() => $_clearField(92);
  @$pb.TagNumber(92)
  SetHeatCurveUpdateMode ensureSetHeatCurveUpdateMode() => $_ensure(91);

  /// Building-wide room limits; see BUILDING ROOM LIMITS.
  @$pb.TagNumber(93)
  GetBuildingRoomLimits get getBuildingRoomLimits => $_getN(92);
  @$pb.TagNumber(93)
  set getBuildingRoomLimits(GetBuildingRoomLimits value) =>
      $_setField(93, value);
  @$pb.TagNumber(93)
  $core.bool hasGetBuildingRoomLimits() => $_has(92);
  @$pb.TagNumber(93)
  void clearGetBuildingRoomLimits() => $_clearField(93);
  @$pb.TagNumber(93)
  GetBuildingRoomLimits ensureGetBuildingRoomLimits() => $_ensure(92);

  @$pb.TagNumber(94)
  SetBuildingRoomLimits get setBuildingRoomLimits => $_getN(93);
  @$pb.TagNumber(94)
  set setBuildingRoomLimits(SetBuildingRoomLimits value) =>
      $_setField(94, value);
  @$pb.TagNumber(94)
  $core.bool hasSetBuildingRoomLimits() => $_has(93);
  @$pb.TagNumber(94)
  void clearSetBuildingRoomLimits() => $_clearField(94);
  @$pb.TagNumber(94)
  SetBuildingRoomLimits ensureSetBuildingRoomLimits() => $_ensure(93);

  /// A room's reasons over days, weeks or months; see GetRoomReasonSummary.
  @$pb.TagNumber(95)
  GetRoomReasonSummary get getRoomReasonSummary => $_getN(94);
  @$pb.TagNumber(95)
  set getRoomReasonSummary(GetRoomReasonSummary value) => $_setField(95, value);
  @$pb.TagNumber(95)
  $core.bool hasGetRoomReasonSummary() => $_has(94);
  @$pb.TagNumber(95)
  void clearGetRoomReasonSummary() => $_clearField(95);
  @$pb.TagNumber(95)
  GetRoomReasonSummary ensureGetRoomReasonSummary() => $_ensure(94);

  /// A space's electricity meter and its readings; see heating.v1 ELECTRICITY METERS.
  @$pb.TagNumber(96)
  PutElectricityMeter get putElectricityMeter => $_getN(95);
  @$pb.TagNumber(96)
  set putElectricityMeter(PutElectricityMeter value) => $_setField(96, value);
  @$pb.TagNumber(96)
  $core.bool hasPutElectricityMeter() => $_has(95);
  @$pb.TagNumber(96)
  void clearPutElectricityMeter() => $_clearField(96);
  @$pb.TagNumber(96)
  PutElectricityMeter ensurePutElectricityMeter() => $_ensure(95);

  @$pb.TagNumber(97)
  GetSpaceElectricity get getSpaceElectricity => $_getN(96);
  @$pb.TagNumber(97)
  set getSpaceElectricity(GetSpaceElectricity value) => $_setField(97, value);
  @$pb.TagNumber(97)
  $core.bool hasGetSpaceElectricity() => $_has(96);
  @$pb.TagNumber(97)
  void clearGetSpaceElectricity() => $_clearField(97);
  @$pb.TagNumber(97)
  GetSpaceElectricity ensureGetSpaceElectricity() => $_ensure(96);

  /// The gateway's own settings; see GATEWAY SETTINGS.
  @$pb.TagNumber(98)
  GetGatewaySettings get getGatewaySettings => $_getN(97);
  @$pb.TagNumber(98)
  set getGatewaySettings(GetGatewaySettings value) => $_setField(98, value);
  @$pb.TagNumber(98)
  $core.bool hasGetGatewaySettings() => $_has(97);
  @$pb.TagNumber(98)
  void clearGetGatewaySettings() => $_clearField(98);
  @$pb.TagNumber(98)
  GetGatewaySettings ensureGetGatewaySettings() => $_ensure(97);

  @$pb.TagNumber(99)
  SetMakerTextLanguage get setMakerTextLanguage => $_getN(98);
  @$pb.TagNumber(99)
  set setMakerTextLanguage(SetMakerTextLanguage value) => $_setField(99, value);
  @$pb.TagNumber(99)
  $core.bool hasSetMakerTextLanguage() => $_has(98);
  @$pb.TagNumber(99)
  void clearSetMakerTextLanguage() => $_clearField(99);
  @$pb.TagNumber(99)
  SetMakerTextLanguage ensureSetMakerTextLanguage() => $_ensure(98);

  /// A home's floor zones held on their backup control; see heating.v1 FLOOR BACKUP HOLDS.
  @$pb.TagNumber(100)
  GetFloorBackupHolds get getFloorBackupHolds => $_getN(99);
  @$pb.TagNumber(100)
  set getFloorBackupHolds(GetFloorBackupHolds value) => $_setField(100, value);
  @$pb.TagNumber(100)
  $core.bool hasGetFloorBackupHolds() => $_has(99);
  @$pb.TagNumber(100)
  void clearGetFloorBackupHolds() => $_clearField(100);
  @$pb.TagNumber(100)
  GetFloorBackupHolds ensureGetFloorBackupHolds() => $_ensure(99);

  @$pb.TagNumber(101)
  ResetFloorBackupHold get resetFloorBackupHold => $_getN(100);
  @$pb.TagNumber(101)
  set resetFloorBackupHold(ResetFloorBackupHold value) =>
      $_setField(101, value);
  @$pb.TagNumber(101)
  $core.bool hasResetFloorBackupHold() => $_has(100);
  @$pb.TagNumber(101)
  void clearResetFloorBackupHold() => $_clearField(101);
  @$pb.TagNumber(101)
  ResetFloorBackupHold ensureResetFloorBackupHold() => $_ensure(100);

  /// An open plan's advice put aside or handed to a technician; see commissioning.v1 OPEN PLAN.
  @$pb.TagNumber(102)
  DeferOpenPlanAdvice get deferOpenPlanAdvice => $_getN(101);
  @$pb.TagNumber(102)
  set deferOpenPlanAdvice(DeferOpenPlanAdvice value) => $_setField(102, value);
  @$pb.TagNumber(102)
  $core.bool hasDeferOpenPlanAdvice() => $_has(101);
  @$pb.TagNumber(102)
  void clearDeferOpenPlanAdvice() => $_clearField(102);
  @$pb.TagNumber(102)
  DeferOpenPlanAdvice ensureDeferOpenPlanAdvice() => $_ensure(101);

  @$pb.TagNumber(103)
  HandOpenPlanAdvice get handOpenPlanAdvice => $_getN(102);
  @$pb.TagNumber(103)
  set handOpenPlanAdvice(HandOpenPlanAdvice value) => $_setField(103, value);
  @$pb.TagNumber(103)
  $core.bool hasHandOpenPlanAdvice() => $_has(102);
  @$pb.TagNumber(103)
  void clearHandOpenPlanAdvice() => $_clearField(103);
  @$pb.TagNumber(103)
  HandOpenPlanAdvice ensureHandOpenPlanAdvice() => $_ensure(102);

  /// Keeping a heat source's hot-water settings as they are against its add-on finding; see
  /// heating.v1 HEAT CURVE, HOT-WATER ADD-ON.
  @$pb.TagNumber(104)
  KeepHotWaterAddOnFinding get keepHotWaterAddOnFinding => $_getN(103);
  @$pb.TagNumber(104)
  set keepHotWaterAddOnFinding(KeepHotWaterAddOnFinding value) =>
      $_setField(104, value);
  @$pb.TagNumber(104)
  $core.bool hasKeepHotWaterAddOnFinding() => $_has(103);
  @$pb.TagNumber(104)
  void clearKeepHotWaterAddOnFinding() => $_clearField(104);
  @$pb.TagNumber(104)
  KeepHotWaterAddOnFinding ensureKeepHotWaterAddOnFinding() => $_ensure(103);

  /// A heat source's own holiday mode; see heating.v1 HEAT SOURCE HOLIDAY.
  @$pb.TagNumber(105)
  GetHeatSourceHolidays get getHeatSourceHolidays => $_getN(104);
  @$pb.TagNumber(105)
  set getHeatSourceHolidays(GetHeatSourceHolidays value) =>
      $_setField(105, value);
  @$pb.TagNumber(105)
  $core.bool hasGetHeatSourceHolidays() => $_has(104);
  @$pb.TagNumber(105)
  void clearGetHeatSourceHolidays() => $_clearField(105);
  @$pb.TagNumber(105)
  GetHeatSourceHolidays ensureGetHeatSourceHolidays() => $_ensure(104);

  @$pb.TagNumber(106)
  AnswerHeatSourceHoliday get answerHeatSourceHoliday => $_getN(105);
  @$pb.TagNumber(106)
  set answerHeatSourceHoliday(AnswerHeatSourceHoliday value) =>
      $_setField(106, value);
  @$pb.TagNumber(106)
  $core.bool hasAnswerHeatSourceHoliday() => $_has(105);
  @$pb.TagNumber(106)
  void clearAnswerHeatSourceHoliday() => $_clearField(106);
  @$pb.TagNumber(106)
  AnswerHeatSourceHoliday ensureAnswerHeatSourceHoliday() => $_ensure(105);

  /// A plant's hot-water busy times; see heating.v1 HOT-WATER BUSY TIMES.
  @$pb.TagNumber(107)
  GetHotWaterBusyTimes get getHotWaterBusyTimes => $_getN(106);
  @$pb.TagNumber(107)
  set getHotWaterBusyTimes(GetHotWaterBusyTimes value) =>
      $_setField(107, value);
  @$pb.TagNumber(107)
  $core.bool hasGetHotWaterBusyTimes() => $_has(106);
  @$pb.TagNumber(107)
  void clearGetHotWaterBusyTimes() => $_clearField(107);
  @$pb.TagNumber(107)
  GetHotWaterBusyTimes ensureGetHotWaterBusyTimes() => $_ensure(106);

  @$pb.TagNumber(108)
  SetHotWaterBusyTimes get setHotWaterBusyTimes => $_getN(107);
  @$pb.TagNumber(108)
  set setHotWaterBusyTimes(SetHotWaterBusyTimes value) =>
      $_setField(108, value);
  @$pb.TagNumber(108)
  $core.bool hasSetHotWaterBusyTimes() => $_has(107);
  @$pb.TagNumber(108)
  void clearSetHotWaterBusyTimes() => $_clearField(108);
  @$pb.TagNumber(108)
  SetHotWaterBusyTimes ensureSetHotWaterBusyTimes() => $_ensure(107);

  @$pb.TagNumber(109)
  ClearHotWaterBusyTimes get clearHotWaterBusyTimes => $_getN(108);
  @$pb.TagNumber(109)
  set clearHotWaterBusyTimes(ClearHotWaterBusyTimes value) =>
      $_setField(109, value);
  @$pb.TagNumber(109)
  $core.bool hasClearHotWaterBusyTimes() => $_has(108);
  @$pb.TagNumber(109)
  void clearClearHotWaterBusyTimes() => $_clearField(109);
  @$pb.TagNumber(109)
  ClearHotWaterBusyTimes ensureClearHotWaterBusyTimes() => $_ensure(108);

  /// Which of its residents' own sensors a home's room measures with; see SetResidentSensors.
  @$pb.TagNumber(110)
  SetResidentSensors get setResidentSensors => $_getN(109);
  @$pb.TagNumber(110)
  set setResidentSensors(SetResidentSensors value) => $_setField(110, value);
  @$pb.TagNumber(110)
  $core.bool hasSetResidentSensors() => $_has(109);
  @$pb.TagNumber(110)
  void clearSetResidentSensors() => $_clearField(110);
  @$pb.TagNumber(110)
  SetResidentSensors ensureSetResidentSensors() => $_ensure(109);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
