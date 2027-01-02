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

import 'package:fixnum/fixnum.dart' as $fixnum;
import 'package:protobuf/protobuf.dart' as $pb;

import '../../../../google/protobuf/timestamp.pb.dart' as $0;
import '../../climate/v1/climate.pb.dart' as $3;
import '../../device/v1/cluster_state.pb.dart' as $2;
import '../../heating/v1/heating.pb.dart' as $4;
import '../../identity/v1/identity.pb.dart' as $1;
import 'commissioning.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'commissioning.pbenum.dart';

/// Who answered, how and when. Set by the gateway from the caller, never taken from a put,
/// save evidence.
class Provenance extends $pb.GeneratedMessage {
  factory Provenance({
    Party? party,
    Evidence? evidence,
    $0.Timestamp? at,
    $1.UserId? by,
  }) {
    final result = create();
    if (party != null) result.party = party;
    if (evidence != null) result.evidence = evidence;
    if (at != null) result.at = at;
    if (by != null) result.by = by;
    return result;
  }

  Provenance._();

  factory Provenance.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Provenance.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Provenance',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..e<Party>(1, _omitFieldNames ? '' : 'party', $pb.PbFieldType.OE,
        defaultOrMaker: Party.PARTY_UNSPECIFIED,
        valueOf: Party.valueOf,
        enumValues: Party.values)
    ..e<Evidence>(2, _omitFieldNames ? '' : 'evidence', $pb.PbFieldType.OE,
        defaultOrMaker: Evidence.EVIDENCE_UNSPECIFIED,
        valueOf: Evidence.valueOf,
        enumValues: Evidence.values)
    ..aOM<$0.Timestamp>(3, _omitFieldNames ? '' : 'at',
        subBuilder: $0.Timestamp.create)
    ..aOM<$1.UserId>(4, _omitFieldNames ? '' : 'by',
        subBuilder: $1.UserId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Provenance clone() => Provenance()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Provenance copyWith(void Function(Provenance) updates) =>
      super.copyWith((message) => updates(message as Provenance)) as Provenance;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Provenance create() => Provenance._();
  @$core.override
  Provenance createEmptyInstance() => create();
  static $pb.PbList<Provenance> createRepeated() => $pb.PbList<Provenance>();
  @$core.pragma('dart2js:noInline')
  static Provenance getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<Provenance>(create);
  static Provenance? _defaultInstance;

  @$pb.TagNumber(1)
  Party get party => $_getN(0);
  @$pb.TagNumber(1)
  set party(Party value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasParty() => $_has(0);
  @$pb.TagNumber(1)
  void clearParty() => $_clearField(1);

  @$pb.TagNumber(2)
  Evidence get evidence => $_getN(1);
  @$pb.TagNumber(2)
  set evidence(Evidence value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEvidence() => $_has(1);
  @$pb.TagNumber(2)
  void clearEvidence() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.Timestamp get at => $_getN(2);
  @$pb.TagNumber(3)
  set at($0.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearAt() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Timestamp ensureAt() => $_ensure(2);

  /// Unset for AUTOMATIC, and after a household handover. On a home's facts and tests it is
  /// given to the home's residents, and to an installer only on what that installer put,
  /// started or concluded; to anyone else it is left unset, with party kept.
  @$pb.TagNumber(4)
  $1.UserId get by => $_getN(3);
  @$pb.TagNumber(4)
  set by($1.UserId value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasBy() => $_has(3);
  @$pb.TagNumber(4)
  void clearBy() => $_clearField(4);
  @$pb.TagNumber(4)
  $1.UserId ensureBy() => $_ensure(3);
}

/// One heating record (heating.v1), or one binding of it. An output is always named by its
/// proto field name as the heating record puts name it ("output", "sg_ready_block", ...),
/// even a record's only one; an empty field is the record itself, never an output.
class BindingRef extends $pb.GeneratedMessage {
  factory BindingRef({
    $core.String? recordId,
    $core.String? field_2,
  }) {
    final result = create();
    if (recordId != null) result.recordId = recordId;
    if (field_2 != null) result.field_2 = field_2;
    return result;
  }

  BindingRef._();

  factory BindingRef.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BindingRef.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BindingRef',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'recordId')
    ..aOS(2, _omitFieldNames ? '' : 'field')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BindingRef clone() => BindingRef()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BindingRef copyWith(void Function(BindingRef) updates) =>
      super.copyWith((message) => updates(message as BindingRef)) as BindingRef;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BindingRef create() => BindingRef._();
  @$core.override
  BindingRef createEmptyInstance() => create();
  static $pb.PbList<BindingRef> createRepeated() => $pb.PbList<BindingRef>();
  @$core.pragma('dart2js:noInline')
  static BindingRef getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BindingRef>(create);
  static BindingRef? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get recordId => $_getSZ(0);
  @$pb.TagNumber(1)
  set recordId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRecordId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRecordId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get field_2 => $_getSZ(1);
  @$pb.TagNumber(2)
  set field_2($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasField_2() => $_has(1);
  @$pb.TagNumber(2)
  void clearField_2() => $_clearField(2);
}

/// One version of a house template.
class TemplateRef extends $pb.GeneratedMessage {
  factory TemplateRef({
    $core.String? templateId,
    $core.int? version,
  }) {
    final result = create();
    if (templateId != null) result.templateId = templateId;
    if (version != null) result.version = version;
    return result;
  }

  TemplateRef._();

  factory TemplateRef.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TemplateRef.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TemplateRef',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'templateId')
    ..a<$core.int>(2, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TemplateRef clone() => TemplateRef()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TemplateRef copyWith(void Function(TemplateRef) updates) =>
      super.copyWith((message) => updates(message as TemplateRef))
          as TemplateRef;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TemplateRef create() => TemplateRef._();
  @$core.override
  TemplateRef createEmptyInstance() => create();
  static $pb.PbList<TemplateRef> createRepeated() => $pb.PbList<TemplateRef>();
  @$core.pragma('dart2js:noInline')
  static TemplateRef getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TemplateRef>(create);
  static TemplateRef? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get templateId => $_getSZ(0);
  @$pb.TagNumber(1)
  set templateId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTemplateId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTemplateId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.int get version => $_getIZ(1);
  @$pb.TagNumber(2)
  set version($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasVersion() => $_has(1);
  @$pb.TagNumber(2)
  void clearVersion() => $_clearField(2);
}

enum CommissioningFact_Answer { value, unknown, notSet }

class CommissioningFact extends $pb.GeneratedMessage {
  factory CommissioningFact({
    $core.String? factId,
    $1.SpaceId? spaceId,
    $core.String? recordId,
    $core.String? key,
    $2.AttributeValue? value,
    $core.bool? unknown,
    Party? answerer,
    Necessity? necessity,
    Feature? feature,
    Provenance? provenance,
    $fixnum.Int64? revision,
    TemplateRef? deviatesFrom,
    FactTopic? topic,
  }) {
    final result = create();
    if (factId != null) result.factId = factId;
    if (spaceId != null) result.spaceId = spaceId;
    if (recordId != null) result.recordId = recordId;
    if (key != null) result.key = key;
    if (value != null) result.value = value;
    if (unknown != null) result.unknown = unknown;
    if (answerer != null) result.answerer = answerer;
    if (necessity != null) result.necessity = necessity;
    if (feature != null) result.feature = feature;
    if (provenance != null) result.provenance = provenance;
    if (revision != null) result.revision = revision;
    if (deviatesFrom != null) result.deviatesFrom = deviatesFrom;
    if (topic != null) result.topic = topic;
    return result;
  }

  CommissioningFact._();

  factory CommissioningFact.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommissioningFact.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, CommissioningFact_Answer>
      _CommissioningFact_AnswerByTag = {
    5: CommissioningFact_Answer.value,
    6: CommissioningFact_Answer.unknown,
    0: CommissioningFact_Answer.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommissioningFact',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..oo(0, [5, 6])
    ..aOS(1, _omitFieldNames ? '' : 'factId')
    ..aOM<$1.SpaceId>(2, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $1.SpaceId.create)
    ..aOS(3, _omitFieldNames ? '' : 'recordId')
    ..aOS(4, _omitFieldNames ? '' : 'key')
    ..aOM<$2.AttributeValue>(5, _omitFieldNames ? '' : 'value',
        subBuilder: $2.AttributeValue.create)
    ..aOB(6, _omitFieldNames ? '' : 'unknown')
    ..e<Party>(7, _omitFieldNames ? '' : 'answerer', $pb.PbFieldType.OE,
        defaultOrMaker: Party.PARTY_UNSPECIFIED,
        valueOf: Party.valueOf,
        enumValues: Party.values)
    ..e<Necessity>(8, _omitFieldNames ? '' : 'necessity', $pb.PbFieldType.OE,
        defaultOrMaker: Necessity.NECESSITY_UNSPECIFIED,
        valueOf: Necessity.valueOf,
        enumValues: Necessity.values)
    ..e<Feature>(9, _omitFieldNames ? '' : 'feature', $pb.PbFieldType.OE,
        defaultOrMaker: Feature.FEATURE_UNSPECIFIED,
        valueOf: Feature.valueOf,
        enumValues: Feature.values)
    ..aOM<Provenance>(10, _omitFieldNames ? '' : 'provenance',
        subBuilder: Provenance.create)
    ..a<$fixnum.Int64>(
        13, _omitFieldNames ? '' : 'revision', $pb.PbFieldType.OU6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<TemplateRef>(15, _omitFieldNames ? '' : 'deviatesFrom',
        subBuilder: TemplateRef.create)
    ..e<FactTopic>(16, _omitFieldNames ? '' : 'topic', $pb.PbFieldType.OE,
        defaultOrMaker: FactTopic.FACT_TOPIC_UNSPECIFIED,
        valueOf: FactTopic.valueOf,
        enumValues: FactTopic.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningFact clone() => CommissioningFact()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningFact copyWith(void Function(CommissioningFact) updates) =>
      super.copyWith((message) => updates(message as CommissioningFact))
          as CommissioningFact;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommissioningFact create() => CommissioningFact._();
  @$core.override
  CommissioningFact createEmptyInstance() => create();
  static $pb.PbList<CommissioningFact> createRepeated() =>
      $pb.PbList<CommissioningFact>();
  @$core.pragma('dart2js:noInline')
  static CommissioningFact getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommissioningFact>(create);
  static CommissioningFact? _defaultInstance;

  CommissioningFact_Answer whichAnswer() =>
      _CommissioningFact_AnswerByTag[$_whichOneof(0)]!;
  void clearAnswer() => $_clearField($_whichOneof(0));

  /// Assigned by the gateway, opaque; empty when creating.
  @$pb.TagNumber(1)
  $core.String get factId => $_getSZ(0);
  @$pb.TagNumber(1)
  set factId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFactId() => $_has(0);
  @$pb.TagNumber(1)
  void clearFactId() => $_clearField(1);

  /// The space the fact is about: a building, a home or a room.
  @$pb.TagNumber(2)
  $1.SpaceId get spaceId => $_getN(1);
  @$pb.TagNumber(2)
  set spaceId($1.SpaceId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSpaceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSpaceId() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.SpaceId ensureSpaceId() => $_ensure(1);

  /// A heating record within that space the fact is about. Empty: the space itself.
  @$pb.TagNumber(3)
  $core.String get recordId => $_getSZ(2);
  @$pb.TagNumber(3)
  set recordId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRecordId() => $_has(2);
  @$pb.TagNumber(3)
  void clearRecordId() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.String get key => $_getSZ(3);
  @$pb.TagNumber(4)
  set key($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasKey() => $_has(3);
  @$pb.TagNumber(4)
  void clearKey() => $_clearField(4);

  @$pb.TagNumber(5)
  $2.AttributeValue get value => $_getN(4);
  @$pb.TagNumber(5)
  set value($2.AttributeValue value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasValue() => $_has(4);
  @$pb.TagNumber(5)
  void clearValue() => $_clearField(5);
  @$pb.TagNumber(5)
  $2.AttributeValue ensureValue() => $_ensure(4);

  /// "Don't know": an answer, which lists the fact as a need for the next party who can
  /// answer it. Only true is sent; false is refused.
  @$pb.TagNumber(6)
  $core.bool get unknown => $_getBF(5);
  @$pb.TagNumber(6)
  set unknown($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(6)
  $core.bool hasUnknown() => $_has(5);
  @$pb.TagNumber(6)
  void clearUnknown() => $_clearField(6);

  /// From the gateway's catalogue.
  @$pb.TagNumber(7)
  Party get answerer => $_getN(6);
  @$pb.TagNumber(7)
  set answerer(Party value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasAnswerer() => $_has(6);
  @$pb.TagNumber(7)
  void clearAnswerer() => $_clearField(7);

  @$pb.TagNumber(8)
  Necessity get necessity => $_getN(7);
  @$pb.TagNumber(8)
  set necessity(Necessity value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasNecessity() => $_has(7);
  @$pb.TagNumber(8)
  void clearNecessity() => $_clearField(8);

  /// For FOR_FEATURE.
  @$pb.TagNumber(9)
  Feature get feature => $_getN(8);
  @$pb.TagNumber(9)
  set feature(Feature value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasFeature() => $_has(8);
  @$pb.TagNumber(9)
  void clearFeature() => $_clearField(9);

  @$pb.TagNumber(10)
  Provenance get provenance => $_getN(9);
  @$pb.TagNumber(10)
  set provenance(Provenance value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasProvenance() => $_has(9);
  @$pb.TagNumber(10)
  void clearProvenance() => $_clearField(10);
  @$pb.TagNumber(10)
  Provenance ensureProvenance() => $_ensure(9);

  /// Set by the gateway and bumped by every change; a put that replaces a fact, and a
  /// remove, names the revision it acts on.
  @$pb.TagNumber(13)
  $fixnum.Int64 get revision => $_getI64(10);
  @$pb.TagNumber(13)
  set revision($fixnum.Int64 value) => $_setInt64(10, value);
  @$pb.TagNumber(13)
  $core.bool hasRevision() => $_has(10);
  @$pb.TagNumber(13)
  void clearRevision() => $_clearField(13);

  /// Set: this answer departs from that version of a template, the home's when it was
  /// recorded.
  @$pb.TagNumber(15)
  TemplateRef get deviatesFrom => $_getN(11);
  @$pb.TagNumber(15)
  set deviatesFrom(TemplateRef value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasDeviatesFrom() => $_has(11);
  @$pb.TagNumber(15)
  void clearDeviatesFrom() => $_clearField(15);
  @$pb.TagNumber(15)
  TemplateRef ensureDeviatesFrom() => $_ensure(11);

  /// From the gateway's catalogue.
  @$pb.TagNumber(16)
  FactTopic get topic => $_getN(12);
  @$pb.TagNumber(16)
  set topic(FactTopic value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasTopic() => $_has(12);
  @$pb.TagNumber(16)
  void clearTopic() => $_clearField(16);
}

/// One answer in a house template.
class TemplateFact extends $pb.GeneratedMessage {
  factory TemplateFact({
    $core.String? key,
    $core.String? subjectLabel,
    $2.AttributeValue? value,
  }) {
    final result = create();
    if (key != null) result.key = key;
    if (subjectLabel != null) result.subjectLabel = subjectLabel;
    if (value != null) result.value = value;
    return result;
  }

  TemplateFact._();

  factory TemplateFact.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TemplateFact.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TemplateFact',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'key')
    ..aOS(2, _omitFieldNames ? '' : 'subjectLabel')
    ..aOM<$2.AttributeValue>(3, _omitFieldNames ? '' : 'value',
        subBuilder: $2.AttributeValue.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TemplateFact clone() => TemplateFact()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TemplateFact copyWith(void Function(TemplateFact) updates) =>
      super.copyWith((message) => updates(message as TemplateFact))
          as TemplateFact;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TemplateFact create() => TemplateFact._();
  @$core.override
  TemplateFact createEmptyInstance() => create();
  static $pb.PbList<TemplateFact> createRepeated() =>
      $pb.PbList<TemplateFact>();
  @$core.pragma('dart2js:noInline')
  static TemplateFact getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TemplateFact>(create);
  static TemplateFact? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get key => $_getSZ(0);
  @$pb.TagNumber(1)
  set key($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearKey() => $_clearField(1);

  /// What it is about, as named on the drawing ("SL 2", "Bathroom"). Empty: the house.
  @$pb.TagNumber(2)
  $core.String get subjectLabel => $_getSZ(1);
  @$pb.TagNumber(2)
  set subjectLabel($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSubjectLabel() => $_has(1);
  @$pb.TagNumber(2)
  void clearSubjectLabel() => $_clearField(2);

  @$pb.TagNumber(3)
  $2.AttributeValue get value => $_getN(2);
  @$pb.TagNumber(3)
  set value($2.AttributeValue value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasValue() => $_has(2);
  @$pb.TagNumber(3)
  void clearValue() => $_clearField(3);
  @$pb.TagNumber(3)
  $2.AttributeValue ensureValue() => $_ensure(2);
}

/// One house type of a building, as built. The owner organisation's.
class HouseTemplate extends $pb.GeneratedMessage {
  factory HouseTemplate({
    $core.String? templateId,
    $1.SpaceId? buildingId,
    $core.String? name,
    $core.int? version,
    $core.Iterable<TemplateFact>? facts,
    Provenance? provenance,
  }) {
    final result = create();
    if (templateId != null) result.templateId = templateId;
    if (buildingId != null) result.buildingId = buildingId;
    if (name != null) result.name = name;
    if (version != null) result.version = version;
    if (facts != null) result.facts.addAll(facts);
    if (provenance != null) result.provenance = provenance;
    return result;
  }

  HouseTemplate._();

  factory HouseTemplate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory HouseTemplate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HouseTemplate',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'templateId')
    ..aOM<$1.SpaceId>(2, _omitFieldNames ? '' : 'buildingId',
        subBuilder: $1.SpaceId.create)
    ..aOS(3, _omitFieldNames ? '' : 'name')
    ..a<$core.int>(4, _omitFieldNames ? '' : 'version', $pb.PbFieldType.OU3)
    ..pc<TemplateFact>(5, _omitFieldNames ? '' : 'facts', $pb.PbFieldType.PM,
        subBuilder: TemplateFact.create)
    ..aOM<Provenance>(6, _omitFieldNames ? '' : 'provenance',
        subBuilder: Provenance.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HouseTemplate clone() => HouseTemplate()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HouseTemplate copyWith(void Function(HouseTemplate) updates) =>
      super.copyWith((message) => updates(message as HouseTemplate))
          as HouseTemplate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static HouseTemplate create() => HouseTemplate._();
  @$core.override
  HouseTemplate createEmptyInstance() => create();
  static $pb.PbList<HouseTemplate> createRepeated() =>
      $pb.PbList<HouseTemplate>();
  @$core.pragma('dart2js:noInline')
  static HouseTemplate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HouseTemplate>(create);
  static HouseTemplate? _defaultInstance;

  /// Assigned by the gateway, opaque; empty when creating.
  @$pb.TagNumber(1)
  $core.String get templateId => $_getSZ(0);
  @$pb.TagNumber(1)
  set templateId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTemplateId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTemplateId() => $_clearField(1);

  @$pb.TagNumber(2)
  $1.SpaceId get buildingId => $_getN(1);
  @$pb.TagNumber(2)
  set buildingId($1.SpaceId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasBuildingId() => $_has(1);
  @$pb.TagNumber(2)
  void clearBuildingId() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.SpaceId ensureBuildingId() => $_ensure(1);

  @$pb.TagNumber(3)
  $core.String get name => $_getSZ(2);
  @$pb.TagNumber(3)
  set name($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasName() => $_has(2);
  @$pb.TagNumber(3)
  void clearName() => $_clearField(3);

  /// Set by the gateway and bumped by every put; a put that replaces a template names the
  /// version it replaces. A version once given is never given to other content.
  @$pb.TagNumber(4)
  $core.int get version => $_getIZ(3);
  @$pb.TagNumber(4)
  set version($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasVersion() => $_has(3);
  @$pb.TagNumber(4)
  void clearVersion() => $_clearField(4);

  @$pb.TagNumber(5)
  $pb.PbList<TemplateFact> get facts => $_getList(4);

  /// Who put this version, set by the gateway; its evidence is DRAWING. provenance.by is
  /// given to the owner organisation only, and left unset for residents and installers.
  @$pb.TagNumber(6)
  Provenance get provenance => $_getN(5);
  @$pb.TagNumber(6)
  set provenance(Provenance value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasProvenance() => $_has(5);
  @$pb.TagNumber(6)
  void clearProvenance() => $_clearField(6);
  @$pb.TagNumber(6)
  Provenance ensureProvenance() => $_ensure(5);
}

enum Need_What { factKey, test, notSet }

/// A fact or a test a feature needs, and who can provide it.
class Need extends $pb.GeneratedMessage {
  factory Need({
    $core.String? factKey,
    TestKind? test,
    $1.SpaceId? spaceId,
    Party? answerer,
    BindingRef? binding,
    FactTopic? factTopic,
  }) {
    final result = create();
    if (factKey != null) result.factKey = factKey;
    if (test != null) result.test = test;
    if (spaceId != null) result.spaceId = spaceId;
    if (answerer != null) result.answerer = answerer;
    if (binding != null) result.binding = binding;
    if (factTopic != null) result.factTopic = factTopic;
    return result;
  }

  Need._();

  factory Need.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory Need.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, Need_What> _Need_WhatByTag = {
    1: Need_What.factKey,
    2: Need_What.test,
    0: Need_What.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'Need',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..oo(0, [1, 2])
    ..aOS(1, _omitFieldNames ? '' : 'factKey')
    ..e<TestKind>(2, _omitFieldNames ? '' : 'test', $pb.PbFieldType.OE,
        defaultOrMaker: TestKind.TEST_KIND_UNSPECIFIED,
        valueOf: TestKind.valueOf,
        enumValues: TestKind.values)
    ..aOM<$1.SpaceId>(3, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $1.SpaceId.create)
    ..e<Party>(5, _omitFieldNames ? '' : 'answerer', $pb.PbFieldType.OE,
        defaultOrMaker: Party.PARTY_UNSPECIFIED,
        valueOf: Party.valueOf,
        enumValues: Party.values)
    ..aOM<BindingRef>(7, _omitFieldNames ? '' : 'binding',
        subBuilder: BindingRef.create)
    ..e<FactTopic>(8, _omitFieldNames ? '' : 'factTopic', $pb.PbFieldType.OE,
        defaultOrMaker: FactTopic.FACT_TOPIC_UNSPECIFIED,
        valueOf: FactTopic.valueOf,
        enumValues: FactTopic.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Need clone() => Need()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  Need copyWith(void Function(Need) updates) =>
      super.copyWith((message) => updates(message as Need)) as Need;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static Need create() => Need._();
  @$core.override
  Need createEmptyInstance() => create();
  static $pb.PbList<Need> createRepeated() => $pb.PbList<Need>();
  @$core.pragma('dart2js:noInline')
  static Need getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<Need>(create);
  static Need? _defaultInstance;

  Need_What whichWhat() => _Need_WhatByTag[$_whichOneof(0)]!;
  void clearWhat() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get factKey => $_getSZ(0);
  @$pb.TagNumber(1)
  set factKey($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasFactKey() => $_has(0);
  @$pb.TagNumber(1)
  void clearFactKey() => $_clearField(1);

  @$pb.TagNumber(2)
  TestKind get test => $_getN(1);
  @$pb.TagNumber(2)
  set test(TestKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTest() => $_has(1);
  @$pb.TagNumber(2)
  void clearTest() => $_clearField(2);

  /// What it is needed about. For a fact, CommissioningFact.space_id and record_id, with
  /// binding.field empty; for a test, what it runs on, as CommissioningTest.binding.
  @$pb.TagNumber(3)
  $1.SpaceId get spaceId => $_getN(2);
  @$pb.TagNumber(3)
  set spaceId($1.SpaceId value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasSpaceId() => $_has(2);
  @$pb.TagNumber(3)
  void clearSpaceId() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.SpaceId ensureSpaceId() => $_ensure(2);

  @$pb.TagNumber(5)
  Party get answerer => $_getN(3);
  @$pb.TagNumber(5)
  set answerer(Party value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasAnswerer() => $_has(3);
  @$pb.TagNumber(5)
  void clearAnswerer() => $_clearField(5);

  @$pb.TagNumber(7)
  BindingRef get binding => $_getN(4);
  @$pb.TagNumber(7)
  set binding(BindingRef value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasBinding() => $_has(4);
  @$pb.TagNumber(7)
  void clearBinding() => $_clearField(7);
  @$pb.TagNumber(7)
  BindingRef ensureBinding() => $_ensure(4);

  /// For a fact, its CommissioningFact.topic.
  @$pb.TagNumber(8)
  FactTopic get factTopic => $_getN(5);
  @$pb.TagNumber(8)
  set factTopic(FactTopic value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasFactTopic() => $_has(5);
  @$pb.TagNumber(8)
  void clearFactTopic() => $_clearField(8);
}

class FeatureBlock extends $pb.GeneratedMessage {
  factory FeatureBlock({
    BlockReason? reason,
    $1.DeviceId? deviceId,
    BindingRef? binding,
  }) {
    final result = create();
    if (reason != null) result.reason = reason;
    if (deviceId != null) result.deviceId = deviceId;
    if (binding != null) result.binding = binding;
    return result;
  }

  FeatureBlock._();

  factory FeatureBlock.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory FeatureBlock.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FeatureBlock',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..e<BlockReason>(1, _omitFieldNames ? '' : 'reason', $pb.PbFieldType.OE,
        defaultOrMaker: BlockReason.BLOCK_REASON_UNSPECIFIED,
        valueOf: BlockReason.valueOf,
        enumValues: BlockReason.values)
    ..aOM<$1.DeviceId>(3, _omitFieldNames ? '' : 'deviceId',
        subBuilder: $1.DeviceId.create)
    ..aOM<BindingRef>(5, _omitFieldNames ? '' : 'binding',
        subBuilder: BindingRef.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FeatureBlock clone() => FeatureBlock()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FeatureBlock copyWith(void Function(FeatureBlock) updates) =>
      super.copyWith((message) => updates(message as FeatureBlock))
          as FeatureBlock;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FeatureBlock create() => FeatureBlock._();
  @$core.override
  FeatureBlock createEmptyInstance() => create();
  static $pb.PbList<FeatureBlock> createRepeated() =>
      $pb.PbList<FeatureBlock>();
  @$core.pragma('dart2js:noInline')
  static FeatureBlock getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FeatureBlock>(create);
  static FeatureBlock? _defaultInstance;

  @$pb.TagNumber(1)
  BlockReason get reason => $_getN(0);
  @$pb.TagNumber(1)
  set reason(BlockReason value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasReason() => $_has(0);
  @$pb.TagNumber(1)
  void clearReason() => $_clearField(1);

  /// The binding, and the device, it is blocked on.
  @$pb.TagNumber(3)
  $1.DeviceId get deviceId => $_getN(1);
  @$pb.TagNumber(3)
  set deviceId($1.DeviceId value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasDeviceId() => $_has(1);
  @$pb.TagNumber(3)
  void clearDeviceId() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.DeviceId ensureDeviceId() => $_ensure(1);

  @$pb.TagNumber(5)
  BindingRef get binding => $_getN(2);
  @$pb.TagNumber(5)
  set binding(BindingRef value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasBinding() => $_has(2);
  @$pb.TagNumber(5)
  void clearBinding() => $_clearField(5);
  @$pb.TagNumber(5)
  BindingRef ensureBinding() => $_ensure(2);
}

/// One feature of one home. WORKS when every heating record of the feature in the home may
/// be driven and nothing it needs is missing.
class FeatureStatus extends $pb.GeneratedMessage {
  factory FeatureStatus({
    Feature? feature,
    FeatureState? state,
    $core.Iterable<Need>? needs,
    $core.Iterable<FeatureBlock>? blocks,
    $core.Iterable<PriceRuleReadiness>? priceRuleReadiness,
  }) {
    final result = create();
    if (feature != null) result.feature = feature;
    if (state != null) result.state = state;
    if (needs != null) result.needs.addAll(needs);
    if (blocks != null) result.blocks.addAll(blocks);
    if (priceRuleReadiness != null)
      result.priceRuleReadiness.addAll(priceRuleReadiness);
    return result;
  }

  FeatureStatus._();

  factory FeatureStatus.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory FeatureStatus.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FeatureStatus',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..e<Feature>(1, _omitFieldNames ? '' : 'feature', $pb.PbFieldType.OE,
        defaultOrMaker: Feature.FEATURE_UNSPECIFIED,
        valueOf: Feature.valueOf,
        enumValues: Feature.values)
    ..e<FeatureState>(2, _omitFieldNames ? '' : 'state', $pb.PbFieldType.OE,
        defaultOrMaker: FeatureState.FEATURE_STATE_UNSPECIFIED,
        valueOf: FeatureState.valueOf,
        enumValues: FeatureState.values)
    ..pc<Need>(3, _omitFieldNames ? '' : 'needs', $pb.PbFieldType.PM,
        subBuilder: Need.create)
    ..pc<FeatureBlock>(4, _omitFieldNames ? '' : 'blocks', $pb.PbFieldType.PM,
        subBuilder: FeatureBlock.create)
    ..pc<PriceRuleReadiness>(
        5, _omitFieldNames ? '' : 'priceRuleReadiness', $pb.PbFieldType.PM,
        subBuilder: PriceRuleReadiness.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FeatureStatus clone() => FeatureStatus()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FeatureStatus copyWith(void Function(FeatureStatus) updates) =>
      super.copyWith((message) => updates(message as FeatureStatus))
          as FeatureStatus;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FeatureStatus create() => FeatureStatus._();
  @$core.override
  FeatureStatus createEmptyInstance() => create();
  static $pb.PbList<FeatureStatus> createRepeated() =>
      $pb.PbList<FeatureStatus>();
  @$core.pragma('dart2js:noInline')
  static FeatureStatus getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FeatureStatus>(create);
  static FeatureStatus? _defaultInstance;

  @$pb.TagNumber(1)
  Feature get feature => $_getN(0);
  @$pb.TagNumber(1)
  set feature(Feature value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFeature() => $_has(0);
  @$pb.TagNumber(1)
  void clearFeature() => $_clearField(1);

  @$pb.TagNumber(2)
  FeatureState get state => $_getN(1);
  @$pb.TagNumber(2)
  set state(FeatureState value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasState() => $_has(1);
  @$pb.TagNumber(2)
  void clearState() => $_clearField(2);

  @$pb.TagNumber(3)
  $pb.PbList<Need> get needs => $_getList(2);

  @$pb.TagNumber(4)
  $pb.PbList<FeatureBlock> get blocks => $_getList(3);

  /// On FEATURE_PLANT, one per price rule of the home's own plants (heating.v1.HeatingPlant.space_id
  /// the home) in SHADOW or LIVE, ordered by plant, then rule: how far each has shown it is ready
  /// for LIVE (READINESS). Given to the home's residents only; empty to anyone else
  /// (CommissioningProfile.price_rule_readiness_withheld), and on every other feature.
  @$pb.TagNumber(5)
  $pb.PbList<PriceRuleReadiness> get priceRuleReadiness => $_getList(4);
}

/// One price rule of one plant of a home, and how far it has shown it is ready for LIVE
/// (READINESS).
class PriceRuleReadiness extends $pb.GeneratedMessage {
  factory PriceRuleReadiness({
    $core.String? plantId,
    $4.PriceRule? rule,
    $core.bool? ready,
    $core.Iterable<ReadinessGate>? gates,
    $core.int? roomsLeftOut,
    $core.int? daysWithoutPrices,
    $core.int? windowDays,
    $0.Timestamp? readySince,
    $3.ComfortPreference? widerComfort,
    $core.bool? peakChargeIncluded,
    $core.String? comfortCostSeenOn,
    $core.Iterable<$1.SpaceId>? ownBandRoomIds,
    $core.Iterable<LiveHold>? liveHolds,
    $core.String? earliestReadyOn,
    $core.int? roomsWithoutModel,
  }) {
    final result = create();
    if (plantId != null) result.plantId = plantId;
    if (rule != null) result.rule = rule;
    if (ready != null) result.ready = ready;
    if (gates != null) result.gates.addAll(gates);
    if (roomsLeftOut != null) result.roomsLeftOut = roomsLeftOut;
    if (daysWithoutPrices != null) result.daysWithoutPrices = daysWithoutPrices;
    if (windowDays != null) result.windowDays = windowDays;
    if (readySince != null) result.readySince = readySince;
    if (widerComfort != null) result.widerComfort = widerComfort;
    if (peakChargeIncluded != null)
      result.peakChargeIncluded = peakChargeIncluded;
    if (comfortCostSeenOn != null) result.comfortCostSeenOn = comfortCostSeenOn;
    if (ownBandRoomIds != null) result.ownBandRoomIds.addAll(ownBandRoomIds);
    if (liveHolds != null) result.liveHolds.addAll(liveHolds);
    if (earliestReadyOn != null) result.earliestReadyOn = earliestReadyOn;
    if (roomsWithoutModel != null) result.roomsWithoutModel = roomsWithoutModel;
    return result;
  }

  PriceRuleReadiness._();

  factory PriceRuleReadiness.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PriceRuleReadiness.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PriceRuleReadiness',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'plantId')
    ..e<$4.PriceRule>(2, _omitFieldNames ? '' : 'rule', $pb.PbFieldType.OE,
        defaultOrMaker: $4.PriceRule.PRICE_RULE_UNSPECIFIED,
        valueOf: $4.PriceRule.valueOf,
        enumValues: $4.PriceRule.values)
    ..aOB(3, _omitFieldNames ? '' : 'ready')
    ..pc<ReadinessGate>(4, _omitFieldNames ? '' : 'gates', $pb.PbFieldType.PM,
        subBuilder: ReadinessGate.create)
    ..a<$core.int>(
        5, _omitFieldNames ? '' : 'roomsLeftOut', $pb.PbFieldType.OU3)
    ..a<$core.int>(
        6, _omitFieldNames ? '' : 'daysWithoutPrices', $pb.PbFieldType.OU3)
    ..a<$core.int>(7, _omitFieldNames ? '' : 'windowDays', $pb.PbFieldType.OU3)
    ..aOM<$0.Timestamp>(8, _omitFieldNames ? '' : 'readySince',
        subBuilder: $0.Timestamp.create)
    ..aOM<$3.ComfortPreference>(9, _omitFieldNames ? '' : 'widerComfort',
        subBuilder: $3.ComfortPreference.create)
    ..aOB(10, _omitFieldNames ? '' : 'peakChargeIncluded')
    ..aOS(11, _omitFieldNames ? '' : 'comfortCostSeenOn')
    ..pc<$1.SpaceId>(
        12, _omitFieldNames ? '' : 'ownBandRoomIds', $pb.PbFieldType.PM,
        subBuilder: $1.SpaceId.create)
    ..pc<LiveHold>(13, _omitFieldNames ? '' : 'liveHolds', $pb.PbFieldType.PM,
        subBuilder: LiveHold.create)
    ..aOS(14, _omitFieldNames ? '' : 'earliestReadyOn')
    ..a<$core.int>(
        15, _omitFieldNames ? '' : 'roomsWithoutModel', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PriceRuleReadiness clone() => PriceRuleReadiness()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PriceRuleReadiness copyWith(void Function(PriceRuleReadiness) updates) =>
      super.copyWith((message) => updates(message as PriceRuleReadiness))
          as PriceRuleReadiness;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PriceRuleReadiness create() => PriceRuleReadiness._();
  @$core.override
  PriceRuleReadiness createEmptyInstance() => create();
  static $pb.PbList<PriceRuleReadiness> createRepeated() =>
      $pb.PbList<PriceRuleReadiness>();
  @$core.pragma('dart2js:noInline')
  static PriceRuleReadiness getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PriceRuleReadiness>(create);
  static PriceRuleReadiness? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get plantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set plantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasPlantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearPlantId() => $_clearField(1);

  @$pb.TagNumber(2)
  $4.PriceRule get rule => $_getN(1);
  @$pb.TagNumber(2)
  set rule($4.PriceRule value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasRule() => $_has(1);
  @$pb.TagNumber(2)
  void clearRule() => $_clearField(2);

  /// In SHADOW: every gate is met. Always false for a rule LIVE.
  @$pb.TagNumber(3)
  $core.bool get ready => $_getBF(2);
  @$pb.TagNumber(3)
  set ready($core.bool value) => $_setBool(2, value);
  @$pb.TagNumber(3)
  $core.bool hasReady() => $_has(2);
  @$pb.TagNumber(3)
  void clearReady() => $_clearField(3);

  /// In SHADOW: one per gate the rule is judged by, in the order of ReadinessGateKind. Empty for a
  /// rule LIVE.
  @$pb.TagNumber(4)
  $pb.PbList<ReadinessGate> get gates => $_getList(3);

  /// The rooms the plant heats in the home that the gateway could not judge on the latest day
  /// counted for want of a temperature heard recently enough (READINESS, THE EVIDENCE), so that a
  /// client can say they were left out. A room it hears but has no fitted model for is counted in
  /// rooms_without_model instead, never here.
  @$pb.TagNumber(5)
  $core.int get roomsLeftOut => $_getIZ(4);
  @$pb.TagNumber(5)
  set roomsLeftOut($core.int value) => $_setUnsignedInt32(4, value);
  @$pb.TagNumber(5)
  $core.bool hasRoomsLeftOut() => $_has(4);
  @$pb.TagNumber(5)
  void clearRoomsLeftOut() => $_clearField(5);

  /// The days of the window that did not count, for a day-ahead price missing in any quarter hour.
  @$pb.TagNumber(6)
  $core.int get daysWithoutPrices => $_getIZ(5);
  @$pb.TagNumber(6)
  set daysWithoutPrices($core.int value) => $_setUnsignedInt32(5, value);
  @$pb.TagNumber(6)
  $core.bool hasDaysWithoutPrices() => $_has(5);
  @$pb.TagNumber(6)
  void clearDaysWithoutPrices() => $_clearField(6);

  /// The most days the window holds.
  @$pb.TagNumber(7)
  $core.int get windowDays => $_getIZ(6);
  @$pb.TagNumber(7)
  set windowDays($core.int value) => $_setUnsignedInt32(6, value);
  @$pb.TagNumber(7)
  $core.bool hasWindowDays() => $_has(6);
  @$pb.TagNumber(7)
  void clearWindowDays() => $_clearField(7);

  /// Since when every gate has been met without a break; unset while the rule is not ready. In the
  /// rolling window a rule can be ready, not ready and ready again within one stretch in SHADOW:
  /// this is the start of the latest unbroken run.
  @$pb.TagNumber(8)
  $0.Timestamp get readySince => $_getN(7);
  @$pb.TagNumber(8)
  set readySince($0.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasReadySince() => $_has(7);
  @$pb.TagNumber(8)
  void clearReadySince() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Timestamp ensureReadySince() => $_ensure(7);

  /// Where the rule is not ready in the household's band, and a wider band the gateway scores
  /// (heating.v1.ShadowBandSeries) would meet every gate, both over the same days and over that
  /// band's own latest window_days: the narrowest such band, as the home's comfort preference
  /// that gives it, so that a client can offer it as it stands (webrtc.v1.SetComfortPreference).
  /// Offered where the gates not met in the household's band are its blocks
  /// (READINESS_GATE_KIND_MODELLED_BLOCKS), its saving (READINESS_GATE_KIND_SAVING_AFTER_COSTS)
  /// or both; and where the household has chosen no preference for its home, whichever they are.
  /// Never for a comfort cost (READINESS_GATE_KIND_NO_COMFORT_COST) in a band the household
  /// chose. Several gates may so be not met beside it: a client says that the wider band meets
  /// every gate, not that the saving alone is missing. A gateway may leave it out where only the
  /// blocks are too few and waiting will bring them, and for a rule that no room's band changes.
  /// Unset otherwise.
  @$pb.TagNumber(9)
  $3.ComfortPreference get widerComfort => $_getN(8);
  @$pb.TagNumber(9)
  set widerComfort($3.ComfortPreference value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasWiderComfort() => $_has(8);
  @$pb.TagNumber(9)
  void clearWiderComfort() => $_clearField(9);
  @$pb.TagNumber(9)
  $3.ComfortPreference ensureWiderComfort() => $_ensure(8);

  /// Whether the saving gate takes the grid's power peak charge into account. False: the saving is
  /// that of the energy moved and avoided, its recovery taken off, and a client says that a peak
  /// charge is not included.
  @$pb.TagNumber(10)
  $core.bool get peakChargeIncluded => $_getBF(9);
  @$pb.TagNumber(10)
  set peakChargeIncluded($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(10)
  $core.bool hasPeakChargeIncluded() => $_has(9);
  @$pb.TagNumber(10)
  void clearPeakChargeIncluded() => $_clearField(10);

  /// For a rule LIVE: the latest day scored since it was put LIVE on which a room it judges fell
  /// below its comfort band during one of its blocks or soon after (heating.v1.ShadowDay
  /// breach_quarters), or, for PRICE_RULE_HOT_WATER, which judges no room, its hot water missed a
  /// busy time or reached its floor where, as the heat source ran by itself, it did not
  /// (heating.v1.HotWaterScheduleScore busy_misses, floor_quarters), as an ISO 8601 local calendar date (YYYY-MM-DD), so that a client can say so and
  /// offer SHADOW again. Empty where there is none, and for a rule in SHADOW.
  @$pb.TagNumber(11)
  $core.String get comfortCostSeenOn => $_getSZ(10);
  @$pb.TagNumber(11)
  set comfortCostSeenOn($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasComfortCostSeenOn() => $_has(10);
  @$pb.TagNumber(11)
  void clearComfortCostSeenOn() => $_clearField(11);

  /// Set together with wider_comfort: the rooms the plant heats in the home that hold a comfort
  /// preference of their own (climate.v1.ComfortPreference), which the home's preference does not
  /// change. wider_comfort was judged with every room the rule judges on its band, so it holds
  /// only if these rooms are widened too, or follow the home's preference again. A client offers
  /// the home's change and names these rooms, so that the household can choose to change them for
  /// the saving. Empty where wider_comfort is unset, or where no such room has a preference of its
  /// own. Given as the readiness is (READINESS, WHO SEES IT).
  @$pb.TagNumber(12)
  $pb.PbList<$1.SpaceId> get ownBandRoomIds => $_getList(11);

  /// What holds the rule from driving besides its evidence (READINESS, LIVE HOLDS): in SHADOW, each
  /// precondition webrtc.v1.SetPriceRuleMode refuses LIVE for now; LIVE, each it drives nothing for
  /// meanwhile. ready is not changed by them. Empty where none holds.
  @$pb.TagNumber(13)
  $pb.PbList<LiveHold> get liveHolds => $_getList(12);

  /// In SHADOW, while the rule is not ready: the first day on which this readiness can read ready
  /// if each day from now on scores clean, as an ISO 8601 calendar date (YYYY-MM-DD) in the
  /// building's time zone (identity.v1.Space.time_zone), so that a client can say when it may be
  /// ready rather than only that it is not. A day is scored after it ends, so this is the day after
  /// the last day the rule needs has been scored. A day scores clean where every quarter hour has a
  /// day-ahead price, every room the rule judges stays within its comfort band as
  /// READINESS_GATE_KIND_NO_COMFORT_COST judges it, and, where the rule is
  /// judged by READINESS_GATE_KIND_EXTRA_COMPRESSOR_STARTS, its starts stay within that gate's
  /// need. The gateway works it out, from each gate not met: a gate judged over the window is met
  /// once its last failing day has left the window; READINESS_GATE_KIND_PRICED_DAYS needs that
  /// many more clean days. A client never works it out from have and need. Unset where waiting
  /// alone cannot make the rule ready: where a gate not met is one the coming days would not change
  /// by being clean (READINESS_GATE_KIND_MODELLED_BLOCKS, since a clean day may decide no block;
  /// READINESS_GATE_KIND_ROOMS_JUDGED; READINESS_GATE_KIND_SAVING_AFTER_COSTS;
  /// READINESS_GATE_KIND_NEAR_TARGET and READINESS_GATE_KIND_ABOVE_TARGET, since a clean day says
  /// nothing of how near its target the rule keeps a room), where the rule is ready or LIVE, and
  /// where a live hold names "rule_not_drivable". It is a day the rule could read ready on, never a
  /// promise: a gate met now may stop being met as the days that meet it leave the window, so a
  /// client says "at the earliest", and shows the day this readiness gives each time.
  @$pb.TagNumber(14)
  $core.String get earliestReadyOn => $_getSZ(13);
  @$pb.TagNumber(14)
  set earliestReadyOn($core.String value) => $_setString(13, value);
  @$pb.TagNumber(14)
  $core.bool hasEarliestReadyOn() => $_has(13);
  @$pb.TagNumber(14)
  void clearEarliestReadyOn() => $_clearField(14);

  /// The rooms the plant heats in the home whose temperature the gateway hears but which it could
  /// not judge on the latest day counted, because the model the rule is judged through cannot be
  /// run for them yet (READINESS, THE EVIDENCE): for heating.v1.PRICE_RULE_FLOOR_TIME_SHARE, a
  /// control room whose zones the gateway drives but none of which has a fitted model, or whose
  /// slab is not yet tracked to the day's start (after a gap in its readings). So that a client can
  /// say they are not judged yet, rather than that they went unheard. 0 for a rule judged without
  /// such a model.
  @$pb.TagNumber(15)
  $core.int get roomsWithoutModel => $_getIZ(14);
  @$pb.TagNumber(15)
  set roomsWithoutModel($core.int value) => $_setUnsignedInt32(14, value);
  @$pb.TagNumber(15)
  $core.bool hasRoomsWithoutModel() => $_has(14);
  @$pb.TagNumber(15)
  void clearRoomsWithoutModel() => $_clearField(15);
}

/// One precondition of LIVE that holds a price rule from driving (READINESS, LIVE HOLDS), named as
/// webrtc.v1.SetPriceRuleMode names its refusal, so that a client words both alike.
class LiveHold extends $pb.GeneratedMessage {
  factory LiveHold({
    $core.String? reason,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>? metadata,
  }) {
    final result = create();
    if (reason != null) result.reason = reason;
    if (metadata != null) result.metadata.addEntries(metadata);
    return result;
  }

  LiveHold._();

  factory LiveHold.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory LiveHold.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LiveHold',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'reason')
    ..m<$core.String, $core.String>(2, _omitFieldNames ? '' : 'metadata',
        entryClassName: 'LiveHold.MetadataEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('kusinta.iot.commissioning.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LiveHold clone() => LiveHold()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LiveHold copyWith(void Function(LiveHold) updates) =>
      super.copyWith((message) => updates(message as LiveHold)) as LiveHold;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static LiveHold create() => LiveHold._();
  @$core.override
  LiveHold createEmptyInstance() => create();
  static $pb.PbList<LiveHold> createRepeated() => $pb.PbList<LiveHold>();
  @$core.pragma('dart2js:noInline')
  static LiveHold getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<LiveHold>(create);
  static LiveHold? _defaultInstance;

  /// The refusal's reason: "rule_own_price_function", "rule_periodic_increase_unknown",
  /// "rule_hot_water_floor_unanswered" or "rule_not_drivable"; or "rule_lever_undriven", which is no
  /// refusal (LIVE HOLDS). A reason this client does not know is shown as a step before LIVE,
  /// unnamed; a client older than "rule_not_drivable" so shows a rule the gateway cannot drive yet
  /// as held by a step, although no step would help.
  @$pb.TagNumber(1)
  $core.String get reason => $_getSZ(0);
  @$pb.TagNumber(1)
  set reason($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasReason() => $_has(0);
  @$pb.TagNumber(1)
  void clearReason() => $_clearField(1);

  /// The refusal's metadata: for "rule_own_price_function", "key" and "state" ("on" or "unknown");
  /// for "rule_periodic_increase_unknown" and "rule_hot_water_floor_unanswered", "key"; for
  /// "rule_lever_undriven", "field", the undriven lever's input ("hot_water_block" or
  /// "add_on_heater_block"); none for "rule_not_drivable".
  @$pb.TagNumber(2)
  $pb.PbMap<$core.String, $core.String> get metadata => $_getMap(1);
}

/// One gate of a price rule's readiness (READINESS, THE GATES).
class ReadinessGate extends $pb.GeneratedMessage {
  factory ReadinessGate({
    ReadinessGateKind? kind,
    $core.bool? met,
    $core.int? have,
    $core.int? need,
  }) {
    final result = create();
    if (kind != null) result.kind = kind;
    if (met != null) result.met = met;
    if (have != null) result.have = have;
    if (need != null) result.need = need;
    return result;
  }

  ReadinessGate._();

  factory ReadinessGate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ReadinessGate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReadinessGate',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..e<ReadinessGateKind>(1, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker: ReadinessGateKind.READINESS_GATE_KIND_UNSPECIFIED,
        valueOf: ReadinessGateKind.valueOf,
        enumValues: ReadinessGateKind.values)
    ..aOB(2, _omitFieldNames ? '' : 'met')
    ..a<$core.int>(3, _omitFieldNames ? '' : 'have', $pb.PbFieldType.OU3)
    ..a<$core.int>(4, _omitFieldNames ? '' : 'need', $pb.PbFieldType.OU3)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadinessGate clone() => ReadinessGate()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReadinessGate copyWith(void Function(ReadinessGate) updates) =>
      super.copyWith((message) => updates(message as ReadinessGate))
          as ReadinessGate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReadinessGate create() => ReadinessGate._();
  @$core.override
  ReadinessGate createEmptyInstance() => create();
  static $pb.PbList<ReadinessGate> createRepeated() =>
      $pb.PbList<ReadinessGate>();
  @$core.pragma('dart2js:noInline')
  static ReadinessGate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReadinessGate>(create);
  static ReadinessGate? _defaultInstance;

  @$pb.TagNumber(1)
  ReadinessGateKind get kind => $_getN(0);
  @$pb.TagNumber(1)
  set kind(ReadinessGateKind value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasKind() => $_has(0);
  @$pb.TagNumber(1)
  void clearKind() => $_clearField(1);

  /// The gateway's verdict, which a client shows as given and never works out again from have and
  /// need.
  @$pb.TagNumber(2)
  $core.bool get met => $_getBF(1);
  @$pb.TagNumber(2)
  set met($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMet() => $_has(1);
  @$pb.TagNumber(2)
  void clearMet() => $_clearField(2);

  /// What was found, and the threshold, in the unit the kind names: whether have must reach need
  /// or stay within it is the kind's.
  @$pb.TagNumber(3)
  $core.int get have => $_getIZ(2);
  @$pb.TagNumber(3)
  set have($core.int value) => $_setUnsignedInt32(2, value);
  @$pb.TagNumber(3)
  $core.bool hasHave() => $_has(2);
  @$pb.TagNumber(3)
  void clearHave() => $_clearField(3);

  @$pb.TagNumber(4)
  $core.int get need => $_getIZ(3);
  @$pb.TagNumber(4)
  set need($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasNeed() => $_has(3);
  @$pb.TagNumber(4)
  void clearNeed() => $_clearField(4);
}

/// What an OUTPUT_HOLD test has beside every test's fields (OUTPUT HOLDS).
class OutputHold extends $pb.GeneratedMessage {
  factory OutputHold({
    $core.int? minutes,
    OutputHoldEnd? end,
    $1.SpaceId? endRoomId,
    $0.Timestamp? seenAtRestAt,
    $core.bool? notSeenAtRest,
    $0.Timestamp? restsUntil,
    $0.Timestamp? recordedUntil,
    $0.Timestamp? knownHeldUntil,
  }) {
    final result = create();
    if (minutes != null) result.minutes = minutes;
    if (end != null) result.end = end;
    if (endRoomId != null) result.endRoomId = endRoomId;
    if (seenAtRestAt != null) result.seenAtRestAt = seenAtRestAt;
    if (notSeenAtRest != null) result.notSeenAtRest = notSeenAtRest;
    if (restsUntil != null) result.restsUntil = restsUntil;
    if (recordedUntil != null) result.recordedUntil = recordedUntil;
    if (knownHeldUntil != null) result.knownHeldUntil = knownHeldUntil;
    return result;
  }

  OutputHold._();

  factory OutputHold.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory OutputHold.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OutputHold',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..a<$core.int>(1, _omitFieldNames ? '' : 'minutes', $pb.PbFieldType.OU3)
    ..e<OutputHoldEnd>(2, _omitFieldNames ? '' : 'end', $pb.PbFieldType.OE,
        defaultOrMaker: OutputHoldEnd.OUTPUT_HOLD_END_UNSPECIFIED,
        valueOf: OutputHoldEnd.valueOf,
        enumValues: OutputHoldEnd.values)
    ..aOM<$1.SpaceId>(3, _omitFieldNames ? '' : 'endRoomId',
        subBuilder: $1.SpaceId.create)
    ..aOM<$0.Timestamp>(4, _omitFieldNames ? '' : 'seenAtRestAt',
        subBuilder: $0.Timestamp.create)
    ..aOB(5, _omitFieldNames ? '' : 'notSeenAtRest')
    ..aOM<$0.Timestamp>(6, _omitFieldNames ? '' : 'restsUntil',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(7, _omitFieldNames ? '' : 'recordedUntil',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(8, _omitFieldNames ? '' : 'knownHeldUntil',
        subBuilder: $0.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OutputHold clone() => OutputHold()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OutputHold copyWith(void Function(OutputHold) updates) =>
      super.copyWith((message) => updates(message as OutputHold)) as OutputHold;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OutputHold create() => OutputHold._();
  @$core.override
  OutputHold createEmptyInstance() => create();
  static $pb.PbList<OutputHold> createRepeated() => $pb.PbList<OutputHold>();
  @$core.pragma('dart2js:noInline')
  static OutputHold getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OutputHold>(create);
  static OutputHold? _defaultInstance;

  /// The time chosen. The test's ends_at is its started_at plus this.
  @$pb.TagNumber(1)
  $core.int get minutes => $_getIZ(0);
  @$pb.TagNumber(1)
  set minutes($core.int value) => $_setUnsignedInt32(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMinutes() => $_has(0);
  @$pb.TagNumber(1)
  void clearMinutes() => $_clearField(1);

  /// Why it ended; UNSPECIFIED while it runs. The test's finished_at says when.
  @$pb.TagNumber(2)
  OutputHoldEnd get end => $_getN(1);
  @$pb.TagNumber(2)
  set end(OutputHoldEnd value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasEnd() => $_has(1);
  @$pb.TagNumber(2)
  void clearEnd() => $_clearField(2);

  /// For ROOM_COLD on a home's own plant, the room. Given to the home's residents alone.
  @$pb.TagNumber(3)
  $1.SpaceId get endRoomId => $_getN(2);
  @$pb.TagNumber(3)
  set endRoomId($1.SpaceId value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasEndRoomId() => $_has(2);
  @$pb.TagNumber(3)
  void clearEndRoomId() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.SpaceId ensureEndRoomId() => $_ensure(2);

  /// When the output reported that it is at rest, after the hold ended. Unset while it runs, and
  /// until that report comes; it never comes from an output no longer bound to the input.
  @$pb.TagNumber(4)
  $0.Timestamp get seenAtRestAt => $_getN(3);
  @$pb.TagNumber(4)
  set seenAtRestAt($0.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasSeenAtRestAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearSeenAtRestAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Timestamp ensureSeenAtRestAt() => $_ensure(3);

  /// No such report came in time, and the lapse value was written again: the relay is to be checked
  /// on site. In time is within 5 minutes of the end; for an output that never reported that it
  /// left rest, within the time of a regular report after its last lease ran out. Goes back to
  /// false once the output is seen at rest.
  @$pb.TagNumber(5)
  $core.bool get notSeenAtRest => $_getBF(4);
  @$pb.TagNumber(5)
  set notSeenAtRest($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasNotSeenAtRest() => $_has(4);
  @$pb.TagNumber(5)
  void clearNotSeenAtRest() => $_clearField(5);

  /// Until when the input rests after this hold: no output hold and no price rule's block starts on
  /// it before. Counted from seen_at_rest_at, or from when the output was no longer bound; for one
  /// that never reported that it left rest, from when its last lease ran out. Unset until then:
  /// nothing starts on the input meanwhile. This hold's own rest alone: never a release by hand,
  /// which is told to those given the plant's blocks. A hold on hot_water_block may wait longer,
  /// until the tank is warm again.
  @$pb.TagNumber(6)
  $0.Timestamp get restsUntil => $_getN(5);
  @$pb.TagNumber(6)
  set restsUntil($0.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasRestsUntil() => $_has(5);
  @$pb.TagNumber(6)
  void clearRestsUntil() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Timestamp ensureRestsUntil() => $_ensure(5);

  /// Until when the heat source's readings are recorded as the test's evidence: 90 minutes after
  /// the hold ended. Set once it has ended.
  @$pb.TagNumber(7)
  $0.Timestamp get recordedUntil => $_getN(6);
  @$pb.TagNumber(7)
  set recordedUntil($0.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasRecordedUntil() => $_has(6);
  @$pb.TagNumber(7)
  void clearRecordedUntil() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Timestamp ensureRecordedUntil() => $_ensure(6);

  /// Until when the output is known to have been held: when it last reported that it is, or when it
  /// reported rest, where the output sent that as it let go, or where the last lease it confirmed
  /// reached that far. A report of rest that comes at once after rest is written proves nothing of
  /// the time before it: the output may have let go long since, unheard. Never after the test's
  /// finished_at. Unset while it runs, and where the output never reported that it is held. What lies
  /// between this and finished_at is not proven: a renewal that was lost, with the report of it,
  /// would not show.
  @$pb.TagNumber(8)
  $0.Timestamp get knownHeldUntil => $_getN(7);
  @$pb.TagNumber(8)
  set knownHeldUntil($0.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasKnownHeldUntil() => $_has(7);
  @$pb.TagNumber(8)
  void clearKnownHeldUntil() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Timestamp ensureKnownHeldUntil() => $_ensure(7);
}

class CommissioningTest extends $pb.GeneratedMessage {
  factory CommissioningTest({
    $core.String? testId,
    TestKind? kind,
    $1.DeviceId? deviceId,
    TestState? state,
    TestFailure? failure,
    $0.Timestamp? startedAt,
    $0.Timestamp? endsAt,
    $0.Timestamp? finishedAt,
    Provenance? provenance,
    $core.bool? superseded,
    BindingRef? binding,
    $0.Timestamp? concludeBy,
    $core.Iterable<TestEvidence>? evidence,
    $4.DeviceAttribute? output,
    OutputHold? outputHold,
  }) {
    final result = create();
    if (testId != null) result.testId = testId;
    if (kind != null) result.kind = kind;
    if (deviceId != null) result.deviceId = deviceId;
    if (state != null) result.state = state;
    if (failure != null) result.failure = failure;
    if (startedAt != null) result.startedAt = startedAt;
    if (endsAt != null) result.endsAt = endsAt;
    if (finishedAt != null) result.finishedAt = finishedAt;
    if (provenance != null) result.provenance = provenance;
    if (superseded != null) result.superseded = superseded;
    if (binding != null) result.binding = binding;
    if (concludeBy != null) result.concludeBy = concludeBy;
    if (evidence != null) result.evidence.addAll(evidence);
    if (output != null) result.output = output;
    if (outputHold != null) result.outputHold = outputHold;
    return result;
  }

  CommissioningTest._();

  factory CommissioningTest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommissioningTest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommissioningTest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'testId')
    ..e<TestKind>(2, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker: TestKind.TEST_KIND_UNSPECIFIED,
        valueOf: TestKind.valueOf,
        enumValues: TestKind.values)
    ..aOM<$1.DeviceId>(5, _omitFieldNames ? '' : 'deviceId',
        subBuilder: $1.DeviceId.create)
    ..e<TestState>(6, _omitFieldNames ? '' : 'state', $pb.PbFieldType.OE,
        defaultOrMaker: TestState.TEST_STATE_UNSPECIFIED,
        valueOf: TestState.valueOf,
        enumValues: TestState.values)
    ..e<TestFailure>(7, _omitFieldNames ? '' : 'failure', $pb.PbFieldType.OE,
        defaultOrMaker: TestFailure.TEST_FAILURE_UNSPECIFIED,
        valueOf: TestFailure.valueOf,
        enumValues: TestFailure.values)
    ..aOM<$0.Timestamp>(8, _omitFieldNames ? '' : 'startedAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(9, _omitFieldNames ? '' : 'endsAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(10, _omitFieldNames ? '' : 'finishedAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<Provenance>(11, _omitFieldNames ? '' : 'provenance',
        subBuilder: Provenance.create)
    ..aOB(12, _omitFieldNames ? '' : 'superseded')
    ..aOM<BindingRef>(13, _omitFieldNames ? '' : 'binding',
        subBuilder: BindingRef.create)
    ..aOM<$0.Timestamp>(14, _omitFieldNames ? '' : 'concludeBy',
        subBuilder: $0.Timestamp.create)
    ..pc<TestEvidence>(
        15, _omitFieldNames ? '' : 'evidence', $pb.PbFieldType.PM,
        subBuilder: TestEvidence.create)
    ..aOM<$4.DeviceAttribute>(16, _omitFieldNames ? '' : 'output',
        subBuilder: $4.DeviceAttribute.create)
    ..aOM<OutputHold>(17, _omitFieldNames ? '' : 'outputHold',
        subBuilder: OutputHold.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningTest clone() => CommissioningTest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningTest copyWith(void Function(CommissioningTest) updates) =>
      super.copyWith((message) => updates(message as CommissioningTest))
          as CommissioningTest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommissioningTest create() => CommissioningTest._();
  @$core.override
  CommissioningTest createEmptyInstance() => create();
  static $pb.PbList<CommissioningTest> createRepeated() =>
      $pb.PbList<CommissioningTest>();
  @$core.pragma('dart2js:noInline')
  static CommissioningTest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommissioningTest>(create);
  static CommissioningTest? _defaultInstance;

  /// Assigned by the gateway, opaque.
  @$pb.TagNumber(1)
  $core.String get testId => $_getSZ(0);
  @$pb.TagNumber(1)
  set testId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasTestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearTestId() => $_clearField(1);

  @$pb.TagNumber(2)
  TestKind get kind => $_getN(1);
  @$pb.TagNumber(2)
  set kind(TestKind value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasKind() => $_has(1);
  @$pb.TagNumber(2)
  void clearKind() => $_clearField(2);

  /// The device it ran on. Set by the gateway.
  @$pb.TagNumber(5)
  $1.DeviceId get deviceId => $_getN(2);
  @$pb.TagNumber(5)
  set deviceId($1.DeviceId value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasDeviceId() => $_has(2);
  @$pb.TagNumber(5)
  void clearDeviceId() => $_clearField(5);
  @$pb.TagNumber(5)
  $1.DeviceId ensureDeviceId() => $_ensure(2);

  @$pb.TagNumber(6)
  TestState get state => $_getN(3);
  @$pb.TagNumber(6)
  set state(TestState value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasState() => $_has(3);
  @$pb.TagNumber(6)
  void clearState() => $_clearField(6);

  /// FAILED only.
  @$pb.TagNumber(7)
  TestFailure get failure => $_getN(4);
  @$pb.TagNumber(7)
  set failure(TestFailure value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasFailure() => $_has(4);
  @$pb.TagNumber(7)
  void clearFailure() => $_clearField(7);

  @$pb.TagNumber(8)
  $0.Timestamp get startedAt => $_getN(5);
  @$pb.TagNumber(8)
  set startedAt($0.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasStartedAt() => $_has(5);
  @$pb.TagNumber(8)
  void clearStartedAt() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Timestamp ensureStartedAt() => $_ensure(5);

  /// The latest it ends, while it runs.
  @$pb.TagNumber(9)
  $0.Timestamp get endsAt => $_getN(6);
  @$pb.TagNumber(9)
  set endsAt($0.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasEndsAt() => $_has(6);
  @$pb.TagNumber(9)
  void clearEndsAt() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Timestamp ensureEndsAt() => $_ensure(6);

  @$pb.TagNumber(10)
  $0.Timestamp get finishedAt => $_getN(7);
  @$pb.TagNumber(10)
  set finishedAt($0.Timestamp value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasFinishedAt() => $_has(7);
  @$pb.TagNumber(10)
  void clearFinishedAt() => $_clearField(10);
  @$pb.TagNumber(10)
  $0.Timestamp ensureFinishedAt() => $_ensure(7);

  /// Who started it; for an installer's verdict, who concluded it.
  @$pb.TagNumber(11)
  Provenance get provenance => $_getN(8);
  @$pb.TagNumber(11)
  set provenance(Provenance value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasProvenance() => $_has(8);
  @$pb.TagNumber(11)
  void clearProvenance() => $_clearField(11);
  @$pb.TagNumber(11)
  Provenance ensureProvenance() => $_ensure(8);

  /// A pass that no longer holds; see the file comment.
  @$pb.TagNumber(12)
  $core.bool get superseded => $_getBF(9);
  @$pb.TagNumber(12)
  set superseded($core.bool value) => $_setBool(9, value);
  @$pb.TagNumber(12)
  $core.bool hasSuperseded() => $_has(9);
  @$pb.TagNumber(12)
  void clearSuperseded() => $_clearField(12);

  /// What it runs on: for OUTPUT_LEASE and OUTPUT_HOLD one binding; for ZONE_EFFECT and
  /// PUMP_ALL_ZONES_OFF the record, field empty.
  @$pb.TagNumber(13)
  BindingRef get binding => $_getN(10);
  @$pb.TagNumber(13)
  set binding(BindingRef value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasBinding() => $_has(10);
  @$pb.TagNumber(13)
  void clearBinding() => $_clearField(13);
  @$pb.TagNumber(13)
  BindingRef ensureBinding() => $_ensure(10);

  /// For a test an installer concludes (PUMP_ALL_ZONES_OFF), while it runs: the last moment a
  /// verdict is taken (webrtc.v1.ConcludeCommissioningTest), on the gateway's clock. At it,
  /// without a verdict, the test ends ABORTED and its outputs start returning to their normal
  /// control, so that every write it made, leased to end by ends_at, can still end by then:
  /// conclude_by comes before ends_at, by as much as its slowest output's device needs. Never
  /// later than the end of the commissioning grant it runs under. Fixed when the test starts.
  /// Unset for the other kinds, and once the test has ended. A client counting down to it
  /// counts from when it received it, not on its own clock against this time.
  @$pb.TagNumber(14)
  $0.Timestamp get concludeBy => $_getN(11);
  @$pb.TagNumber(14)
  set concludeBy($0.Timestamp value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasConcludeBy() => $_has(11);
  @$pb.TagNumber(14)
  void clearConcludeBy() => $_clearField(14);
  @$pb.TagNumber(14)
  $0.Timestamp ensureConcludeBy() => $_ensure(11);

  /// What the heat source reported while an OUTPUT_LEASE test held one of its plant's inputs
  /// (heating.v1.HeatPumpControl: an SG Ready input, the add-on heat block, the hot-water block
  /// or the curve adjustment), from the
  /// plant's bound readings (device.v1.HeatSourceReadings) that arrived between the test's
  /// first write and its end, in the order they arrived. Evidence for the person judging the
  /// installation, never part of the verdict: the test passes on the output's own state. Empty
  /// where none arrived, as a heat source read by polling may report less often than a test
  /// lasts. A heat source's readings with their times, which in a home are the household's
  /// (never given to service): told only to whoever is shown the test's provenance.by — outside
  /// homes, the home's residents, and whoever ran the test — and erased with the home's wipe
  /// and with a wipe of people, while the verdict stays. An installer who ran one in a home,
  /// whatever its kind, is given only the readings OUTPUT HOLDS names for an installer: the others
  /// show when hot water is used or when somebody acted.
  ///
  /// For OUTPUT_HOLD, a reading of each kind as the hold starts, with the time it was reported, and
  /// then every change until OutputHold.recorded_until. To an installer who ran one in a home, only
  /// the readings OUTPUT HOLDS names, and none from after it ended; and in a home it goes with the
  /// whole hold, at a Clear history too.
  @$pb.TagNumber(15)
  $pb.PbList<TestEvidence> get evidence => $_getList(12);

  /// For OUTPUT_LEASE and OUTPUT_HOLD, the output it drove: the binding's output
  /// (heating.v1.ContactBinding) as it stood when the test started. A home's set-up counts a pass
  /// on the output now bound to its binding, a pass superseded since included (HomeSetup), so a
  /// client tells a pass on the output bound now from one on an output bound before by whether this
  /// is the same output as the binding's: the same device_id and endpoint_id (unset is not 0), and
  /// the same cluster_id and attribute_id on the Matter branch, or vendor_extension and
  /// attribute_name on the vendor branch. A Matter attribute_name is advisory and not compared, and
  /// may be unset here. A floor zone moved to another channel of the same device keeps its
  /// device_id and needs a pass again. Unset for the other kinds.
  @$pb.TagNumber(16)
  $4.DeviceAttribute get output => $_getN(13);
  @$pb.TagNumber(16)
  set output($4.DeviceAttribute value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasOutput() => $_has(13);
  @$pb.TagNumber(16)
  void clearOutput() => $_clearField(16);
  @$pb.TagNumber(16)
  $4.DeviceAttribute ensureOutput() => $_ensure(13);

  /// For OUTPUT_HOLD alone.
  @$pb.TagNumber(17)
  OutputHold get outputHold => $_getN(14);
  @$pb.TagNumber(17)
  set outputHold(OutputHold value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasOutputHold() => $_has(14);
  @$pb.TagNumber(17)
  void clearOutputHold() => $_clearField(17);
  @$pb.TagNumber(17)
  OutputHold ensureOutputHold() => $_ensure(14);
}

/// One reading a heat source reported during a test (CommissioningTest.evidence).
class TestEvidence extends $pb.GeneratedMessage {
  factory TestEvidence({
    $core.String? reading,
    $fixnum.Int64? value,
    $0.Timestamp? observedAt,
  }) {
    final result = create();
    if (reading != null) result.reading = reading;
    if (value != null) result.value = value;
    if (observedAt != null) result.observedAt = observedAt;
    return result;
  }

  TestEvidence._();

  factory TestEvidence.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory TestEvidence.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'TestEvidence',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'reading')
    ..a<$fixnum.Int64>(2, _omitFieldNames ? '' : 'value', $pb.PbFieldType.OS6,
        defaultOrMaker: $fixnum.Int64.ZERO)
    ..aOM<$0.Timestamp>(3, _omitFieldNames ? '' : 'observedAt',
        subBuilder: $0.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestEvidence clone() => TestEvidence()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  TestEvidence copyWith(void Function(TestEvidence) updates) =>
      super.copyWith((message) => updates(message as TestEvidence))
          as TestEvidence;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static TestEvidence create() => TestEvidence._();
  @$core.override
  TestEvidence createEmptyInstance() => create();
  static $pb.PbList<TestEvidence> createRepeated() =>
      $pb.PbList<TestEvidence>();
  @$core.pragma('dart2js:noInline')
  static TestEvidence getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<TestEvidence>(create);
  static TestEvidence? _defaultInstance;

  /// The reading, by its field name in device.v1.HeatSourceReadings, e.g. "compressor_state",
  /// "add_on_heat_watts".
  @$pb.TagNumber(1)
  $core.String get reading => $_getSZ(0);
  @$pb.TagNumber(1)
  set reading($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasReading() => $_has(0);
  @$pb.TagNumber(1)
  void clearReading() => $_clearField(1);

  /// Its value, in that field's units; an enum-valued reading by its number, and a yes-or-no
  /// reading (e.g. "alarm_active") as 1 for true, 0 for false.
  @$pb.TagNumber(2)
  $fixnum.Int64 get value => $_getI64(1);
  @$pb.TagNumber(2)
  set value($fixnum.Int64 value) => $_setInt64(1, value);
  @$pb.TagNumber(2)
  $core.bool hasValue() => $_has(1);
  @$pb.TagNumber(2)
  void clearValue() => $_clearField(2);

  /// When the heat source reported it.
  @$pb.TagNumber(3)
  $0.Timestamp get observedAt => $_getN(2);
  @$pb.TagNumber(3)
  set observedAt($0.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasObservedAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearObservedAt() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Timestamp ensureObservedAt() => $_ensure(2);
}

/// A space's commissioning, in reply to ListCommissioning.
class CommissioningProfile extends $pb.GeneratedMessage {
  factory CommissioningProfile({
    $1.SpaceId? spaceId,
    $core.Iterable<CommissioningFact>? facts,
    $core.Iterable<CommissioningTest>? tests,
    $core.Iterable<FeatureStatus>? features,
    HouseTemplate? template,
    $core.bool? needsWithheld,
    $core.Iterable<ModelFit>? modelFits,
    $core.bool? priceRuleReadinessWithheld,
    $core.Iterable<FitQuestion>? fitQuestions,
    $core.Iterable<OpenPlanAdvice>? openPlanAdvice,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (facts != null) result.facts.addAll(facts);
    if (tests != null) result.tests.addAll(tests);
    if (features != null) result.features.addAll(features);
    if (template != null) result.template = template;
    if (needsWithheld != null) result.needsWithheld = needsWithheld;
    if (modelFits != null) result.modelFits.addAll(modelFits);
    if (priceRuleReadinessWithheld != null)
      result.priceRuleReadinessWithheld = priceRuleReadinessWithheld;
    if (fitQuestions != null) result.fitQuestions.addAll(fitQuestions);
    if (openPlanAdvice != null) result.openPlanAdvice.addAll(openPlanAdvice);
    return result;
  }

  CommissioningProfile._();

  factory CommissioningProfile.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommissioningProfile.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommissioningProfile',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOM<$1.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $1.SpaceId.create)
    ..pc<CommissioningFact>(
        2, _omitFieldNames ? '' : 'facts', $pb.PbFieldType.PM,
        subBuilder: CommissioningFact.create)
    ..pc<CommissioningTest>(
        3, _omitFieldNames ? '' : 'tests', $pb.PbFieldType.PM,
        subBuilder: CommissioningTest.create)
    ..pc<FeatureStatus>(
        4, _omitFieldNames ? '' : 'features', $pb.PbFieldType.PM,
        subBuilder: FeatureStatus.create)
    ..aOM<HouseTemplate>(6, _omitFieldNames ? '' : 'template',
        subBuilder: HouseTemplate.create)
    ..aOB(7, _omitFieldNames ? '' : 'needsWithheld')
    ..pc<ModelFit>(8, _omitFieldNames ? '' : 'modelFits', $pb.PbFieldType.PM,
        subBuilder: ModelFit.create)
    ..aOB(9, _omitFieldNames ? '' : 'priceRuleReadinessWithheld')
    ..pc<FitQuestion>(
        10, _omitFieldNames ? '' : 'fitQuestions', $pb.PbFieldType.PM,
        subBuilder: FitQuestion.create)
    ..pc<OpenPlanAdvice>(
        11, _omitFieldNames ? '' : 'openPlanAdvice', $pb.PbFieldType.PM,
        subBuilder: OpenPlanAdvice.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningProfile clone() =>
      CommissioningProfile()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningProfile copyWith(void Function(CommissioningProfile) updates) =>
      super.copyWith((message) => updates(message as CommissioningProfile))
          as CommissioningProfile;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommissioningProfile create() => CommissioningProfile._();
  @$core.override
  CommissioningProfile createEmptyInstance() => create();
  static $pb.PbList<CommissioningProfile> createRepeated() =>
      $pb.PbList<CommissioningProfile>();
  @$core.pragma('dart2js:noInline')
  static CommissioningProfile getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommissioningProfile>(create);
  static CommissioningProfile? _defaultInstance;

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
  $pb.PbList<CommissioningFact> get facts => $_getList(1);

  /// The latest test of each kind on each binding; and every OUTPUT_HOLD kept (7 days, OUTPUT
  /// HOLDS), so that a repeat, or one by somebody else, does not hide the one before.
  @$pb.TagNumber(3)
  $pb.PbList<CommissioningTest> get tests => $_getList(2);

  /// For a home, one per feature.
  @$pb.TagNumber(4)
  $pb.PbList<FeatureStatus> get features => $_getList(3);

  /// The home's template, at its latest version. Unset: it follows none.
  @$pb.TagNumber(6)
  HouseTemplate get template => $_getN(4);
  @$pb.TagNumber(6)
  set template(HouseTemplate value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasTemplate() => $_has(4);
  @$pb.TagNumber(6)
  void clearTemplate() => $_clearField(6);
  @$pb.TagNumber(6)
  HouseTemplate ensureTemplate() => $_ensure(4);

  /// Set when FeatureStatus.needs, fit_questions and open_plan_advice are left out for this
  /// caller, so that none listed is not read as nothing missing.
  @$pb.TagNumber(7)
  $core.bool get needsWithheld => $_getBF(5);
  @$pb.TagNumber(7)
  set needsWithheld($core.bool value) => $_setBool(5, value);
  @$pb.TagNumber(7)
  $core.bool hasNeedsWithheld() => $_has(5);
  @$pb.TagNumber(7)
  void clearNeedsWithheld() => $_clearField(7);

  /// For a home, how well the gateway's model of each room and each floor zone in it predicts
  /// it (see ModelFit): one per room or zone the gateway models. Empty for a space that is
  /// not a home, and for a home none of whose rooms or zones is modelled yet.
  @$pb.TagNumber(8)
  $pb.PbList<ModelFit> get modelFits => $_getList(6);

  /// Set when FeatureStatus.price_rule_readiness is left out for this caller (READINESS, WHO SEES
  /// IT), so that none listed is not read as no rule in SHADOW or LIVE.
  @$pb.TagNumber(9)
  $core.bool get priceRuleReadinessWithheld => $_getBF(7);
  @$pb.TagNumber(9)
  set priceRuleReadinessWithheld($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(9)
  $core.bool hasPriceRuleReadinessWithheld() => $_has(7);
  @$pb.TagNumber(9)
  void clearPriceRuleReadinessWithheld() => $_clearField(9);

  /// For a home, the next setup question about each room whose model is held up for want of an
  /// answer about its air (ASK ON REFUSAL): at most one per room. Withheld as the needs are
  /// (needs_withheld). Empty for a space that is not a home.
  @$pb.TagNumber(10)
  $pb.PbList<FitQuestion> get fitQuestions => $_getList(8);

  /// For a home, the advice for each of its open plans that has one (OPEN PLAN): given and
  /// withheld as fit_questions are. Empty for a space that is not a home.
  @$pb.TagNumber(11)
  $pb.PbList<OpenPlanAdvice> get openPlanAdvice => $_getList(9);
}

enum ModelFit_Subject { roomId, floorZoneId, notSet }

/// One room's or floor zone's model fit.
class ModelFit extends $pb.GeneratedMessage {
  factory ModelFit({
    $1.SpaceId? roomId,
    $core.String? floorZoneId,
    ModelFitBand? band,
    ModelFitGap? gap,
  }) {
    final result = create();
    if (roomId != null) result.roomId = roomId;
    if (floorZoneId != null) result.floorZoneId = floorZoneId;
    if (band != null) result.band = band;
    if (gap != null) result.gap = gap;
    return result;
  }

  ModelFit._();

  factory ModelFit.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ModelFit.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, ModelFit_Subject> _ModelFit_SubjectByTag = {
    1: ModelFit_Subject.roomId,
    2: ModelFit_Subject.floorZoneId,
    0: ModelFit_Subject.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ModelFit',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..oo(0, [1, 2])
    ..aOM<$1.SpaceId>(1, _omitFieldNames ? '' : 'roomId',
        subBuilder: $1.SpaceId.create)
    ..aOS(2, _omitFieldNames ? '' : 'floorZoneId')
    ..e<ModelFitBand>(3, _omitFieldNames ? '' : 'band', $pb.PbFieldType.OE,
        defaultOrMaker: ModelFitBand.MODEL_FIT_BAND_UNSPECIFIED,
        valueOf: ModelFitBand.valueOf,
        enumValues: ModelFitBand.values)
    ..e<ModelFitGap>(4, _omitFieldNames ? '' : 'gap', $pb.PbFieldType.OE,
        defaultOrMaker: ModelFitGap.MODEL_FIT_GAP_UNSPECIFIED,
        valueOf: ModelFitGap.valueOf,
        enumValues: ModelFitGap.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelFit clone() => ModelFit()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ModelFit copyWith(void Function(ModelFit) updates) =>
      super.copyWith((message) => updates(message as ModelFit)) as ModelFit;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ModelFit create() => ModelFit._();
  @$core.override
  ModelFit createEmptyInstance() => create();
  static $pb.PbList<ModelFit> createRepeated() => $pb.PbList<ModelFit>();
  @$core.pragma('dart2js:noInline')
  static ModelFit getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ModelFit>(create);
  static ModelFit? _defaultInstance;

  ModelFit_Subject whichSubject() => _ModelFit_SubjectByTag[$_whichOneof(0)]!;
  void clearSubject() => $_clearField($_whichOneof(0));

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

  /// A heating.v1 FloorZone's zone_id.
  @$pb.TagNumber(2)
  $core.String get floorZoneId => $_getSZ(1);
  @$pb.TagNumber(2)
  set floorZoneId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFloorZoneId() => $_has(1);
  @$pb.TagNumber(2)
  void clearFloorZoneId() => $_clearField(2);

  @$pb.TagNumber(3)
  ModelFitBand get band => $_getN(2);
  @$pb.TagNumber(3)
  set band(ModelFitBand value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasBand() => $_has(2);
  @$pb.TagNumber(3)
  void clearBand() => $_clearField(3);

  /// Set with NOT_ENOUGH_DATA; with POOR where a gap explains it; and, for a floor zone fitted
  /// without its return, with any band the gap explains or holds down: NO_RETURNS where the cap
  /// holds it at FAIR; LEARNING_RETURNS at every band while the zone learns its return;
  /// RETURNS_SHARED where it can never be alone on its circuit; OTHER_ZONES_UNKNOWN where
  /// whether the other zones on its circuit flowed is not known; NOT_PHYSICAL where its return
  /// reads no floor's return; NEAR_BOUND with FAIR where the fit lies within the margin of a
  /// bound it is judged on.
  @$pb.TagNumber(4)
  ModelFitGap get gap => $_getN(3);
  @$pb.TagNumber(4)
  set gap(ModelFitGap value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasGap() => $_has(3);
  @$pb.TagNumber(4)
  void clearGap() => $_clearField(4);
}

/// The next setup question about one room (ASK ON REFUSAL, OPEN PLAN).
class FitQuestion extends $pb.GeneratedMessage {
  factory FitQuestion({
    $1.SpaceId? roomId,
    $core.String? factKey,
    $core.Iterable<$1.SpaceId>? openToCandidates,
  }) {
    final result = create();
    if (roomId != null) result.roomId = roomId;
    if (factKey != null) result.factKey = factKey;
    if (openToCandidates != null)
      result.openToCandidates.addAll(openToCandidates);
    return result;
  }

  FitQuestion._();

  factory FitQuestion.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory FitQuestion.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'FitQuestion',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOM<$1.SpaceId>(1, _omitFieldNames ? '' : 'roomId',
        subBuilder: $1.SpaceId.create)
    ..aOS(2, _omitFieldNames ? '' : 'factKey')
    ..pc<$1.SpaceId>(
        3, _omitFieldNames ? '' : 'openToCandidates', $pb.PbFieldType.PM,
        subBuilder: $1.SpaceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FitQuestion clone() => FitQuestion()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  FitQuestion copyWith(void Function(FitQuestion) updates) =>
      super.copyWith((message) => updates(message as FitQuestion))
          as FitQuestion;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static FitQuestion create() => FitQuestion._();
  @$core.override
  FitQuestion createEmptyInstance() => create();
  static $pb.PbList<FitQuestion> createRepeated() => $pb.PbList<FitQuestion>();
  @$core.pragma('dart2js:noInline')
  static FitQuestion getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<FitQuestion>(create);
  static FitQuestion? _defaultInstance;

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

  /// "room.ventilation", "room.has_outside_wall" or "room.open_to"; a key this schema adds to
  /// the order later may appear, and a client that does not know it asks nothing for the room.
  @$pb.TagNumber(2)
  $core.String get factKey => $_getSZ(1);
  @$pb.TagNumber(2)
  set factKey($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasFactKey() => $_has(1);
  @$pb.TagNumber(2)
  void clearFactKey() => $_clearField(2);

  /// For a "room.open_to" question OPEN PLAN asks, the rooms of the home it asks whether this
  /// room is open to, each once: asked as "is it open to these?", the answer still the room's
  /// full list. Empty for a question ASK ON REFUSAL asks, which names none.
  @$pb.TagNumber(3)
  $pb.PbList<$1.SpaceId> get openToCandidates => $_getList(2);
}

/// An open plan's advice (OPEN PLAN): its rooms share their air, so its floor zones are better
/// steered from one sensor than each from its own. Given while all of these hold: the plan holds
/// the control room of a zone OPEN PLAN's cause holds for, with a room the cause holds for with it;
/// two or more floor zones heat the plan's rooms, each with its control room in the plan; and those
/// control rooms are not all one. It closes, for every reader, when any of these ends: the zones'
/// fits are no longer refused or the readings no longer follow (the cause goes), the answer that
/// makes the plan is changed or taken back, or the zones come to share one control room in the
/// plan. Where a single zone heats the plan beside rooms heated otherwise (radiators), the room is
/// still asked, and no advice is given.
///
/// WHO SEES IT. Given, with fit_questions, to the home's household admins and to an installer under
/// a commissioning grant on the home (GRANTS); withheld from everyone else as fit_questions are
/// (CommissioningProfile.needs_withheld). The client words it for its reader: the household admin
/// with a way on (an installer, sending it on as text, or later), the installer as what to check
/// and where the sensor might sit. Whoever is sent it on as text is sent the advice and the rooms'
/// names alone: no reading, and not why the gateway asked. The owner organisation and the gateway's
/// administrators get only HomeSetup.fit_question_open, which the advice never sets.
///
/// NOT NOW (webrtc.v1.DeferOpenPlanAdvice). The household admin may put an advice aside; it stays
/// put aside for its advice_id, and is brought back by withdrawing that. Given to the home's
/// household admins alone: the installer is given the advice either way.
///
/// HAND-OVER (webrtc.v1.HandOpenPlanAdvice). The household admin may hand an advice to one
/// technician who holds an active commissioning grant covering the home, as a heat curve
/// suggestion is handed (heating.v1 HEAT CURVE, HAND-OVER): one at a time, handing it to another
/// replaces the first, and withdrawing it is its correction. It ends with its advice (closed, or a
/// new advice_id), and when the technician's grant ends, as if withdrawn. Given to the home's
/// household admins and to the technician it names; to anyone else the advice is given without it.
///
/// Putting aside and handing over are the household's: a household handover, and the home's wipe,
/// end both, so that an advice that stays open is the new household's afresh.
class OpenPlanAdvice extends $pb.GeneratedMessage {
  factory OpenPlanAdvice({
    $core.String? adviceId,
    $core.Iterable<$1.SpaceId>? roomIds,
    $core.Iterable<$core.String>? zoneIds,
    $core.bool? deferred,
    OpenPlanAdviceHandOver? handOver,
  }) {
    final result = create();
    if (adviceId != null) result.adviceId = adviceId;
    if (roomIds != null) result.roomIds.addAll(roomIds);
    if (zoneIds != null) result.zoneIds.addAll(zoneIds);
    if (deferred != null) result.deferred = deferred;
    if (handOver != null) result.handOver = handOver;
    return result;
  }

  OpenPlanAdvice._();

  factory OpenPlanAdvice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory OpenPlanAdvice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OpenPlanAdvice',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'adviceId')
    ..pc<$1.SpaceId>(2, _omitFieldNames ? '' : 'roomIds', $pb.PbFieldType.PM,
        subBuilder: $1.SpaceId.create)
    ..pPS(3, _omitFieldNames ? '' : 'zoneIds')
    ..aOB(4, _omitFieldNames ? '' : 'deferred')
    ..aOM<OpenPlanAdviceHandOver>(5, _omitFieldNames ? '' : 'handOver',
        subBuilder: OpenPlanAdviceHandOver.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OpenPlanAdvice clone() => OpenPlanAdvice()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OpenPlanAdvice copyWith(void Function(OpenPlanAdvice) updates) =>
      super.copyWith((message) => updates(message as OpenPlanAdvice))
          as OpenPlanAdvice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OpenPlanAdvice create() => OpenPlanAdvice._();
  @$core.override
  OpenPlanAdvice createEmptyInstance() => create();
  static $pb.PbList<OpenPlanAdvice> createRepeated() =>
      $pb.PbList<OpenPlanAdvice>();
  @$core.pragma('dart2js:noInline')
  static OpenPlanAdvice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OpenPlanAdvice>(create);
  static OpenPlanAdvice? _defaultInstance;

  /// The advice, as long as its rooms and zones stay as they are: a new id when either changes,
  /// and an advice under a new id is neither put aside nor handed over. Opaque.
  @$pb.TagNumber(1)
  $core.String get adviceId => $_getSZ(0);
  @$pb.TagNumber(1)
  set adviceId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAdviceId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAdviceId() => $_clearField(1);

  /// The plan's rooms, every one "room.open_to" joins in it, in the order the gateway lists the
  /// home's rooms: those heated otherwise, or with no sensor, included.
  @$pb.TagNumber(2)
  $pb.PbList<$1.SpaceId> get roomIds => $_getList(1);

  /// The floor zones heating the plan's rooms, each with its control room in the plan
  /// (heating.v1 FloorZone.zone_id), two or more.
  @$pb.TagNumber(3)
  $pb.PbList<$core.String> get zoneIds => $_getList(2);

  /// Set while put aside (NOT NOW). Given to the home's household admins alone; false for anyone
  /// else.
  @$pb.TagNumber(4)
  $core.bool get deferred => $_getBF(3);
  @$pb.TagNumber(4)
  set deferred($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDeferred() => $_has(3);
  @$pb.TagNumber(4)
  void clearDeferred() => $_clearField(4);

  /// To whom it is handed, where it is (HAND-OVER). Unset where it is not, and to anyone the
  /// hand-over is not given to.
  @$pb.TagNumber(5)
  OpenPlanAdviceHandOver get handOver => $_getN(4);
  @$pb.TagNumber(5)
  set handOver(OpenPlanAdviceHandOver value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasHandOver() => $_has(4);
  @$pb.TagNumber(5)
  void clearHandOver() => $_clearField(5);
  @$pb.TagNumber(5)
  OpenPlanAdviceHandOver ensureHandOver() => $_ensure(4);
}

/// An open plan's advice handed to a technician (OPEN PLAN, HAND-OVER).
class OpenPlanAdviceHandOver extends $pb.GeneratedMessage {
  factory OpenPlanAdviceHandOver({
    $1.UserId? technician,
    $0.Timestamp? since,
  }) {
    final result = create();
    if (technician != null) result.technician = technician;
    if (since != null) result.since = since;
    return result;
  }

  OpenPlanAdviceHandOver._();

  factory OpenPlanAdviceHandOver.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory OpenPlanAdviceHandOver.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'OpenPlanAdviceHandOver',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOM<$1.UserId>(1, _omitFieldNames ? '' : 'technician',
        subBuilder: $1.UserId.create)
    ..aOM<$0.Timestamp>(2, _omitFieldNames ? '' : 'since',
        subBuilder: $0.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OpenPlanAdviceHandOver clone() =>
      OpenPlanAdviceHandOver()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  OpenPlanAdviceHandOver copyWith(
          void Function(OpenPlanAdviceHandOver) updates) =>
      super.copyWith((message) => updates(message as OpenPlanAdviceHandOver))
          as OpenPlanAdviceHandOver;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static OpenPlanAdviceHandOver create() => OpenPlanAdviceHandOver._();
  @$core.override
  OpenPlanAdviceHandOver createEmptyInstance() => create();
  static $pb.PbList<OpenPlanAdviceHandOver> createRepeated() =>
      $pb.PbList<OpenPlanAdviceHandOver>();
  @$core.pragma('dart2js:noInline')
  static OpenPlanAdviceHandOver getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<OpenPlanAdviceHandOver>(create);
  static OpenPlanAdviceHandOver? _defaultInstance;

  /// The technician, by the sub of their token.
  @$pb.TagNumber(1)
  $1.UserId get technician => $_getN(0);
  @$pb.TagNumber(1)
  set technician($1.UserId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasTechnician() => $_has(0);
  @$pb.TagNumber(1)
  void clearTechnician() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.UserId ensureTechnician() => $_ensure(0);

  /// When it was handed to them.
  @$pb.TagNumber(2)
  $0.Timestamp get since => $_getN(1);
  @$pb.TagNumber(2)
  set since($0.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSince() => $_has(1);
  @$pb.TagNumber(2)
  void clearSince() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Timestamp ensureSince() => $_ensure(1);
}

/// Whether a home is set up: every REQUIRED fact answered with a value at least once, and
/// every output bound in it passed OUTPUT_LEASE at least once on the output it is bound to.
/// "Don't know" is not an answer here. What the household does afterwards counts neither
/// way: a REQUIRED fact once answered still counts when it is removed or changed to "don't
/// know", as a pass superseded by a change of a floor zone's rooms or control room still
/// does, so that set_up tells the owner organisation neither of a household's edits nor of
/// a renovation. Binding a new output, or a new device, is what it can show. HomeSetup is all
/// the owner organisation learns of a home's commissioning.
///
/// The REQUIRED keys are those this file marks REQUIRED (HOUSEHOLD QUESTIONS) and no other, so
/// that set_up means the same on every gateway. A home with no room is not set up. Once a
/// home has been set up, its facts count neither way, whatever changes since — a room
/// created, an answer removed, a key a later release of this schema marks REQUIRED: only an
/// output bound since without a pass on the output it is bound to makes it not set up. A
/// household handover does not reset it: the home stays set up for the next household, so
/// that set_up tells the owner organisation nothing of who moved in or out. A key a later
/// release no longer marks REQUIRED stops counting at once, for a home not yet set up.
class HomeSetup extends $pb.GeneratedMessage {
  factory HomeSetup({
    $1.SpaceId? homeId,
    $core.bool? setUp,
    $core.Iterable<SetupMissing>? missing,
    $core.int? roomsWithQuestions,
    $core.bool? fitQuestionOpen,
  }) {
    final result = create();
    if (homeId != null) result.homeId = homeId;
    if (setUp != null) result.setUp = setUp;
    if (missing != null) result.missing.addAll(missing);
    if (roomsWithQuestions != null)
      result.roomsWithQuestions = roomsWithQuestions;
    if (fitQuestionOpen != null) result.fitQuestionOpen = fitQuestionOpen;
    return result;
  }

  HomeSetup._();

  factory HomeSetup.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory HomeSetup.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HomeSetup',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOM<$1.SpaceId>(1, _omitFieldNames ? '' : 'homeId',
        subBuilder: $1.SpaceId.create)
    ..aOB(2, _omitFieldNames ? '' : 'setUp')
    ..pc<SetupMissing>(3, _omitFieldNames ? '' : 'missing', $pb.PbFieldType.KE,
        valueOf: SetupMissing.valueOf,
        enumValues: SetupMissing.values,
        defaultEnumValue: SetupMissing.SETUP_MISSING_UNSPECIFIED)
    ..a<$core.int>(
        4, _omitFieldNames ? '' : 'roomsWithQuestions', $pb.PbFieldType.OU3)
    ..aOB(5, _omitFieldNames ? '' : 'fitQuestionOpen')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HomeSetup clone() => HomeSetup()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HomeSetup copyWith(void Function(HomeSetup) updates) =>
      super.copyWith((message) => updates(message as HomeSetup)) as HomeSetup;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static HomeSetup create() => HomeSetup._();
  @$core.override
  HomeSetup createEmptyInstance() => create();
  static $pb.PbList<HomeSetup> createRepeated() => $pb.PbList<HomeSetup>();
  @$core.pragma('dart2js:noInline')
  static HomeSetup getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HomeSetup>(create);
  static HomeSetup? _defaultInstance;

  @$pb.TagNumber(1)
  $1.SpaceId get homeId => $_getN(0);
  @$pb.TagNumber(1)
  set homeId($1.SpaceId value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHomeId() => $_has(0);
  @$pb.TagNumber(1)
  void clearHomeId() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.SpaceId ensureHomeId() => $_ensure(0);

  @$pb.TagNumber(2)
  $core.bool get setUp => $_getBF(1);
  @$pb.TagNumber(2)
  set setUp($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSetUp() => $_has(1);
  @$pb.TagNumber(2)
  void clearSetUp() => $_clearField(2);

  /// While set_up is false, the kinds of step still left, so that the owner organisation can
  /// say what to ask about. Never how many: how far a household has got with its answers is
  /// not the owner organisation's to know. So each kind appears at most once, in the enum's
  /// order, whatever number of rooms or outputs it stands for. Empty once set up. Read by a
  /// client that does not know a value as none.
  @$pb.TagNumber(3)
  $pb.PbList<SetupMissing> get missing => $_getList(2);

  /// How many of the home's rooms still have a REQUIRED household question unanswered, while
  /// ROOM_QUESTIONS is missing; unset once it is not. Given only to the home's own household admins, who hold the
  /// answers, so that they can finish them; unset for everyone else, the owner organisation and
  /// the gateway's administrators included.
  @$pb.TagNumber(4)
  $core.int get roomsWithQuestions => $_getIZ(3);
  @$pb.TagNumber(4)
  set roomsWithQuestions($core.int value) => $_setUnsignedInt32(3, value);
  @$pb.TagNumber(4)
  $core.bool hasRoomsWithQuestions() => $_has(3);
  @$pb.TagNumber(4)
  void clearRoomsWithQuestions() => $_clearField(4);

  /// Whether some room of the home has a fit question open (ASK ON REFUSAL, OPEN PLAN;
  /// CommissioningProfile.fit_questions), the same for every reader. An open plan's advice never
  /// sets it: once the household has answered, there is no question left to remind it of. Given to everyone the
  /// HomeSetup is given to, so that the owner organisation and the gateway's administrators, who
  /// cannot answer for a private home, can remind its household or hand it to an installer under
  /// a grant. Never which room, which key, how many, nor any answer. Apart from set_up and
  /// missing: a home set up may have one open, and it never makes a home not set up.
  ///
  /// Unlike set_up, it follows the household's answers, the latest fits and the readings OPEN
  /// PLAN judges: it clears when the last question is answered or its cause no longer stands, and
  /// is set again when an answer goes or a cause stands again. So the owner organisation learns that a
  /// question opened or closed, and when, but not why: not which answer, whether one was given,
  /// or what in the home changed. That is the service fact the flag exists to give, accepted
  /// so that a home whose heating cannot be tuned is not left unattended.
  @$pb.TagNumber(5)
  $core.bool get fitQuestionOpen => $_getBF(4);
  @$pb.TagNumber(5)
  set fitQuestionOpen($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasFitQuestionOpen() => $_has(4);
  @$pb.TagNumber(5)
  void clearFitQuestionOpen() => $_clearField(5);
}

/// In reply to ListHomeSetups.
class HomeSetups extends $pb.GeneratedMessage {
  factory HomeSetups({
    $core.Iterable<HomeSetup>? homes,
  }) {
    final result = create();
    if (homes != null) result.homes.addAll(homes);
    return result;
  }

  HomeSetups._();

  factory HomeSetups.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory HomeSetups.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HomeSetups',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..pc<HomeSetup>(1, _omitFieldNames ? '' : 'homes', $pb.PbFieldType.PM,
        subBuilder: HomeSetup.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HomeSetups clone() => HomeSetups()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HomeSetups copyWith(void Function(HomeSetups) updates) =>
      super.copyWith((message) => updates(message as HomeSetups)) as HomeSetups;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static HomeSetups create() => HomeSetups._();
  @$core.override
  HomeSetups createEmptyInstance() => create();
  static $pb.PbList<HomeSetups> createRepeated() => $pb.PbList<HomeSetups>();
  @$core.pragma('dart2js:noInline')
  static HomeSetups getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HomeSetups>(create);
  static HomeSetups? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<HomeSetup> get homes => $_getList(0);
}

enum CommissioningRecord_Record { fact, test, template, notSet }

/// One commissioning record as stored, in reply to a put, a test's start or its conclusion.
class CommissioningRecord extends $pb.GeneratedMessage {
  factory CommissioningRecord({
    CommissioningFact? fact,
    CommissioningTest? test,
    HouseTemplate? template,
  }) {
    final result = create();
    if (fact != null) result.fact = fact;
    if (test != null) result.test = test;
    if (template != null) result.template = template;
    return result;
  }

  CommissioningRecord._();

  factory CommissioningRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommissioningRecord.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, CommissioningRecord_Record>
      _CommissioningRecord_RecordByTag = {
    1: CommissioningRecord_Record.fact,
    2: CommissioningRecord_Record.test,
    3: CommissioningRecord_Record.template,
    0: CommissioningRecord_Record.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommissioningRecord',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..oo(0, [1, 2, 3])
    ..aOM<CommissioningFact>(1, _omitFieldNames ? '' : 'fact',
        subBuilder: CommissioningFact.create)
    ..aOM<CommissioningTest>(2, _omitFieldNames ? '' : 'test',
        subBuilder: CommissioningTest.create)
    ..aOM<HouseTemplate>(3, _omitFieldNames ? '' : 'template',
        subBuilder: HouseTemplate.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningRecord clone() => CommissioningRecord()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningRecord copyWith(void Function(CommissioningRecord) updates) =>
      super.copyWith((message) => updates(message as CommissioningRecord))
          as CommissioningRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommissioningRecord create() => CommissioningRecord._();
  @$core.override
  CommissioningRecord createEmptyInstance() => create();
  static $pb.PbList<CommissioningRecord> createRepeated() =>
      $pb.PbList<CommissioningRecord>();
  @$core.pragma('dart2js:noInline')
  static CommissioningRecord getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommissioningRecord>(create);
  static CommissioningRecord? _defaultInstance;

  CommissioningRecord_Record whichRecord() =>
      _CommissioningRecord_RecordByTag[$_whichOneof(0)]!;
  void clearRecord() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  CommissioningFact get fact => $_getN(0);
  @$pb.TagNumber(1)
  set fact(CommissioningFact value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasFact() => $_has(0);
  @$pb.TagNumber(1)
  void clearFact() => $_clearField(1);
  @$pb.TagNumber(1)
  CommissioningFact ensureFact() => $_ensure(0);

  @$pb.TagNumber(2)
  CommissioningTest get test => $_getN(1);
  @$pb.TagNumber(2)
  set test(CommissioningTest value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasTest() => $_has(1);
  @$pb.TagNumber(2)
  void clearTest() => $_clearField(2);
  @$pb.TagNumber(2)
  CommissioningTest ensureTest() => $_ensure(1);

  @$pb.TagNumber(3)
  HouseTemplate get template => $_getN(2);
  @$pb.TagNumber(3)
  set template(HouseTemplate value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasTemplate() => $_has(2);
  @$pb.TagNumber(3)
  void clearTemplate() => $_clearField(3);
  @$pb.TagNumber(3)
  HouseTemplate ensureTemplate() => $_ensure(2);
}

/// One installer's grant to commission one space (see the file comment, GRANTS).
class CommissioningGrant extends $pb.GeneratedMessage {
  factory CommissioningGrant({
    $core.String? grantId,
    $1.SpaceId? spaceId,
    $1.UserId? installer,
    $core.String? installerName,
    CommissioningGrantState? state,
    $0.Timestamp? requestedAt,
    $0.Timestamp? expiresAt,
    $0.Timestamp? startsAt,
    $0.Timestamp? endsAt,
    $1.UserId? grantedBy,
    $0.Timestamp? grantedAt,
  }) {
    final result = create();
    if (grantId != null) result.grantId = grantId;
    if (spaceId != null) result.spaceId = spaceId;
    if (installer != null) result.installer = installer;
    if (installerName != null) result.installerName = installerName;
    if (state != null) result.state = state;
    if (requestedAt != null) result.requestedAt = requestedAt;
    if (expiresAt != null) result.expiresAt = expiresAt;
    if (startsAt != null) result.startsAt = startsAt;
    if (endsAt != null) result.endsAt = endsAt;
    if (grantedBy != null) result.grantedBy = grantedBy;
    if (grantedAt != null) result.grantedAt = grantedAt;
    return result;
  }

  CommissioningGrant._();

  factory CommissioningGrant.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommissioningGrant.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommissioningGrant',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'grantId')
    ..aOM<$1.SpaceId>(2, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $1.SpaceId.create)
    ..aOM<$1.UserId>(3, _omitFieldNames ? '' : 'installer',
        subBuilder: $1.UserId.create)
    ..aOS(4, _omitFieldNames ? '' : 'installerName')
    ..e<CommissioningGrantState>(
        5, _omitFieldNames ? '' : 'state', $pb.PbFieldType.OE,
        defaultOrMaker:
            CommissioningGrantState.COMMISSIONING_GRANT_STATE_UNSPECIFIED,
        valueOf: CommissioningGrantState.valueOf,
        enumValues: CommissioningGrantState.values)
    ..aOM<$0.Timestamp>(6, _omitFieldNames ? '' : 'requestedAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(7, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(8, _omitFieldNames ? '' : 'startsAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(9, _omitFieldNames ? '' : 'endsAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$1.UserId>(10, _omitFieldNames ? '' : 'grantedBy',
        subBuilder: $1.UserId.create)
    ..aOM<$0.Timestamp>(11, _omitFieldNames ? '' : 'grantedAt',
        subBuilder: $0.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningGrant clone() => CommissioningGrant()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningGrant copyWith(void Function(CommissioningGrant) updates) =>
      super.copyWith((message) => updates(message as CommissioningGrant))
          as CommissioningGrant;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommissioningGrant create() => CommissioningGrant._();
  @$core.override
  CommissioningGrant createEmptyInstance() => create();
  static $pb.PbList<CommissioningGrant> createRepeated() =>
      $pb.PbList<CommissioningGrant>();
  @$core.pragma('dart2js:noInline')
  static CommissioningGrant getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommissioningGrant>(create);
  static CommissioningGrant? _defaultInstance;

  /// Minted by the gateway, opaque.
  @$pb.TagNumber(1)
  $core.String get grantId => $_getSZ(0);
  @$pb.TagNumber(1)
  set grantId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasGrantId() => $_has(0);
  @$pb.TagNumber(1)
  void clearGrantId() => $_clearField(1);

  /// A home's apartment, or a space outside homes.
  @$pb.TagNumber(2)
  $1.SpaceId get spaceId => $_getN(1);
  @$pb.TagNumber(2)
  set spaceId($1.SpaceId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSpaceId() => $_has(1);
  @$pb.TagNumber(2)
  void clearSpaceId() => $_clearField(2);
  @$pb.TagNumber(2)
  $1.SpaceId ensureSpaceId() => $_ensure(1);

  /// The installer who asked for it, and the name they gave their account
  /// (webrtc.v1.AppTokenClaims.name) as the gateway last learnt it, so the household knows
  /// whom it lets in; empty when none is learnt. Self-chosen, as webrtc.v1.MemberDetail.name
  /// is.
  @$pb.TagNumber(3)
  $1.UserId get installer => $_getN(2);
  @$pb.TagNumber(3)
  set installer($1.UserId value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasInstaller() => $_has(2);
  @$pb.TagNumber(3)
  void clearInstaller() => $_clearField(3);
  @$pb.TagNumber(3)
  $1.UserId ensureInstaller() => $_ensure(2);

  @$pb.TagNumber(4)
  $core.String get installerName => $_getSZ(3);
  @$pb.TagNumber(4)
  set installerName($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasInstallerName() => $_has(3);
  @$pb.TagNumber(4)
  void clearInstallerName() => $_clearField(4);

  @$pb.TagNumber(5)
  CommissioningGrantState get state => $_getN(4);
  @$pb.TagNumber(5)
  set state(CommissioningGrantState value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasState() => $_has(4);
  @$pb.TagNumber(5)
  void clearState() => $_clearField(5);

  @$pb.TagNumber(6)
  $0.Timestamp get requestedAt => $_getN(5);
  @$pb.TagNumber(6)
  set requestedAt($0.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasRequestedAt() => $_has(5);
  @$pb.TagNumber(6)
  void clearRequestedAt() => $_clearField(6);
  @$pb.TagNumber(6)
  $0.Timestamp ensureRequestedAt() => $_ensure(5);

  /// When a request lapses unanswered: 7 days after requested_at, as
  /// webrtc.v1.PromotionRequest.expires_at. REQUESTED only.
  @$pb.TagNumber(7)
  $0.Timestamp get expiresAt => $_getN(6);
  @$pb.TagNumber(7)
  set expiresAt($0.Timestamp value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasExpiresAt() => $_has(6);
  @$pb.TagNumber(7)
  void clearExpiresAt() => $_clearField(7);
  @$pb.TagNumber(7)
  $0.Timestamp ensureExpiresAt() => $_ensure(6);

  /// When it is active, as granted, within the bounds webrtc.v1.AnswerCommissioningGrant sets.
  /// GRANTED only.
  @$pb.TagNumber(8)
  $0.Timestamp get startsAt => $_getN(7);
  @$pb.TagNumber(8)
  set startsAt($0.Timestamp value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasStartsAt() => $_has(7);
  @$pb.TagNumber(8)
  void clearStartsAt() => $_clearField(8);
  @$pb.TagNumber(8)
  $0.Timestamp ensureStartsAt() => $_ensure(7);

  @$pb.TagNumber(9)
  $0.Timestamp get endsAt => $_getN(8);
  @$pb.TagNumber(9)
  set endsAt($0.Timestamp value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasEndsAt() => $_has(8);
  @$pb.TagNumber(9)
  void clearEndsAt() => $_clearField(9);
  @$pb.TagNumber(9)
  $0.Timestamp ensureEndsAt() => $_ensure(8);

  /// Who granted it, and when. GRANTED only. granted_by is given to the home's residents, and
  /// for a space outside homes or an empty home to the property owner and the gateway's
  /// administrators; to the installer it is unset, since a resident's user id would tell them
  /// who lives in the home.
  @$pb.TagNumber(10)
  $1.UserId get grantedBy => $_getN(9);
  @$pb.TagNumber(10)
  set grantedBy($1.UserId value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasGrantedBy() => $_has(9);
  @$pb.TagNumber(10)
  void clearGrantedBy() => $_clearField(10);
  @$pb.TagNumber(10)
  $1.UserId ensureGrantedBy() => $_ensure(9);

  @$pb.TagNumber(11)
  $0.Timestamp get grantedAt => $_getN(10);
  @$pb.TagNumber(11)
  set grantedAt($0.Timestamp value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasGrantedAt() => $_has(10);
  @$pb.TagNumber(11)
  void clearGrantedAt() => $_clearField(11);
  @$pb.TagNumber(11)
  $0.Timestamp ensureGrantedAt() => $_ensure(10);
}

/// The grants on one space that have not ended, as listed to one caller: the answer to
/// webrtc.v1.ListCommissioningGrants, and pushed whole as webrtc.v1.GatewayMessage
/// .commissioning_grants to every session that may list them whenever one is requested,
/// answered or ended before its time — to the installer, their own grants alone. When who may
/// list a home's grants changes — the home gaining a resident (webrtc.v1 household.proto,
/// MOVE-IN), its last residency ending — they are pushed whole to the sessions that could list
/// them before as well: empty, to one that may list none now, so that no session keeps showing a
/// grant it no longer has or a request it can no longer answer. Nothing is pushed when a grant
/// starts, ends or lapses at the time it states: a client reads those from starts_at, ends_at
/// and expires_at.
class CommissioningGrants extends $pb.GeneratedMessage {
  factory CommissioningGrants({
    $1.SpaceId? spaceId,
    $core.Iterable<CommissioningGrant>? grants,
  }) {
    final result = create();
    if (spaceId != null) result.spaceId = spaceId;
    if (grants != null) result.grants.addAll(grants);
    return result;
  }

  CommissioningGrants._();

  factory CommissioningGrants.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommissioningGrants.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommissioningGrants',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOM<$1.SpaceId>(1, _omitFieldNames ? '' : 'spaceId',
        subBuilder: $1.SpaceId.create)
    ..pc<CommissioningGrant>(
        2, _omitFieldNames ? '' : 'grants', $pb.PbFieldType.PM,
        subBuilder: CommissioningGrant.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningGrants clone() => CommissioningGrants()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningGrants copyWith(void Function(CommissioningGrants) updates) =>
      super.copyWith((message) => updates(message as CommissioningGrants))
          as CommissioningGrants;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommissioningGrants create() => CommissioningGrants._();
  @$core.override
  CommissioningGrants createEmptyInstance() => create();
  static $pb.PbList<CommissioningGrants> createRepeated() =>
      $pb.PbList<CommissioningGrants>();
  @$core.pragma('dart2js:noInline')
  static CommissioningGrants getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommissioningGrants>(create);
  static CommissioningGrants? _defaultInstance;

  /// The space the grants are on, on a push; unset on a listing.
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
  $pb.PbList<CommissioningGrant> get grants => $_getList(1);
}

/// A commissioning grant on a home that was granted, as its residents are told it afterwards
/// (webrtc.v1.PrivacyDisclosure.commissioning_grants): who held commissioning access to their
/// home, and when. The installer by the name they gave their account as the gateway last learnt
/// it, never by user id; empty when none is learnt, and emptied once their account is deleted or
/// removed from the gateway, when the record stays without it.
class CommissioningGrantRecord extends $pb.GeneratedMessage {
  factory CommissioningGrantRecord({
    $core.String? installerName,
    $0.Timestamp? grantedAt,
    $0.Timestamp? startsAt,
    $0.Timestamp? endedAt,
  }) {
    final result = create();
    if (installerName != null) result.installerName = installerName;
    if (grantedAt != null) result.grantedAt = grantedAt;
    if (startsAt != null) result.startsAt = startsAt;
    if (endedAt != null) result.endedAt = endedAt;
    return result;
  }

  CommissioningGrantRecord._();

  factory CommissioningGrantRecord.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CommissioningGrantRecord.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CommissioningGrantRecord',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.commissioning.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'installerName')
    ..aOM<$0.Timestamp>(2, _omitFieldNames ? '' : 'grantedAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(3, _omitFieldNames ? '' : 'startsAt',
        subBuilder: $0.Timestamp.create)
    ..aOM<$0.Timestamp>(4, _omitFieldNames ? '' : 'endedAt',
        subBuilder: $0.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningGrantRecord clone() =>
      CommissioningGrantRecord()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CommissioningGrantRecord copyWith(
          void Function(CommissioningGrantRecord) updates) =>
      super.copyWith((message) => updates(message as CommissioningGrantRecord))
          as CommissioningGrantRecord;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CommissioningGrantRecord create() => CommissioningGrantRecord._();
  @$core.override
  CommissioningGrantRecord createEmptyInstance() => create();
  static $pb.PbList<CommissioningGrantRecord> createRepeated() =>
      $pb.PbList<CommissioningGrantRecord>();
  @$core.pragma('dart2js:noInline')
  static CommissioningGrantRecord getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CommissioningGrantRecord>(create);
  static CommissioningGrantRecord? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get installerName => $_getSZ(0);
  @$pb.TagNumber(1)
  set installerName($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasInstallerName() => $_has(0);
  @$pb.TagNumber(1)
  void clearInstallerName() => $_clearField(1);

  /// When it was granted, and the time it covered: from its start until it ended. ended_at is
  /// unset while it is active.
  @$pb.TagNumber(2)
  $0.Timestamp get grantedAt => $_getN(1);
  @$pb.TagNumber(2)
  set grantedAt($0.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasGrantedAt() => $_has(1);
  @$pb.TagNumber(2)
  void clearGrantedAt() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.Timestamp ensureGrantedAt() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.Timestamp get startsAt => $_getN(2);
  @$pb.TagNumber(3)
  set startsAt($0.Timestamp value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasStartsAt() => $_has(2);
  @$pb.TagNumber(3)
  void clearStartsAt() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.Timestamp ensureStartsAt() => $_ensure(2);

  @$pb.TagNumber(4)
  $0.Timestamp get endedAt => $_getN(3);
  @$pb.TagNumber(4)
  set endedAt($0.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasEndedAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearEndedAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $0.Timestamp ensureEndedAt() => $_ensure(3);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
