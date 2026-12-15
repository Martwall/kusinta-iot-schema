// This is a generated file - do not edit.
//
// Generated from kusinta/iot/connector/v1/connector.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use reinitializeOutcomeDescriptor instead')
const ReinitializeOutcome$json = {
  '1': 'ReinitializeOutcome',
  '2': [
    {'1': 'REINITIALIZE_OUTCOME_UNSPECIFIED', '2': 0},
    {'1': 'REINITIALIZE_OUTCOME_DONE', '2': 1},
    {'1': 'REINITIALIZE_OUTCOME_FAILED', '2': 2},
    {'1': 'REINITIALIZE_OUTCOME_NOT_SUPPORTED', '2': 3},
  ],
};

/// Descriptor for `ReinitializeOutcome`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List reinitializeOutcomeDescriptor = $convert.base64Decode(
    'ChNSZWluaXRpYWxpemVPdXRjb21lEiQKIFJFSU5JVElBTElaRV9PVVRDT01FX1VOU1BFQ0lGSU'
    'VEEAASHQoZUkVJTklUSUFMSVpFX09VVENPTUVfRE9ORRABEh8KG1JFSU5JVElBTElaRV9PVVRD'
    'T01FX0ZBSUxFRBACEiYKIlJFSU5JVElBTElaRV9PVVRDT01FX05PVF9TVVBQT1JURUQQAw==');

@$core.Deprecated('Use connectorInfoDescriptor instead')
const ConnectorInfo$json = {
  '1': 'ConnectorInfo',
  '2': [
    {
      '1': 'connector_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.ConnectorId',
      '10': 'connectorId'
    },
    {'1': 'display_name', '3': 2, '4': 1, '5': 9, '10': 'displayName'},
    {'1': 'version', '3': 3, '4': 1, '5': 9, '10': 'version'},
    {
      '1': 'transport',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.common.v1.ConnectorTransport',
      '10': 'transport'
    },
    {'1': 'endpoint', '3': 5, '4': 1, '5': 9, '10': 'endpoint'},
    {
      '1': 'supported_device_type_ids',
      '3': 6,
      '4': 3,
      '5': 13,
      '10': 'supportedDeviceTypeIds'
    },
    {'1': 'supports_pairing', '3': 7, '4': 1, '5': 8, '10': 'supportsPairing'},
    {
      '1': 'supports_provisioning',
      '3': 8,
      '4': 1,
      '5': 8,
      '10': 'supportsProvisioning'
    },
    {'1': 'brokers_links', '3': 9, '4': 1, '5': 8, '10': 'brokersLinks'},
    {
      '1': 'kind',
      '3': 10,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.common.v1.ConnectorKind',
      '10': 'kind'
    },
    {'1': 'description', '3': 11, '4': 1, '5': 9, '10': 'description'},
    {
      '1': 'supports_backend_reinitialize',
      '3': 12,
      '4': 1,
      '5': 8,
      '10': 'supportsBackendReinitialize'
    },
    {
      '1': 'consumes_credentials',
      '3': 13,
      '4': 3,
      '5': 14,
      '6': '.kusinta.iot.accountlink.v1.LinkedService',
      '10': 'consumesCredentials'
    },
    {
      '1': 'provisioning_models',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.common.v1.ProvisioningModel',
      '10': 'provisioningModels'
    },
  ],
};

/// Descriptor for `ConnectorInfo`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List connectorInfoDescriptor = $convert.base64Decode(
    'Cg1Db25uZWN0b3JJbmZvEkcKDGNvbm5lY3Rvcl9pZBgBIAEoCzIkLmt1c2ludGEuaW90LmlkZW'
    '50aXR5LnYxLkNvbm5lY3RvcklkUgtjb25uZWN0b3JJZBIhCgxkaXNwbGF5X25hbWUYAiABKAlS'
    'C2Rpc3BsYXlOYW1lEhgKB3ZlcnNpb24YAyABKAlSB3ZlcnNpb24SRwoJdHJhbnNwb3J0GAQgAS'
    'gOMikua3VzaW50YS5pb3QuY29tbW9uLnYxLkNvbm5lY3RvclRyYW5zcG9ydFIJdHJhbnNwb3J0'
    'EhoKCGVuZHBvaW50GAUgASgJUghlbmRwb2ludBI5ChlzdXBwb3J0ZWRfZGV2aWNlX3R5cGVfaW'
    'RzGAYgAygNUhZzdXBwb3J0ZWREZXZpY2VUeXBlSWRzEikKEHN1cHBvcnRzX3BhaXJpbmcYByAB'
    'KAhSD3N1cHBvcnRzUGFpcmluZxIzChVzdXBwb3J0c19wcm92aXNpb25pbmcYCCABKAhSFHN1cH'
    'BvcnRzUHJvdmlzaW9uaW5nEiMKDWJyb2tlcnNfbGlua3MYCSABKAhSDGJyb2tlcnNMaW5rcxI4'
    'CgRraW5kGAogASgOMiQua3VzaW50YS5pb3QuY29tbW9uLnYxLkNvbm5lY3RvcktpbmRSBGtpbm'
    'QSIAoLZGVzY3JpcHRpb24YCyABKAlSC2Rlc2NyaXB0aW9uEkIKHXN1cHBvcnRzX2JhY2tlbmRf'
    'cmVpbml0aWFsaXplGAwgASgIUhtzdXBwb3J0c0JhY2tlbmRSZWluaXRpYWxpemUSXAoUY29uc3'
    'VtZXNfY3JlZGVudGlhbHMYDSADKA4yKS5rdXNpbnRhLmlvdC5hY2NvdW50bGluay52MS5MaW5r'
    'ZWRTZXJ2aWNlUhNjb25zdW1lc0NyZWRlbnRpYWxzElkKE3Byb3Zpc2lvbmluZ19tb2RlbHMYDi'
    'ADKAsyKC5rdXNpbnRhLmlvdC5jb21tb24udjEuUHJvdmlzaW9uaW5nTW9kZWxSEnByb3Zpc2lv'
    'bmluZ01vZGVscw==');

@$core.Deprecated('Use credentialsUpdateDescriptor instead')
const CredentialsUpdate$json = {
  '1': 'CredentialsUpdate',
  '2': [
    {'1': 'account_link_id', '3': 1, '4': 1, '5': 9, '10': 'accountLinkId'},
    {
      '1': 'service',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.accountlink.v1.LinkedService',
      '10': 'service'
    },
    {'1': 'access_token', '3': 3, '4': 1, '5': 9, '10': 'accessToken'},
    {
      '1': 'expires_at',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expiresAt'
    },
    {
      '1': 'maker_text_language',
      '3': 5,
      '4': 1,
      '5': 9,
      '10': 'makerTextLanguage'
    },
  ],
};

/// Descriptor for `CredentialsUpdate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List credentialsUpdateDescriptor = $convert.base64Decode(
    'ChFDcmVkZW50aWFsc1VwZGF0ZRImCg9hY2NvdW50X2xpbmtfaWQYASABKAlSDWFjY291bnRMaW'
    '5rSWQSQwoHc2VydmljZRgCIAEoDjIpLmt1c2ludGEuaW90LmFjY291bnRsaW5rLnYxLkxpbmtl'
    'ZFNlcnZpY2VSB3NlcnZpY2USIQoMYWNjZXNzX3Rva2VuGAMgASgJUgthY2Nlc3NUb2tlbhI5Cg'
    'pleHBpcmVzX2F0GAQgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIJZXhwaXJlc0F0'
    'Ei4KE21ha2VyX3RleHRfbGFuZ3VhZ2UYBSABKAlSEW1ha2VyVGV4dExhbmd1YWdl');

@$core.Deprecated('Use credentialsSnapshotDescriptor instead')
const CredentialsSnapshot$json = {
  '1': 'CredentialsSnapshot',
  '2': [
    {
      '1': 'links',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.CredentialsUpdate',
      '10': 'links'
    },
  ],
};

/// Descriptor for `CredentialsSnapshot`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List credentialsSnapshotDescriptor = $convert.base64Decode(
    'ChNDcmVkZW50aWFsc1NuYXBzaG90EkEKBWxpbmtzGAEgAygLMisua3VzaW50YS5pb3QuY29ubm'
    'VjdG9yLnYxLkNyZWRlbnRpYWxzVXBkYXRlUgVsaW5rcw==');

@$core.Deprecated('Use credentialsRevokedDescriptor instead')
const CredentialsRevoked$json = {
  '1': 'CredentialsRevoked',
  '2': [
    {'1': 'account_link_id', '3': 1, '4': 1, '5': 9, '10': 'accountLinkId'},
  ],
};

/// Descriptor for `CredentialsRevoked`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List credentialsRevokedDescriptor = $convert.base64Decode(
    'ChJDcmVkZW50aWFsc1Jldm9rZWQSJgoPYWNjb3VudF9saW5rX2lkGAEgASgJUg1hY2NvdW50TG'
    'lua0lk');

@$core.Deprecated('Use connectorHandshakeDescriptor instead')
const ConnectorHandshake$json = {
  '1': 'ConnectorHandshake',
  '2': [
    {
      '1': 'info',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.ConnectorInfo',
      '10': 'info'
    },
    {
      '1': 'known_devices',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.device.v1.Device',
      '10': 'knownDevices'
    },
    {
      '1': 'known_links',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.link.v1.DeviceLink',
      '10': 'knownLinks'
    },
    {
      '1': 'backend_health',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.BackendHealthReport',
      '10': 'backendHealth'
    },
    {
      '1': 'known_device_account_links',
      '3': 5,
      '4': 3,
      '5': 11,
      '6':
          '.kusinta.iot.connector.v1.ConnectorHandshake.KnownDeviceAccountLinksEntry',
      '10': 'knownDeviceAccountLinks'
    },
  ],
  '3': [ConnectorHandshake_KnownDeviceAccountLinksEntry$json],
};

@$core.Deprecated('Use connectorHandshakeDescriptor instead')
const ConnectorHandshake_KnownDeviceAccountLinksEntry$json = {
  '1': 'KnownDeviceAccountLinksEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `ConnectorHandshake`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List connectorHandshakeDescriptor = $convert.base64Decode(
    'ChJDb25uZWN0b3JIYW5kc2hha2USOwoEaW5mbxgBIAEoCzInLmt1c2ludGEuaW90LmNvbm5lY3'
    'Rvci52MS5Db25uZWN0b3JJbmZvUgRpbmZvEkIKDWtub3duX2RldmljZXMYAiADKAsyHS5rdXNp'
    'bnRhLmlvdC5kZXZpY2UudjEuRGV2aWNlUgxrbm93bkRldmljZXMSQAoLa25vd25fbGlua3MYAy'
    'ADKAsyHy5rdXNpbnRhLmlvdC5saW5rLnYxLkRldmljZUxpbmtSCmtub3duTGlua3MSVAoOYmFj'
    'a2VuZF9oZWFsdGgYBCABKAsyLS5rdXNpbnRhLmlvdC5jb25uZWN0b3IudjEuQmFja2VuZEhlYW'
    'x0aFJlcG9ydFINYmFja2VuZEhlYWx0aBKGAQoaa25vd25fZGV2aWNlX2FjY291bnRfbGlua3MY'
    'BSADKAsySS5rdXNpbnRhLmlvdC5jb25uZWN0b3IudjEuQ29ubmVjdG9ySGFuZHNoYWtlLktub3'
    'duRGV2aWNlQWNjb3VudExpbmtzRW50cnlSF2tub3duRGV2aWNlQWNjb3VudExpbmtzGkoKHEtu'
    'b3duRGV2aWNlQWNjb3VudExpbmtzRW50cnkSEAoDa2V5GAEgASgJUgNrZXkSFAoFdmFsdWUYAi'
    'ABKAlSBXZhbHVlOgI4AQ==');

@$core.Deprecated('Use backendHealthReportDescriptor instead')
const BackendHealthReport$json = {
  '1': 'BackendHealthReport',
  '2': [
    {
      '1': 'health',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.common.v1.BackendHealth',
      '10': 'health'
    },
    {'1': 'detail', '3': 2, '4': 1, '5': 9, '10': 'detail'},
  ],
};

/// Descriptor for `BackendHealthReport`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List backendHealthReportDescriptor = $convert.base64Decode(
    'ChNCYWNrZW5kSGVhbHRoUmVwb3J0EjwKBmhlYWx0aBgBIAEoCzIkLmt1c2ludGEuaW90LmNvbW'
    '1vbi52MS5CYWNrZW5kSGVhbHRoUgZoZWFsdGgSFgoGZGV0YWlsGAIgASgJUgZkZXRhaWw=');

@$core.Deprecated('Use reinitializeBackendDescriptor instead')
const ReinitializeBackend$json = {
  '1': 'ReinitializeBackend',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
  ],
};

/// Descriptor for `ReinitializeBackend`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reinitializeBackendDescriptor = $convert.base64Decode(
    'ChNSZWluaXRpYWxpemVCYWNrZW5kEh0KCnJlcXVlc3RfaWQYASABKAlSCXJlcXVlc3RJZA==');

@$core.Deprecated('Use reinitializeBackendResultDescriptor instead')
const ReinitializeBackendResult$json = {
  '1': 'ReinitializeBackendResult',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {
      '1': 'outcome',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.connector.v1.ReinitializeOutcome',
      '10': 'outcome'
    },
    {
      '1': 'reason',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.common.v1.BackendFailureReason',
      '10': 'reason'
    },
    {'1': 'detail', '3': 4, '4': 1, '5': 9, '10': 'detail'},
  ],
};

/// Descriptor for `ReinitializeBackendResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reinitializeBackendResultDescriptor = $convert.base64Decode(
    'ChlSZWluaXRpYWxpemVCYWNrZW5kUmVzdWx0Eh0KCnJlcXVlc3RfaWQYASABKAlSCXJlcXVlc3'
    'RJZBJHCgdvdXRjb21lGAIgASgOMi0ua3VzaW50YS5pb3QuY29ubmVjdG9yLnYxLlJlaW5pdGlh'
    'bGl6ZU91dGNvbWVSB291dGNvbWUSQwoGcmVhc29uGAMgASgOMisua3VzaW50YS5pb3QuY29tbW'
    '9uLnYxLkJhY2tlbmRGYWlsdXJlUmVhc29uUgZyZWFzb24SFgoGZGV0YWlsGAQgASgJUgZkZXRh'
    'aWw=');

@$core.Deprecated('Use createLinkDescriptor instead')
const CreateLink$json = {
  '1': 'CreateLink',
  '2': [
    {'1': 'link_id', '3': 1, '4': 1, '5': 9, '10': 'linkId'},
    {
      '1': 'sender',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'sender'
    },
    {
      '1': 'receiver',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'receiver'
    },
    {
      '1': 'function',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.link.v1.LinkFunction',
      '10': 'function'
    },
  ],
};

/// Descriptor for `CreateLink`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createLinkDescriptor = $convert.base64Decode(
    'CgpDcmVhdGVMaW5rEhcKB2xpbmtfaWQYASABKAlSBmxpbmtJZBI5CgZzZW5kZXIYAiABKAsyIS'
    '5rdXNpbnRhLmlvdC5pZGVudGl0eS52MS5EZXZpY2VJZFIGc2VuZGVyEj0KCHJlY2VpdmVyGAMg'
    'ASgLMiEua3VzaW50YS5pb3QuaWRlbnRpdHkudjEuRGV2aWNlSWRSCHJlY2VpdmVyEj0KCGZ1bm'
    'N0aW9uGAQgASgOMiEua3VzaW50YS5pb3QubGluay52MS5MaW5rRnVuY3Rpb25SCGZ1bmN0aW9u');

@$core.Deprecated('Use removeLinkDescriptor instead')
const RemoveLink$json = {
  '1': 'RemoveLink',
  '2': [
    {'1': 'link_id', '3': 1, '4': 1, '5': 9, '10': 'linkId'},
    {
      '1': 'sender',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'sender'
    },
    {
      '1': 'receiver',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'receiver'
    },
    {
      '1': 'function',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.link.v1.LinkFunction',
      '10': 'function'
    },
  ],
};

/// Descriptor for `RemoveLink`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeLinkDescriptor = $convert.base64Decode(
    'CgpSZW1vdmVMaW5rEhcKB2xpbmtfaWQYASABKAlSBmxpbmtJZBI5CgZzZW5kZXIYAiABKAsyIS'
    '5rdXNpbnRhLmlvdC5pZGVudGl0eS52MS5EZXZpY2VJZFIGc2VuZGVyEj0KCHJlY2VpdmVyGAMg'
    'ASgLMiEua3VzaW50YS5pb3QuaWRlbnRpdHkudjEuRGV2aWNlSWRSCHJlY2VpdmVyEj0KCGZ1bm'
    'N0aW9uGAQgASgOMiEua3VzaW50YS5pb3QubGluay52MS5MaW5rRnVuY3Rpb25SCGZ1bmN0aW9u');

@$core.Deprecated('Use registerDeviceDescriptor instead')
const RegisterDevice$json = {
  '1': 'RegisterDevice',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {
      '1': 'lorawan',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.vendor.lorawan.v1.LorawanProvisioning',
      '9': 0,
      '10': 'lorawan'
    },
  ],
  '8': [
    {'1': 'credentials'},
  ],
};

/// Descriptor for `RegisterDevice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List registerDeviceDescriptor = $convert.base64Decode(
    'Cg5SZWdpc3RlckRldmljZRIdCgpyZXF1ZXN0X2lkGAEgASgJUglyZXF1ZXN0SWQSTgoHbG9yYX'
    'dhbhgCIAEoCzIyLmt1c2ludGEuaW90LnZlbmRvci5sb3Jhd2FuLnYxLkxvcmF3YW5Qcm92aXNp'
    'b25pbmdIAFIHbG9yYXdhbkINCgtjcmVkZW50aWFscw==');

@$core.Deprecated('Use unregisterDeviceDescriptor instead')
const UnregisterDevice$json = {
  '1': 'UnregisterDevice',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {
      '1': 'lorawan_dev_eui',
      '3': 2,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'lorawanDevEui'
    },
  ],
  '8': [
    {'1': 'identifier'},
  ],
};

/// Descriptor for `UnregisterDevice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unregisterDeviceDescriptor = $convert.base64Decode(
    'ChBVbnJlZ2lzdGVyRGV2aWNlEh0KCnJlcXVlc3RfaWQYASABKAlSCXJlcXVlc3RJZBIoCg9sb3'
    'Jhd2FuX2Rldl9ldWkYAiABKAlIAFINbG9yYXdhbkRldkV1aUIMCgppZGVudGlmaWVy');

@$core.Deprecated('Use listLinksDescriptor instead')
const ListLinks$json = {
  '1': 'ListLinks',
  '2': [
    {
      '1': 'device_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'deviceId'
    },
  ],
};

/// Descriptor for `ListLinks`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listLinksDescriptor = $convert.base64Decode(
    'CglMaXN0TGlua3MSPgoJZGV2aWNlX2lkGAEgASgLMiEua3VzaW50YS5pb3QuaWRlbnRpdHkudj'
    'EuRGV2aWNlSWRSCGRldmljZUlk');

@$core.Deprecated('Use linkResultDescriptor instead')
const LinkResult$json = {
  '1': 'LinkResult',
  '2': [
    {'1': 'link_id', '3': 1, '4': 1, '5': 9, '10': 'linkId'},
    {'1': 'success', '3': 2, '4': 1, '5': 8, '10': 'success'},
    {
      '1': 'state',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.link.v1.LinkState',
      '10': 'state'
    },
    {'1': 'detail', '3': 4, '4': 1, '5': 9, '10': 'detail'},
  ],
};

/// Descriptor for `LinkResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List linkResultDescriptor = $convert.base64Decode(
    'CgpMaW5rUmVzdWx0EhcKB2xpbmtfaWQYASABKAlSBmxpbmtJZBIYCgdzdWNjZXNzGAIgASgIUg'
    'dzdWNjZXNzEjQKBXN0YXRlGAMgASgOMh4ua3VzaW50YS5pb3QubGluay52MS5MaW5rU3RhdGVS'
    'BXN0YXRlEhYKBmRldGFpbBgEIAEoCVIGZGV0YWls');

@$core.Deprecated('Use linksReportedDescriptor instead')
const LinksReported$json = {
  '1': 'LinksReported',
  '2': [
    {
      '1': 'links',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.link.v1.DeviceLink',
      '10': 'links'
    },
  ],
};

/// Descriptor for `LinksReported`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List linksReportedDescriptor = $convert.base64Decode(
    'Cg1MaW5rc1JlcG9ydGVkEjUKBWxpbmtzGAEgAygLMh8ua3VzaW50YS5pb3QubGluay52MS5EZX'
    'ZpY2VMaW5rUgVsaW5rcw==');

@$core.Deprecated('Use handshakeAckDescriptor instead')
const HandshakeAck$json = {
  '1': 'HandshakeAck',
  '2': [
    {'1': 'accepted', '3': 1, '4': 1, '5': 8, '10': 'accepted'},
    {'1': 'reason', '3': 2, '4': 1, '5': 9, '10': 'reason'},
    {
      '1': 'gateway_id',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.GatewayId',
      '10': 'gatewayId'
    },
    {
      '1': 'supports_backend_health',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'supportsBackendHealth'
    },
    {
      '1': 'sends_credentials',
      '3': 5,
      '4': 1,
      '5': 8,
      '10': 'sendsCredentials'
    },
  ],
};

/// Descriptor for `HandshakeAck`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List handshakeAckDescriptor = $convert.base64Decode(
    'CgxIYW5kc2hha2VBY2sSGgoIYWNjZXB0ZWQYASABKAhSCGFjY2VwdGVkEhYKBnJlYXNvbhgCIA'
    'EoCVIGcmVhc29uEkEKCmdhdGV3YXlfaWQYAyABKAsyIi5rdXNpbnRhLmlvdC5pZGVudGl0eS52'
    'MS5HYXRld2F5SWRSCWdhdGV3YXlJZBI2ChdzdXBwb3J0c19iYWNrZW5kX2hlYWx0aBgEIAEoCF'
    'IVc3VwcG9ydHNCYWNrZW5kSGVhbHRoEisKEXNlbmRzX2NyZWRlbnRpYWxzGAUgASgIUhBzZW5k'
    'c0NyZWRlbnRpYWxz');

@$core.Deprecated('Use deviceAnnouncementDescriptor instead')
const DeviceAnnouncement$json = {
  '1': 'DeviceAnnouncement',
  '2': [
    {
      '1': 'device',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.Device',
      '10': 'device'
    },
    {
      '1': 'pairing_request_id',
      '3': 3,
      '4': 1,
      '5': 9,
      '10': 'pairingRequestId'
    },
    {'1': 'account_link_id', '3': 4, '4': 1, '5': 9, '10': 'accountLinkId'},
  ],
  '9': [
    {'1': 1, '2': 2},
  ],
  '10': ['descriptor'],
};

/// Descriptor for `DeviceAnnouncement`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceAnnouncementDescriptor = $convert.base64Decode(
    'ChJEZXZpY2VBbm5vdW5jZW1lbnQSNQoGZGV2aWNlGAIgASgLMh0ua3VzaW50YS5pb3QuZGV2aW'
    'NlLnYxLkRldmljZVIGZGV2aWNlEiwKEnBhaXJpbmdfcmVxdWVzdF9pZBgDIAEoCVIQcGFpcmlu'
    'Z1JlcXVlc3RJZBImCg9hY2NvdW50X2xpbmtfaWQYBCABKAlSDWFjY291bnRMaW5rSWRKBAgBEA'
    'JSCmRlc2NyaXB0b3I=');

@$core.Deprecated('Use deviceRemovalDescriptor instead')
const DeviceRemoval$json = {
  '1': 'DeviceRemoval',
  '2': [
    {
      '1': 'device_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'deviceId'
    },
    {'1': 'reason', '3': 2, '4': 1, '5': 9, '10': 'reason'},
  ],
};

/// Descriptor for `DeviceRemoval`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceRemovalDescriptor = $convert.base64Decode(
    'Cg1EZXZpY2VSZW1vdmFsEj4KCWRldmljZV9pZBgBIAEoCzIhLmt1c2ludGEuaW90LmlkZW50aX'
    'R5LnYxLkRldmljZUlkUghkZXZpY2VJZBIWCgZyZWFzb24YAiABKAlSBnJlYXNvbg==');

@$core.Deprecated('Use heartBeatDescriptor instead')
const HeartBeat$json = {
  '1': 'HeartBeat',
};

/// Descriptor for `HeartBeat`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List heartBeatDescriptor =
    $convert.base64Decode('CglIZWFydEJlYXQ=');

@$core.Deprecated('Use subscribeDeviceDescriptor instead')
const SubscribeDevice$json = {
  '1': 'SubscribeDevice',
  '2': [
    {
      '1': 'device_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'deviceId'
    },
  ],
};

/// Descriptor for `SubscribeDevice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List subscribeDeviceDescriptor = $convert.base64Decode(
    'Cg9TdWJzY3JpYmVEZXZpY2USPgoJZGV2aWNlX2lkGAEgASgLMiEua3VzaW50YS5pb3QuaWRlbn'
    'RpdHkudjEuRGV2aWNlSWRSCGRldmljZUlk');

@$core.Deprecated('Use unsubscribeDeviceDescriptor instead')
const UnsubscribeDevice$json = {
  '1': 'UnsubscribeDevice',
  '2': [
    {
      '1': 'device_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'deviceId'
    },
  ],
};

/// Descriptor for `UnsubscribeDevice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unsubscribeDeviceDescriptor = $convert.base64Decode(
    'ChFVbnN1YnNjcmliZURldmljZRI+CglkZXZpY2VfaWQYASABKAsyIS5rdXNpbnRhLmlvdC5pZG'
    'VudGl0eS52MS5EZXZpY2VJZFIIZGV2aWNlSWQ=');

@$core.Deprecated('Use gatewayErrorDescriptor instead')
const GatewayError$json = {
  '1': 'GatewayError',
  '2': [
    {'1': 'code', '3': 1, '4': 1, '5': 9, '10': 'code'},
    {'1': 'message', '3': 2, '4': 1, '5': 9, '10': 'message'},
    {'1': 'request_id', '3': 3, '4': 1, '5': 9, '10': 'requestId'},
  ],
};

/// Descriptor for `GatewayError`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List gatewayErrorDescriptor = $convert.base64Decode(
    'CgxHYXRld2F5RXJyb3ISEgoEY29kZRgBIAEoCVIEY29kZRIYCgdtZXNzYWdlGAIgASgJUgdtZX'
    'NzYWdlEh0KCnJlcXVlc3RfaWQYAyABKAlSCXJlcXVlc3RJZA==');

@$core.Deprecated('Use connectorCommandResultDescriptor instead')
const ConnectorCommandResult$json = {
  '1': 'ConnectorCommandResult',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {'1': 'success', '3': 2, '4': 1, '5': 8, '10': 'success'},
    {
      '1': 'completed_at',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'completedAt'
    },
    {
      '1': 'error',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.CommandError',
      '10': 'error'
    },
    {
      '1': 'settles_by',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '9': 0,
      '10': 'settlesBy',
      '17': true
    },
  ],
  '8': [
    {'1': '_settles_by'},
  ],
  '9': [
    {'1': 3, '2': 4},
  ],
};

/// Descriptor for `ConnectorCommandResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List connectorCommandResultDescriptor = $convert.base64Decode(
    'ChZDb25uZWN0b3JDb21tYW5kUmVzdWx0Eh0KCnJlcXVlc3RfaWQYASABKAlSCXJlcXVlc3RJZB'
    'IYCgdzdWNjZXNzGAIgASgIUgdzdWNjZXNzEj0KDGNvbXBsZXRlZF9hdBgEIAEoCzIaLmdvb2ds'
    'ZS5wcm90b2J1Zi5UaW1lc3RhbXBSC2NvbXBsZXRlZEF0EjkKBWVycm9yGAUgASgLMiMua3VzaW'
    '50YS5pb3Qud2VicnRjLnYxLkNvbW1hbmRFcnJvclIFZXJyb3ISPgoKc2V0dGxlc19ieRgGIAEo'
    'CzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBIAFIJc2V0dGxlc0J5iAEBQg0KC19zZXR0bG'
    'VzX2J5SgQIAxAE');

@$core.Deprecated('Use enterPairingModeDescriptor instead')
const EnterPairingMode$json = {
  '1': 'EnterPairingMode',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {
      '1': 'window',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.common.v1.PairingWindow',
      '10': 'window'
    },
  ],
};

/// Descriptor for `EnterPairingMode`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List enterPairingModeDescriptor = $convert.base64Decode(
    'ChBFbnRlclBhaXJpbmdNb2RlEh0KCnJlcXVlc3RfaWQYASABKAlSCXJlcXVlc3RJZBI8CgZ3aW'
    '5kb3cYAiABKAsyJC5rdXNpbnRhLmlvdC5jb21tb24udjEuUGFpcmluZ1dpbmRvd1IGd2luZG93');

@$core.Deprecated('Use pairingModeResultDescriptor instead')
const PairingModeResult$json = {
  '1': 'PairingModeResult',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {'1': 'accepted', '3': 2, '4': 1, '5': 8, '10': 'accepted'},
    {
      '1': 'error',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.common.v1.PairingErrorDetail',
      '10': 'error'
    },
    {
      '1': 'expires_at',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expiresAt'
    },
  ],
};

/// Descriptor for `PairingModeResult`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pairingModeResultDescriptor = $convert.base64Decode(
    'ChFQYWlyaW5nTW9kZVJlc3VsdBIdCgpyZXF1ZXN0X2lkGAEgASgJUglyZXF1ZXN0SWQSGgoIYW'
    'NjZXB0ZWQYAiABKAhSCGFjY2VwdGVkEj8KBWVycm9yGAMgASgLMikua3VzaW50YS5pb3QuY29t'
    'bW9uLnYxLlBhaXJpbmdFcnJvckRldGFpbFIFZXJyb3ISOQoKZXhwaXJlc19hdBgEIAEoCzIaLm'
    'dvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCWV4cGlyZXNBdA==');

@$core.Deprecated('Use pairingModeEndedDescriptor instead')
const PairingModeEnded$json = {
  '1': 'PairingModeEnded',
  '2': [
    {'1': 'request_id', '3': 1, '4': 1, '5': 9, '10': 'requestId'},
    {
      '1': 'devices_attributed',
      '3': 2,
      '4': 1,
      '5': 13,
      '10': 'devicesAttributed'
    },
    {
      '1': 'error',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.common.v1.PairingErrorDetail',
      '10': 'error'
    },
  ],
};

/// Descriptor for `PairingModeEnded`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List pairingModeEndedDescriptor = $convert.base64Decode(
    'ChBQYWlyaW5nTW9kZUVuZGVkEh0KCnJlcXVlc3RfaWQYASABKAlSCXJlcXVlc3RJZBItChJkZX'
    'ZpY2VzX2F0dHJpYnV0ZWQYAiABKA1SEWRldmljZXNBdHRyaWJ1dGVkEj8KBWVycm9yGAMgASgL'
    'Mikua3VzaW50YS5pb3QuY29tbW9uLnYxLlBhaXJpbmdFcnJvckRldGFpbFIFZXJyb3I=');

@$core.Deprecated('Use sessionRequestDescriptor instead')
const SessionRequest$json = {
  '1': 'SessionRequest',
  '2': [
    {'1': 'message_id', '3': 1, '4': 1, '5': 9, '10': 'messageId'},
    {
      '1': 'sent_at',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'sentAt'
    },
    {
      '1': 'handshake',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.ConnectorHandshake',
      '9': 0,
      '10': 'handshake'
    },
    {
      '1': 'property_update',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.PropertyUpdateBatch',
      '9': 0,
      '10': 'propertyUpdate'
    },
    {
      '1': 'device_announced',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.DeviceAnnouncement',
      '9': 0,
      '10': 'deviceAnnounced'
    },
    {
      '1': 'device_removed',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.DeviceRemoval',
      '9': 0,
      '10': 'deviceRemoved'
    },
    {
      '1': 'command_result',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.ConnectorCommandResult',
      '9': 0,
      '10': 'commandResult'
    },
    {
      '1': 'heartbeat',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.HeartBeat',
      '9': 0,
      '10': 'heartbeat'
    },
    {
      '1': 'device_events',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.DeviceEventBatch',
      '9': 0,
      '10': 'deviceEvents'
    },
    {
      '1': 'pairing_mode_result',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.PairingModeResult',
      '9': 0,
      '10': 'pairingModeResult'
    },
    {
      '1': 'pairing_mode_ended',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.PairingModeEnded',
      '9': 0,
      '10': 'pairingModeEnded'
    },
    {
      '1': 'link_result',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.LinkResult',
      '9': 0,
      '10': 'linkResult'
    },
    {
      '1': 'links_reported',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.LinksReported',
      '9': 0,
      '10': 'linksReported'
    },
    {
      '1': 'backend_health',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.BackendHealthReport',
      '9': 0,
      '10': 'backendHealth'
    },
    {
      '1': 'reinitialize_backend_result',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.ReinitializeBackendResult',
      '9': 0,
      '10': 'reinitializeBackendResult'
    },
  ],
  '8': [
    {'1': 'payload'},
  ],
};

/// Descriptor for `SessionRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionRequestDescriptor = $convert.base64Decode(
    'Cg5TZXNzaW9uUmVxdWVzdBIdCgptZXNzYWdlX2lkGAEgASgJUgltZXNzYWdlSWQSMwoHc2VudF'
    '9hdBgCIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSBnNlbnRBdBJMCgloYW5kc2hh'
    'a2UYAyABKAsyLC5rdXNpbnRhLmlvdC5jb25uZWN0b3IudjEuQ29ubmVjdG9ySGFuZHNoYWtlSA'
    'BSCWhhbmRzaGFrZRJVCg9wcm9wZXJ0eV91cGRhdGUYBCABKAsyKi5rdXNpbnRhLmlvdC5kZXZp'
    'Y2UudjEuUHJvcGVydHlVcGRhdGVCYXRjaEgAUg5wcm9wZXJ0eVVwZGF0ZRJZChBkZXZpY2VfYW'
    '5ub3VuY2VkGAUgASgLMiwua3VzaW50YS5pb3QuY29ubmVjdG9yLnYxLkRldmljZUFubm91bmNl'
    'bWVudEgAUg9kZXZpY2VBbm5vdW5jZWQSUAoOZGV2aWNlX3JlbW92ZWQYBiABKAsyJy5rdXNpbn'
    'RhLmlvdC5jb25uZWN0b3IudjEuRGV2aWNlUmVtb3ZhbEgAUg1kZXZpY2VSZW1vdmVkElkKDmNv'
    'bW1hbmRfcmVzdWx0GAcgASgLMjAua3VzaW50YS5pb3QuY29ubmVjdG9yLnYxLkNvbm5lY3Rvck'
    'NvbW1hbmRSZXN1bHRIAFINY29tbWFuZFJlc3VsdBJDCgloZWFydGJlYXQYCCABKAsyIy5rdXNp'
    'bnRhLmlvdC5jb25uZWN0b3IudjEuSGVhcnRCZWF0SABSCWhlYXJ0YmVhdBJOCg1kZXZpY2VfZX'
    'ZlbnRzGAkgASgLMicua3VzaW50YS5pb3QuZGV2aWNlLnYxLkRldmljZUV2ZW50QmF0Y2hIAFIM'
    'ZGV2aWNlRXZlbnRzEl0KE3BhaXJpbmdfbW9kZV9yZXN1bHQYCiABKAsyKy5rdXNpbnRhLmlvdC'
    '5jb25uZWN0b3IudjEuUGFpcmluZ01vZGVSZXN1bHRIAFIRcGFpcmluZ01vZGVSZXN1bHQSWgoS'
    'cGFpcmluZ19tb2RlX2VuZGVkGAsgASgLMioua3VzaW50YS5pb3QuY29ubmVjdG9yLnYxLlBhaX'
    'JpbmdNb2RlRW5kZWRIAFIQcGFpcmluZ01vZGVFbmRlZBJHCgtsaW5rX3Jlc3VsdBgMIAEoCzIk'
    'Lmt1c2ludGEuaW90LmNvbm5lY3Rvci52MS5MaW5rUmVzdWx0SABSCmxpbmtSZXN1bHQSUAoObG'
    'lua3NfcmVwb3J0ZWQYDSABKAsyJy5rdXNpbnRhLmlvdC5jb25uZWN0b3IudjEuTGlua3NSZXBv'
    'cnRlZEgAUg1saW5rc1JlcG9ydGVkElYKDmJhY2tlbmRfaGVhbHRoGA4gASgLMi0ua3VzaW50YS'
    '5pb3QuY29ubmVjdG9yLnYxLkJhY2tlbmRIZWFsdGhSZXBvcnRIAFINYmFja2VuZEhlYWx0aBJ1'
    'ChtyZWluaXRpYWxpemVfYmFja2VuZF9yZXN1bHQYDyABKAsyMy5rdXNpbnRhLmlvdC5jb25uZW'
    'N0b3IudjEuUmVpbml0aWFsaXplQmFja2VuZFJlc3VsdEgAUhlyZWluaXRpYWxpemVCYWNrZW5k'
    'UmVzdWx0QgkKB3BheWxvYWQ=');

@$core.Deprecated('Use sessionResponseDescriptor instead')
const SessionResponse$json = {
  '1': 'SessionResponse',
  '2': [
    {'1': 'message_id', '3': 1, '4': 1, '5': 9, '10': 'messageId'},
    {
      '1': 'sent_at',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'sentAt'
    },
    {
      '1': 'handshake_ack',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.HandshakeAck',
      '9': 0,
      '10': 'handshakeAck'
    },
    {
      '1': 'subscribe',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.SubscribeDevice',
      '9': 0,
      '10': 'subscribe'
    },
    {
      '1': 'unsubscribe',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.UnsubscribeDevice',
      '9': 0,
      '10': 'unsubscribe'
    },
    {
      '1': 'error',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.GatewayError',
      '9': 0,
      '10': 'error'
    },
    {
      '1': 'execute_command',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.DeviceCommand',
      '9': 0,
      '10': 'executeCommand'
    },
    {
      '1': 'execute_attribute_write',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.AttributeWriteRequest',
      '9': 0,
      '10': 'executeAttributeWrite'
    },
    {
      '1': 'enter_pairing_mode',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.EnterPairingMode',
      '9': 0,
      '10': 'enterPairingMode'
    },
    {
      '1': 'create_link',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.CreateLink',
      '9': 0,
      '10': 'createLink'
    },
    {
      '1': 'remove_link',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.RemoveLink',
      '9': 0,
      '10': 'removeLink'
    },
    {
      '1': 'list_links',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.ListLinks',
      '9': 0,
      '10': 'listLinks'
    },
    {
      '1': 'reinitialize_backend',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.ReinitializeBackend',
      '9': 0,
      '10': 'reinitializeBackend'
    },
    {
      '1': 'credentials_update',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.CredentialsUpdate',
      '9': 0,
      '10': 'credentialsUpdate'
    },
    {
      '1': 'credentials_revoked',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.CredentialsRevoked',
      '9': 0,
      '10': 'credentialsRevoked'
    },
    {
      '1': 'credentials_snapshot',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.CredentialsSnapshot',
      '9': 0,
      '10': 'credentialsSnapshot'
    },
    {
      '1': 'register_device',
      '3': 18,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.RegisterDevice',
      '9': 0,
      '10': 'registerDevice'
    },
    {
      '1': 'unregister_device',
      '3': 19,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.connector.v1.UnregisterDevice',
      '9': 0,
      '10': 'unregisterDevice'
    },
  ],
  '8': [
    {'1': 'payload'},
  ],
  '9': [
    {'1': 4, '2': 5},
  ],
};

/// Descriptor for `SessionResponse`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List sessionResponseDescriptor = $convert.base64Decode(
    'Cg9TZXNzaW9uUmVzcG9uc2USHQoKbWVzc2FnZV9pZBgBIAEoCVIJbWVzc2FnZUlkEjMKB3Nlbn'
    'RfYXQYAiABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgZzZW50QXQSTQoNaGFuZHNo'
    'YWtlX2FjaxgDIAEoCzImLmt1c2ludGEuaW90LmNvbm5lY3Rvci52MS5IYW5kc2hha2VBY2tIAF'
    'IMaGFuZHNoYWtlQWNrEkkKCXN1YnNjcmliZRgFIAEoCzIpLmt1c2ludGEuaW90LmNvbm5lY3Rv'
    'ci52MS5TdWJzY3JpYmVEZXZpY2VIAFIJc3Vic2NyaWJlEk8KC3Vuc3Vic2NyaWJlGAYgASgLMi'
    'sua3VzaW50YS5pb3QuY29ubmVjdG9yLnYxLlVuc3Vic2NyaWJlRGV2aWNlSABSC3Vuc3Vic2Ny'
    'aWJlEj4KBWVycm9yGAcgASgLMiYua3VzaW50YS5pb3QuY29ubmVjdG9yLnYxLkdhdGV3YXlFcn'
    'JvckgAUgVlcnJvchJPCg9leGVjdXRlX2NvbW1hbmQYCCABKAsyJC5rdXNpbnRhLmlvdC53ZWJy'
    'dGMudjEuRGV2aWNlQ29tbWFuZEgAUg5leGVjdXRlQ29tbWFuZBJmChdleGVjdXRlX2F0dHJpYn'
    'V0ZV93cml0ZRgJIAEoCzIsLmt1c2ludGEuaW90LndlYnJ0Yy52MS5BdHRyaWJ1dGVXcml0ZVJl'
    'cXVlc3RIAFIVZXhlY3V0ZUF0dHJpYnV0ZVdyaXRlEloKEmVudGVyX3BhaXJpbmdfbW9kZRgKIA'
    'EoCzIqLmt1c2ludGEuaW90LmNvbm5lY3Rvci52MS5FbnRlclBhaXJpbmdNb2RlSABSEGVudGVy'
    'UGFpcmluZ01vZGUSRwoLY3JlYXRlX2xpbmsYCyABKAsyJC5rdXNpbnRhLmlvdC5jb25uZWN0b3'
    'IudjEuQ3JlYXRlTGlua0gAUgpjcmVhdGVMaW5rEkcKC3JlbW92ZV9saW5rGAwgASgLMiQua3Vz'
    'aW50YS5pb3QuY29ubmVjdG9yLnYxLlJlbW92ZUxpbmtIAFIKcmVtb3ZlTGluaxJECgpsaXN0X2'
    'xpbmtzGA0gASgLMiMua3VzaW50YS5pb3QuY29ubmVjdG9yLnYxLkxpc3RMaW5rc0gAUglsaXN0'
    'TGlua3MSYgoUcmVpbml0aWFsaXplX2JhY2tlbmQYDiABKAsyLS5rdXNpbnRhLmlvdC5jb25uZW'
    'N0b3IudjEuUmVpbml0aWFsaXplQmFja2VuZEgAUhNyZWluaXRpYWxpemVCYWNrZW5kElwKEmNy'
    'ZWRlbnRpYWxzX3VwZGF0ZRgPIAEoCzIrLmt1c2ludGEuaW90LmNvbm5lY3Rvci52MS5DcmVkZW'
    '50aWFsc1VwZGF0ZUgAUhFjcmVkZW50aWFsc1VwZGF0ZRJfChNjcmVkZW50aWFsc19yZXZva2Vk'
    'GBAgASgLMiwua3VzaW50YS5pb3QuY29ubmVjdG9yLnYxLkNyZWRlbnRpYWxzUmV2b2tlZEgAUh'
    'JjcmVkZW50aWFsc1Jldm9rZWQSYgoUY3JlZGVudGlhbHNfc25hcHNob3QYESABKAsyLS5rdXNp'
    'bnRhLmlvdC5jb25uZWN0b3IudjEuQ3JlZGVudGlhbHNTbmFwc2hvdEgAUhNjcmVkZW50aWFsc1'
    'NuYXBzaG90ElMKD3JlZ2lzdGVyX2RldmljZRgSIAEoCzIoLmt1c2ludGEuaW90LmNvbm5lY3Rv'
    'ci52MS5SZWdpc3RlckRldmljZUgAUg5yZWdpc3RlckRldmljZRJZChF1bnJlZ2lzdGVyX2Rldm'
    'ljZRgTIAEoCzIqLmt1c2ludGEuaW90LmNvbm5lY3Rvci52MS5VbnJlZ2lzdGVyRGV2aWNlSABS'
    'EHVucmVnaXN0ZXJEZXZpY2VCCQoHcGF5bG9hZEoECAQQBQ==');
