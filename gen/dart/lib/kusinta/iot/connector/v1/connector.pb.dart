// This is a generated file - do not edit.
//
// Generated from kusinta/iot/connector/v1/connector.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

import '../../../../google/protobuf/timestamp.pb.dart' as $2;
import '../../accountlink/v1/account_link.pbenum.dart' as $10;
import '../../common/v1/pairing.pb.dart' as $7;
import '../../common/v1/types.pb.dart' as $1;
import '../../device/v1/device.pb.dart' as $3;
import '../../device/v1/device_event.pb.dart' as $9;
import '../../device/v1/property_update.pb.dart' as $8;
import '../../identity/v1/identity.pb.dart' as $0;
import '../../link/v1/link.pb.dart' as $4;
import '../../vendor/lorawan/v1/lorawan.pb.dart' as $5;
import '../../webrtc/v1/command.pb.dart' as $6;
import 'connector.pbenum.dart';

export 'package:protobuf/protobuf.dart' show GeneratedMessageGenericExtensions;

export 'connector.pbenum.dart';

class ConnectorInfo extends $pb.GeneratedMessage {
  factory ConnectorInfo({
    $0.ConnectorId? connectorId,
    $core.String? displayName,
    $core.String? version,
    $1.ConnectorTransport? transport,
    $core.String? endpoint,
    $core.Iterable<$core.int>? supportedDeviceTypeIds,
    $core.bool? supportsPairing,
    $core.bool? supportsProvisioning,
    $core.bool? brokersLinks,
    $1.ConnectorKind? kind,
    $core.String? description,
    $core.bool? supportsBackendReinitialize,
    $core.Iterable<$10.LinkedService>? consumesCredentials,
    $core.Iterable<$1.ProvisioningModel>? provisioningModels,
  }) {
    final result = create();
    if (connectorId != null) result.connectorId = connectorId;
    if (displayName != null) result.displayName = displayName;
    if (version != null) result.version = version;
    if (transport != null) result.transport = transport;
    if (endpoint != null) result.endpoint = endpoint;
    if (supportedDeviceTypeIds != null)
      result.supportedDeviceTypeIds.addAll(supportedDeviceTypeIds);
    if (supportsPairing != null) result.supportsPairing = supportsPairing;
    if (supportsProvisioning != null)
      result.supportsProvisioning = supportsProvisioning;
    if (brokersLinks != null) result.brokersLinks = brokersLinks;
    if (kind != null) result.kind = kind;
    if (description != null) result.description = description;
    if (supportsBackendReinitialize != null)
      result.supportsBackendReinitialize = supportsBackendReinitialize;
    if (consumesCredentials != null)
      result.consumesCredentials.addAll(consumesCredentials);
    if (provisioningModels != null)
      result.provisioningModels.addAll(provisioningModels);
    return result;
  }

  ConnectorInfo._();

  factory ConnectorInfo.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ConnectorInfo.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConnectorInfo',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOM<$0.ConnectorId>(1, _omitFieldNames ? '' : 'connectorId',
        subBuilder: $0.ConnectorId.create)
    ..aOS(2, _omitFieldNames ? '' : 'displayName')
    ..aOS(3, _omitFieldNames ? '' : 'version')
    ..e<$1.ConnectorTransport>(
        4, _omitFieldNames ? '' : 'transport', $pb.PbFieldType.OE,
        defaultOrMaker: $1.ConnectorTransport.CONNECTOR_TRANSPORT_UNSPECIFIED,
        valueOf: $1.ConnectorTransport.valueOf,
        enumValues: $1.ConnectorTransport.values)
    ..aOS(5, _omitFieldNames ? '' : 'endpoint')
    ..p<$core.int>(
        6, _omitFieldNames ? '' : 'supportedDeviceTypeIds', $pb.PbFieldType.KU3)
    ..aOB(7, _omitFieldNames ? '' : 'supportsPairing')
    ..aOB(8, _omitFieldNames ? '' : 'supportsProvisioning')
    ..aOB(9, _omitFieldNames ? '' : 'brokersLinks')
    ..e<$1.ConnectorKind>(10, _omitFieldNames ? '' : 'kind', $pb.PbFieldType.OE,
        defaultOrMaker: $1.ConnectorKind.CONNECTOR_KIND_UNSPECIFIED,
        valueOf: $1.ConnectorKind.valueOf,
        enumValues: $1.ConnectorKind.values)
    ..aOS(11, _omitFieldNames ? '' : 'description')
    ..aOB(12, _omitFieldNames ? '' : 'supportsBackendReinitialize')
    ..pc<$10.LinkedService>(
        13, _omitFieldNames ? '' : 'consumesCredentials', $pb.PbFieldType.KE,
        valueOf: $10.LinkedService.valueOf,
        enumValues: $10.LinkedService.values,
        defaultEnumValue: $10.LinkedService.LINKED_SERVICE_UNSPECIFIED)
    ..pc<$1.ProvisioningModel>(
        14, _omitFieldNames ? '' : 'provisioningModels', $pb.PbFieldType.PM,
        subBuilder: $1.ProvisioningModel.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConnectorInfo clone() => ConnectorInfo()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConnectorInfo copyWith(void Function(ConnectorInfo) updates) =>
      super.copyWith((message) => updates(message as ConnectorInfo))
          as ConnectorInfo;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ConnectorInfo create() => ConnectorInfo._();
  @$core.override
  ConnectorInfo createEmptyInstance() => create();
  static $pb.PbList<ConnectorInfo> createRepeated() =>
      $pb.PbList<ConnectorInfo>();
  @$core.pragma('dart2js:noInline')
  static ConnectorInfo getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConnectorInfo>(create);
  static ConnectorInfo? _defaultInstance;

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

  /// User-facing and free-form — "HomeMatic hub", "LoRaWAN". An interface may show
  /// it; nothing ever matches on it. connector_id is the routing key; this is only
  /// a label for a person.
  @$pb.TagNumber(2)
  $core.String get displayName => $_getSZ(1);
  @$pb.TagNumber(2)
  set displayName($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDisplayName() => $_has(1);
  @$pb.TagNumber(2)
  void clearDisplayName() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get version => $_getSZ(2);
  @$pb.TagNumber(3)
  set version($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasVersion() => $_has(2);
  @$pb.TagNumber(3)
  void clearVersion() => $_clearField(3);

  @$pb.TagNumber(4)
  $1.ConnectorTransport get transport => $_getN(3);
  @$pb.TagNumber(4)
  set transport($1.ConnectorTransport value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasTransport() => $_has(3);
  @$pb.TagNumber(4)
  void clearTransport() => $_clearField(4);

  @$pb.TagNumber(5)
  $core.String get endpoint => $_getSZ(4);
  @$pb.TagNumber(5)
  set endpoint($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasEndpoint() => $_has(4);
  @$pb.TagNumber(5)
  void clearEndpoint() => $_clearField(5);

  @$pb.TagNumber(6)
  $pb.PbList<$core.int> get supportedDeviceTypeIds => $_getList(5);

  /// The connector opens a radio window on request: the app may offer the pairing
  /// flow and target webrtc.v1.StartPairing.connector_id at it. A connector whose
  /// devices are registered rather than paired (see supports_provisioning) sets this
  /// false.
  @$pb.TagNumber(7)
  $core.bool get supportsPairing => $_getBF(6);
  @$pb.TagNumber(7)
  set supportsPairing($core.bool value) => $_setBool(6, value);
  @$pb.TagNumber(7)
  $core.bool hasSupportsPairing() => $_has(6);
  @$pb.TagNumber(7)
  void clearSupportsPairing() => $_clearField(7);

  /// The connector registers a device from credentials it is handed, rather than
  /// adopting one that joins during a window — the webrtc.v1.ProvisionDevice path.
  /// This is how the app knows to show a credential-entry flow instead of pairing,
  /// and ProvisionDevice.connector_id is targeted at a connector that declares it.
  @$pb.TagNumber(8)
  $core.bool get supportsProvisioning => $_getBF(7);
  @$pb.TagNumber(8)
  set supportsProvisioning($core.bool value) => $_setBool(7, value);
  @$pb.TagNumber(8)
  $core.bool hasSupportsProvisioning() => $_has(7);
  @$pb.TagNumber(8)
  void clearSupportsProvisioning() => $_clearField(8);

  /// The connector brokers device-to-device (hard) links: the link picker may offer
  /// them and can name the hub behind an otherwise-hidden candidate. Declared here
  /// rather than inferred from both devices reporting LINK_MODE_HARD, so it is a
  /// statement the connector makes rather than a guess the app assembles.
  @$pb.TagNumber(9)
  $core.bool get brokersLinks => $_getBF(8);
  @$pb.TagNumber(9)
  set brokersLinks($core.bool value) => $_setBool(8, value);
  @$pb.TagNumber(9)
  $core.bool hasBrokersLinks() => $_has(8);
  @$pb.TagNumber(9)
  void clearBrokersLinks() => $_clearField(9);

  /// Presentation only — an icon or a phrase; see common.v1.ConnectorKind for why it
  /// never gates behaviour. Unset is CONNECTOR_KIND_UNSPECIFIED, a generic hub.
  @$pb.TagNumber(10)
  $1.ConnectorKind get kind => $_getN(9);
  @$pb.TagNumber(10)
  set kind($1.ConnectorKind value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasKind() => $_has(9);
  @$pb.TagNumber(10)
  void clearKind() => $_clearField(10);

  /// Installer or operator detail — where the hub is, which building leg it serves.
  /// Kept off connector_id, whose identity contract routing depends on, and off
  /// display_name, which is the short label. Free-form, for a person; never matched
  /// on.
  @$pb.TagNumber(11)
  $core.String get description => $_getSZ(10);
  @$pb.TagNumber(11)
  set description($core.String value) => $_setString(10, value);
  @$pb.TagNumber(11)
  $core.bool hasDescription() => $_has(10);
  @$pb.TagNumber(11)
  void clearDescription() => $_clearField(11);

  /// The connector answers ReinitializeBackend: it can drop and re-establish its connection
  /// to its backend on request. The gateway sends ReinitializeBackend only to a connector
  /// that declares this, and refuses a reconnect for any other without asking it — a
  /// connector whose schema predates the message would ignore it, and the gateway would wait
  /// out its deadline for nothing.
  @$pb.TagNumber(12)
  $core.bool get supportsBackendReinitialize => $_getBF(11);
  @$pb.TagNumber(12)
  set supportsBackendReinitialize($core.bool value) => $_setBool(11, value);
  @$pb.TagNumber(12)
  $core.bool hasSupportsBackendReinitialize() => $_has(11);
  @$pb.TagNumber(12)
  void clearSupportsBackendReinitialize() => $_clearField(12);

  /// The linked services (accountlink.v1) whose accounts this connector reads devices from,
  /// with access tokens the gateway hands it (CredentialsUpdate). Declaring a service asks
  /// for its tokens; it does not earn them. The gateway sends a service's tokens only to a
  /// connector_id it trusts for that service, only after accepting its handshake, and to
  /// one live session at a time: a second session claiming the same service gets none, and
  /// a session that ends loses its links with it. Trust is the gateway's own setting, made
  /// by its administrators, naming the connector_id per service; with none made for a
  /// service, the gateway sends its tokens to no connector. A connector_id counts only on a
  /// session the gateway's transport authenticated as that connector (a local socket only
  /// the gateway's connectors can open, or mutual TLS); claimed in a handshake alone, it
  /// earns nothing.
  @$pb.TagNumber(13)
  $pb.PbList<$10.LinkedService> get consumesCredentials => $_getList(12);

  /// The device models this connector registers from credentials (RegisterDevice), each
  /// with how the registry is to admit it — a profile, a device class, a codec — kept by the
  /// connector and stated nowhere else. Empty from a connector that does not declare
  /// supports_provisioning. The gateway copies the list to the app unchanged
  /// (webrtc.v1.ConnectorDescriptor.provisioning_models), and the app offers these models
  /// and no other.
  @$pb.TagNumber(14)
  $pb.PbList<$1.ProvisioningModel> get provisioningModels => $_getList(13);
}

/// An access token for one account link (accountlink.v1): one home's grant at a third-party
/// service, handed to the connector that reads that home's devices there. The gateway holds
/// the token pair and refreshes it; only the short-lived access token crosses, never a
/// refresh token or a client secret. Neither side writes it to disk or a log, nor puts it in
/// BackendHealthReport.detail or an error message, and the connector sends it nowhere but
/// in calls to that service's own API.
///
/// Sent after every refresh, at least five minutes before the previous token's expires_at,
/// for a link made while the session is up, and for every live link at once when the
/// gateway's maker_text_language changes. After a handshake, every live link arrives
/// in one CredentialsSnapshot instead.
///
/// Once expires_at plus 60 seconds of clock skew passes without a newer token, or the
/// service refuses a live token as unauthorised (revoked at the service), the connector
/// stops reading the link and reports the link's devices unreachable, the way it reports any
/// unreachable device, until an update arrives. That is the link's state, not the backend's:
/// it does not put the backend in doubt or report it failing, and a connector with no live
/// link reports its backend OK.
///
/// An update may carry another account's grant under the same id (the home linked again,
/// replaced its link, or relinked after the old grant lapsed). The connector reads with it
/// from then on and removes the link's devices the account no longer has (DeviceRemoval);
/// the devices it still has keep their ids.
class CredentialsUpdate extends $pb.GeneratedMessage {
  factory CredentialsUpdate({
    $core.String? accountLinkId,
    $10.LinkedService? service,
    $core.String? accessToken,
    $2.Timestamp? expiresAt,
    $core.String? makerTextLanguage,
  }) {
    final result = create();
    if (accountLinkId != null) result.accountLinkId = accountLinkId;
    if (service != null) result.service = service;
    if (accessToken != null) result.accessToken = accessToken;
    if (expiresAt != null) result.expiresAt = expiresAt;
    if (makerTextLanguage != null) result.makerTextLanguage = makerTextLanguage;
    return result;
  }

  CredentialsUpdate._();

  factory CredentialsUpdate.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CredentialsUpdate.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CredentialsUpdate',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'accountLinkId')
    ..e<$10.LinkedService>(
        2, _omitFieldNames ? '' : 'service', $pb.PbFieldType.OE,
        defaultOrMaker: $10.LinkedService.LINKED_SERVICE_UNSPECIFIED,
        valueOf: $10.LinkedService.valueOf,
        enumValues: $10.LinkedService.values)
    ..aOS(3, _omitFieldNames ? '' : 'accessToken')
    ..aOM<$2.Timestamp>(4, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $2.Timestamp.create)
    ..aOS(5, _omitFieldNames ? '' : 'makerTextLanguage')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CredentialsUpdate clone() => CredentialsUpdate()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CredentialsUpdate copyWith(void Function(CredentialsUpdate) updates) =>
      super.copyWith((message) => updates(message as CredentialsUpdate))
          as CredentialsUpdate;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CredentialsUpdate create() => CredentialsUpdate._();
  @$core.override
  CredentialsUpdate createEmptyInstance() => create();
  static $pb.PbList<CredentialsUpdate> createRepeated() =>
      $pb.PbList<CredentialsUpdate>();
  @$core.pragma('dart2js:noInline')
  static CredentialsUpdate getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CredentialsUpdate>(create);
  static CredentialsUpdate? _defaultInstance;

  /// Opaque; it names no home, person or account. Stable for one home and service for as
  /// long as the home has that service linked: replacing the link, relinking after it
  /// needed relinking, or a cancelled replacement arrives as an update under the same id, so
  /// a device read through it keeps its id and its history. A link made after the old one
  /// ended (unlinked, or the home handed over or wiped) has a new id, so nothing of the
  /// previous household's carries over. The gateway revokes a replaced
  /// grant at the service itself. A device read through two links, as when two homes link
  /// one account, has a distinct id per link. Not related to a device link's id
  /// (CreateLink).
  @$pb.TagNumber(1)
  $core.String get accountLinkId => $_getSZ(0);
  @$pb.TagNumber(1)
  set accountLinkId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAccountLinkId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccountLinkId() => $_clearField(1);

  @$pb.TagNumber(2)
  $10.LinkedService get service => $_getN(1);
  @$pb.TagNumber(2)
  set service($10.LinkedService value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasService() => $_has(1);
  @$pb.TagNumber(2)
  void clearService() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get accessToken => $_getSZ(2);
  @$pb.TagNumber(3)
  set accessToken($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasAccessToken() => $_has(2);
  @$pb.TagNumber(3)
  void clearAccessToken() => $_clearField(3);

  /// Always set. When the service states no lifetime, the gateway states one of at most an
  /// hour.
  @$pb.TagNumber(4)
  $2.Timestamp get expiresAt => $_getN(3);
  @$pb.TagNumber(4)
  set expiresAt($2.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasExpiresAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearExpiresAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $2.Timestamp ensureExpiresAt() => $_ensure(3);

  /// The language the connector asks the service for the maker's texts in (such as
  /// device.v1.HeatSourceReadings.alarm_header), and for nothing else, as a BCP 47 tag
  /// ("sv-SE"): the gateway's own (webrtc.v1.GatewaySettings.maker_text_language), set by its
  /// administrators, the same for every link it holds. The gateway's setting, never a person's:
  /// it says nothing of a household, and both the household and service read the maker's texts
  /// in it. Residents and service can tell the language from the texts they are shown, which is
  /// harmless, since it says nothing of a person. Empty: none is set, and the connector asks in
  /// "en-GB". When it changes, a connector asks again for the texts it holds, in the new
  /// language, at its next read and within the service's rate limits.
  @$pb.TagNumber(5)
  $core.String get makerTextLanguage => $_getSZ(4);
  @$pb.TagNumber(5)
  set makerTextLanguage($core.String value) => $_setString(4, value);
  @$pb.TagNumber(5)
  $core.bool hasMakerTextLanguage() => $_has(4);
  @$pb.TagNumber(5)
  void clearMakerTextLanguage() => $_clearField(5);
}

/// Every live account link for the services this connector declares, sent once after each
/// accepted handshake and before any CredentialsUpdate on that session. Empty when there
/// are none. The connector drops every link it knows that is not listed, removing its
/// devices (DeviceRemoval), so a link that ended while the connector was away does not
/// survive the reconnect.
class CredentialsSnapshot extends $pb.GeneratedMessage {
  factory CredentialsSnapshot({
    $core.Iterable<CredentialsUpdate>? links,
  }) {
    final result = create();
    if (links != null) result.links.addAll(links);
    return result;
  }

  CredentialsSnapshot._();

  factory CredentialsSnapshot.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CredentialsSnapshot.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CredentialsSnapshot',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..pc<CredentialsUpdate>(
        1, _omitFieldNames ? '' : 'links', $pb.PbFieldType.PM,
        subBuilder: CredentialsUpdate.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CredentialsSnapshot clone() => CredentialsSnapshot()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CredentialsSnapshot copyWith(void Function(CredentialsSnapshot) updates) =>
      super.copyWith((message) => updates(message as CredentialsSnapshot))
          as CredentialsSnapshot;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CredentialsSnapshot create() => CredentialsSnapshot._();
  @$core.override
  CredentialsSnapshot createEmptyInstance() => create();
  static $pb.PbList<CredentialsSnapshot> createRepeated() =>
      $pb.PbList<CredentialsSnapshot>();
  @$core.pragma('dart2js:noInline')
  static CredentialsSnapshot getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CredentialsSnapshot>(create);
  static CredentialsSnapshot? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<CredentialsUpdate> get links => $_getList(0);
}

/// An account link ended: unlinked, its home handed over, or wiped. Not sent for a
/// replacement, which is an update under the same id. Sent before the gateway revokes the
/// grant at the service. The connector drops the token at once, stops
/// reading the link and removes its devices (DeviceRemoval).
class CredentialsRevoked extends $pb.GeneratedMessage {
  factory CredentialsRevoked({
    $core.String? accountLinkId,
  }) {
    final result = create();
    if (accountLinkId != null) result.accountLinkId = accountLinkId;
    return result;
  }

  CredentialsRevoked._();

  factory CredentialsRevoked.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CredentialsRevoked.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CredentialsRevoked',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'accountLinkId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CredentialsRevoked clone() => CredentialsRevoked()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CredentialsRevoked copyWith(void Function(CredentialsRevoked) updates) =>
      super.copyWith((message) => updates(message as CredentialsRevoked))
          as CredentialsRevoked;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CredentialsRevoked create() => CredentialsRevoked._();
  @$core.override
  CredentialsRevoked createEmptyInstance() => create();
  static $pb.PbList<CredentialsRevoked> createRepeated() =>
      $pb.PbList<CredentialsRevoked>();
  @$core.pragma('dart2js:noInline')
  static CredentialsRevoked getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CredentialsRevoked>(create);
  static CredentialsRevoked? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get accountLinkId => $_getSZ(0);
  @$pb.TagNumber(1)
  set accountLinkId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAccountLinkId() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccountLinkId() => $_clearField(1);
}

class ConnectorHandshake extends $pb.GeneratedMessage {
  factory ConnectorHandshake({
    ConnectorInfo? info,
    $core.Iterable<$3.Device>? knownDevices,
    $core.Iterable<$4.DeviceLink>? knownLinks,
    BackendHealthReport? backendHealth,
    $core.Iterable<$core.MapEntry<$core.String, $core.String>>?
        knownDeviceAccountLinks,
  }) {
    final result = create();
    if (info != null) result.info = info;
    if (knownDevices != null) result.knownDevices.addAll(knownDevices);
    if (knownLinks != null) result.knownLinks.addAll(knownLinks);
    if (backendHealth != null) result.backendHealth = backendHealth;
    if (knownDeviceAccountLinks != null)
      result.knownDeviceAccountLinks.addEntries(knownDeviceAccountLinks);
    return result;
  }

  ConnectorHandshake._();

  factory ConnectorHandshake.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ConnectorHandshake.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConnectorHandshake',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOM<ConnectorInfo>(1, _omitFieldNames ? '' : 'info',
        subBuilder: ConnectorInfo.create)
    ..pc<$3.Device>(
        2, _omitFieldNames ? '' : 'knownDevices', $pb.PbFieldType.PM,
        subBuilder: $3.Device.create)
    ..pc<$4.DeviceLink>(
        3, _omitFieldNames ? '' : 'knownLinks', $pb.PbFieldType.PM,
        subBuilder: $4.DeviceLink.create)
    ..aOM<BackendHealthReport>(4, _omitFieldNames ? '' : 'backendHealth',
        subBuilder: BackendHealthReport.create)
    ..m<$core.String, $core.String>(
        5, _omitFieldNames ? '' : 'knownDeviceAccountLinks',
        entryClassName: 'ConnectorHandshake.KnownDeviceAccountLinksEntry',
        keyFieldType: $pb.PbFieldType.OS,
        valueFieldType: $pb.PbFieldType.OS,
        packageName: const $pb.PackageName('kusinta.iot.connector.v1'))
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConnectorHandshake clone() => ConnectorHandshake()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConnectorHandshake copyWith(void Function(ConnectorHandshake) updates) =>
      super.copyWith((message) => updates(message as ConnectorHandshake))
          as ConnectorHandshake;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ConnectorHandshake create() => ConnectorHandshake._();
  @$core.override
  ConnectorHandshake createEmptyInstance() => create();
  static $pb.PbList<ConnectorHandshake> createRepeated() =>
      $pb.PbList<ConnectorHandshake>();
  @$core.pragma('dart2js:noInline')
  static ConnectorHandshake getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConnectorHandshake>(create);
  static ConnectorHandshake? _defaultInstance;

  @$pb.TagNumber(1)
  ConnectorInfo get info => $_getN(0);
  @$pb.TagNumber(1)
  set info(ConnectorInfo value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasInfo() => $_has(0);
  @$pb.TagNumber(1)
  void clearInfo() => $_clearField(1);
  @$pb.TagNumber(1)
  ConnectorInfo ensureInfo() => $_ensure(0);

  @$pb.TagNumber(2)
  $pb.PbList<$3.Device> get knownDevices => $_getList(1);

  /// Every link the hub currently holds, reported the way known_devices is.
  ///
  /// Links are hub state, not gateway state: they outlive a connector restart and
  /// can be changed by anyone with access to the hub. The gateway's records are a
  /// statement of intent that can drift, so the handshake is the moment to
  /// reconcile them against what is really there. A link in the gateway's records
  /// and not here has gone; one here and not in the records was made elsewhere.
  ///
  /// Empty means "states nothing" — a connector that does not model linking is not
  /// asserting that no links exist.
  @$pb.TagNumber(3)
  $pb.PbList<$4.DeviceLink> get knownLinks => $_getList(2);

  /// The backend's health as the connector handshakes, so the gateway starts every session
  /// from the current state rather than from whatever it held before the stream dropped.
  /// From then on, changes arrive as BackendHealthReport on the session.
  ///
  /// Unset states nothing, and the gateway reads it as OK: a connector that predates backend
  /// health never sends it, and is never taken to be failing. A connector whose backend has
  /// not answered a call since it connected to the gateway — its backend is still in
  /// doubt — leaves it unset, or states FAILING only where BackendHealthReport's rules for
  /// FAILING already hold; never OK.
  ///
  /// After connecting to a gateway that sets HandshakeAck.supports_backend_health, a
  /// connector that reports backend health follows the rules on BackendHealthReport: its
  /// backend is in doubt from connecting to the gateway until it first answers, so the
  /// connector states OK (once it has answered) or FAILING within 60 seconds, here or in a
  /// BackendHealthReport, reports none of its devices as unreachable while its backend is in
  /// doubt, and re-reports them once it is not, as BackendHealthReport says. Toward a gateway
  /// that does not set it, none of those rules applies: the connector reports its devices as
  /// it did before backend health existed.
  ///
  /// Safe to set whatever the gateway: the handshake goes before the connector knows which
  /// gateway it reached, and a gateway that predates backend health skips the field as
  /// unknown. Everything after the handshake waits for HandshakeAck.supports_backend_health.
  @$pb.TagNumber(4)
  BackendHealthReport get backendHealth => $_getN(3);
  @$pb.TagNumber(4)
  set backendHealth(BackendHealthReport value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasBackendHealth() => $_has(3);
  @$pb.TagNumber(4)
  void clearBackendHealth() => $_clearField(4);
  @$pb.TagNumber(4)
  BackendHealthReport ensureBackendHealth() => $_ensure(3);

  /// For each device in known_devices read through an account link, that link's
  /// account_link_id, keyed by the device's id: the handshake's form of
  /// DeviceAnnouncement.account_link_id, so a reconnecting connector's linked devices are
  /// filed in their homes again. A known device absent here is read through no link. The
  /// map only restores a filing the gateway already recorded for that device and link, and
  /// only for a link it is sending this session; it never files a device anew.
  @$pb.TagNumber(5)
  $pb.PbMap<$core.String, $core.String> get knownDeviceAccountLinks =>
      $_getMap(4);
}

/// The health of the backend the connector drives, connector to gateway: whether the radio
/// central or network server behind it is working. See common.v1.BackendHealth.
///
/// Sent on the session only to a gateway that sets HandshakeAck.supports_backend_health; the
/// handshake's ConnectorHandshake.backend_health is set whatever the gateway, since the ack is
/// not yet known. To a gateway that does not set it — one that predates backend health — the
/// connector sends neither this on the session nor
/// ReinitializeBackendResult, and keeps working as it did before: its backend failing is
/// then only in its own logs.
///
/// Sent in the handshake (ConnectorHandshake.backend_health), then whenever state or reason
/// changes, and once after every requested re-initialisation (ReinitializeBackend) it
/// attempts, changed or not, before the
/// result that answers it. Not sent for a change of detail alone. Each report replaces the
/// last.
///
/// The connector's backend is in doubt from when the connector connects to the gateway (each
/// session, whether or not the backend kept answering meanwhile), from any failed call
/// to the backend, and from a re-initialisation the connector attempts, until the backend
/// answers a call again; OK
/// is stated only once it has. While it is in doubt the
/// connector reports none of its devices as unreachable, by whatever its technology uses to
/// say so: a device it cannot reach then may be the backend's fault. The gateway applies no
/// debounce of its own, so the connector never reports FAILING for a single failed call: it
/// reports FAILING once its backend has been in doubt for 60 seconds in all within the last
/// 120 — so a backend that hangs, or answers only now and then, reaches it, and brief failures
/// between answers do not — or sooner when its own
/// retries are used up, with the reason of its latest failed call, or UNREACHABLE when none
/// has failed yet. After a ReinitializeBackend it reports the attempt's true outcome at once,
/// FAILING included, or OK, before the result: the request is the retry a person asked for.
/// A backend outage the connector rides out within 60 seconds opens no problem, and what the
/// backend then says of its devices is reported as it is.
///
/// When its backend stops being in doubt, whatever started it, the connector reports, within
/// 30 seconds, the current reachability of every device it knows, reachable ones included. If
/// doubt comes back before it is done, it still reports the devices it knows to be reachable,
/// and the rest once the doubt ends. The gateway closes
/// a device's offline problem as recovered only on a report that the device is reachable —
/// this one or any later one — never on silence; it closes for other reasons as reporting.v1
/// says.
///
/// The gateway raises reporting.v1.PROBLEM_KIND_CONNECTOR_ERROR for this connector while its
/// stream is up and the latest report is FAILING, and clears it when one is anything else; a
/// stream that drops closes it too, and the next handshake decides afresh (see reporting.v1).
/// A connector that never sends one is OK throughout. CONNECTOR_OFFLINE is the other problem
/// and is not this one: that is the stream to the gateway down, this is the stream up and
/// the backend failing.
class BackendHealthReport extends $pb.GeneratedMessage {
  factory BackendHealthReport({
    $1.BackendHealth? health,
    $core.String? detail,
  }) {
    final result = create();
    if (health != null) result.health = health;
    if (detail != null) result.detail = detail;
    return result;
  }

  BackendHealthReport._();

  factory BackendHealthReport.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory BackendHealthReport.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'BackendHealthReport',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOM<$1.BackendHealth>(1, _omitFieldNames ? '' : 'health',
        subBuilder: $1.BackendHealth.create)
    ..aOS(2, _omitFieldNames ? '' : 'detail')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackendHealthReport clone() => BackendHealthReport()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  BackendHealthReport copyWith(void Function(BackendHealthReport) updates) =>
      super.copyWith((message) => updates(message as BackendHealthReport))
          as BackendHealthReport;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static BackendHealthReport create() => BackendHealthReport._();
  @$core.override
  BackendHealthReport createEmptyInstance() => create();
  static $pb.PbList<BackendHealthReport> createRepeated() =>
      $pb.PbList<BackendHealthReport>();
  @$core.pragma('dart2js:noInline')
  static BackendHealthReport getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<BackendHealthReport>(create);
  static BackendHealthReport? _defaultInstance;

  @$pb.TagNumber(1)
  $1.BackendHealth get health => $_getN(0);
  @$pb.TagNumber(1)
  set health($1.BackendHealth value) => $_setField(1, value);
  @$pb.TagNumber(1)
  $core.bool hasHealth() => $_has(0);
  @$pb.TagNumber(1)
  void clearHealth() => $_clearField(1);
  @$pb.TagNumber(1)
  $1.BackendHealth ensureHealth() => $_ensure(0);

  /// What went wrong, in the connector's words — an error message, the host it could not
  /// reach. For the gateway's logs only. The gateway never forwards it: not to the app, not
  /// to the cloud, not into a problem report. Empty when there is nothing to add.
  @$pb.TagNumber(2)
  $core.String get detail => $_getSZ(1);
  @$pb.TagNumber(2)
  set detail($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDetail() => $_has(1);
  @$pb.TagNumber(2)
  void clearDetail() => $_clearField(2);
}

/// Asks the connector to re-initialise its backend connection, gateway to connector: drop
/// the connection to its radio central or network server and establish it again, as it would
/// at startup. Sent only to a connector that declares
/// ConnectorInfo.supports_backend_reinitialize.
///
/// Idempotent. Re-initialising a healthy backend is harmless, and asking twice is the same as
/// asking once: a ReinitializeBackend that arrives while one is running starts nothing new,
/// and is answered with the running one's outcome when it finishes. The gateway sends at most
/// one at a time per connector and refuses a second request from above while one is
/// outstanding; the connector's coalescing covers the case where the gateway gave up waiting
/// and asked again.
///
/// Sent only by a gateway that sets HandshakeAck.supports_backend_health, so a connector
/// that receives it may answer. Answered once, by ReinitializeBackendResult with the same
/// request_id. The connector bounds its attempt so that it answers within 30 seconds of
/// receiving this; the gateway waits at least 45 and at most 60 seconds before it treats the
/// request as timed out. A result arriving after the gateway has given up is ignored, but the
/// health report sent before it still applies.
class ReinitializeBackend extends $pb.GeneratedMessage {
  factory ReinitializeBackend({
    $core.String? requestId,
  }) {
    final result = create();
    if (requestId != null) result.requestId = requestId;
    return result;
  }

  ReinitializeBackend._();

  factory ReinitializeBackend.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ReinitializeBackend.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReinitializeBackend',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReinitializeBackend clone() => ReinitializeBackend()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReinitializeBackend copyWith(void Function(ReinitializeBackend) updates) =>
      super.copyWith((message) => updates(message as ReinitializeBackend))
          as ReinitializeBackend;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReinitializeBackend create() => ReinitializeBackend._();
  @$core.override
  ReinitializeBackend createEmptyInstance() => create();
  static $pb.PbList<ReinitializeBackend> createRepeated() =>
      $pb.PbList<ReinitializeBackend>();
  @$core.pragma('dart2js:noInline')
  static ReinitializeBackend getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReinitializeBackend>(create);
  static ReinitializeBackend? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);
}

/// What became of a ReinitializeBackend, connector to gateway.
///
/// DONE means the attempt was made and has finished — not that it succeeded. Whether the
/// backend works now is stated by the BackendHealthReport the connector sends after every
/// attempt, before this result, so a gateway reading DONE already holds the outcome. Keeping
/// the two apart means there is one place that says whether a backend is healthy, and a
/// result cannot contradict it.
class ReinitializeBackendResult extends $pb.GeneratedMessage {
  factory ReinitializeBackendResult({
    $core.String? requestId,
    ReinitializeOutcome? outcome,
    $1.BackendFailureReason? reason,
    $core.String? detail,
  }) {
    final result = create();
    if (requestId != null) result.requestId = requestId;
    if (outcome != null) result.outcome = outcome;
    if (reason != null) result.reason = reason;
    if (detail != null) result.detail = detail;
    return result;
  }

  ReinitializeBackendResult._();

  factory ReinitializeBackendResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ReinitializeBackendResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ReinitializeBackendResult',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..e<ReinitializeOutcome>(
        2, _omitFieldNames ? '' : 'outcome', $pb.PbFieldType.OE,
        defaultOrMaker: ReinitializeOutcome.REINITIALIZE_OUTCOME_UNSPECIFIED,
        valueOf: ReinitializeOutcome.valueOf,
        enumValues: ReinitializeOutcome.values)
    ..e<$1.BackendFailureReason>(
        3, _omitFieldNames ? '' : 'reason', $pb.PbFieldType.OE,
        defaultOrMaker:
            $1.BackendFailureReason.BACKEND_FAILURE_REASON_UNSPECIFIED,
        valueOf: $1.BackendFailureReason.valueOf,
        enumValues: $1.BackendFailureReason.values)
    ..aOS(4, _omitFieldNames ? '' : 'detail')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReinitializeBackendResult clone() =>
      ReinitializeBackendResult()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ReinitializeBackendResult copyWith(
          void Function(ReinitializeBackendResult) updates) =>
      super.copyWith((message) => updates(message as ReinitializeBackendResult))
          as ReinitializeBackendResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ReinitializeBackendResult create() => ReinitializeBackendResult._();
  @$core.override
  ReinitializeBackendResult createEmptyInstance() => create();
  static $pb.PbList<ReinitializeBackendResult> createRepeated() =>
      $pb.PbList<ReinitializeBackendResult>();
  @$core.pragma('dart2js:noInline')
  static ReinitializeBackendResult getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ReinitializeBackendResult>(create);
  static ReinitializeBackendResult? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  @$pb.TagNumber(2)
  ReinitializeOutcome get outcome => $_getN(1);
  @$pb.TagNumber(2)
  set outcome(ReinitializeOutcome value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasOutcome() => $_has(1);
  @$pb.TagNumber(2)
  void clearOutcome() => $_clearField(2);

  /// Why it could not be attempted, when outcome is FAILED: MISCONFIGURED or INTERNAL.
  /// UNSPECIFIED otherwise. Never a failure found by attempting — rejected credentials, a
  /// backend that does not answer: the attempt was made, so the outcome is DONE and the
  /// health report before it says FAILING with AUTH_FAILED, UNREACHABLE or the like.
  @$pb.TagNumber(3)
  $1.BackendFailureReason get reason => $_getN(2);
  @$pb.TagNumber(3)
  set reason($1.BackendFailureReason value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasReason() => $_has(2);
  @$pb.TagNumber(3)
  void clearReason() => $_clearField(3);

  /// For the gateway's logs only, as BackendHealthReport.detail; never forwarded.
  @$pb.TagNumber(4)
  $core.String get detail => $_getSZ(3);
  @$pb.TagNumber(4)
  set detail($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDetail() => $_has(3);
  @$pb.TagNumber(4)
  void clearDetail() => $_clearField(4);
}

/// Asks the connector to make a link, gateway to connector.
///
/// Names two devices and a function; resolving that into whatever set of
/// underlying connections the hub needs is the connector's work. It is expected to
/// build the set atomically and roll back a partial one, because a half-built set
/// is a link that lists as healthy and carries nothing.
///
/// The connector is also expected to repair whatever the operation disturbs. On at
/// least one vendor, both making and removing a link leaves the receiving device
/// in a state it was not in before, with settings that must be captured
/// beforehand and put back after.
class CreateLink extends $pb.GeneratedMessage {
  factory CreateLink({
    $core.String? linkId,
    $0.DeviceId? sender,
    $0.DeviceId? receiver,
    $4.LinkFunction? function,
  }) {
    final result = create();
    if (linkId != null) result.linkId = linkId;
    if (sender != null) result.sender = sender;
    if (receiver != null) result.receiver = receiver;
    if (function != null) result.function = function;
    return result;
  }

  CreateLink._();

  factory CreateLink.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory CreateLink.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'CreateLink',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'linkId')
    ..aOM<$0.DeviceId>(2, _omitFieldNames ? '' : 'sender',
        subBuilder: $0.DeviceId.create)
    ..aOM<$0.DeviceId>(3, _omitFieldNames ? '' : 'receiver',
        subBuilder: $0.DeviceId.create)
    ..e<$4.LinkFunction>(
        4, _omitFieldNames ? '' : 'function', $pb.PbFieldType.OE,
        defaultOrMaker: $4.LinkFunction.LINK_FUNCTION_UNSPECIFIED,
        valueOf: $4.LinkFunction.valueOf,
        enumValues: $4.LinkFunction.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateLink clone() => CreateLink()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  CreateLink copyWith(void Function(CreateLink) updates) =>
      super.copyWith((message) => updates(message as CreateLink)) as CreateLink;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static CreateLink create() => CreateLink._();
  @$core.override
  CreateLink createEmptyInstance() => create();
  static $pb.PbList<CreateLink> createRepeated() => $pb.PbList<CreateLink>();
  @$core.pragma('dart2js:noInline')
  static CreateLink getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<CreateLink>(create);
  static CreateLink? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get linkId => $_getSZ(0);
  @$pb.TagNumber(1)
  set linkId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLinkId() => $_has(0);
  @$pb.TagNumber(1)
  void clearLinkId() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.DeviceId get sender => $_getN(1);
  @$pb.TagNumber(2)
  set sender($0.DeviceId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSender() => $_has(1);
  @$pb.TagNumber(2)
  void clearSender() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.DeviceId ensureSender() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.DeviceId get receiver => $_getN(2);
  @$pb.TagNumber(3)
  set receiver($0.DeviceId value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasReceiver() => $_has(2);
  @$pb.TagNumber(3)
  void clearReceiver() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.DeviceId ensureReceiver() => $_ensure(2);

  @$pb.TagNumber(4)
  $4.LinkFunction get function => $_getN(3);
  @$pb.TagNumber(4)
  set function($4.LinkFunction value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasFunction() => $_has(3);
  @$pb.TagNumber(4)
  void clearFunction() => $_clearField(4);
}

/// Asks the connector to remove a link it previously made.
class RemoveLink extends $pb.GeneratedMessage {
  factory RemoveLink({
    $core.String? linkId,
    $0.DeviceId? sender,
    $0.DeviceId? receiver,
    $4.LinkFunction? function,
  }) {
    final result = create();
    if (linkId != null) result.linkId = linkId;
    if (sender != null) result.sender = sender;
    if (receiver != null) result.receiver = receiver;
    if (function != null) result.function = function;
    return result;
  }

  RemoveLink._();

  factory RemoveLink.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RemoveLink.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RemoveLink',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'linkId')
    ..aOM<$0.DeviceId>(2, _omitFieldNames ? '' : 'sender',
        subBuilder: $0.DeviceId.create)
    ..aOM<$0.DeviceId>(3, _omitFieldNames ? '' : 'receiver',
        subBuilder: $0.DeviceId.create)
    ..e<$4.LinkFunction>(
        4, _omitFieldNames ? '' : 'function', $pb.PbFieldType.OE,
        defaultOrMaker: $4.LinkFunction.LINK_FUNCTION_UNSPECIFIED,
        valueOf: $4.LinkFunction.valueOf,
        enumValues: $4.LinkFunction.values)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveLink clone() => RemoveLink()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RemoveLink copyWith(void Function(RemoveLink) updates) =>
      super.copyWith((message) => updates(message as RemoveLink)) as RemoveLink;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RemoveLink create() => RemoveLink._();
  @$core.override
  RemoveLink createEmptyInstance() => create();
  static $pb.PbList<RemoveLink> createRepeated() => $pb.PbList<RemoveLink>();
  @$core.pragma('dart2js:noInline')
  static RemoveLink getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RemoveLink>(create);
  static RemoveLink? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get linkId => $_getSZ(0);
  @$pb.TagNumber(1)
  set linkId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLinkId() => $_has(0);
  @$pb.TagNumber(1)
  void clearLinkId() => $_clearField(1);

  @$pb.TagNumber(2)
  $0.DeviceId get sender => $_getN(1);
  @$pb.TagNumber(2)
  set sender($0.DeviceId value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSender() => $_has(1);
  @$pb.TagNumber(2)
  void clearSender() => $_clearField(2);
  @$pb.TagNumber(2)
  $0.DeviceId ensureSender() => $_ensure(1);

  @$pb.TagNumber(3)
  $0.DeviceId get receiver => $_getN(2);
  @$pb.TagNumber(3)
  set receiver($0.DeviceId value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasReceiver() => $_has(2);
  @$pb.TagNumber(3)
  void clearReceiver() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.DeviceId ensureReceiver() => $_ensure(2);

  @$pb.TagNumber(4)
  $4.LinkFunction get function => $_getN(3);
  @$pb.TagNumber(4)
  set function($4.LinkFunction value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasFunction() => $_has(3);
  @$pb.TagNumber(4)
  void clearFunction() => $_clearField(4);
}

enum RegisterDevice_Credentials { lorawan, notSet }

/// Asks the connector to register a device in its registry from the credentials a person
/// gave the app, gateway to connector: the connector-leg half of webrtc.v1.ProvisionDevice.
/// Sent only to a connector that declares supports_provisioning, and only once the gateway
/// has decided the caller may (ProvisionDevice, WHO MAY). What the connector is told is the
/// credentials alone: where the device will be filed, and who asked, are the gateway's.
///
/// The connector writes the registry record — the device under its identifier, the model's
/// profile, the root key — and answers with ConnectorCommandResult under request_id. Writing
/// an identifier the registry already holds replaces its credentials and model: an upsert,
/// as ProvisionDevice states; whether a re-key is allowed at all is decided by the gateway
/// before it sends this. The device itself is announced by device_announced if and when it
/// joins, as every device is.
///
/// The root key is handled as webrtc.v1.ProvisionDevice says it is: the connector passes it
/// to the registry and keeps it nowhere — not in a log, not on disk, not in a reply, not in
/// memory once the write is done. Nothing the connector sends the gateway carries it.
///
/// A refusal is ConnectorCommandResult with success = false and CommandError.metadata
/// {"reason": ...}, one of:
///   "model_unknown"     model_id is none the connector stated (INVALID_COMMAND)
///   "identifier_taken"  the registry holds the identifier where this connector cannot
///                       write it — another tenant or application (INVALID_COMMAND)
///   "registry_refused"  the registry would not take the record: no profile, no permission,
///                       a malformed value it caught first (INTERNAL)
///   "registry_unavailable"  the registry could not be reached: nothing was written
///                       (UNREACHABLE)
///   "registry_outcome_unknown"  a write was started and what became of it is not known —
///                       it failed or ran out of time on the way back: the registry may hold
///                       the record (TIMEOUT)
/// The gateway passes the reason on to the app unchanged (ProvisionDevice, REFUSALS).
///
/// TIMING. The gateway waits at least 30 seconds for the answer to a RegisterDevice or an
/// UnregisterDevice. The connector starts the write within 20 seconds of receiving it, time
/// spent waiting behind another registration included, or drops it unwritten and answers
/// "registry_unavailable"; one whose session ends before it starts is dropped unanswered. A
/// write once started is never abandoned midway: it runs to its end under the registry's own
/// per-call deadlines, and so may be answered after the gateway has stopped waiting, or not
/// at all if the session ends. The gateway treats a request it stopped waiting for, or whose
/// session ended unanswered, as an outcome not known (webrtc.v1.ProvisionDevice, REFUSALS:
/// "connector_unavailable").
class RegisterDevice extends $pb.GeneratedMessage {
  factory RegisterDevice({
    $core.String? requestId,
    $5.LorawanProvisioning? lorawan,
  }) {
    final result = create();
    if (requestId != null) result.requestId = requestId;
    if (lorawan != null) result.lorawan = lorawan;
    return result;
  }

  RegisterDevice._();

  factory RegisterDevice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory RegisterDevice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, RegisterDevice_Credentials>
      _RegisterDevice_CredentialsByTag = {
    2: RegisterDevice_Credentials.lorawan,
    0: RegisterDevice_Credentials.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'RegisterDevice',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..oo(0, [2])
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..aOM<$5.LorawanProvisioning>(2, _omitFieldNames ? '' : 'lorawan',
        subBuilder: $5.LorawanProvisioning.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterDevice clone() => RegisterDevice()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  RegisterDevice copyWith(void Function(RegisterDevice) updates) =>
      super.copyWith((message) => updates(message as RegisterDevice))
          as RegisterDevice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static RegisterDevice create() => RegisterDevice._();
  @$core.override
  RegisterDevice createEmptyInstance() => create();
  static $pb.PbList<RegisterDevice> createRepeated() =>
      $pb.PbList<RegisterDevice>();
  @$core.pragma('dart2js:noInline')
  static RegisterDevice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<RegisterDevice>(create);
  static RegisterDevice? _defaultInstance;

  RegisterDevice_Credentials whichCredentials() =>
      _RegisterDevice_CredentialsByTag[$_whichOneof(0)]!;
  void clearCredentials() => $_clearField($_whichOneof(0));

  /// Assigned by the gateway, echoed in ConnectorCommandResult.request_id.
  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $5.LorawanProvisioning get lorawan => $_getN(1);
  @$pb.TagNumber(2)
  set lorawan($5.LorawanProvisioning value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasLorawan() => $_has(1);
  @$pb.TagNumber(2)
  void clearLorawan() => $_clearField(2);
  @$pb.TagNumber(2)
  $5.LorawanProvisioning ensureLorawan() => $_ensure(1);
}

enum UnregisterDevice_Identifier { lorawanDevEui, notSet }

/// Asks the connector to remove a device's record from its registry, gateway to connector:
/// the connector-leg half of webrtc.v1.DeprovisionDevice. Answered with
/// ConnectorCommandResult under request_id. Removing an identifier the registry does not
/// hold succeeds: the record is gone either way. A device that had joined stops being able to
/// talk to the network, and the connector reports device_removed for it.
///
/// A refusal carries CommandError.metadata {"reason": "registry_refused"} (INTERNAL),
/// {"reason": "registry_unavailable"} (UNREACHABLE) or {"reason": "registry_outcome_unknown"}
/// (TIMEOUT), as for RegisterDevice: after the last the record may or may not be gone, and
/// removing it again is safe.
class UnregisterDevice extends $pb.GeneratedMessage {
  factory UnregisterDevice({
    $core.String? requestId,
    $core.String? lorawanDevEui,
  }) {
    final result = create();
    if (requestId != null) result.requestId = requestId;
    if (lorawanDevEui != null) result.lorawanDevEui = lorawanDevEui;
    return result;
  }

  UnregisterDevice._();

  factory UnregisterDevice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UnregisterDevice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, UnregisterDevice_Identifier>
      _UnregisterDevice_IdentifierByTag = {
    2: UnregisterDevice_Identifier.lorawanDevEui,
    0: UnregisterDevice_Identifier.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnregisterDevice',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..oo(0, [2])
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..aOS(2, _omitFieldNames ? '' : 'lorawanDevEui')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnregisterDevice clone() => UnregisterDevice()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnregisterDevice copyWith(void Function(UnregisterDevice) updates) =>
      super.copyWith((message) => updates(message as UnregisterDevice))
          as UnregisterDevice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UnregisterDevice create() => UnregisterDevice._();
  @$core.override
  UnregisterDevice createEmptyInstance() => create();
  static $pb.PbList<UnregisterDevice> createRepeated() =>
      $pb.PbList<UnregisterDevice>();
  @$core.pragma('dart2js:noInline')
  static UnregisterDevice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnregisterDevice>(create);
  static UnregisterDevice? _defaultInstance;

  UnregisterDevice_Identifier whichIdentifier() =>
      _UnregisterDevice_IdentifierByTag[$_whichOneof(0)]!;
  void clearIdentifier() => $_clearField($_whichOneof(0));

  /// Assigned by the gateway, echoed in ConnectorCommandResult.request_id.
  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  /// As LorawanProvisioning.dev_eui, in its canonical form.
  @$pb.TagNumber(2)
  $core.String get lorawanDevEui => $_getSZ(1);
  @$pb.TagNumber(2)
  set lorawanDevEui($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasLorawanDevEui() => $_has(1);
  @$pb.TagNumber(2)
  void clearLorawanDevEui() => $_clearField(2);
}

/// Asks the connector what links the hub holds, for reconciliation outside a
/// handshake.
class ListLinks extends $pb.GeneratedMessage {
  factory ListLinks({
    $0.DeviceId? deviceId,
  }) {
    final result = create();
    if (deviceId != null) result.deviceId = deviceId;
    return result;
  }

  ListLinks._();

  factory ListLinks.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ListLinks.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ListLinks',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOM<$0.DeviceId>(1, _omitFieldNames ? '' : 'deviceId',
        subBuilder: $0.DeviceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListLinks clone() => ListLinks()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ListLinks copyWith(void Function(ListLinks) updates) =>
      super.copyWith((message) => updates(message as ListLinks)) as ListLinks;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ListLinks create() => ListLinks._();
  @$core.override
  ListLinks createEmptyInstance() => create();
  static $pb.PbList<ListLinks> createRepeated() => $pb.PbList<ListLinks>();
  @$core.pragma('dart2js:noInline')
  static ListLinks getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<ListLinks>(create);
  static ListLinks? _defaultInstance;

  /// Unset asks for every link the hub holds.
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

/// What became of a CreateLink or RemoveLink, connector to gateway.
///
/// Reports the link's observed state rather than merely whether the call was
/// accepted. A hub will report a link as present and healthy while the devices
/// ignore it, so "the request did not fail" is not the same claim as "the link is
/// carrying" and must not be encoded as though it were.
class LinkResult extends $pb.GeneratedMessage {
  factory LinkResult({
    $core.String? linkId,
    $core.bool? success,
    $4.LinkState? state,
    $core.String? detail,
  }) {
    final result = create();
    if (linkId != null) result.linkId = linkId;
    if (success != null) result.success = success;
    if (state != null) result.state = state;
    if (detail != null) result.detail = detail;
    return result;
  }

  LinkResult._();

  factory LinkResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory LinkResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LinkResult',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'linkId')
    ..aOB(2, _omitFieldNames ? '' : 'success')
    ..e<$4.LinkState>(3, _omitFieldNames ? '' : 'state', $pb.PbFieldType.OE,
        defaultOrMaker: $4.LinkState.LINK_STATE_UNSPECIFIED,
        valueOf: $4.LinkState.valueOf,
        enumValues: $4.LinkState.values)
    ..aOS(4, _omitFieldNames ? '' : 'detail')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkResult clone() => LinkResult()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinkResult copyWith(void Function(LinkResult) updates) =>
      super.copyWith((message) => updates(message as LinkResult)) as LinkResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static LinkResult create() => LinkResult._();
  @$core.override
  LinkResult createEmptyInstance() => create();
  static $pb.PbList<LinkResult> createRepeated() => $pb.PbList<LinkResult>();
  @$core.pragma('dart2js:noInline')
  static LinkResult getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LinkResult>(create);
  static LinkResult? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get linkId => $_getSZ(0);
  @$pb.TagNumber(1)
  set linkId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasLinkId() => $_has(0);
  @$pb.TagNumber(1)
  void clearLinkId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get success => $_getBF(1);
  @$pb.TagNumber(2)
  set success($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSuccess() => $_has(1);
  @$pb.TagNumber(2)
  void clearSuccess() => $_clearField(2);

  @$pb.TagNumber(3)
  $4.LinkState get state => $_getN(2);
  @$pb.TagNumber(3)
  set state($4.LinkState value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasState() => $_has(2);
  @$pb.TagNumber(3)
  void clearState() => $_clearField(3);

  /// Why not, when success is false. For a person; never parsed.
  @$pb.TagNumber(4)
  $core.String get detail => $_getSZ(3);
  @$pb.TagNumber(4)
  set detail($core.String value) => $_setString(3, value);
  @$pb.TagNumber(4)
  $core.bool hasDetail() => $_has(3);
  @$pb.TagNumber(4)
  void clearDetail() => $_clearField(4);
}

/// Every link the hub holds, connector to gateway, in reply to ListLinks.
class LinksReported extends $pb.GeneratedMessage {
  factory LinksReported({
    $core.Iterable<$4.DeviceLink>? links,
  }) {
    final result = create();
    if (links != null) result.links.addAll(links);
    return result;
  }

  LinksReported._();

  factory LinksReported.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory LinksReported.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'LinksReported',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..pc<$4.DeviceLink>(1, _omitFieldNames ? '' : 'links', $pb.PbFieldType.PM,
        subBuilder: $4.DeviceLink.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinksReported clone() => LinksReported()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  LinksReported copyWith(void Function(LinksReported) updates) =>
      super.copyWith((message) => updates(message as LinksReported))
          as LinksReported;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static LinksReported create() => LinksReported._();
  @$core.override
  LinksReported createEmptyInstance() => create();
  static $pb.PbList<LinksReported> createRepeated() =>
      $pb.PbList<LinksReported>();
  @$core.pragma('dart2js:noInline')
  static LinksReported getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<LinksReported>(create);
  static LinksReported? _defaultInstance;

  @$pb.TagNumber(1)
  $pb.PbList<$4.DeviceLink> get links => $_getList(0);
}

class HandshakeAck extends $pb.GeneratedMessage {
  factory HandshakeAck({
    $core.bool? accepted,
    $core.String? reason,
    $0.GatewayId? gatewayId,
    $core.bool? supportsBackendHealth,
    $core.bool? sendsCredentials,
  }) {
    final result = create();
    if (accepted != null) result.accepted = accepted;
    if (reason != null) result.reason = reason;
    if (gatewayId != null) result.gatewayId = gatewayId;
    if (supportsBackendHealth != null)
      result.supportsBackendHealth = supportsBackendHealth;
    if (sendsCredentials != null) result.sendsCredentials = sendsCredentials;
    return result;
  }

  HandshakeAck._();

  factory HandshakeAck.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory HandshakeAck.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HandshakeAck',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOB(1, _omitFieldNames ? '' : 'accepted')
    ..aOS(2, _omitFieldNames ? '' : 'reason')
    ..aOM<$0.GatewayId>(3, _omitFieldNames ? '' : 'gatewayId',
        subBuilder: $0.GatewayId.create)
    ..aOB(4, _omitFieldNames ? '' : 'supportsBackendHealth')
    ..aOB(5, _omitFieldNames ? '' : 'sendsCredentials')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HandshakeAck clone() => HandshakeAck()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HandshakeAck copyWith(void Function(HandshakeAck) updates) =>
      super.copyWith((message) => updates(message as HandshakeAck))
          as HandshakeAck;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static HandshakeAck create() => HandshakeAck._();
  @$core.override
  HandshakeAck createEmptyInstance() => create();
  static $pb.PbList<HandshakeAck> createRepeated() =>
      $pb.PbList<HandshakeAck>();
  @$core.pragma('dart2js:noInline')
  static HandshakeAck getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<HandshakeAck>(create);
  static HandshakeAck? _defaultInstance;

  @$pb.TagNumber(1)
  $core.bool get accepted => $_getBF(0);
  @$pb.TagNumber(1)
  set accepted($core.bool value) => $_setBool(0, value);
  @$pb.TagNumber(1)
  $core.bool hasAccepted() => $_has(0);
  @$pb.TagNumber(1)
  void clearAccepted() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get reason => $_getSZ(1);
  @$pb.TagNumber(2)
  set reason($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReason() => $_has(1);
  @$pb.TagNumber(2)
  void clearReason() => $_clearField(2);

  @$pb.TagNumber(3)
  $0.GatewayId get gatewayId => $_getN(2);
  @$pb.TagNumber(3)
  set gatewayId($0.GatewayId value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasGatewayId() => $_has(2);
  @$pb.TagNumber(3)
  void clearGatewayId() => $_clearField(3);
  @$pb.TagNumber(3)
  $0.GatewayId ensureGatewayId() => $_ensure(2);

  /// The gateway understands BackendHealthReport and ReinitializeBackendResult. A connector
  /// sends either on the session only when this is set. Unset — a gateway that predates
  /// backend health — the connector sends neither and works as before; such a gateway never
  /// sends ReinitializeBackend.
  @$pb.TagNumber(4)
  $core.bool get supportsBackendHealth => $_getBF(3);
  @$pb.TagNumber(4)
  set supportsBackendHealth($core.bool value) => $_setBool(3, value);
  @$pb.TagNumber(4)
  $core.bool hasSupportsBackendHealth() => $_has(3);
  @$pb.TagNumber(4)
  void clearSupportsBackendHealth() => $_clearField(4);

  /// The gateway sends account link tokens (CredentialsSnapshot, CredentialsUpdate) to a
  /// connector that declares ConnectorInfo.consumes_credentials and that it trusts for the
  /// service. Unset, no token will arrive on this session; the connector reads no link.
  @$pb.TagNumber(5)
  $core.bool get sendsCredentials => $_getBF(4);
  @$pb.TagNumber(5)
  set sendsCredentials($core.bool value) => $_setBool(4, value);
  @$pb.TagNumber(5)
  $core.bool hasSendsCredentials() => $_has(4);
  @$pb.TagNumber(5)
  void clearSendsCredentials() => $_clearField(5);
}

/// A device the connector has found. Carries the full Device, not just its descriptor,
/// because a device's endpoints are what say which Matter device types it presents — and
/// without them the gateway cannot resolve any PropertyUpdate the device goes on to send.
///
/// Properties may be unset on every endpoint; that means the device exists and has
/// reported nothing yet, which is the normal state at announcement.
class DeviceAnnouncement extends $pb.GeneratedMessage {
  factory DeviceAnnouncement({
    $3.Device? device,
    $core.String? pairingRequestId,
    $core.String? accountLinkId,
  }) {
    final result = create();
    if (device != null) result.device = device;
    if (pairingRequestId != null) result.pairingRequestId = pairingRequestId;
    if (accountLinkId != null) result.accountLinkId = accountLinkId;
    return result;
  }

  DeviceAnnouncement._();

  factory DeviceAnnouncement.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeviceAnnouncement.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceAnnouncement',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOM<$3.Device>(2, _omitFieldNames ? '' : 'device',
        subBuilder: $3.Device.create)
    ..aOS(3, _omitFieldNames ? '' : 'pairingRequestId')
    ..aOS(4, _omitFieldNames ? '' : 'accountLinkId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceAnnouncement clone() => DeviceAnnouncement()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceAnnouncement copyWith(void Function(DeviceAnnouncement) updates) =>
      super.copyWith((message) => updates(message as DeviceAnnouncement))
          as DeviceAnnouncement;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeviceAnnouncement create() => DeviceAnnouncement._();
  @$core.override
  DeviceAnnouncement createEmptyInstance() => create();
  static $pb.PbList<DeviceAnnouncement> createRepeated() =>
      $pb.PbList<DeviceAnnouncement>();
  @$core.pragma('dart2js:noInline')
  static DeviceAnnouncement getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceAnnouncement>(create);
  static DeviceAnnouncement? _defaultInstance;

  @$pb.TagNumber(2)
  $3.Device get device => $_getN(0);
  @$pb.TagNumber(2)
  set device($3.Device value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasDevice() => $_has(0);
  @$pb.TagNumber(2)
  void clearDevice() => $_clearField(2);
  @$pb.TagNumber(2)
  $3.Device ensureDevice() => $_ensure(0);

  /// The pairing request this device arrived for, empty for a device that arrived on its own.
  ///
  /// This field is the whole attribution mechanism. A connector is the only party that knows
  /// when its own hub was accepting devices, so it decides whether an arrival belongs to a
  /// request and says so here.
  ///
  /// Set it only when the arrival was actually checked. An arrival that fails the check is
  /// still announced — the device exists and has joined — but with this empty, which files it
  /// as belonging to nobody rather than to the wrong person.
  ///
  /// This is EnterPairingMode.request_id, minted per connector, and NOT an app message id:
  /// whoever forwards the outcome to the app has to map it back. The name avoids `in_reply_to`
  /// for that reason, which everywhere else in this schema means the app's own message id.
  @$pb.TagNumber(3)
  $core.String get pairingRequestId => $_getSZ(1);
  @$pb.TagNumber(3)
  set pairingRequestId($core.String value) => $_setString(1, value);
  @$pb.TagNumber(3)
  $core.bool hasPairingRequestId() => $_has(1);
  @$pb.TagNumber(3)
  void clearPairingRequestId() => $_clearField(3);

  /// The account link (CredentialsUpdate) the device is read through, empty for a device
  /// that is not. The gateway files the device in that link's home and nowhere else, and
  /// accepts only an id it sent this session and has not revoked; a device naming any other
  /// is filed in no home, and the gateway logs the mismatch. A
  /// device read through two links, as when two homes link the same account, is announced
  /// once per link under distinct device ids, each in its own home; revoking one link
  /// removes only that link's.
  @$pb.TagNumber(4)
  $core.String get accountLinkId => $_getSZ(2);
  @$pb.TagNumber(4)
  set accountLinkId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(4)
  $core.bool hasAccountLinkId() => $_has(2);
  @$pb.TagNumber(4)
  void clearAccountLinkId() => $_clearField(4);
}

class DeviceRemoval extends $pb.GeneratedMessage {
  factory DeviceRemoval({
    $0.DeviceId? deviceId,
    $core.String? reason,
  }) {
    final result = create();
    if (deviceId != null) result.deviceId = deviceId;
    if (reason != null) result.reason = reason;
    return result;
  }

  DeviceRemoval._();

  factory DeviceRemoval.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory DeviceRemoval.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'DeviceRemoval',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOM<$0.DeviceId>(1, _omitFieldNames ? '' : 'deviceId',
        subBuilder: $0.DeviceId.create)
    ..aOS(2, _omitFieldNames ? '' : 'reason')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceRemoval clone() => DeviceRemoval()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  DeviceRemoval copyWith(void Function(DeviceRemoval) updates) =>
      super.copyWith((message) => updates(message as DeviceRemoval))
          as DeviceRemoval;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static DeviceRemoval create() => DeviceRemoval._();
  @$core.override
  DeviceRemoval createEmptyInstance() => create();
  static $pb.PbList<DeviceRemoval> createRepeated() =>
      $pb.PbList<DeviceRemoval>();
  @$core.pragma('dart2js:noInline')
  static DeviceRemoval getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<DeviceRemoval>(create);
  static DeviceRemoval? _defaultInstance;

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
  $core.String get reason => $_getSZ(1);
  @$pb.TagNumber(2)
  set reason($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasReason() => $_has(1);
  @$pb.TagNumber(2)
  void clearReason() => $_clearField(2);
}

class HeartBeat extends $pb.GeneratedMessage {
  factory HeartBeat() => create();

  HeartBeat._();

  factory HeartBeat.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory HeartBeat.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'HeartBeat',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeartBeat clone() => HeartBeat()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  HeartBeat copyWith(void Function(HeartBeat) updates) =>
      super.copyWith((message) => updates(message as HeartBeat)) as HeartBeat;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static HeartBeat create() => HeartBeat._();
  @$core.override
  HeartBeat createEmptyInstance() => create();
  static $pb.PbList<HeartBeat> createRepeated() => $pb.PbList<HeartBeat>();
  @$core.pragma('dart2js:noInline')
  static HeartBeat getDefault() =>
      _defaultInstance ??= $pb.GeneratedMessage.$_defaultFor<HeartBeat>(create);
  static HeartBeat? _defaultInstance;
}

class SubscribeDevice extends $pb.GeneratedMessage {
  factory SubscribeDevice({
    $0.DeviceId? deviceId,
  }) {
    final result = create();
    if (deviceId != null) result.deviceId = deviceId;
    return result;
  }

  SubscribeDevice._();

  factory SubscribeDevice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SubscribeDevice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SubscribeDevice',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOM<$0.DeviceId>(1, _omitFieldNames ? '' : 'deviceId',
        subBuilder: $0.DeviceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeDevice clone() => SubscribeDevice()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SubscribeDevice copyWith(void Function(SubscribeDevice) updates) =>
      super.copyWith((message) => updates(message as SubscribeDevice))
          as SubscribeDevice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SubscribeDevice create() => SubscribeDevice._();
  @$core.override
  SubscribeDevice createEmptyInstance() => create();
  static $pb.PbList<SubscribeDevice> createRepeated() =>
      $pb.PbList<SubscribeDevice>();
  @$core.pragma('dart2js:noInline')
  static SubscribeDevice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SubscribeDevice>(create);
  static SubscribeDevice? _defaultInstance;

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

class UnsubscribeDevice extends $pb.GeneratedMessage {
  factory UnsubscribeDevice({
    $0.DeviceId? deviceId,
  }) {
    final result = create();
    if (deviceId != null) result.deviceId = deviceId;
    return result;
  }

  UnsubscribeDevice._();

  factory UnsubscribeDevice.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory UnsubscribeDevice.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'UnsubscribeDevice',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOM<$0.DeviceId>(1, _omitFieldNames ? '' : 'deviceId',
        subBuilder: $0.DeviceId.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnsubscribeDevice clone() => UnsubscribeDevice()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  UnsubscribeDevice copyWith(void Function(UnsubscribeDevice) updates) =>
      super.copyWith((message) => updates(message as UnsubscribeDevice))
          as UnsubscribeDevice;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static UnsubscribeDevice create() => UnsubscribeDevice._();
  @$core.override
  UnsubscribeDevice createEmptyInstance() => create();
  static $pb.PbList<UnsubscribeDevice> createRepeated() =>
      $pb.PbList<UnsubscribeDevice>();
  @$core.pragma('dart2js:noInline')
  static UnsubscribeDevice getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<UnsubscribeDevice>(create);
  static UnsubscribeDevice? _defaultInstance;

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

/// Session-level error, gateway → connector. NOT how a command or a write fails: that is
/// an ordinary ConnectorCommandResult with success = false and a typed CommandError, and
/// one operation failing says nothing about the session, which continues.
///
/// code stays a free-form string here, unlike webrtc.v1.GatewayError's closed
/// GatewayErrorCode and unlike the CommandError below. A connector is versioned on its own
/// schedule and one may be a third party's, so the set of things that can go wrong between
/// a gateway and a connector is not closed the way the app leg's is.
class GatewayError extends $pb.GeneratedMessage {
  factory GatewayError({
    $core.String? code,
    $core.String? message,
    $core.String? requestId,
  }) {
    final result = create();
    if (code != null) result.code = code;
    if (message != null) result.message = message;
    if (requestId != null) result.requestId = requestId;
    return result;
  }

  GatewayError._();

  factory GatewayError.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory GatewayError.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'GatewayError',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'code')
    ..aOS(2, _omitFieldNames ? '' : 'message')
    ..aOS(3, _omitFieldNames ? '' : 'requestId')
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GatewayError clone() => GatewayError()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  GatewayError copyWith(void Function(GatewayError) updates) =>
      super.copyWith((message) => updates(message as GatewayError))
          as GatewayError;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static GatewayError create() => GatewayError._();
  @$core.override
  GatewayError createEmptyInstance() => create();
  static $pb.PbList<GatewayError> createRepeated() =>
      $pb.PbList<GatewayError>();
  @$core.pragma('dart2js:noInline')
  static GatewayError getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<GatewayError>(create);
  static GatewayError? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get code => $_getSZ(0);
  @$pb.TagNumber(1)
  set code($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasCode() => $_has(0);
  @$pb.TagNumber(1)
  void clearCode() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.String get message => $_getSZ(1);
  @$pb.TagNumber(2)
  set message($core.String value) => $_setString(1, value);
  @$pb.TagNumber(2)
  $core.bool hasMessage() => $_has(1);
  @$pb.TagNumber(2)
  void clearMessage() => $_clearField(2);

  @$pb.TagNumber(3)
  $core.String get requestId => $_getSZ(2);
  @$pb.TagNumber(3)
  set requestId($core.String value) => $_setString(2, value);
  @$pb.TagNumber(3)
  $core.bool hasRequestId() => $_has(2);
  @$pb.TagNumber(3)
  void clearRequestId() => $_clearField(3);
}

/// A connector's answer to an executed command OR attribute write. One message for both:
/// the two operations differ in what they do to a device, not in how a connector reports
/// having done it, and request_id says which request this answers either way.
class ConnectorCommandResult extends $pb.GeneratedMessage {
  factory ConnectorCommandResult({
    $core.String? requestId,
    $core.bool? success,
    $2.Timestamp? completedAt,
    $6.CommandError? error,
    $2.Timestamp? settlesBy,
  }) {
    final result = create();
    if (requestId != null) result.requestId = requestId;
    if (success != null) result.success = success;
    if (completedAt != null) result.completedAt = completedAt;
    if (error != null) result.error = error;
    if (settlesBy != null) result.settlesBy = settlesBy;
    return result;
  }

  ConnectorCommandResult._();

  factory ConnectorCommandResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory ConnectorCommandResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'ConnectorCommandResult',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..aOB(2, _omitFieldNames ? '' : 'success')
    ..aOM<$2.Timestamp>(4, _omitFieldNames ? '' : 'completedAt',
        subBuilder: $2.Timestamp.create)
    ..aOM<$6.CommandError>(5, _omitFieldNames ? '' : 'error',
        subBuilder: $6.CommandError.create)
    ..aOM<$2.Timestamp>(6, _omitFieldNames ? '' : 'settlesBy',
        subBuilder: $2.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConnectorCommandResult clone() =>
      ConnectorCommandResult()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  ConnectorCommandResult copyWith(
          void Function(ConnectorCommandResult) updates) =>
      super.copyWith((message) => updates(message as ConnectorCommandResult))
          as ConnectorCommandResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static ConnectorCommandResult create() => ConnectorCommandResult._();
  @$core.override
  ConnectorCommandResult createEmptyInstance() => create();
  static $pb.PbList<ConnectorCommandResult> createRepeated() =>
      $pb.PbList<ConnectorCommandResult>();
  @$core.pragma('dart2js:noInline')
  static ConnectorCommandResult getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<ConnectorCommandResult>(create);
  static ConnectorCommandResult? _defaultInstance;

  /// Was command_id. Renamed with webrtc.v1.DeviceCommand.request_id, which it mirrors, and
  /// because it now correlates writes as well as commands.
  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get success => $_getBF(1);
  @$pb.TagNumber(2)
  set success($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasSuccess() => $_has(1);
  @$pb.TagNumber(2)
  void clearSuccess() => $_clearField(2);

  @$pb.TagNumber(4)
  $2.Timestamp get completedAt => $_getN(2);
  @$pb.TagNumber(4)
  set completedAt($2.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasCompletedAt() => $_has(2);
  @$pb.TagNumber(4)
  void clearCompletedAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $2.Timestamp ensureCompletedAt() => $_ensure(2);

  /// Why it failed, in the same closed vocabulary the app is eventually given. The gateway
  /// forwards this into webrtc.v1.CommandResult.error unchanged; it does not translate.
  ///
  /// Shared rather than mirrored on purpose. The free-form string this replaces left every
  /// connector to invent its own spellings ("TIMEOUT", "UNSUPPORTED_MODE") and the gateway
  /// to keep a mapping table that silently fell behind whenever a connector coined a new
  /// one — which is the drift a closed vocabulary exists to prevent.
  ///
  /// A connector produces the subset it can actually observe: REJECTED_BY_DEVICE,
  /// UNREACHABLE, TIMEOUT, INVALID_COMMAND, INTERNAL. NOT_ENTITLED and
  /// CONSTRAINT_VIOLATED are the gateway's, decided before a command is forwarded at all;
  /// a connector never sees the caller's permissions and must not claim to.
  ///
  /// Rollout note: a connector whose schema predates this sends nothing on field 5 and the
  /// gateway reads UNSPECIFIED. Set success = false with no code and the meaning is "it
  /// failed, reason unstated" — which is what the string codes amounted to anyway.
  @$pb.TagNumber(5)
  $6.CommandError get error => $_getN(3);
  @$pb.TagNumber(5)
  set error($6.CommandError value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasError() => $_has(3);
  @$pb.TagNumber(5)
  void clearError() => $_clearField(5);
  @$pb.TagNumber(5)
  $6.CommandError ensureError() => $_ensure(3);

  /// When this connector's own optimistic window closes: by this time the value has either
  /// been confirmed by the device or restored, and either way the connector will have
  /// published a PropertyUpdate saying so.
  ///
  /// Set it when the connector applied the value optimistically and runs a rollback timer
  /// of its own — a downstream device with a known, device-specific timeout. The gateway
  /// carries it into webrtc.v1.CommandResult.settles_by instead of applying a fixed guess:
  /// the connector is the only party that knows the timer, and a gateway-side constant
  /// chasing it is the same hardcoded-window problem one level up.
  ///
  /// Absent means no claim — either the connector confirms synchronously, or it cannot
  /// state a bound. Absent is NOT "settles immediately", and the gateway is free to fall
  /// back to a deadline of its own when nothing is stated here.
  ///
  /// This bounds the wait; it does not label the values that arrive. Which update was the
  /// optimistic one is device.v1.PropertyUpdate.provenance.
  @$pb.TagNumber(6)
  $2.Timestamp get settlesBy => $_getN(4);
  @$pb.TagNumber(6)
  set settlesBy($2.Timestamp value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasSettlesBy() => $_has(4);
  @$pb.TagNumber(6)
  void clearSettlesBy() => $_clearField(6);
  @$pb.TagNumber(6)
  $2.Timestamp ensureSettlesBy() => $_ensure(4);
}

/// Tells a connector to accept new devices for a while, gateway → connector.
///
/// Named for what the connector does rather than for what the app asked. The two legs are
/// named differently on purpose: the app starts one pairing, and the gateway may put several
/// connectors into pairing mode to serve it.
class EnterPairingMode extends $pb.GeneratedMessage {
  factory EnterPairingMode({
    $core.String? requestId,
    $7.PairingWindow? window,
  }) {
    final result = create();
    if (requestId != null) result.requestId = requestId;
    if (window != null) result.window = window;
    return result;
  }

  EnterPairingMode._();

  factory EnterPairingMode.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory EnterPairingMode.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'EnterPairingMode',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..aOM<$7.PairingWindow>(2, _omitFieldNames ? '' : 'window',
        subBuilder: $7.PairingWindow.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EnterPairingMode clone() => EnterPairingMode()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  EnterPairingMode copyWith(void Function(EnterPairingMode) updates) =>
      super.copyWith((message) => updates(message as EnterPairingMode))
          as EnterPairingMode;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static EnterPairingMode create() => EnterPairingMode._();
  @$core.override
  EnterPairingMode createEmptyInstance() => create();
  static $pb.PbList<EnterPairingMode> createRepeated() =>
      $pb.PbList<EnterPairingMode>();
  @$core.pragma('dart2js:noInline')
  static EnterPairingMode getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<EnterPairingMode>(create);
  static EnterPairingMode? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  /// How long, which device, how many. See PairingWindow — and clamp the duration again here.
  /// A connector is the last thing standing between a number on the wire and a radio that
  /// accepts anything nearby for that long.
  @$pb.TagNumber(2)
  $7.PairingWindow get window => $_getN(1);
  @$pb.TagNumber(2)
  set window($7.PairingWindow value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasWindow() => $_has(1);
  @$pb.TagNumber(2)
  void clearWindow() => $_clearField(2);
  @$pb.TagNumber(2)
  $7.PairingWindow ensureWindow() => $_ensure(1);
}

/// A connector's answer to EnterPairingMode: whether the window opened, and nothing more.
///
/// The same accept-now-report-later split as ConnectorCommandResult, for the same reason — a
/// connector that waited for a device to wake before answering would blow every deadline
/// above it. What the window produced arrives later, as PairingModeEnded.
class PairingModeResult extends $pb.GeneratedMessage {
  factory PairingModeResult({
    $core.String? requestId,
    $core.bool? accepted,
    $7.PairingErrorDetail? error,
    $2.Timestamp? expiresAt,
  }) {
    final result = create();
    if (requestId != null) result.requestId = requestId;
    if (accepted != null) result.accepted = accepted;
    if (error != null) result.error = error;
    if (expiresAt != null) result.expiresAt = expiresAt;
    return result;
  }

  PairingModeResult._();

  factory PairingModeResult.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PairingModeResult.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PairingModeResult',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..aOB(2, _omitFieldNames ? '' : 'accepted')
    ..aOM<$7.PairingErrorDetail>(3, _omitFieldNames ? '' : 'error',
        subBuilder: $7.PairingErrorDetail.create)
    ..aOM<$2.Timestamp>(4, _omitFieldNames ? '' : 'expiresAt',
        subBuilder: $2.Timestamp.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingModeResult clone() => PairingModeResult()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingModeResult copyWith(void Function(PairingModeResult) updates) =>
      super.copyWith((message) => updates(message as PairingModeResult))
          as PairingModeResult;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PairingModeResult create() => PairingModeResult._();
  @$core.override
  PairingModeResult createEmptyInstance() => create();
  static $pb.PbList<PairingModeResult> createRepeated() =>
      $pb.PbList<PairingModeResult>();
  @$core.pragma('dart2js:noInline')
  static PairingModeResult getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PairingModeResult>(create);
  static PairingModeResult? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  @$pb.TagNumber(2)
  $core.bool get accepted => $_getBF(1);
  @$pb.TagNumber(2)
  set accepted($core.bool value) => $_setBool(1, value);
  @$pb.TagNumber(2)
  $core.bool hasAccepted() => $_has(1);
  @$pb.TagNumber(2)
  void clearAccepted() => $_clearField(2);

  /// Why the window did not open. Only what a connector can observe at this point:
  /// CONNECTOR_UNAVAILABLE, INTERNAL. NOT_ENTITLED and ALREADY_IN_PROGRESS are the gateway's,
  /// decided before this message is sent, and a connector must not claim them.
  @$pb.TagNumber(3)
  $7.PairingErrorDetail get error => $_getN(2);
  @$pb.TagNumber(3)
  set error($7.PairingErrorDetail value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(3)
  void clearError() => $_clearField(3);
  @$pb.TagNumber(3)
  $7.PairingErrorDetail ensureError() => $_ensure(2);

  /// When the window closes, if it opened. Lets the gateway expire its own record against the
  /// connector's clock rather than a guess — the connector is the party that clamped it.
  @$pb.TagNumber(4)
  $2.Timestamp get expiresAt => $_getN(3);
  @$pb.TagNumber(4)
  set expiresAt($2.Timestamp value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasExpiresAt() => $_has(3);
  @$pb.TagNumber(4)
  void clearExpiresAt() => $_clearField(4);
  @$pb.TagNumber(4)
  $2.Timestamp ensureExpiresAt() => $_ensure(3);
}

/// What the window produced, connector → gateway, sent once when it closes.
///
/// Without this the connector has no way to report anything it learned after the window
/// opened: a device that joined and cannot be modelled, or one that joined and was not the
/// device the hint named. Neither can travel on a DeviceAnnouncement — the first has nothing
/// announceable, and the second is announced but unattributed, which says a device arrived
/// and not why it was refused.
///
/// It also gives a batch window a definite end. Counting announcements cannot distinguish
/// "three of five so far" from "three of five, and that is all".
class PairingModeEnded extends $pb.GeneratedMessage {
  factory PairingModeEnded({
    $core.String? requestId,
    $core.int? devicesAttributed,
    $7.PairingErrorDetail? error,
  }) {
    final result = create();
    if (requestId != null) result.requestId = requestId;
    if (devicesAttributed != null) result.devicesAttributed = devicesAttributed;
    if (error != null) result.error = error;
    return result;
  }

  PairingModeEnded._();

  factory PairingModeEnded.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory PairingModeEnded.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'PairingModeEnded',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..aOS(1, _omitFieldNames ? '' : 'requestId')
    ..a<$core.int>(
        2, _omitFieldNames ? '' : 'devicesAttributed', $pb.PbFieldType.OU3)
    ..aOM<$7.PairingErrorDetail>(3, _omitFieldNames ? '' : 'error',
        subBuilder: $7.PairingErrorDetail.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingModeEnded clone() => PairingModeEnded()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  PairingModeEnded copyWith(void Function(PairingModeEnded) updates) =>
      super.copyWith((message) => updates(message as PairingModeEnded))
          as PairingModeEnded;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static PairingModeEnded create() => PairingModeEnded._();
  @$core.override
  PairingModeEnded createEmptyInstance() => create();
  static $pb.PbList<PairingModeEnded> createRepeated() =>
      $pb.PbList<PairingModeEnded>();
  @$core.pragma('dart2js:noInline')
  static PairingModeEnded getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<PairingModeEnded>(create);
  static PairingModeEnded? _defaultInstance;

  @$pb.TagNumber(1)
  $core.String get requestId => $_getSZ(0);
  @$pb.TagNumber(1)
  set requestId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasRequestId() => $_has(0);
  @$pb.TagNumber(1)
  void clearRequestId() => $_clearField(1);

  /// How many arrivals this connector attributed to the request. The gateway can count the
  /// announcements it received, but only the connector knows it has stopped.
  @$pb.TagNumber(2)
  $core.int get devicesAttributed => $_getIZ(1);
  @$pb.TagNumber(2)
  set devicesAttributed($core.int value) => $_setUnsignedInt32(1, value);
  @$pb.TagNumber(2)
  $core.bool hasDevicesAttributed() => $_has(1);
  @$pb.TagNumber(2)
  void clearDevicesAttributed() => $_clearField(2);

  /// Why it produced fewer than asked for, absent when it produced them all. DEVICE_UNUSABLE
  /// and WRONG_DEVICE are reported here and should name the device in the message, since that
  /// is the only place a user learns which device is now sitting on their hub.
  @$pb.TagNumber(3)
  $7.PairingErrorDetail get error => $_getN(2);
  @$pb.TagNumber(3)
  set error($7.PairingErrorDetail value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasError() => $_has(2);
  @$pb.TagNumber(3)
  void clearError() => $_clearField(3);
  @$pb.TagNumber(3)
  $7.PairingErrorDetail ensureError() => $_ensure(2);
}

enum SessionRequest_Payload {
  handshake,
  propertyUpdate,
  deviceAnnounced,
  deviceRemoved,
  commandResult,
  heartbeat,
  deviceEvents,
  pairingModeResult,
  pairingModeEnded,
  linkResult,
  linksReported,
  backendHealth,
  reinitializeBackendResult,
  notSet
}

class SessionRequest extends $pb.GeneratedMessage {
  factory SessionRequest({
    $core.String? messageId,
    $2.Timestamp? sentAt,
    ConnectorHandshake? handshake,
    $8.PropertyUpdateBatch? propertyUpdate,
    DeviceAnnouncement? deviceAnnounced,
    DeviceRemoval? deviceRemoved,
    ConnectorCommandResult? commandResult,
    HeartBeat? heartbeat,
    $9.DeviceEventBatch? deviceEvents,
    PairingModeResult? pairingModeResult,
    PairingModeEnded? pairingModeEnded,
    LinkResult? linkResult,
    LinksReported? linksReported,
    BackendHealthReport? backendHealth,
    ReinitializeBackendResult? reinitializeBackendResult,
  }) {
    final result = create();
    if (messageId != null) result.messageId = messageId;
    if (sentAt != null) result.sentAt = sentAt;
    if (handshake != null) result.handshake = handshake;
    if (propertyUpdate != null) result.propertyUpdate = propertyUpdate;
    if (deviceAnnounced != null) result.deviceAnnounced = deviceAnnounced;
    if (deviceRemoved != null) result.deviceRemoved = deviceRemoved;
    if (commandResult != null) result.commandResult = commandResult;
    if (heartbeat != null) result.heartbeat = heartbeat;
    if (deviceEvents != null) result.deviceEvents = deviceEvents;
    if (pairingModeResult != null) result.pairingModeResult = pairingModeResult;
    if (pairingModeEnded != null) result.pairingModeEnded = pairingModeEnded;
    if (linkResult != null) result.linkResult = linkResult;
    if (linksReported != null) result.linksReported = linksReported;
    if (backendHealth != null) result.backendHealth = backendHealth;
    if (reinitializeBackendResult != null)
      result.reinitializeBackendResult = reinitializeBackendResult;
    return result;
  }

  SessionRequest._();

  factory SessionRequest.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SessionRequest.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, SessionRequest_Payload>
      _SessionRequest_PayloadByTag = {
    3: SessionRequest_Payload.handshake,
    4: SessionRequest_Payload.propertyUpdate,
    5: SessionRequest_Payload.deviceAnnounced,
    6: SessionRequest_Payload.deviceRemoved,
    7: SessionRequest_Payload.commandResult,
    8: SessionRequest_Payload.heartbeat,
    9: SessionRequest_Payload.deviceEvents,
    10: SessionRequest_Payload.pairingModeResult,
    11: SessionRequest_Payload.pairingModeEnded,
    12: SessionRequest_Payload.linkResult,
    13: SessionRequest_Payload.linksReported,
    14: SessionRequest_Payload.backendHealth,
    15: SessionRequest_Payload.reinitializeBackendResult,
    0: SessionRequest_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionRequest',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..oo(0, [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15])
    ..aOS(1, _omitFieldNames ? '' : 'messageId')
    ..aOM<$2.Timestamp>(2, _omitFieldNames ? '' : 'sentAt',
        subBuilder: $2.Timestamp.create)
    ..aOM<ConnectorHandshake>(3, _omitFieldNames ? '' : 'handshake',
        subBuilder: ConnectorHandshake.create)
    ..aOM<$8.PropertyUpdateBatch>(4, _omitFieldNames ? '' : 'propertyUpdate',
        subBuilder: $8.PropertyUpdateBatch.create)
    ..aOM<DeviceAnnouncement>(5, _omitFieldNames ? '' : 'deviceAnnounced',
        subBuilder: DeviceAnnouncement.create)
    ..aOM<DeviceRemoval>(6, _omitFieldNames ? '' : 'deviceRemoved',
        subBuilder: DeviceRemoval.create)
    ..aOM<ConnectorCommandResult>(7, _omitFieldNames ? '' : 'commandResult',
        subBuilder: ConnectorCommandResult.create)
    ..aOM<HeartBeat>(8, _omitFieldNames ? '' : 'heartbeat',
        subBuilder: HeartBeat.create)
    ..aOM<$9.DeviceEventBatch>(9, _omitFieldNames ? '' : 'deviceEvents',
        subBuilder: $9.DeviceEventBatch.create)
    ..aOM<PairingModeResult>(10, _omitFieldNames ? '' : 'pairingModeResult',
        subBuilder: PairingModeResult.create)
    ..aOM<PairingModeEnded>(11, _omitFieldNames ? '' : 'pairingModeEnded',
        subBuilder: PairingModeEnded.create)
    ..aOM<LinkResult>(12, _omitFieldNames ? '' : 'linkResult',
        subBuilder: LinkResult.create)
    ..aOM<LinksReported>(13, _omitFieldNames ? '' : 'linksReported',
        subBuilder: LinksReported.create)
    ..aOM<BackendHealthReport>(14, _omitFieldNames ? '' : 'backendHealth',
        subBuilder: BackendHealthReport.create)
    ..aOM<ReinitializeBackendResult>(
        15, _omitFieldNames ? '' : 'reinitializeBackendResult',
        subBuilder: ReinitializeBackendResult.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRequest clone() => SessionRequest()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionRequest copyWith(void Function(SessionRequest) updates) =>
      super.copyWith((message) => updates(message as SessionRequest))
          as SessionRequest;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SessionRequest create() => SessionRequest._();
  @$core.override
  SessionRequest createEmptyInstance() => create();
  static $pb.PbList<SessionRequest> createRepeated() =>
      $pb.PbList<SessionRequest>();
  @$core.pragma('dart2js:noInline')
  static SessionRequest getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionRequest>(create);
  static SessionRequest? _defaultInstance;

  SessionRequest_Payload whichPayload() =>
      _SessionRequest_PayloadByTag[$_whichOneof(0)]!;
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get messageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set messageId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageId() => $_clearField(1);

  @$pb.TagNumber(2)
  $2.Timestamp get sentAt => $_getN(1);
  @$pb.TagNumber(2)
  set sentAt($2.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSentAt() => $_has(1);
  @$pb.TagNumber(2)
  void clearSentAt() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.Timestamp ensureSentAt() => $_ensure(1);

  @$pb.TagNumber(3)
  ConnectorHandshake get handshake => $_getN(2);
  @$pb.TagNumber(3)
  set handshake(ConnectorHandshake value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasHandshake() => $_has(2);
  @$pb.TagNumber(3)
  void clearHandshake() => $_clearField(3);
  @$pb.TagNumber(3)
  ConnectorHandshake ensureHandshake() => $_ensure(2);

  @$pb.TagNumber(4)
  $8.PropertyUpdateBatch get propertyUpdate => $_getN(3);
  @$pb.TagNumber(4)
  set propertyUpdate($8.PropertyUpdateBatch value) => $_setField(4, value);
  @$pb.TagNumber(4)
  $core.bool hasPropertyUpdate() => $_has(3);
  @$pb.TagNumber(4)
  void clearPropertyUpdate() => $_clearField(4);
  @$pb.TagNumber(4)
  $8.PropertyUpdateBatch ensurePropertyUpdate() => $_ensure(3);

  @$pb.TagNumber(5)
  DeviceAnnouncement get deviceAnnounced => $_getN(4);
  @$pb.TagNumber(5)
  set deviceAnnounced(DeviceAnnouncement value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasDeviceAnnounced() => $_has(4);
  @$pb.TagNumber(5)
  void clearDeviceAnnounced() => $_clearField(5);
  @$pb.TagNumber(5)
  DeviceAnnouncement ensureDeviceAnnounced() => $_ensure(4);

  @$pb.TagNumber(6)
  DeviceRemoval get deviceRemoved => $_getN(5);
  @$pb.TagNumber(6)
  set deviceRemoved(DeviceRemoval value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasDeviceRemoved() => $_has(5);
  @$pb.TagNumber(6)
  void clearDeviceRemoved() => $_clearField(6);
  @$pb.TagNumber(6)
  DeviceRemoval ensureDeviceRemoved() => $_ensure(5);

  @$pb.TagNumber(7)
  ConnectorCommandResult get commandResult => $_getN(6);
  @$pb.TagNumber(7)
  set commandResult(ConnectorCommandResult value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasCommandResult() => $_has(6);
  @$pb.TagNumber(7)
  void clearCommandResult() => $_clearField(7);
  @$pb.TagNumber(7)
  ConnectorCommandResult ensureCommandResult() => $_ensure(6);

  @$pb.TagNumber(8)
  HeartBeat get heartbeat => $_getN(7);
  @$pb.TagNumber(8)
  set heartbeat(HeartBeat value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasHeartbeat() => $_has(7);
  @$pb.TagNumber(8)
  void clearHeartbeat() => $_clearField(8);
  @$pb.TagNumber(8)
  HeartBeat ensureHeartbeat() => $_ensure(7);

  @$pb.TagNumber(9)
  $9.DeviceEventBatch get deviceEvents => $_getN(8);
  @$pb.TagNumber(9)
  set deviceEvents($9.DeviceEventBatch value) => $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasDeviceEvents() => $_has(8);
  @$pb.TagNumber(9)
  void clearDeviceEvents() => $_clearField(9);
  @$pb.TagNumber(9)
  $9.DeviceEventBatch ensureDeviceEvents() => $_ensure(8);

  @$pb.TagNumber(10)
  PairingModeResult get pairingModeResult => $_getN(9);
  @$pb.TagNumber(10)
  set pairingModeResult(PairingModeResult value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasPairingModeResult() => $_has(9);
  @$pb.TagNumber(10)
  void clearPairingModeResult() => $_clearField(10);
  @$pb.TagNumber(10)
  PairingModeResult ensurePairingModeResult() => $_ensure(9);

  @$pb.TagNumber(11)
  PairingModeEnded get pairingModeEnded => $_getN(10);
  @$pb.TagNumber(11)
  set pairingModeEnded(PairingModeEnded value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasPairingModeEnded() => $_has(10);
  @$pb.TagNumber(11)
  void clearPairingModeEnded() => $_clearField(11);
  @$pb.TagNumber(11)
  PairingModeEnded ensurePairingModeEnded() => $_ensure(10);

  @$pb.TagNumber(12)
  LinkResult get linkResult => $_getN(11);
  @$pb.TagNumber(12)
  set linkResult(LinkResult value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasLinkResult() => $_has(11);
  @$pb.TagNumber(12)
  void clearLinkResult() => $_clearField(12);
  @$pb.TagNumber(12)
  LinkResult ensureLinkResult() => $_ensure(11);

  @$pb.TagNumber(13)
  LinksReported get linksReported => $_getN(12);
  @$pb.TagNumber(13)
  set linksReported(LinksReported value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasLinksReported() => $_has(12);
  @$pb.TagNumber(13)
  void clearLinksReported() => $_clearField(13);
  @$pb.TagNumber(13)
  LinksReported ensureLinksReported() => $_ensure(12);

  /// The backend's health; see BackendHealthReport.
  @$pb.TagNumber(14)
  BackendHealthReport get backendHealth => $_getN(13);
  @$pb.TagNumber(14)
  set backendHealth(BackendHealthReport value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasBackendHealth() => $_has(13);
  @$pb.TagNumber(14)
  void clearBackendHealth() => $_clearField(14);
  @$pb.TagNumber(14)
  BackendHealthReport ensureBackendHealth() => $_ensure(13);

  @$pb.TagNumber(15)
  ReinitializeBackendResult get reinitializeBackendResult => $_getN(14);
  @$pb.TagNumber(15)
  set reinitializeBackendResult(ReinitializeBackendResult value) =>
      $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasReinitializeBackendResult() => $_has(14);
  @$pb.TagNumber(15)
  void clearReinitializeBackendResult() => $_clearField(15);
  @$pb.TagNumber(15)
  ReinitializeBackendResult ensureReinitializeBackendResult() => $_ensure(14);
}

enum SessionResponse_Payload {
  handshakeAck,
  subscribe,
  unsubscribe,
  error,
  executeCommand,
  executeAttributeWrite,
  enterPairingMode,
  createLink,
  removeLink,
  listLinks,
  reinitializeBackend,
  credentialsUpdate,
  credentialsRevoked,
  credentialsSnapshot,
  registerDevice,
  unregisterDevice,
  notSet
}

class SessionResponse extends $pb.GeneratedMessage {
  factory SessionResponse({
    $core.String? messageId,
    $2.Timestamp? sentAt,
    HandshakeAck? handshakeAck,
    SubscribeDevice? subscribe,
    UnsubscribeDevice? unsubscribe,
    GatewayError? error,
    $6.DeviceCommand? executeCommand,
    $6.AttributeWriteRequest? executeAttributeWrite,
    EnterPairingMode? enterPairingMode,
    CreateLink? createLink,
    RemoveLink? removeLink,
    ListLinks? listLinks,
    ReinitializeBackend? reinitializeBackend,
    CredentialsUpdate? credentialsUpdate,
    CredentialsRevoked? credentialsRevoked,
    CredentialsSnapshot? credentialsSnapshot,
    RegisterDevice? registerDevice,
    UnregisterDevice? unregisterDevice,
  }) {
    final result = create();
    if (messageId != null) result.messageId = messageId;
    if (sentAt != null) result.sentAt = sentAt;
    if (handshakeAck != null) result.handshakeAck = handshakeAck;
    if (subscribe != null) result.subscribe = subscribe;
    if (unsubscribe != null) result.unsubscribe = unsubscribe;
    if (error != null) result.error = error;
    if (executeCommand != null) result.executeCommand = executeCommand;
    if (executeAttributeWrite != null)
      result.executeAttributeWrite = executeAttributeWrite;
    if (enterPairingMode != null) result.enterPairingMode = enterPairingMode;
    if (createLink != null) result.createLink = createLink;
    if (removeLink != null) result.removeLink = removeLink;
    if (listLinks != null) result.listLinks = listLinks;
    if (reinitializeBackend != null)
      result.reinitializeBackend = reinitializeBackend;
    if (credentialsUpdate != null) result.credentialsUpdate = credentialsUpdate;
    if (credentialsRevoked != null)
      result.credentialsRevoked = credentialsRevoked;
    if (credentialsSnapshot != null)
      result.credentialsSnapshot = credentialsSnapshot;
    if (registerDevice != null) result.registerDevice = registerDevice;
    if (unregisterDevice != null) result.unregisterDevice = unregisterDevice;
    return result;
  }

  SessionResponse._();

  factory SessionResponse.fromBuffer($core.List<$core.int> data,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromBuffer(data, registry);
  factory SessionResponse.fromJson($core.String json,
          [$pb.ExtensionRegistry registry = $pb.ExtensionRegistry.EMPTY]) =>
      create()..mergeFromJson(json, registry);

  static const $core.Map<$core.int, SessionResponse_Payload>
      _SessionResponse_PayloadByTag = {
    3: SessionResponse_Payload.handshakeAck,
    5: SessionResponse_Payload.subscribe,
    6: SessionResponse_Payload.unsubscribe,
    7: SessionResponse_Payload.error,
    8: SessionResponse_Payload.executeCommand,
    9: SessionResponse_Payload.executeAttributeWrite,
    10: SessionResponse_Payload.enterPairingMode,
    11: SessionResponse_Payload.createLink,
    12: SessionResponse_Payload.removeLink,
    13: SessionResponse_Payload.listLinks,
    14: SessionResponse_Payload.reinitializeBackend,
    15: SessionResponse_Payload.credentialsUpdate,
    16: SessionResponse_Payload.credentialsRevoked,
    17: SessionResponse_Payload.credentialsSnapshot,
    18: SessionResponse_Payload.registerDevice,
    19: SessionResponse_Payload.unregisterDevice,
    0: SessionResponse_Payload.notSet
  };
  static final $pb.BuilderInfo _i = $pb.BuilderInfo(
      _omitMessageNames ? '' : 'SessionResponse',
      package: const $pb.PackageName(
          _omitMessageNames ? '' : 'kusinta.iot.connector.v1'),
      createEmptyInstance: create)
    ..oo(0, [3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19])
    ..aOS(1, _omitFieldNames ? '' : 'messageId')
    ..aOM<$2.Timestamp>(2, _omitFieldNames ? '' : 'sentAt',
        subBuilder: $2.Timestamp.create)
    ..aOM<HandshakeAck>(3, _omitFieldNames ? '' : 'handshakeAck',
        subBuilder: HandshakeAck.create)
    ..aOM<SubscribeDevice>(5, _omitFieldNames ? '' : 'subscribe',
        subBuilder: SubscribeDevice.create)
    ..aOM<UnsubscribeDevice>(6, _omitFieldNames ? '' : 'unsubscribe',
        subBuilder: UnsubscribeDevice.create)
    ..aOM<GatewayError>(7, _omitFieldNames ? '' : 'error',
        subBuilder: GatewayError.create)
    ..aOM<$6.DeviceCommand>(8, _omitFieldNames ? '' : 'executeCommand',
        subBuilder: $6.DeviceCommand.create)
    ..aOM<$6.AttributeWriteRequest>(
        9, _omitFieldNames ? '' : 'executeAttributeWrite',
        subBuilder: $6.AttributeWriteRequest.create)
    ..aOM<EnterPairingMode>(10, _omitFieldNames ? '' : 'enterPairingMode',
        subBuilder: EnterPairingMode.create)
    ..aOM<CreateLink>(11, _omitFieldNames ? '' : 'createLink',
        subBuilder: CreateLink.create)
    ..aOM<RemoveLink>(12, _omitFieldNames ? '' : 'removeLink',
        subBuilder: RemoveLink.create)
    ..aOM<ListLinks>(13, _omitFieldNames ? '' : 'listLinks',
        subBuilder: ListLinks.create)
    ..aOM<ReinitializeBackend>(14, _omitFieldNames ? '' : 'reinitializeBackend',
        subBuilder: ReinitializeBackend.create)
    ..aOM<CredentialsUpdate>(15, _omitFieldNames ? '' : 'credentialsUpdate',
        subBuilder: CredentialsUpdate.create)
    ..aOM<CredentialsRevoked>(16, _omitFieldNames ? '' : 'credentialsRevoked',
        subBuilder: CredentialsRevoked.create)
    ..aOM<CredentialsSnapshot>(17, _omitFieldNames ? '' : 'credentialsSnapshot',
        subBuilder: CredentialsSnapshot.create)
    ..aOM<RegisterDevice>(18, _omitFieldNames ? '' : 'registerDevice',
        subBuilder: RegisterDevice.create)
    ..aOM<UnregisterDevice>(19, _omitFieldNames ? '' : 'unregisterDevice',
        subBuilder: UnregisterDevice.create)
    ..hasRequiredFields = false;

  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionResponse clone() => SessionResponse()..mergeFromMessage(this);
  @$core.Deprecated('See https://github.com/google/protobuf.dart/issues/998.')
  SessionResponse copyWith(void Function(SessionResponse) updates) =>
      super.copyWith((message) => updates(message as SessionResponse))
          as SessionResponse;

  @$core.override
  $pb.BuilderInfo get info_ => _i;

  @$core.pragma('dart2js:noInline')
  static SessionResponse create() => SessionResponse._();
  @$core.override
  SessionResponse createEmptyInstance() => create();
  static $pb.PbList<SessionResponse> createRepeated() =>
      $pb.PbList<SessionResponse>();
  @$core.pragma('dart2js:noInline')
  static SessionResponse getDefault() => _defaultInstance ??=
      $pb.GeneratedMessage.$_defaultFor<SessionResponse>(create);
  static SessionResponse? _defaultInstance;

  SessionResponse_Payload whichPayload() =>
      _SessionResponse_PayloadByTag[$_whichOneof(0)]!;
  void clearPayload() => $_clearField($_whichOneof(0));

  @$pb.TagNumber(1)
  $core.String get messageId => $_getSZ(0);
  @$pb.TagNumber(1)
  set messageId($core.String value) => $_setString(0, value);
  @$pb.TagNumber(1)
  $core.bool hasMessageId() => $_has(0);
  @$pb.TagNumber(1)
  void clearMessageId() => $_clearField(1);

  @$pb.TagNumber(2)
  $2.Timestamp get sentAt => $_getN(1);
  @$pb.TagNumber(2)
  set sentAt($2.Timestamp value) => $_setField(2, value);
  @$pb.TagNumber(2)
  $core.bool hasSentAt() => $_has(1);
  @$pb.TagNumber(2)
  void clearSentAt() => $_clearField(2);
  @$pb.TagNumber(2)
  $2.Timestamp ensureSentAt() => $_ensure(1);

  @$pb.TagNumber(3)
  HandshakeAck get handshakeAck => $_getN(2);
  @$pb.TagNumber(3)
  set handshakeAck(HandshakeAck value) => $_setField(3, value);
  @$pb.TagNumber(3)
  $core.bool hasHandshakeAck() => $_has(2);
  @$pb.TagNumber(3)
  void clearHandshakeAck() => $_clearField(3);
  @$pb.TagNumber(3)
  HandshakeAck ensureHandshakeAck() => $_ensure(2);

  @$pb.TagNumber(5)
  SubscribeDevice get subscribe => $_getN(3);
  @$pb.TagNumber(5)
  set subscribe(SubscribeDevice value) => $_setField(5, value);
  @$pb.TagNumber(5)
  $core.bool hasSubscribe() => $_has(3);
  @$pb.TagNumber(5)
  void clearSubscribe() => $_clearField(5);
  @$pb.TagNumber(5)
  SubscribeDevice ensureSubscribe() => $_ensure(3);

  @$pb.TagNumber(6)
  UnsubscribeDevice get unsubscribe => $_getN(4);
  @$pb.TagNumber(6)
  set unsubscribe(UnsubscribeDevice value) => $_setField(6, value);
  @$pb.TagNumber(6)
  $core.bool hasUnsubscribe() => $_has(4);
  @$pb.TagNumber(6)
  void clearUnsubscribe() => $_clearField(6);
  @$pb.TagNumber(6)
  UnsubscribeDevice ensureUnsubscribe() => $_ensure(4);

  @$pb.TagNumber(7)
  GatewayError get error => $_getN(5);
  @$pb.TagNumber(7)
  set error(GatewayError value) => $_setField(7, value);
  @$pb.TagNumber(7)
  $core.bool hasError() => $_has(5);
  @$pb.TagNumber(7)
  void clearError() => $_clearField(7);
  @$pb.TagNumber(7)
  GatewayError ensureError() => $_ensure(5);

  @$pb.TagNumber(8)
  $6.DeviceCommand get executeCommand => $_getN(6);
  @$pb.TagNumber(8)
  set executeCommand($6.DeviceCommand value) => $_setField(8, value);
  @$pb.TagNumber(8)
  $core.bool hasExecuteCommand() => $_has(6);
  @$pb.TagNumber(8)
  void clearExecuteCommand() => $_clearField(8);
  @$pb.TagNumber(8)
  $6.DeviceCommand ensureExecuteCommand() => $_ensure(6);

  /// The connector-leg half of PERMISSION_ACTION_WRITE. A sibling case rather than another
  /// meaning overloaded onto execute_command, which is the mistake this replaces.
  @$pb.TagNumber(9)
  $6.AttributeWriteRequest get executeAttributeWrite => $_getN(7);
  @$pb.TagNumber(9)
  set executeAttributeWrite($6.AttributeWriteRequest value) =>
      $_setField(9, value);
  @$pb.TagNumber(9)
  $core.bool hasExecuteAttributeWrite() => $_has(7);
  @$pb.TagNumber(9)
  void clearExecuteAttributeWrite() => $_clearField(9);
  @$pb.TagNumber(9)
  $6.AttributeWriteRequest ensureExecuteAttributeWrite() => $_ensure(7);

  /// The connector-leg half of the pairing flow. See EnterPairingMode.
  @$pb.TagNumber(10)
  EnterPairingMode get enterPairingMode => $_getN(8);
  @$pb.TagNumber(10)
  set enterPairingMode(EnterPairingMode value) => $_setField(10, value);
  @$pb.TagNumber(10)
  $core.bool hasEnterPairingMode() => $_has(8);
  @$pb.TagNumber(10)
  void clearEnterPairingMode() => $_clearField(10);
  @$pb.TagNumber(10)
  EnterPairingMode ensureEnterPairingMode() => $_ensure(8);

  /// The link operations. Separate cases rather than one with a verb, so a
  /// connector that models none of them fails to match rather than having to
  /// decode a request it cannot serve.
  @$pb.TagNumber(11)
  CreateLink get createLink => $_getN(9);
  @$pb.TagNumber(11)
  set createLink(CreateLink value) => $_setField(11, value);
  @$pb.TagNumber(11)
  $core.bool hasCreateLink() => $_has(9);
  @$pb.TagNumber(11)
  void clearCreateLink() => $_clearField(11);
  @$pb.TagNumber(11)
  CreateLink ensureCreateLink() => $_ensure(9);

  @$pb.TagNumber(12)
  RemoveLink get removeLink => $_getN(10);
  @$pb.TagNumber(12)
  set removeLink(RemoveLink value) => $_setField(12, value);
  @$pb.TagNumber(12)
  $core.bool hasRemoveLink() => $_has(10);
  @$pb.TagNumber(12)
  void clearRemoveLink() => $_clearField(12);
  @$pb.TagNumber(12)
  RemoveLink ensureRemoveLink() => $_ensure(10);

  @$pb.TagNumber(13)
  ListLinks get listLinks => $_getN(11);
  @$pb.TagNumber(13)
  set listLinks(ListLinks value) => $_setField(13, value);
  @$pb.TagNumber(13)
  $core.bool hasListLinks() => $_has(11);
  @$pb.TagNumber(13)
  void clearListLinks() => $_clearField(13);
  @$pb.TagNumber(13)
  ListLinks ensureListLinks() => $_ensure(11);

  /// See ReinitializeBackend.
  @$pb.TagNumber(14)
  ReinitializeBackend get reinitializeBackend => $_getN(12);
  @$pb.TagNumber(14)
  set reinitializeBackend(ReinitializeBackend value) => $_setField(14, value);
  @$pb.TagNumber(14)
  $core.bool hasReinitializeBackend() => $_has(12);
  @$pb.TagNumber(14)
  void clearReinitializeBackend() => $_clearField(14);
  @$pb.TagNumber(14)
  ReinitializeBackend ensureReinitializeBackend() => $_ensure(12);

  /// A linked account's access token, and its end; see CredentialsUpdate.
  @$pb.TagNumber(15)
  CredentialsUpdate get credentialsUpdate => $_getN(13);
  @$pb.TagNumber(15)
  set credentialsUpdate(CredentialsUpdate value) => $_setField(15, value);
  @$pb.TagNumber(15)
  $core.bool hasCredentialsUpdate() => $_has(13);
  @$pb.TagNumber(15)
  void clearCredentialsUpdate() => $_clearField(15);
  @$pb.TagNumber(15)
  CredentialsUpdate ensureCredentialsUpdate() => $_ensure(13);

  @$pb.TagNumber(16)
  CredentialsRevoked get credentialsRevoked => $_getN(14);
  @$pb.TagNumber(16)
  set credentialsRevoked(CredentialsRevoked value) => $_setField(16, value);
  @$pb.TagNumber(16)
  $core.bool hasCredentialsRevoked() => $_has(14);
  @$pb.TagNumber(16)
  void clearCredentialsRevoked() => $_clearField(16);
  @$pb.TagNumber(16)
  CredentialsRevoked ensureCredentialsRevoked() => $_ensure(14);

  @$pb.TagNumber(17)
  CredentialsSnapshot get credentialsSnapshot => $_getN(15);
  @$pb.TagNumber(17)
  set credentialsSnapshot(CredentialsSnapshot value) => $_setField(17, value);
  @$pb.TagNumber(17)
  $core.bool hasCredentialsSnapshot() => $_has(15);
  @$pb.TagNumber(17)
  void clearCredentialsSnapshot() => $_clearField(17);
  @$pb.TagNumber(17)
  CredentialsSnapshot ensureCredentialsSnapshot() => $_ensure(15);

  /// A device registered from credentials, and its record removed; see RegisterDevice and
  /// UnregisterDevice.
  @$pb.TagNumber(18)
  RegisterDevice get registerDevice => $_getN(16);
  @$pb.TagNumber(18)
  set registerDevice(RegisterDevice value) => $_setField(18, value);
  @$pb.TagNumber(18)
  $core.bool hasRegisterDevice() => $_has(16);
  @$pb.TagNumber(18)
  void clearRegisterDevice() => $_clearField(18);
  @$pb.TagNumber(18)
  RegisterDevice ensureRegisterDevice() => $_ensure(16);

  @$pb.TagNumber(19)
  UnregisterDevice get unregisterDevice => $_getN(17);
  @$pb.TagNumber(19)
  set unregisterDevice(UnregisterDevice value) => $_setField(19, value);
  @$pb.TagNumber(19)
  $core.bool hasUnregisterDevice() => $_has(17);
  @$pb.TagNumber(19)
  void clearUnregisterDevice() => $_clearField(19);
  @$pb.TagNumber(19)
  UnregisterDevice ensureUnregisterDevice() => $_ensure(17);
}

const $core.bool _omitFieldNames =
    $core.bool.fromEnvironment('protobuf.omit_field_names');
const $core.bool _omitMessageNames =
    $core.bool.fromEnvironment('protobuf.omit_message_names');
