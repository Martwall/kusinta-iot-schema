// This is a generated file - do not edit.
//
// Generated from kusinta/iot/webrtc/v1/management.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use buildingRoomKindDescriptor instead')
const BuildingRoomKind$json = {
  '1': 'BuildingRoomKind',
  '2': [
    {'1': 'BUILDING_ROOM_KIND_UNSPECIFIED', '2': 0},
    {'1': 'BUILDING_ROOM_KIND_HOMES', '2': 1},
    {'1': 'BUILDING_ROOM_KIND_COMMON_AREAS', '2': 2},
  ],
};

/// Descriptor for `BuildingRoomKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List buildingRoomKindDescriptor = $convert.base64Decode(
    'ChBCdWlsZGluZ1Jvb21LaW5kEiIKHkJVSUxESU5HX1JPT01fS0lORF9VTlNQRUNJRklFRBAAEh'
    'wKGEJVSUxESU5HX1JPT01fS0lORF9IT01FUxABEiMKH0JVSUxESU5HX1JPT01fS0lORF9DT01N'
    'T05fQVJFQVMQAg==');

@$core.Deprecated('Use createSpaceDescriptor instead')
const CreateSpace$json = {
  '1': 'CreateSpace',
  '2': [
    {
      '1': 'space_type',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.common.v1.SpaceType',
      '10': 'spaceType'
    },
    {'1': 'name', '3': 2, '4': 1, '5': 9, '10': 'name'},
    {'1': 'description', '3': 3, '4': 1, '5': 9, '10': 'description'},
    {'1': 'floor', '3': 4, '4': 1, '5': 5, '10': 'floor'},
    {
      '1': 'parent_space_id',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'parentSpaceId'
    },
    {
      '1': 'time_zone',
      '3': 6,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'timeZone',
      '17': true
    },
    {
      '1': 'room_type',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.space.v1.RoomType',
      '10': 'roomType'
    },
  ],
  '8': [
    {'1': '_time_zone'},
  ],
};

/// Descriptor for `CreateSpace`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createSpaceDescriptor = $convert.base64Decode(
    'CgtDcmVhdGVTcGFjZRI/CgpzcGFjZV90eXBlGAEgASgOMiAua3VzaW50YS5pb3QuY29tbW9uLn'
    'YxLlNwYWNlVHlwZVIJc3BhY2VUeXBlEhIKBG5hbWUYAiABKAlSBG5hbWUSIAoLZGVzY3JpcHRp'
    'b24YAyABKAlSC2Rlc2NyaXB0aW9uEhQKBWZsb29yGAQgASgFUgVmbG9vchJICg9wYXJlbnRfc3'
    'BhY2VfaWQYBSABKAsyIC5rdXNpbnRhLmlvdC5pZGVudGl0eS52MS5TcGFjZUlkUg1wYXJlbnRT'
    'cGFjZUlkEiAKCXRpbWVfem9uZRgGIAEoCUgAUgh0aW1lWm9uZYgBARI7Cglyb29tX3R5cGUYBy'
    'ABKA4yHi5rdXNpbnRhLmlvdC5zcGFjZS52MS5Sb29tVHlwZVIIcm9vbVR5cGVCDAoKX3RpbWVf'
    'em9uZQ==');

@$core.Deprecated('Use updateSpaceDescriptor instead')
const UpdateSpace$json = {
  '1': 'UpdateSpace',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'space_type',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.common.v1.SpaceType',
      '9': 1,
      '10': 'spaceType',
      '17': true
    },
    {'1': 'name', '3': 3, '4': 1, '5': 9, '9': 2, '10': 'name', '17': true},
    {
      '1': 'description',
      '3': 4,
      '4': 1,
      '5': 9,
      '9': 3,
      '10': 'description',
      '17': true
    },
    {'1': 'floor', '3': 5, '4': 1, '5': 5, '9': 4, '10': 'floor', '17': true},
    {
      '1': 'parent_space_id',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '9': 0,
      '10': 'parentSpaceId'
    },
    {'1': 'detach', '3': 7, '4': 1, '5': 8, '9': 0, '10': 'detach'},
    {
      '1': 'time_zone',
      '3': 8,
      '4': 1,
      '5': 9,
      '9': 5,
      '10': 'timeZone',
      '17': true
    },
    {
      '1': 'room_type',
      '3': 9,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.space.v1.RoomType',
      '9': 6,
      '10': 'roomType',
      '17': true
    },
  ],
  '8': [
    {'1': 'parent_change'},
    {'1': '_space_type'},
    {'1': '_name'},
    {'1': '_description'},
    {'1': '_floor'},
    {'1': '_time_zone'},
    {'1': '_room_type'},
  ],
};

/// Descriptor for `UpdateSpace`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateSpaceDescriptor = $convert.base64Decode(
    'CgtVcGRhdGVTcGFjZRI7CghzcGFjZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW50aXR5Ln'
    'YxLlNwYWNlSWRSB3NwYWNlSWQSRAoKc3BhY2VfdHlwZRgCIAEoDjIgLmt1c2ludGEuaW90LmNv'
    'bW1vbi52MS5TcGFjZVR5cGVIAVIJc3BhY2VUeXBliAEBEhcKBG5hbWUYAyABKAlIAlIEbmFtZY'
    'gBARIlCgtkZXNjcmlwdGlvbhgEIAEoCUgDUgtkZXNjcmlwdGlvbogBARIZCgVmbG9vchgFIAEo'
    'BUgEUgVmbG9vcogBARJKCg9wYXJlbnRfc3BhY2VfaWQYBiABKAsyIC5rdXNpbnRhLmlvdC5pZG'
    'VudGl0eS52MS5TcGFjZUlkSABSDXBhcmVudFNwYWNlSWQSGAoGZGV0YWNoGAcgASgISABSBmRl'
    'dGFjaBIgCgl0aW1lX3pvbmUYCCABKAlIBVIIdGltZVpvbmWIAQESQAoJcm9vbV90eXBlGAkgAS'
    'gOMh4ua3VzaW50YS5pb3Quc3BhY2UudjEuUm9vbVR5cGVIBlIIcm9vbVR5cGWIAQFCDwoNcGFy'
    'ZW50X2NoYW5nZUINCgtfc3BhY2VfdHlwZUIHCgVfbmFtZUIOCgxfZGVzY3JpcHRpb25CCAoGX2'
    'Zsb29yQgwKCl90aW1lX3pvbmVCDAoKX3Jvb21fdHlwZQ==');

@$core.Deprecated('Use deleteSpaceDescriptor instead')
const DeleteSpace$json = {
  '1': 'DeleteSpace',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {'1': 'cascade', '3': 2, '4': 1, '5': 8, '10': 'cascade'},
  ],
};

/// Descriptor for `DeleteSpace`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deleteSpaceDescriptor = $convert.base64Decode(
    'CgtEZWxldGVTcGFjZRI7CghzcGFjZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW50aXR5Ln'
    'YxLlNwYWNlSWRSB3NwYWNlSWQSGAoHY2FzY2FkZRgCIAEoCFIHY2FzY2FkZQ==');

@$core.Deprecated('Use assignUserToSpaceDescriptor instead')
const AssignUserToSpace$json = {
  '1': 'AssignUserToSpace',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'user_id',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.UserId',
      '10': 'userId'
    },
    {
      '1': 'relation',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.access.v1.MembershipRelation',
      '10': 'relation'
    },
  ],
  '9': [
    {'1': 3, '2': 4},
  ],
};

/// Descriptor for `AssignUserToSpace`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List assignUserToSpaceDescriptor = $convert.base64Decode(
    'ChFBc3NpZ25Vc2VyVG9TcGFjZRI7CghzcGFjZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW'
    '50aXR5LnYxLlNwYWNlSWRSB3NwYWNlSWQSOAoHdXNlcl9pZBgCIAEoCzIfLmt1c2ludGEuaW90'
    'LmlkZW50aXR5LnYxLlVzZXJJZFIGdXNlcklkEkUKCHJlbGF0aW9uGAQgASgOMikua3VzaW50YS'
    '5pb3QuYWNjZXNzLnYxLk1lbWJlcnNoaXBSZWxhdGlvblIIcmVsYXRpb25KBAgDEAQ=');

@$core.Deprecated('Use removeUserFromSpaceDescriptor instead')
const RemoveUserFromSpace$json = {
  '1': 'RemoveUserFromSpace',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'user_id',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.UserId',
      '10': 'userId'
    },
  ],
};

/// Descriptor for `RemoveUserFromSpace`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeUserFromSpaceDescriptor = $convert.base64Decode(
    'ChNSZW1vdmVVc2VyRnJvbVNwYWNlEjsKCHNwYWNlX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaW'
    'RlbnRpdHkudjEuU3BhY2VJZFIHc3BhY2VJZBI4Cgd1c2VyX2lkGAIgASgLMh8ua3VzaW50YS5p'
    'b3QuaWRlbnRpdHkudjEuVXNlcklkUgZ1c2VySWQ=');

@$core.Deprecated('Use placeDeviceInSpaceDescriptor instead')
const PlaceDeviceInSpace$json = {
  '1': 'PlaceDeviceInSpace',
  '2': [
    {
      '1': 'device_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'deviceId'
    },
    {
      '1': 'space_id',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
  ],
};

/// Descriptor for `PlaceDeviceInSpace`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List placeDeviceInSpaceDescriptor = $convert.base64Decode(
    'ChJQbGFjZURldmljZUluU3BhY2USPgoJZGV2aWNlX2lkGAEgASgLMiEua3VzaW50YS5pb3QuaW'
    'RlbnRpdHkudjEuRGV2aWNlSWRSCGRldmljZUlkEjsKCHNwYWNlX2lkGAIgASgLMiAua3VzaW50'
    'YS5pb3QuaWRlbnRpdHkudjEuU3BhY2VJZFIHc3BhY2VJZA==');

@$core.Deprecated('Use removeDeviceFromSpaceDescriptor instead')
const RemoveDeviceFromSpace$json = {
  '1': 'RemoveDeviceFromSpace',
  '2': [
    {
      '1': 'device_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'deviceId'
    },
    {
      '1': 'space_id',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
  ],
};

/// Descriptor for `RemoveDeviceFromSpace`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeDeviceFromSpaceDescriptor = $convert.base64Decode(
    'ChVSZW1vdmVEZXZpY2VGcm9tU3BhY2USPgoJZGV2aWNlX2lkGAEgASgLMiEua3VzaW50YS5pb3'
    'QuaWRlbnRpdHkudjEuRGV2aWNlSWRSCGRldmljZUlkEjsKCHNwYWNlX2lkGAIgASgLMiAua3Vz'
    'aW50YS5pb3QuaWRlbnRpdHkudjEuU3BhY2VJZFIHc3BhY2VJZA==');

@$core.Deprecated('Use claimDeviceDescriptor instead')
const ClaimDevice$json = {
  '1': 'ClaimDevice',
  '2': [
    {
      '1': 'device_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'deviceId'
    },
    {
      '1': 'ownership',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.common.v1.DeviceOwnershipType',
      '10': 'ownership'
    },
    {
      '1': 'initial_space_id',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'initialSpaceId'
    },
    {'1': 'possession_proof', '3': 4, '4': 1, '5': 9, '10': 'possessionProof'},
  ],
};

/// Descriptor for `ClaimDevice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List claimDeviceDescriptor = $convert.base64Decode(
    'CgtDbGFpbURldmljZRI+CglkZXZpY2VfaWQYASABKAsyIS5rdXNpbnRhLmlvdC5pZGVudGl0eS'
    '52MS5EZXZpY2VJZFIIZGV2aWNlSWQSSAoJb3duZXJzaGlwGAIgASgOMioua3VzaW50YS5pb3Qu'
    'Y29tbW9uLnYxLkRldmljZU93bmVyc2hpcFR5cGVSCW93bmVyc2hpcBJKChBpbml0aWFsX3NwYW'
    'NlX2lkGAMgASgLMiAua3VzaW50YS5pb3QuaWRlbnRpdHkudjEuU3BhY2VJZFIOaW5pdGlhbFNw'
    'YWNlSWQSKQoQcG9zc2Vzc2lvbl9wcm9vZhgEIAEoCVIPcG9zc2Vzc2lvblByb29m');

@$core.Deprecated('Use releaseDeviceDescriptor instead')
const ReleaseDevice$json = {
  '1': 'ReleaseDevice',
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

/// Descriptor for `ReleaseDevice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List releaseDeviceDescriptor = $convert.base64Decode(
    'Cg1SZWxlYXNlRGV2aWNlEj4KCWRldmljZV9pZBgBIAEoCzIhLmt1c2ludGEuaW90LmlkZW50aX'
    'R5LnYxLkRldmljZUlkUghkZXZpY2VJZA==');

@$core.Deprecated('Use provisionDeviceDescriptor instead')
const ProvisionDevice$json = {
  '1': 'ProvisionDevice',
  '2': [
    {
      '1': 'connector_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.ConnectorId',
      '10': 'connectorId'
    },
    {
      '1': 'lorawan',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.vendor.lorawan.v1.LorawanProvisioning',
      '9': 0,
      '10': 'lorawan'
    },
    {
      '1': 'initial_space_id',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'initialSpaceId'
    },
    {
      '1': 'ownership',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.common.v1.DeviceOwnershipType',
      '10': 'ownership'
    },
    {'1': 'replace', '3': 5, '4': 1, '5': 8, '10': 'replace'},
  ],
  '8': [
    {'1': 'credentials'},
  ],
};

/// Descriptor for `ProvisionDevice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List provisionDeviceDescriptor = $convert.base64Decode(
    'Cg9Qcm92aXNpb25EZXZpY2USRwoMY29ubmVjdG9yX2lkGAEgASgLMiQua3VzaW50YS5pb3QuaW'
    'RlbnRpdHkudjEuQ29ubmVjdG9ySWRSC2Nvbm5lY3RvcklkEk4KB2xvcmF3YW4YAiABKAsyMi5r'
    'dXNpbnRhLmlvdC52ZW5kb3IubG9yYXdhbi52MS5Mb3Jhd2FuUHJvdmlzaW9uaW5nSABSB2xvcm'
    'F3YW4SSgoQaW5pdGlhbF9zcGFjZV9pZBgDIAEoCzIgLmt1c2ludGEuaW90LmlkZW50aXR5LnYx'
    'LlNwYWNlSWRSDmluaXRpYWxTcGFjZUlkEkgKCW93bmVyc2hpcBgEIAEoDjIqLmt1c2ludGEuaW'
    '90LmNvbW1vbi52MS5EZXZpY2VPd25lcnNoaXBUeXBlUglvd25lcnNoaXASGAoHcmVwbGFjZRgF'
    'IAEoCFIHcmVwbGFjZUINCgtjcmVkZW50aWFscw==');

@$core.Deprecated('Use deprovisionDeviceDescriptor instead')
const DeprovisionDevice$json = {
  '1': 'DeprovisionDevice',
  '2': [
    {
      '1': 'connector_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.ConnectorId',
      '10': 'connectorId'
    },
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

/// Descriptor for `DeprovisionDevice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deprovisionDeviceDescriptor = $convert.base64Decode(
    'ChFEZXByb3Zpc2lvbkRldmljZRJHCgxjb25uZWN0b3JfaWQYASABKAsyJC5rdXNpbnRhLmlvdC'
    '5pZGVudGl0eS52MS5Db25uZWN0b3JJZFILY29ubmVjdG9ySWQSKAoPbG9yYXdhbl9kZXZfZXVp'
    'GAIgASgJSABSDWxvcmF3YW5EZXZFdWlCDAoKaWRlbnRpZmllcg==');

@$core.Deprecated('Use listProvisionedDevicesDescriptor instead')
const ListProvisionedDevices$json = {
  '1': 'ListProvisionedDevices',
};

/// Descriptor for `ListProvisionedDevices`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listProvisionedDevicesDescriptor =
    $convert.base64Decode('ChZMaXN0UHJvdmlzaW9uZWREZXZpY2Vz');

@$core.Deprecated('Use provisionedDeviceDescriptor instead')
const ProvisionedDevice$json = {
  '1': 'ProvisionedDevice',
  '2': [
    {
      '1': 'connector_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.ConnectorId',
      '10': 'connectorId'
    },
    {'1': 'model_id', '3': 3, '4': 1, '5': 9, '10': 'modelId'},
    {
      '1': 'initial_space_id',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'initialSpaceId'
    },
    {
      '1': 'ownership',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.common.v1.DeviceOwnershipType',
      '10': 'ownership'
    },
    {
      '1': 'provisioned_at',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'provisionedAt'
    },
    {
      '1': 'lorawan_dev_eui',
      '3': 7,
      '4': 1,
      '5': 9,
      '9': 0,
      '10': 'lorawanDevEui'
    },
  ],
  '8': [
    {'1': 'identifier'},
  ],
  '9': [
    {'1': 2, '2': 3},
  ],
  '10': ['device_id'],
};

/// Descriptor for `ProvisionedDevice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List provisionedDeviceDescriptor = $convert.base64Decode(
    'ChFQcm92aXNpb25lZERldmljZRJHCgxjb25uZWN0b3JfaWQYASABKAsyJC5rdXNpbnRhLmlvdC'
    '5pZGVudGl0eS52MS5Db25uZWN0b3JJZFILY29ubmVjdG9ySWQSGQoIbW9kZWxfaWQYAyABKAlS'
    'B21vZGVsSWQSSgoQaW5pdGlhbF9zcGFjZV9pZBgEIAEoCzIgLmt1c2ludGEuaW90LmlkZW50aX'
    'R5LnYxLlNwYWNlSWRSDmluaXRpYWxTcGFjZUlkEkgKCW93bmVyc2hpcBgFIAEoDjIqLmt1c2lu'
    'dGEuaW90LmNvbW1vbi52MS5EZXZpY2VPd25lcnNoaXBUeXBlUglvd25lcnNoaXASQQoOcHJvdm'
    'lzaW9uZWRfYXQYBiABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUg1wcm92aXNpb25l'
    'ZEF0EigKD2xvcmF3YW5fZGV2X2V1aRgHIAEoCUgAUg1sb3Jhd2FuRGV2RXVpQgwKCmlkZW50aW'
    'ZpZXJKBAgCEANSCWRldmljZV9pZA==');

@$core.Deprecated('Use provisionedDevicesDescriptor instead')
const ProvisionedDevices$json = {
  '1': 'ProvisionedDevices',
  '2': [
    {
      '1': 'devices',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ProvisionedDevice',
      '10': 'devices'
    },
  ],
};

/// Descriptor for `ProvisionedDevices`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List provisionedDevicesDescriptor = $convert.base64Decode(
    'ChJQcm92aXNpb25lZERldmljZXMSQgoHZGV2aWNlcxgBIAMoCzIoLmt1c2ludGEuaW90LndlYn'
    'J0Yy52MS5Qcm92aXNpb25lZERldmljZVIHZGV2aWNlcw==');

@$core.Deprecated('Use listSpacesDescriptor instead')
const ListSpaces$json = {
  '1': 'ListSpaces',
  '2': [
    {
      '1': 'root_space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'rootSpaceId'
    },
  ],
};

/// Descriptor for `ListSpaces`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listSpacesDescriptor = $convert.base64Decode(
    'CgpMaXN0U3BhY2VzEkQKDXJvb3Rfc3BhY2VfaWQYASABKAsyIC5rdXNpbnRhLmlvdC5pZGVudG'
    'l0eS52MS5TcGFjZUlkUgtyb290U3BhY2VJZA==');

@$core.Deprecated('Use spaceTreeDescriptor instead')
const SpaceTree$json = {
  '1': 'SpaceTree',
  '2': [
    {
      '1': 'spaces',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.space.v1.Space',
      '10': 'spaces'
    },
  ],
};

/// Descriptor for `SpaceTree`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List spaceTreeDescriptor = $convert.base64Decode(
    'CglTcGFjZVRyZWUSMwoGc3BhY2VzGAEgAygLMhsua3VzaW50YS5pb3Quc3BhY2UudjEuU3BhY2'
    'VSBnNwYWNlcw==');

@$core.Deprecated('Use managementAckDescriptor instead')
const ManagementAck$json = {
  '1': 'ManagementAck',
};

/// Descriptor for `ManagementAck`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List managementAckDescriptor =
    $convert.base64Decode('Cg1NYW5hZ2VtZW50QWNr');

@$core.Deprecated('Use createDeviceLinkDescriptor instead')
const CreateDeviceLink$json = {
  '1': 'CreateDeviceLink',
  '2': [
    {
      '1': 'sender',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'sender'
    },
    {
      '1': 'receiver',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'receiver'
    },
    {
      '1': 'function',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.link.v1.LinkFunction',
      '10': 'function'
    },
    {
      '1': 'mode',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.link.v1.LinkMode',
      '10': 'mode'
    },
    {
      '1': 'settings',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.link.v1.LinkSettings',
      '10': 'settings'
    },
  ],
};

/// Descriptor for `CreateDeviceLink`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List createDeviceLinkDescriptor = $convert.base64Decode(
    'ChBDcmVhdGVEZXZpY2VMaW5rEjkKBnNlbmRlchgBIAEoCzIhLmt1c2ludGEuaW90LmlkZW50aX'
    'R5LnYxLkRldmljZUlkUgZzZW5kZXISPQoIcmVjZWl2ZXIYAiABKAsyIS5rdXNpbnRhLmlvdC5p'
    'ZGVudGl0eS52MS5EZXZpY2VJZFIIcmVjZWl2ZXISPQoIZnVuY3Rpb24YAyABKA4yIS5rdXNpbn'
    'RhLmlvdC5saW5rLnYxLkxpbmtGdW5jdGlvblIIZnVuY3Rpb24SMQoEbW9kZRgEIAEoDjIdLmt1'
    'c2ludGEuaW90LmxpbmsudjEuTGlua01vZGVSBG1vZGUSPQoIc2V0dGluZ3MYBSABKAsyIS5rdX'
    'NpbnRhLmlvdC5saW5rLnYxLkxpbmtTZXR0aW5nc1IIc2V0dGluZ3M=');

@$core.Deprecated('Use removeDeviceLinkDescriptor instead')
const RemoveDeviceLink$json = {
  '1': 'RemoveDeviceLink',
  '2': [
    {'1': 'link_id', '3': 1, '4': 1, '5': 9, '10': 'linkId'},
  ],
};

/// Descriptor for `RemoveDeviceLink`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeDeviceLinkDescriptor = $convert.base64Decode(
    'ChBSZW1vdmVEZXZpY2VMaW5rEhcKB2xpbmtfaWQYASABKAlSBmxpbmtJZA==');

@$core.Deprecated('Use updateDeviceLinkDescriptor instead')
const UpdateDeviceLink$json = {
  '1': 'UpdateDeviceLink',
  '2': [
    {'1': 'link_id', '3': 1, '4': 1, '5': 9, '10': 'linkId'},
    {
      '1': 'settings',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.link.v1.LinkSettings',
      '10': 'settings'
    },
  ],
};

/// Descriptor for `UpdateDeviceLink`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List updateDeviceLinkDescriptor = $convert.base64Decode(
    'ChBVcGRhdGVEZXZpY2VMaW5rEhcKB2xpbmtfaWQYASABKAlSBmxpbmtJZBI9CghzZXR0aW5ncx'
    'gCIAEoCzIhLmt1c2ludGEuaW90LmxpbmsudjEuTGlua1NldHRpbmdzUghzZXR0aW5ncw==');

@$core.Deprecated('Use listDeviceLinksDescriptor instead')
const ListDeviceLinks$json = {
  '1': 'ListDeviceLinks',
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

/// Descriptor for `ListDeviceLinks`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listDeviceLinksDescriptor = $convert.base64Decode(
    'Cg9MaXN0RGV2aWNlTGlua3MSPgoJZGV2aWNlX2lkGAEgASgLMiEua3VzaW50YS5pb3QuaWRlbn'
    'RpdHkudjEuRGV2aWNlSWRSCGRldmljZUlk');

@$core.Deprecated('Use setRoomTargetDescriptor instead')
const SetRoomTarget$json = {
  '1': 'SetRoomTarget',
  '2': [
    {
      '1': 'room_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'roomId'
    },
    {
      '1': 'target_centidegrees',
      '3': 2,
      '4': 1,
      '5': 17,
      '9': 0,
      '10': 'targetCentidegrees',
      '17': true
    },
  ],
  '8': [
    {'1': '_target_centidegrees'},
  ],
};

/// Descriptor for `SetRoomTarget`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setRoomTargetDescriptor = $convert.base64Decode(
    'Cg1TZXRSb29tVGFyZ2V0EjkKB3Jvb21faWQYASABKAsyIC5rdXNpbnRhLmlvdC5pZGVudGl0eS'
    '52MS5TcGFjZUlkUgZyb29tSWQSNAoTdGFyZ2V0X2NlbnRpZGVncmVlcxgCIAEoEUgAUhJ0YXJn'
    'ZXRDZW50aWRlZ3JlZXOIAQFCFgoUX3RhcmdldF9jZW50aWRlZ3JlZXM=');

@$core.Deprecated('Use roomSensorsDescriptor instead')
const RoomSensors$json = {
  '1': 'RoomSensors',
  '2': [
    {
      '1': 'sensor_ids',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'sensorIds'
    },
  ],
};

/// Descriptor for `RoomSensors`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List roomSensorsDescriptor = $convert.base64Decode(
    'CgtSb29tU2Vuc29ycxJACgpzZW5zb3JfaWRzGAEgAygLMiEua3VzaW50YS5pb3QuaWRlbnRpdH'
    'kudjEuRGV2aWNlSWRSCXNlbnNvcklkcw==');

@$core.Deprecated('Use roomLimitsDescriptor instead')
const RoomLimits$json = {
  '1': 'RoomLimits',
  '2': [
    {
      '1': 'min_centidegrees',
      '3': 1,
      '4': 1,
      '5': 17,
      '9': 0,
      '10': 'minCentidegrees',
      '17': true
    },
    {
      '1': 'max_centidegrees',
      '3': 2,
      '4': 1,
      '5': 17,
      '9': 1,
      '10': 'maxCentidegrees',
      '17': true
    },
  ],
  '8': [
    {'1': '_min_centidegrees'},
    {'1': '_max_centidegrees'},
  ],
};

/// Descriptor for `RoomLimits`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List roomLimitsDescriptor = $convert.base64Decode(
    'CgpSb29tTGltaXRzEi4KEG1pbl9jZW50aWRlZ3JlZXMYASABKBFIAFIPbWluQ2VudGlkZWdyZW'
    'VziAEBEi4KEG1heF9jZW50aWRlZ3JlZXMYAiABKBFIAVIPbWF4Q2VudGlkZWdyZWVziAEBQhMK'
    'EV9taW5fY2VudGlkZWdyZWVzQhMKEV9tYXhfY2VudGlkZWdyZWVz');

@$core.Deprecated('Use roomLimitValueDescriptor instead')
const RoomLimitValue$json = {
  '1': 'RoomLimitValue',
  '2': [
    {
      '1': 'centidegrees',
      '3': 1,
      '4': 1,
      '5': 17,
      '9': 0,
      '10': 'centidegrees',
      '17': true
    },
  ],
  '8': [
    {'1': '_centidegrees'},
  ],
};

/// Descriptor for `RoomLimitValue`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List roomLimitValueDescriptor = $convert.base64Decode(
    'Cg5Sb29tTGltaXRWYWx1ZRInCgxjZW50aWRlZ3JlZXMYASABKBFIAFIMY2VudGlkZWdyZWVziA'
    'EBQg8KDV9jZW50aWRlZ3JlZXM=');

@$core.Deprecated('Use configureRoomClimateDescriptor instead')
const ConfigureRoomClimate$json = {
  '1': 'ConfigureRoomClimate',
  '2': [
    {
      '1': 'room_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'roomId'
    },
    {
      '1': 'limits',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RoomLimits',
      '10': 'limits'
    },
    {
      '1': 'sensors',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RoomSensors',
      '10': 'sensors'
    },
    {
      '1': 'lock_device_controls',
      '3': 4,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'lockDeviceControls',
      '17': true
    },
    {
      '1': 'away_min',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RoomLimitValue',
      '10': 'awayMin'
    },
    {
      '1': 'move_in_target',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RoomLimitValue',
      '10': 'moveInTarget'
    },
    {
      '1': 'accept_below_threshold',
      '3': 7,
      '4': 1,
      '5': 8,
      '10': 'acceptBelowThreshold'
    },
  ],
  '8': [
    {'1': '_lock_device_controls'},
  ],
};

/// Descriptor for `ConfigureRoomClimate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List configureRoomClimateDescriptor = $convert.base64Decode(
    'ChRDb25maWd1cmVSb29tQ2xpbWF0ZRI5Cgdyb29tX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaW'
    'RlbnRpdHkudjEuU3BhY2VJZFIGcm9vbUlkEjkKBmxpbWl0cxgCIAEoCzIhLmt1c2ludGEuaW90'
    'LndlYnJ0Yy52MS5Sb29tTGltaXRzUgZsaW1pdHMSPAoHc2Vuc29ycxgDIAEoCzIiLmt1c2ludG'
    'EuaW90LndlYnJ0Yy52MS5Sb29tU2Vuc29yc1IHc2Vuc29ycxI1ChRsb2NrX2RldmljZV9jb250'
    'cm9scxgEIAEoCEgAUhJsb2NrRGV2aWNlQ29udHJvbHOIAQESQAoIYXdheV9taW4YBSABKAsyJS'
    '5rdXNpbnRhLmlvdC53ZWJydGMudjEuUm9vbUxpbWl0VmFsdWVSB2F3YXlNaW4SSwoObW92ZV9p'
    'bl90YXJnZXQYBiABKAsyJS5rdXNpbnRhLmlvdC53ZWJydGMudjEuUm9vbUxpbWl0VmFsdWVSDG'
    '1vdmVJblRhcmdldBI0ChZhY2NlcHRfYmVsb3dfdGhyZXNob2xkGAcgASgIUhRhY2NlcHRCZWxv'
    'd1RocmVzaG9sZEIXChVfbG9ja19kZXZpY2VfY29udHJvbHM=');

@$core.Deprecated('Use setInnerRoomLimitsDescriptor instead')
const SetInnerRoomLimits$json = {
  '1': 'SetInnerRoomLimits',
  '2': [
    {
      '1': 'room_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'roomId'
    },
    {
      '1': 'limits',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.InnerRoomLimits',
      '10': 'limits'
    },
  ],
};

/// Descriptor for `SetInnerRoomLimits`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setInnerRoomLimitsDescriptor = $convert.base64Decode(
    'ChJTZXRJbm5lclJvb21MaW1pdHMSOQoHcm9vbV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW'
    '50aXR5LnYxLlNwYWNlSWRSBnJvb21JZBI/CgZsaW1pdHMYAiABKAsyJy5rdXNpbnRhLmlvdC5j'
    'bGltYXRlLnYxLklubmVyUm9vbUxpbWl0c1IGbGltaXRz');

@$core.Deprecated('Use setResidentSensorsDescriptor instead')
const SetResidentSensors$json = {
  '1': 'SetResidentSensors',
  '2': [
    {
      '1': 'room_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'roomId'
    },
    {
      '1': 'sensors',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RoomSensors',
      '10': 'sensors'
    },
  ],
};

/// Descriptor for `SetResidentSensors`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setResidentSensorsDescriptor = $convert.base64Decode(
    'ChJTZXRSZXNpZGVudFNlbnNvcnMSOQoHcm9vbV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW'
    '50aXR5LnYxLlNwYWNlSWRSBnJvb21JZBI8CgdzZW5zb3JzGAIgASgLMiIua3VzaW50YS5pb3Qu'
    'd2VicnRjLnYxLlJvb21TZW5zb3JzUgdzZW5zb3Jz');

@$core.Deprecated('Use setComfortPreferenceDescriptor instead')
const SetComfortPreference$json = {
  '1': 'SetComfortPreference',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'preference',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.ComfortPreference',
      '10': 'preference'
    },
  ],
};

/// Descriptor for `SetComfortPreference`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setComfortPreferenceDescriptor = $convert.base64Decode(
    'ChRTZXRDb21mb3J0UHJlZmVyZW5jZRI7CghzcGFjZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90Lm'
    'lkZW50aXR5LnYxLlNwYWNlSWRSB3NwYWNlSWQSSQoKcHJlZmVyZW5jZRgCIAEoCzIpLmt1c2lu'
    'dGEuaW90LmNsaW1hdGUudjEuQ29tZm9ydFByZWZlcmVuY2VSCnByZWZlcmVuY2U=');

@$core.Deprecated('Use setClimateModeDescriptor instead')
const SetClimateMode$json = {
  '1': 'SetClimateMode',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.ClimateModeKind',
      '10': 'kind'
    },
    {
      '1': 'setback_centidegrees',
      '3': 3,
      '4': 1,
      '5': 17,
      '9': 0,
      '10': 'setbackCentidegrees',
      '17': true
    },
    {
      '1': 'starts_at',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startsAt'
    },
    {
      '1': 'ends_at',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'endsAt'
    },
  ],
  '8': [
    {'1': '_setback_centidegrees'},
  ],
};

/// Descriptor for `SetClimateMode`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setClimateModeDescriptor = $convert.base64Decode(
    'Cg5TZXRDbGltYXRlTW9kZRI7CghzcGFjZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW50aX'
    'R5LnYxLlNwYWNlSWRSB3NwYWNlSWQSOwoEa2luZBgCIAEoDjInLmt1c2ludGEuaW90LmNsaW1h'
    'dGUudjEuQ2xpbWF0ZU1vZGVLaW5kUgRraW5kEjYKFHNldGJhY2tfY2VudGlkZWdyZWVzGAMgAS'
    'gRSABSE3NldGJhY2tDZW50aWRlZ3JlZXOIAQESNwoJc3RhcnRzX2F0GAQgASgLMhouZ29vZ2xl'
    'LnByb3RvYnVmLlRpbWVzdGFtcFIIc3RhcnRzQXQSMwoHZW5kc19hdBgFIAEoCzIaLmdvb2dsZS'
    '5wcm90b2J1Zi5UaW1lc3RhbXBSBmVuZHNBdEIXChVfc2V0YmFja19jZW50aWRlZ3JlZXM=');

@$core.Deprecated('Use listRoomClimatesDescriptor instead')
const ListRoomClimates$json = {
  '1': 'ListRoomClimates',
  '2': [
    {
      '1': 'root_space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'rootSpaceId'
    },
  ],
};

/// Descriptor for `ListRoomClimates`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listRoomClimatesDescriptor = $convert.base64Decode(
    'ChBMaXN0Um9vbUNsaW1hdGVzEkQKDXJvb3Rfc3BhY2VfaWQYASABKAsyIC5rdXNpbnRhLmlvdC'
    '5pZGVudGl0eS52MS5TcGFjZUlkUgtyb290U3BhY2VJZA==');

@$core.Deprecated('Use getRoomHistoryDescriptor instead')
const GetRoomHistory$json = {
  '1': 'GetRoomHistory',
  '2': [
    {
      '1': 'room_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'roomId'
    },
    {
      '1': 'from_time',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'fromTime'
    },
    {
      '1': 'to_time',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'toTime'
    },
    {
      '1': 'resolution',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.RoomHistoryResolution',
      '10': 'resolution'
    },
  ],
};

/// Descriptor for `GetRoomHistory`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getRoomHistoryDescriptor = $convert.base64Decode(
    'Cg5HZXRSb29tSGlzdG9yeRI5Cgdyb29tX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaWRlbnRpdH'
    'kudjEuU3BhY2VJZFIGcm9vbUlkEjcKCWZyb21fdGltZRgCIAEoCzIaLmdvb2dsZS5wcm90b2J1'
    'Zi5UaW1lc3RhbXBSCGZyb21UaW1lEjMKB3RvX3RpbWUYAyABKAsyGi5nb29nbGUucHJvdG9idW'
    'YuVGltZXN0YW1wUgZ0b1RpbWUSTQoKcmVzb2x1dGlvbhgEIAEoDjItLmt1c2ludGEuaW90LmNs'
    'aW1hdGUudjEuUm9vbUhpc3RvcnlSZXNvbHV0aW9uUgpyZXNvbHV0aW9u');

@$core.Deprecated('Use getRoomReasonSummaryDescriptor instead')
const GetRoomReasonSummary$json = {
  '1': 'GetRoomReasonSummary',
  '2': [
    {
      '1': 'room_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'roomId'
    },
    {
      '1': 'period',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.ClimateSummaryPeriod',
      '10': 'period'
    },
    {
      '1': 'from_time',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'fromTime'
    },
    {
      '1': 'to_time',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'toTime'
    },
  ],
};

/// Descriptor for `GetRoomReasonSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getRoomReasonSummaryDescriptor = $convert.base64Decode(
    'ChRHZXRSb29tUmVhc29uU3VtbWFyeRI5Cgdyb29tX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaW'
    'RlbnRpdHkudjEuU3BhY2VJZFIGcm9vbUlkEkQKBnBlcmlvZBgCIAEoDjIsLmt1c2ludGEuaW90'
    'LmNsaW1hdGUudjEuQ2xpbWF0ZVN1bW1hcnlQZXJpb2RSBnBlcmlvZBI3Cglmcm9tX3RpbWUYAy'
    'ABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUghmcm9tVGltZRIzCgd0b190aW1lGAQg'
    'ASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIGdG9UaW1l');

@$core.Deprecated('Use getPlantHistoryDescriptor instead')
const GetPlantHistory$json = {
  '1': 'GetPlantHistory',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
    {
      '1': 'from_time',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'fromTime'
    },
    {
      '1': 'to_time',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'toTime'
    },
    {
      '1': 'resolution',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.RoomHistoryResolution',
      '10': 'resolution'
    },
  ],
};

/// Descriptor for `GetPlantHistory`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPlantHistoryDescriptor = $convert.base64Decode(
    'Cg9HZXRQbGFudEhpc3RvcnkSGQoIcGxhbnRfaWQYASABKAlSB3BsYW50SWQSNwoJZnJvbV90aW'
    '1lGAIgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIIZnJvbVRpbWUSMwoHdG9fdGlt'
    'ZRgDIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSBnRvVGltZRJNCgpyZXNvbHV0aW'
    '9uGAQgASgOMi0ua3VzaW50YS5pb3QuY2xpbWF0ZS52MS5Sb29tSGlzdG9yeVJlc29sdXRpb25S'
    'CnJlc29sdXRpb24=');

@$core.Deprecated('Use getBuildingPlanningDescriptor instead')
const GetBuildingPlanning$json = {
  '1': 'GetBuildingPlanning',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
  ],
};

/// Descriptor for `GetBuildingPlanning`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getBuildingPlanningDescriptor = $convert.base64Decode(
    'ChNHZXRCdWlsZGluZ1BsYW5uaW5nEjsKCHNwYWNlX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaW'
    'RlbnRpdHkudjEuU3BhY2VJZFIHc3BhY2VJZA==');

@$core.Deprecated('Use putBuildingPlanningDescriptor instead')
const PutBuildingPlanning$json = {
  '1': 'PutBuildingPlanning',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {'1': 'bidding_zone', '3': 2, '4': 1, '5': 9, '10': 'biddingZone'},
    {
      '1': 'forecast_cell',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.planning.v1.ForecastCell',
      '10': 'forecastCell'
    },
    {'1': 'inputs_off', '3': 4, '4': 1, '5': 8, '10': 'inputsOff'},
  ],
};

/// Descriptor for `PutBuildingPlanning`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List putBuildingPlanningDescriptor = $convert.base64Decode(
    'ChNQdXRCdWlsZGluZ1BsYW5uaW5nEjsKCHNwYWNlX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaW'
    'RlbnRpdHkudjEuU3BhY2VJZFIHc3BhY2VJZBIhCgxiaWRkaW5nX3pvbmUYAiABKAlSC2JpZGRp'
    'bmdab25lEkoKDWZvcmVjYXN0X2NlbGwYAyABKAsyJS5rdXNpbnRhLmlvdC5wbGFubmluZy52MS'
    '5Gb3JlY2FzdENlbGxSDGZvcmVjYXN0Q2VsbBIdCgppbnB1dHNfb2ZmGAQgASgIUglpbnB1dHNP'
    'ZmY=');

@$core.Deprecated('Use buildingPlanningDescriptor instead')
const BuildingPlanning$json = {
  '1': 'BuildingPlanning',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {'1': 'bidding_zone', '3': 2, '4': 1, '5': 9, '10': 'biddingZone'},
    {
      '1': 'forecast_cell',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.planning.v1.ForecastCell',
      '10': 'forecastCell'
    },
    {'1': 'inputs_off', '3': 4, '4': 1, '5': 8, '10': 'inputsOff'},
    {
      '1': 'prices_through',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'pricesThrough'
    },
    {
      '1': 'forecast_issued_at',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'forecastIssuedAt'
    },
    {'1': 'stale', '3': 7, '4': 1, '5': 8, '10': 'stale'},
  ],
};

/// Descriptor for `BuildingPlanning`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List buildingPlanningDescriptor = $convert.base64Decode(
    'ChBCdWlsZGluZ1BsYW5uaW5nEjsKCHNwYWNlX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaWRlbn'
    'RpdHkudjEuU3BhY2VJZFIHc3BhY2VJZBIhCgxiaWRkaW5nX3pvbmUYAiABKAlSC2JpZGRpbmda'
    'b25lEkoKDWZvcmVjYXN0X2NlbGwYAyABKAsyJS5rdXNpbnRhLmlvdC5wbGFubmluZy52MS5Gb3'
    'JlY2FzdENlbGxSDGZvcmVjYXN0Q2VsbBIdCgppbnB1dHNfb2ZmGAQgASgIUglpbnB1dHNPZmYS'
    'QQoOcHJpY2VzX3Rocm91Z2gYBSABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUg1wcm'
    'ljZXNUaHJvdWdoEkgKEmZvcmVjYXN0X2lzc3VlZF9hdBgGIAEoCzIaLmdvb2dsZS5wcm90b2J1'
    'Zi5UaW1lc3RhbXBSEGZvcmVjYXN0SXNzdWVkQXQSFAoFc3RhbGUYByABKAhSBXN0YWxl');

@$core.Deprecated('Use getBuildingRoomLimitsDescriptor instead')
const GetBuildingRoomLimits$json = {
  '1': 'GetBuildingRoomLimits',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
  ],
};

/// Descriptor for `GetBuildingRoomLimits`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getBuildingRoomLimitsDescriptor = $convert.base64Decode(
    'ChVHZXRCdWlsZGluZ1Jvb21MaW1pdHMSOwoIc3BhY2VfaWQYASABKAsyIC5rdXNpbnRhLmlvdC'
    '5pZGVudGl0eS52MS5TcGFjZUlkUgdzcGFjZUlk');

@$core.Deprecated('Use setBuildingRoomLimitsDescriptor instead')
const SetBuildingRoomLimits$json = {
  '1': 'SetBuildingRoomLimits',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.webrtc.v1.BuildingRoomKind',
      '10': 'kind'
    },
    {
      '1': 'limits',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RoomLimits',
      '10': 'limits'
    },
    {
      '1': 'accept_below_threshold',
      '3': 4,
      '4': 1,
      '5': 8,
      '10': 'acceptBelowThreshold'
    },
    {'1': 'apply_to_rooms', '3': 5, '4': 1, '5': 8, '10': 'applyToRooms'},
  ],
};

/// Descriptor for `SetBuildingRoomLimits`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setBuildingRoomLimitsDescriptor = $convert.base64Decode(
    'ChVTZXRCdWlsZGluZ1Jvb21MaW1pdHMSOwoIc3BhY2VfaWQYASABKAsyIC5rdXNpbnRhLmlvdC'
    '5pZGVudGl0eS52MS5TcGFjZUlkUgdzcGFjZUlkEjsKBGtpbmQYAiABKA4yJy5rdXNpbnRhLmlv'
    'dC53ZWJydGMudjEuQnVpbGRpbmdSb29tS2luZFIEa2luZBI5CgZsaW1pdHMYAyABKAsyIS5rdX'
    'NpbnRhLmlvdC53ZWJydGMudjEuUm9vbUxpbWl0c1IGbGltaXRzEjQKFmFjY2VwdF9iZWxvd190'
    'aHJlc2hvbGQYBCABKAhSFGFjY2VwdEJlbG93VGhyZXNob2xkEiQKDmFwcGx5X3RvX3Jvb21zGA'
    'UgASgIUgxhcHBseVRvUm9vbXM=');

@$core.Deprecated('Use buildingRoomLimitsDescriptor instead')
const BuildingRoomLimits$json = {
  '1': 'BuildingRoomLimits',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'homes',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.BuildingLimits',
      '10': 'homes'
    },
    {
      '1': 'common_areas',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.BuildingLimits',
      '10': 'commonAreas'
    },
    {
      '1': 'rooms_applied',
      '3': 4,
      '4': 1,
      '5': 13,
      '9': 0,
      '10': 'roomsApplied',
      '17': true
    },
  ],
  '8': [
    {'1': '_rooms_applied'},
  ],
};

/// Descriptor for `BuildingRoomLimits`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List buildingRoomLimitsDescriptor = $convert.base64Decode(
    'ChJCdWlsZGluZ1Jvb21MaW1pdHMSOwoIc3BhY2VfaWQYASABKAsyIC5rdXNpbnRhLmlvdC5pZG'
    'VudGl0eS52MS5TcGFjZUlkUgdzcGFjZUlkEjwKBWhvbWVzGAIgASgLMiYua3VzaW50YS5pb3Qu'
    'Y2xpbWF0ZS52MS5CdWlsZGluZ0xpbWl0c1IFaG9tZXMSSQoMY29tbW9uX2FyZWFzGAMgASgLMi'
    'Yua3VzaW50YS5pb3QuY2xpbWF0ZS52MS5CdWlsZGluZ0xpbWl0c1ILY29tbW9uQXJlYXMSKAoN'
    'cm9vbXNfYXBwbGllZBgEIAEoDUgAUgxyb29tc0FwcGxpZWSIAQFCEAoOX3Jvb21zX2FwcGxpZW'
    'Q=');

@$core.Deprecated('Use getDayAheadPricesDescriptor instead')
const GetDayAheadPrices$json = {
  '1': 'GetDayAheadPrices',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'from_time',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'fromTime'
    },
    {
      '1': 'to_time',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'toTime'
    },
  ],
};

/// Descriptor for `GetDayAheadPrices`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getDayAheadPricesDescriptor = $convert.base64Decode(
    'ChFHZXREYXlBaGVhZFByaWNlcxI7CghzcGFjZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW'
    '50aXR5LnYxLlNwYWNlSWRSB3NwYWNlSWQSNwoJZnJvbV90aW1lGAIgASgLMhouZ29vZ2xlLnBy'
    'b3RvYnVmLlRpbWVzdGFtcFIIZnJvbVRpbWUSMwoHdG9fdGltZRgDIAEoCzIaLmdvb2dsZS5wcm'
    '90b2J1Zi5UaW1lc3RhbXBSBnRvVGltZQ==');

@$core.Deprecated('Use dayAheadPricesDescriptor instead')
const DayAheadPrices$json = {
  '1': 'DayAheadPrices',
  '2': [
    {'1': 'bidding_zone', '3': 1, '4': 1, '5': 9, '10': 'biddingZone'},
    {
      '1': 'prices',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.planning.v1.PriceInterval',
      '10': 'prices'
    },
    {
      '1': 'exchange_rates',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.planning.v1.ExchangeRate',
      '10': 'exchangeRates'
    },
  ],
};

/// Descriptor for `DayAheadPrices`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List dayAheadPricesDescriptor = $convert.base64Decode(
    'Cg5EYXlBaGVhZFByaWNlcxIhCgxiaWRkaW5nX3pvbmUYASABKAlSC2JpZGRpbmdab25lEj4KBn'
    'ByaWNlcxgCIAMoCzImLmt1c2ludGEuaW90LnBsYW5uaW5nLnYxLlByaWNlSW50ZXJ2YWxSBnBy'
    'aWNlcxJMCg5leGNoYW5nZV9yYXRlcxgDIAMoCzIlLmt1c2ludGEuaW90LnBsYW5uaW5nLnYxLk'
    'V4Y2hhbmdlUmF0ZVINZXhjaGFuZ2VSYXRlcw==');

@$core.Deprecated('Use getSpaceAddressDescriptor instead')
const GetSpaceAddress$json = {
  '1': 'GetSpaceAddress',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
  ],
};

/// Descriptor for `GetSpaceAddress`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSpaceAddressDescriptor = $convert.base64Decode(
    'Cg9HZXRTcGFjZUFkZHJlc3MSOwoIc3BhY2VfaWQYASABKAsyIC5rdXNpbnRhLmlvdC5pZGVudG'
    'l0eS52MS5TcGFjZUlkUgdzcGFjZUlk');

@$core.Deprecated('Use putSpaceAddressDescriptor instead')
const PutSpaceAddress$json = {
  '1': 'PutSpaceAddress',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'address',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.PostalAddress',
      '10': 'address'
    },
  ],
};

/// Descriptor for `PutSpaceAddress`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List putSpaceAddressDescriptor = $convert.base64Decode(
    'Cg9QdXRTcGFjZUFkZHJlc3MSOwoIc3BhY2VfaWQYASABKAsyIC5rdXNpbnRhLmlvdC5pZGVudG'
    'l0eS52MS5TcGFjZUlkUgdzcGFjZUlkEj4KB2FkZHJlc3MYAiABKAsyJC5rdXNpbnRhLmlvdC53'
    'ZWJydGMudjEuUG9zdGFsQWRkcmVzc1IHYWRkcmVzcw==');

@$core.Deprecated('Use postalAddressDescriptor instead')
const PostalAddress$json = {
  '1': 'PostalAddress',
  '2': [
    {'1': 'street', '3': 1, '4': 1, '5': 9, '10': 'street'},
    {'1': 'postal_code', '3': 2, '4': 1, '5': 9, '10': 'postalCode'},
    {'1': 'town', '3': 3, '4': 1, '5': 9, '10': 'town'},
    {'1': 'country', '3': 4, '4': 1, '5': 9, '10': 'country'},
  ],
};

/// Descriptor for `PostalAddress`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List postalAddressDescriptor = $convert.base64Decode(
    'Cg1Qb3N0YWxBZGRyZXNzEhYKBnN0cmVldBgBIAEoCVIGc3RyZWV0Eh8KC3Bvc3RhbF9jb2RlGA'
    'IgASgJUgpwb3N0YWxDb2RlEhIKBHRvd24YAyABKAlSBHRvd24SGAoHY291bnRyeRgEIAEoCVIH'
    'Y291bnRyeQ==');

@$core.Deprecated('Use spaceAddressDescriptor instead')
const SpaceAddress$json = {
  '1': 'SpaceAddress',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'address',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.PostalAddress',
      '10': 'address'
    },
  ],
};

/// Descriptor for `SpaceAddress`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List spaceAddressDescriptor = $convert.base64Decode(
    'CgxTcGFjZUFkZHJlc3MSOwoIc3BhY2VfaWQYASABKAsyIC5rdXNpbnRhLmlvdC5pZGVudGl0eS'
    '52MS5TcGFjZUlkUgdzcGFjZUlkEj4KB2FkZHJlc3MYAiABKAsyJC5rdXNpbnRhLmlvdC53ZWJy'
    'dGMudjEuUG9zdGFsQWRkcmVzc1IHYWRkcmVzcw==');

@$core.Deprecated('Use privacyDisclosureDescriptor instead')
const PrivacyDisclosure$json = {
  '1': 'PrivacyDisclosure',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'service_parties',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ServiceParty',
      '10': 'serviceParties'
    },
    {
      '1': 'climate_summary_period',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.ClimateSummaryPeriod',
      '10': 'climateSummaryPeriod'
    },
    {
      '1': 'owner_organisation_name',
      '3': 6,
      '4': 1,
      '5': 9,
      '10': 'ownerOrganisationName'
    },
    {'1': 'names_withheld', '3': 7, '4': 1, '5': 8, '10': 'namesWithheld'},
    {
      '1': 'staff_appointments',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.StaffAppointment',
      '10': 'staffAppointments'
    },
    {
      '1': 'commissioning_grants',
      '3': 9,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.CommissioningGrantRecord',
      '10': 'commissioningGrants'
    },
    {
      '1': 'building_electricity',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.BuildingElectricityDisclosure',
      '10': 'buildingElectricity'
    },
  ],
  '9': [
    {'1': 2, '2': 4},
  ],
};

/// Descriptor for `PrivacyDisclosure`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List privacyDisclosureDescriptor = $convert.base64Decode(
    'ChFQcml2YWN5RGlzY2xvc3VyZRI7CghzcGFjZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW'
    '50aXR5LnYxLlNwYWNlSWRSB3NwYWNlSWQSTAoPc2VydmljZV9wYXJ0aWVzGAUgAygLMiMua3Vz'
    'aW50YS5pb3Qud2VicnRjLnYxLlNlcnZpY2VQYXJ0eVIOc2VydmljZVBhcnRpZXMSYgoWY2xpbW'
    'F0ZV9zdW1tYXJ5X3BlcmlvZBgEIAEoDjIsLmt1c2ludGEuaW90LmNsaW1hdGUudjEuQ2xpbWF0'
    'ZVN1bW1hcnlQZXJpb2RSFGNsaW1hdGVTdW1tYXJ5UGVyaW9kEjYKF293bmVyX29yZ2FuaXNhdG'
    'lvbl9uYW1lGAYgASgJUhVvd25lck9yZ2FuaXNhdGlvbk5hbWUSJQoObmFtZXNfd2l0aGhlbGQY'
    'ByABKAhSDW5hbWVzV2l0aGhlbGQSVgoSc3RhZmZfYXBwb2ludG1lbnRzGAggAygLMicua3VzaW'
    '50YS5pb3Qud2VicnRjLnYxLlN0YWZmQXBwb2ludG1lbnRSEXN0YWZmQXBwb2ludG1lbnRzEmkK'
    'FGNvbW1pc3Npb25pbmdfZ3JhbnRzGAkgAygLMjYua3VzaW50YS5pb3QuY29tbWlzc2lvbmluZy'
    '52MS5Db21taXNzaW9uaW5nR3JhbnRSZWNvcmRSE2NvbW1pc3Npb25pbmdHcmFudHMSZwoUYnVp'
    'bGRpbmdfZWxlY3RyaWNpdHkYCiADKAsyNC5rdXNpbnRhLmlvdC53ZWJydGMudjEuQnVpbGRpbm'
    'dFbGVjdHJpY2l0eURpc2Nsb3N1cmVSE2J1aWxkaW5nRWxlY3RyaWNpdHlKBAgCEAQ=');

@$core.Deprecated('Use buildingElectricityDisclosureDescriptor instead')
const BuildingElectricityDisclosure$json = {
  '1': 'BuildingElectricityDisclosure',
  '2': [
    {'1': 'common_area', '3': 1, '4': 1, '5': 8, '10': 'commonArea'},
    {
      '1': 'includes_homes',
      '3': 2,
      '4': 1,
      '5': 8,
      '9': 0,
      '10': 'includesHomes',
      '17': true
    },
    {
      '1': 'finest_resolution',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.heating.v1.ElectricityResolution',
      '10': 'finestResolution'
    },
    {'1': 'live_given', '3': 4, '4': 1, '5': 8, '10': 'liveGiven'},
  ],
  '8': [
    {'1': '_includes_homes'},
  ],
};

/// Descriptor for `BuildingElectricityDisclosure`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List buildingElectricityDisclosureDescriptor = $convert.base64Decode(
    'Ch1CdWlsZGluZ0VsZWN0cmljaXR5RGlzY2xvc3VyZRIfCgtjb21tb25fYXJlYRgBIAEoCFIKY2'
    '9tbW9uQXJlYRIqCg5pbmNsdWRlc19ob21lcxgCIAEoCEgAUg1pbmNsdWRlc0hvbWVziAEBEloK'
    'EWZpbmVzdF9yZXNvbHV0aW9uGAMgASgOMi0ua3VzaW50YS5pb3QuaGVhdGluZy52MS5FbGVjdH'
    'JpY2l0eVJlc29sdXRpb25SEGZpbmVzdFJlc29sdXRpb24SHQoKbGl2ZV9naXZlbhgEIAEoCFIJ'
    'bGl2ZUdpdmVuQhEKD19pbmNsdWRlc19ob21lcw==');

@$core.Deprecated('Use servicePartyDescriptor instead')
const ServiceParty$json = {
  '1': 'ServiceParty',
  '2': [
    {
      '1': 'role',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.access.v1.Role',
      '10': 'role'
    },
    {
      '1': 'signals',
      '3': 2,
      '4': 3,
      '5': 14,
      '6': '.kusinta.iot.access.v1.ServiceSignal',
      '10': 'signals'
    },
    {'1': 'names', '3': 3, '4': 3, '5': 9, '10': 'names'},
  ],
};

/// Descriptor for `ServiceParty`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List servicePartyDescriptor = $convert.base64Decode(
    'CgxTZXJ2aWNlUGFydHkSLwoEcm9sZRgBIAEoDjIbLmt1c2ludGEuaW90LmFjY2Vzcy52MS5Sb2'
    'xlUgRyb2xlEj4KB3NpZ25hbHMYAiADKA4yJC5rdXNpbnRhLmlvdC5hY2Nlc3MudjEuU2Vydmlj'
    'ZVNpZ25hbFIHc2lnbmFscxIUCgVuYW1lcxgDIAMoCVIFbmFtZXM=');

@$core.Deprecated('Use getPrivacyDisclosureDescriptor instead')
const GetPrivacyDisclosure$json = {
  '1': 'GetPrivacyDisclosure',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
  ],
};

/// Descriptor for `GetPrivacyDisclosure`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getPrivacyDisclosureDescriptor = $convert.base64Decode(
    'ChRHZXRQcml2YWN5RGlzY2xvc3VyZRI7CghzcGFjZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90Lm'
    'lkZW50aXR5LnYxLlNwYWNlSWRSB3NwYWNlSWQ=');

@$core.Deprecated('Use getApartmentClimateSummaryDescriptor instead')
const GetApartmentClimateSummary$json = {
  '1': 'GetApartmentClimateSummary',
  '2': [
    {
      '1': 'apartment_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'apartmentId'
    },
    {
      '1': 'period',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.ClimateSummaryPeriod',
      '10': 'period'
    },
    {
      '1': 'from_time',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'fromTime'
    },
    {
      '1': 'to_time',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'toTime'
    },
  ],
};

/// Descriptor for `GetApartmentClimateSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getApartmentClimateSummaryDescriptor = $convert.base64Decode(
    'ChpHZXRBcGFydG1lbnRDbGltYXRlU3VtbWFyeRJDCgxhcGFydG1lbnRfaWQYASABKAsyIC5rdX'
    'NpbnRhLmlvdC5pZGVudGl0eS52MS5TcGFjZUlkUgthcGFydG1lbnRJZBJECgZwZXJpb2QYAiAB'
    'KA4yLC5rdXNpbnRhLmlvdC5jbGltYXRlLnYxLkNsaW1hdGVTdW1tYXJ5UGVyaW9kUgZwZXJpb2'
    'QSNwoJZnJvbV90aW1lGAMgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIIZnJvbVRp'
    'bWUSMwoHdG9fdGltZRgEIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSBnRvVGltZQ'
    '==');

@$core.Deprecated('Use reconnectConnectorDescriptor instead')
const ReconnectConnector$json = {
  '1': 'ReconnectConnector',
  '2': [
    {
      '1': 'connector_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.ConnectorId',
      '10': 'connectorId'
    },
  ],
};

/// Descriptor for `ReconnectConnector`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reconnectConnectorDescriptor = $convert.base64Decode(
    'ChJSZWNvbm5lY3RDb25uZWN0b3ISRwoMY29ubmVjdG9yX2lkGAEgASgLMiQua3VzaW50YS5pb3'
    'QuaWRlbnRpdHkudjEuQ29ubmVjdG9ySWRSC2Nvbm5lY3Rvcklk');

@$core.Deprecated('Use listHeatingDescriptor instead')
const ListHeating$json = {
  '1': 'ListHeating',
  '2': [
    {
      '1': 'root_space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'rootSpaceId'
    },
  ],
};

/// Descriptor for `ListHeating`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listHeatingDescriptor = $convert.base64Decode(
    'CgtMaXN0SGVhdGluZxJECg1yb290X3NwYWNlX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaWRlbn'
    'RpdHkudjEuU3BhY2VJZFILcm9vdFNwYWNlSWQ=');

@$core.Deprecated('Use putHeatingPlantDescriptor instead')
const PutHeatingPlant$json = {
  '1': 'PutHeatingPlant',
  '2': [
    {
      '1': 'plant',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.heating.v1.HeatingPlant',
      '10': 'plant'
    },
  ],
};

/// Descriptor for `PutHeatingPlant`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List putHeatingPlantDescriptor = $convert.base64Decode(
    'Cg9QdXRIZWF0aW5nUGxhbnQSOgoFcGxhbnQYASABKAsyJC5rdXNpbnRhLmlvdC5oZWF0aW5nLn'
    'YxLkhlYXRpbmdQbGFudFIFcGxhbnQ=');

@$core.Deprecated('Use putHeatingCircuitDescriptor instead')
const PutHeatingCircuit$json = {
  '1': 'PutHeatingCircuit',
  '2': [
    {
      '1': 'circuit',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.heating.v1.HeatingCircuit',
      '10': 'circuit'
    },
  ],
};

/// Descriptor for `PutHeatingCircuit`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List putHeatingCircuitDescriptor = $convert.base64Decode(
    'ChFQdXRIZWF0aW5nQ2lyY3VpdBJACgdjaXJjdWl0GAEgASgLMiYua3VzaW50YS5pb3QuaGVhdG'
    'luZy52MS5IZWF0aW5nQ2lyY3VpdFIHY2lyY3VpdA==');

@$core.Deprecated('Use putFloorZoneDescriptor instead')
const PutFloorZone$json = {
  '1': 'PutFloorZone',
  '2': [
    {
      '1': 'zone',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.heating.v1.FloorZone',
      '10': 'zone'
    },
  ],
};

/// Descriptor for `PutFloorZone`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List putFloorZoneDescriptor = $convert.base64Decode(
    'CgxQdXRGbG9vclpvbmUSNQoEem9uZRgBIAEoCzIhLmt1c2ludGEuaW90LmhlYXRpbmcudjEuRm'
    'xvb3Jab25lUgR6b25l');

@$core.Deprecated('Use putComfortLoadDescriptor instead')
const PutComfortLoad$json = {
  '1': 'PutComfortLoad',
  '2': [
    {
      '1': 'comfort_load',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.heating.v1.ComfortLoad',
      '10': 'comfortLoad'
    },
  ],
};

/// Descriptor for `PutComfortLoad`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List putComfortLoadDescriptor = $convert.base64Decode(
    'Cg5QdXRDb21mb3J0TG9hZBJGCgxjb21mb3J0X2xvYWQYASABKAsyIy5rdXNpbnRhLmlvdC5oZW'
    'F0aW5nLnYxLkNvbWZvcnRMb2FkUgtjb21mb3J0TG9hZA==');

@$core.Deprecated('Use putElectricityMeterDescriptor instead')
const PutElectricityMeter$json = {
  '1': 'PutElectricityMeter',
  '2': [
    {
      '1': 'meter',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.heating.v1.ElectricityMeter',
      '10': 'meter'
    },
  ],
};

/// Descriptor for `PutElectricityMeter`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List putElectricityMeterDescriptor = $convert.base64Decode(
    'ChNQdXRFbGVjdHJpY2l0eU1ldGVyEj4KBW1ldGVyGAEgASgLMigua3VzaW50YS5pb3QuaGVhdG'
    'luZy52MS5FbGVjdHJpY2l0eU1ldGVyUgVtZXRlcg==');

@$core.Deprecated('Use getSpaceElectricityDescriptor instead')
const GetSpaceElectricity$json = {
  '1': 'GetSpaceElectricity',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'from_time',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'fromTime'
    },
    {
      '1': 'to_time',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'toTime'
    },
    {
      '1': 'resolution',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.heating.v1.ElectricityResolution',
      '10': 'resolution'
    },
  ],
};

/// Descriptor for `GetSpaceElectricity`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getSpaceElectricityDescriptor = $convert.base64Decode(
    'ChNHZXRTcGFjZUVsZWN0cmljaXR5EjsKCHNwYWNlX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaW'
    'RlbnRpdHkudjEuU3BhY2VJZFIHc3BhY2VJZBI3Cglmcm9tX3RpbWUYAiABKAsyGi5nb29nbGUu'
    'cHJvdG9idWYuVGltZXN0YW1wUghmcm9tVGltZRIzCgd0b190aW1lGAMgASgLMhouZ29vZ2xlLn'
    'Byb3RvYnVmLlRpbWVzdGFtcFIGdG9UaW1lEk0KCnJlc29sdXRpb24YBCABKA4yLS5rdXNpbnRh'
    'LmlvdC5oZWF0aW5nLnYxLkVsZWN0cmljaXR5UmVzb2x1dGlvblIKcmVzb2x1dGlvbg==');

@$core.Deprecated('Use removeHeatingRecordDescriptor instead')
const RemoveHeatingRecord$json = {
  '1': 'RemoveHeatingRecord',
  '2': [
    {'1': 'id', '3': 1, '4': 1, '5': 9, '10': 'id'},
    {'1': 'revision', '3': 2, '4': 1, '5': 4, '10': 'revision'},
  ],
};

/// Descriptor for `RemoveHeatingRecord`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeHeatingRecordDescriptor = $convert.base64Decode(
    'ChNSZW1vdmVIZWF0aW5nUmVjb3JkEg4KAmlkGAEgASgJUgJpZBIaCghyZXZpc2lvbhgCIAEoBF'
    'IIcmV2aXNpb24=');

@$core.Deprecated('Use setComfortWindowsDescriptor instead')
const SetComfortWindows$json = {
  '1': 'SetComfortWindows',
  '2': [
    {'1': 'comfort_load_id', '3': 1, '4': 1, '5': 9, '10': 'comfortLoadId'},
    {
      '1': 'windows',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.heating.v1.ComfortWindow',
      '10': 'windows'
    },
    {
      '1': 'windows_revision',
      '3': 3,
      '4': 1,
      '5': 4,
      '9': 0,
      '10': 'windowsRevision',
      '17': true
    },
  ],
  '8': [
    {'1': '_windows_revision'},
  ],
};

/// Descriptor for `SetComfortWindows`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setComfortWindowsDescriptor = $convert.base64Decode(
    'ChFTZXRDb21mb3J0V2luZG93cxImCg9jb21mb3J0X2xvYWRfaWQYASABKAlSDWNvbWZvcnRMb2'
    'FkSWQSPwoHd2luZG93cxgCIAMoCzIlLmt1c2ludGEuaW90LmhlYXRpbmcudjEuQ29tZm9ydFdp'
    'bmRvd1IHd2luZG93cxIuChB3aW5kb3dzX3JldmlzaW9uGAMgASgESABSD3dpbmRvd3NSZXZpc2'
    'lvbogBAUITChFfd2luZG93c19yZXZpc2lvbg==');

@$core.Deprecated('Use setPriceRuleModeDescriptor instead')
const SetPriceRuleMode$json = {
  '1': 'SetPriceRuleMode',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
    {
      '1': 'rule',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.heating.v1.PriceRule',
      '10': 'rule'
    },
    {
      '1': 'mode',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.heating.v1.PriceRuleMode',
      '10': 'mode'
    },
    {
      '1': 'price_rules_revision',
      '3': 4,
      '4': 1,
      '5': 4,
      '9': 0,
      '10': 'priceRulesRevision',
      '17': true
    },
  ],
  '8': [
    {'1': '_price_rules_revision'},
  ],
};

/// Descriptor for `SetPriceRuleMode`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setPriceRuleModeDescriptor = $convert.base64Decode(
    'ChBTZXRQcmljZVJ1bGVNb2RlEhkKCHBsYW50X2lkGAEgASgJUgdwbGFudElkEjUKBHJ1bGUYAi'
    'ABKA4yIS5rdXNpbnRhLmlvdC5oZWF0aW5nLnYxLlByaWNlUnVsZVIEcnVsZRI5CgRtb2RlGAMg'
    'ASgOMiUua3VzaW50YS5pb3QuaGVhdGluZy52MS5QcmljZVJ1bGVNb2RlUgRtb2RlEjUKFHByaW'
    'NlX3J1bGVzX3JldmlzaW9uGAQgASgESABSEnByaWNlUnVsZXNSZXZpc2lvbogBAUIXChVfcHJp'
    'Y2VfcnVsZXNfcmV2aXNpb24=');

@$core.Deprecated('Use releaseHeatBlockDescriptor instead')
const ReleaseHeatBlock$json = {
  '1': 'ReleaseHeatBlock',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
    {'1': 'hold_off_minutes', '3': 2, '4': 1, '5': 13, '10': 'holdOffMinutes'},
    {
      '1': 'rule',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.heating.v1.PriceRule',
      '10': 'rule'
    },
  ],
};

/// Descriptor for `ReleaseHeatBlock`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List releaseHeatBlockDescriptor = $convert.base64Decode(
    'ChBSZWxlYXNlSGVhdEJsb2NrEhkKCHBsYW50X2lkGAEgASgJUgdwbGFudElkEigKEGhvbGRfb2'
    'ZmX21pbnV0ZXMYAiABKA1SDmhvbGRPZmZNaW51dGVzEjUKBHJ1bGUYAyABKA4yIS5rdXNpbnRh'
    'LmlvdC5oZWF0aW5nLnYxLlByaWNlUnVsZVIEcnVsZQ==');

@$core.Deprecated('Use listHeatBlockStatusDescriptor instead')
const ListHeatBlockStatus$json = {
  '1': 'ListHeatBlockStatus',
  '2': [
    {
      '1': 'root_space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'rootSpaceId'
    },
  ],
};

/// Descriptor for `ListHeatBlockStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listHeatBlockStatusDescriptor = $convert.base64Decode(
    'ChNMaXN0SGVhdEJsb2NrU3RhdHVzEkQKDXJvb3Rfc3BhY2VfaWQYASABKAsyIC5rdXNpbnRhLm'
    'lvdC5pZGVudGl0eS52MS5TcGFjZUlkUgtyb290U3BhY2VJZA==');

@$core.Deprecated('Use getHeatBlockHistoryDescriptor instead')
const GetHeatBlockHistory$json = {
  '1': 'GetHeatBlockHistory',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
    {
      '1': 'from_time',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'fromTime'
    },
    {
      '1': 'to_time',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'toTime'
    },
  ],
};

/// Descriptor for `GetHeatBlockHistory`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getHeatBlockHistoryDescriptor = $convert.base64Decode(
    'ChNHZXRIZWF0QmxvY2tIaXN0b3J5EhkKCHBsYW50X2lkGAEgASgJUgdwbGFudElkEjcKCWZyb2'
    '1fdGltZRgCIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCGZyb21UaW1lEjMKB3Rv'
    'X3RpbWUYAyABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgZ0b1RpbWU=');

@$core.Deprecated('Use getShadowSummaryDescriptor instead')
const GetShadowSummary$json = {
  '1': 'GetShadowSummary',
  '2': [
    {
      '1': 'home_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'homeId'
    },
    {
      '1': 'rule',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.heating.v1.PriceRule',
      '10': 'rule'
    },
    {'1': 'from_date', '3': 3, '4': 1, '5': 9, '10': 'fromDate'},
    {'1': 'to_date', '3': 4, '4': 1, '5': 9, '10': 'toDate'},
  ],
};

/// Descriptor for `GetShadowSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getShadowSummaryDescriptor = $convert.base64Decode(
    'ChBHZXRTaGFkb3dTdW1tYXJ5EjkKB2hvbWVfaWQYASABKAsyIC5rdXNpbnRhLmlvdC5pZGVudG'
    'l0eS52MS5TcGFjZUlkUgZob21lSWQSNQoEcnVsZRgCIAEoDjIhLmt1c2ludGEuaW90LmhlYXRp'
    'bmcudjEuUHJpY2VSdWxlUgRydWxlEhsKCWZyb21fZGF0ZRgDIAEoCVIIZnJvbURhdGUSFwoHdG'
    '9fZGF0ZRgEIAEoCVIGdG9EYXRl');

@$core.Deprecated('Use getEnergyPriceAdderDescriptor instead')
const GetEnergyPriceAdder$json = {
  '1': 'GetEnergyPriceAdder',
  '2': [
    {
      '1': 'payer',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.heating.v1.EnergyPricePayer',
      '10': 'payer'
    },
  ],
};

/// Descriptor for `GetEnergyPriceAdder`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getEnergyPriceAdderDescriptor = $convert.base64Decode(
    'ChNHZXRFbmVyZ3lQcmljZUFkZGVyEj4KBXBheWVyGAEgASgLMigua3VzaW50YS5pb3QuaGVhdG'
    'luZy52MS5FbmVyZ3lQcmljZVBheWVyUgVwYXllcg==');

@$core.Deprecated('Use setEnergyPriceAdderDescriptor instead')
const SetEnergyPriceAdder$json = {
  '1': 'SetEnergyPriceAdder',
  '2': [
    {
      '1': 'payer',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.heating.v1.EnergyPricePayer',
      '10': 'payer'
    },
    {
      '1': 'micro_per_kwh',
      '3': 2,
      '4': 1,
      '5': 13,
      '9': 0,
      '10': 'microPerKwh',
      '17': true
    },
    {'1': 'currency', '3': 3, '4': 1, '5': 9, '10': 'currency'},
  ],
  '8': [
    {'1': '_micro_per_kwh'},
  ],
};

/// Descriptor for `SetEnergyPriceAdder`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setEnergyPriceAdderDescriptor = $convert.base64Decode(
    'ChNTZXRFbmVyZ3lQcmljZUFkZGVyEj4KBXBheWVyGAEgASgLMigua3VzaW50YS5pb3QuaGVhdG'
    'luZy52MS5FbmVyZ3lQcmljZVBheWVyUgVwYXllchInCg1taWNyb19wZXJfa3doGAIgASgNSABS'
    'C21pY3JvUGVyS3doiAEBEhoKCGN1cnJlbmN5GAMgASgJUghjdXJyZW5jeUIQCg5fbWljcm9fcG'
    'VyX2t3aA==');

@$core.Deprecated('Use getHeatCurveViewDescriptor instead')
const GetHeatCurveView$json = {
  '1': 'GetHeatCurveView',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'plantId'},
    {
      '1': 'home_id',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '9': 0,
      '10': 'homeId'
    },
  ],
  '8': [
    {'1': 'subject'},
  ],
};

/// Descriptor for `GetHeatCurveView`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getHeatCurveViewDescriptor = $convert.base64Decode(
    'ChBHZXRIZWF0Q3VydmVWaWV3EhsKCHBsYW50X2lkGAEgASgJSABSB3BsYW50SWQSOwoHaG9tZV'
    '9pZBgCIAEoCzIgLmt1c2ludGEuaW90LmlkZW50aXR5LnYxLlNwYWNlSWRIAFIGaG9tZUlkQgkK'
    'B3N1YmplY3Q=');

@$core.Deprecated('Use applyHeatCurveDescriptor instead')
const ApplyHeatCurve$json = {
  '1': 'ApplyHeatCurve',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
    {'1': 'suggestion_id', '3': 2, '4': 1, '5': 9, '10': 'suggestionId'},
    {
      '1': 'mode',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.heating.v1.HeatCurveApplyMode',
      '10': 'mode'
    },
    {'1': 'revert', '3': 4, '4': 1, '5': 8, '10': 'revert'},
  ],
};

/// Descriptor for `ApplyHeatCurve`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List applyHeatCurveDescriptor = $convert.base64Decode(
    'Cg5BcHBseUhlYXRDdXJ2ZRIZCghwbGFudF9pZBgBIAEoCVIHcGxhbnRJZBIjCg1zdWdnZXN0aW'
    '9uX2lkGAIgASgJUgxzdWdnZXN0aW9uSWQSPgoEbW9kZRgDIAEoDjIqLmt1c2ludGEuaW90Lmhl'
    'YXRpbmcudjEuSGVhdEN1cnZlQXBwbHlNb2RlUgRtb2RlEhYKBnJldmVydBgEIAEoCFIGcmV2ZX'
    'J0');

@$core.Deprecated('Use declineHeatCurveDescriptor instead')
const DeclineHeatCurve$json = {
  '1': 'DeclineHeatCurve',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
    {'1': 'suggestion_id', '3': 2, '4': 1, '5': 9, '10': 'suggestionId'},
    {'1': 'withdraw', '3': 3, '4': 1, '5': 8, '10': 'withdraw'},
  ],
};

/// Descriptor for `DeclineHeatCurve`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List declineHeatCurveDescriptor = $convert.base64Decode(
    'ChBEZWNsaW5lSGVhdEN1cnZlEhkKCHBsYW50X2lkGAEgASgJUgdwbGFudElkEiMKDXN1Z2dlc3'
    'Rpb25faWQYAiABKAlSDHN1Z2dlc3Rpb25JZBIaCgh3aXRoZHJhdxgDIAEoCFIId2l0aGRyYXc=');

@$core.Deprecated('Use keepHotWaterAddOnFindingDescriptor instead')
const KeepHotWaterAddOnFinding$json = {
  '1': 'KeepHotWaterAddOnFinding',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
    {'1': 'finding_id', '3': 2, '4': 1, '5': 9, '10': 'findingId'},
    {'1': 'withdraw', '3': 3, '4': 1, '5': 8, '10': 'withdraw'},
  ],
};

/// Descriptor for `KeepHotWaterAddOnFinding`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List keepHotWaterAddOnFindingDescriptor = $convert.base64Decode(
    'ChhLZWVwSG90V2F0ZXJBZGRPbkZpbmRpbmcSGQoIcGxhbnRfaWQYASABKAlSB3BsYW50SWQSHQ'
    'oKZmluZGluZ19pZBgCIAEoCVIJZmluZGluZ0lkEhoKCHdpdGhkcmF3GAMgASgIUgh3aXRoZHJh'
    'dw==');

@$core.Deprecated('Use setHeatCurveAutomaticSavingsDescriptor instead')
const SetHeatCurveAutomaticSavings$json = {
  '1': 'SetHeatCurveAutomaticSavings',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
    {
      '1': 'automatic_savings',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.heating.v1.HeatCurveAutomaticSavings',
      '10': 'automaticSavings'
    },
  ],
};

/// Descriptor for `SetHeatCurveAutomaticSavings`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setHeatCurveAutomaticSavingsDescriptor =
    $convert.base64Decode(
        'ChxTZXRIZWF0Q3VydmVBdXRvbWF0aWNTYXZpbmdzEhkKCHBsYW50X2lkGAEgASgJUgdwbGFudE'
        'lkEl4KEWF1dG9tYXRpY19zYXZpbmdzGAIgASgOMjEua3VzaW50YS5pb3QuaGVhdGluZy52MS5I'
        'ZWF0Q3VydmVBdXRvbWF0aWNTYXZpbmdzUhBhdXRvbWF0aWNTYXZpbmdz');

@$core.Deprecated('Use setHeatCurveUpdateModeDescriptor instead')
const SetHeatCurveUpdateMode$json = {
  '1': 'SetHeatCurveUpdateMode',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
    {
      '1': 'update_mode',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.heating.v1.HeatCurveUpdateMode',
      '10': 'updateMode'
    },
  ],
};

/// Descriptor for `SetHeatCurveUpdateMode`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setHeatCurveUpdateModeDescriptor = $convert.base64Decode(
    'ChZTZXRIZWF0Q3VydmVVcGRhdGVNb2RlEhkKCHBsYW50X2lkGAEgASgJUgdwbGFudElkEkwKC3'
    'VwZGF0ZV9tb2RlGAIgASgOMisua3VzaW50YS5pb3QuaGVhdGluZy52MS5IZWF0Q3VydmVVcGRh'
    'dGVNb2RlUgp1cGRhdGVNb2Rl');

@$core.Deprecated('Use handHeatCurveSuggestionDescriptor instead')
const HandHeatCurveSuggestion$json = {
  '1': 'HandHeatCurveSuggestion',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
    {'1': 'suggestion_id', '3': 2, '4': 1, '5': 9, '10': 'suggestionId'},
    {
      '1': 'technician',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.UserId',
      '10': 'technician'
    },
    {'1': 'withdraw', '3': 4, '4': 1, '5': 8, '10': 'withdraw'},
  ],
};

/// Descriptor for `HandHeatCurveSuggestion`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List handHeatCurveSuggestionDescriptor = $convert.base64Decode(
    'ChdIYW5kSGVhdEN1cnZlU3VnZ2VzdGlvbhIZCghwbGFudF9pZBgBIAEoCVIHcGxhbnRJZBIjCg'
    '1zdWdnZXN0aW9uX2lkGAIgASgJUgxzdWdnZXN0aW9uSWQSPwoKdGVjaG5pY2lhbhgDIAEoCzIf'
    'Lmt1c2ludGEuaW90LmlkZW50aXR5LnYxLlVzZXJJZFIKdGVjaG5pY2lhbhIaCgh3aXRoZHJhdx'
    'gEIAEoCFIId2l0aGRyYXc=');

@$core.Deprecated('Use requestAccountLinkNonceDescriptor instead')
const RequestAccountLinkNonce$json = {
  '1': 'RequestAccountLinkNonce',
  '2': [
    {
      '1': 'home_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'homeId'
    },
    {
      '1': 'service',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.accountlink.v1.LinkedService',
      '10': 'service'
    },
  ],
};

/// Descriptor for `RequestAccountLinkNonce`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List requestAccountLinkNonceDescriptor = $convert.base64Decode(
    'ChdSZXF1ZXN0QWNjb3VudExpbmtOb25jZRI5Cgdob21lX2lkGAEgASgLMiAua3VzaW50YS5pb3'
    'QuaWRlbnRpdHkudjEuU3BhY2VJZFIGaG9tZUlkEkMKB3NlcnZpY2UYAiABKA4yKS5rdXNpbnRh'
    'LmlvdC5hY2NvdW50bGluay52MS5MaW5rZWRTZXJ2aWNlUgdzZXJ2aWNl');

@$core.Deprecated('Use listAccountLinksDescriptor instead')
const ListAccountLinks$json = {
  '1': 'ListAccountLinks',
  '2': [
    {
      '1': 'home_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'homeId'
    },
  ],
};

/// Descriptor for `ListAccountLinks`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listAccountLinksDescriptor = $convert.base64Decode(
    'ChBMaXN0QWNjb3VudExpbmtzEjkKB2hvbWVfaWQYASABKAsyIC5rdXNpbnRhLmlvdC5pZGVudG'
    'l0eS52MS5TcGFjZUlkUgZob21lSWQ=');

@$core.Deprecated('Use unlinkAccountDescriptor instead')
const UnlinkAccount$json = {
  '1': 'UnlinkAccount',
  '2': [
    {
      '1': 'home_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'homeId'
    },
    {
      '1': 'service',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.accountlink.v1.LinkedService',
      '10': 'service'
    },
  ],
};

/// Descriptor for `UnlinkAccount`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List unlinkAccountDescriptor = $convert.base64Decode(
    'Cg1VbmxpbmtBY2NvdW50EjkKB2hvbWVfaWQYASABKAsyIC5rdXNpbnRhLmlvdC5pZGVudGl0eS'
    '52MS5TcGFjZUlkUgZob21lSWQSQwoHc2VydmljZRgCIAEoDjIpLmt1c2ludGEuaW90LmFjY291'
    'bnRsaW5rLnYxLkxpbmtlZFNlcnZpY2VSB3NlcnZpY2U=');

@$core.Deprecated('Use listCommissioningDescriptor instead')
const ListCommissioning$json = {
  '1': 'ListCommissioning',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
  ],
};

/// Descriptor for `ListCommissioning`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCommissioningDescriptor = $convert.base64Decode(
    'ChFMaXN0Q29tbWlzc2lvbmluZxI7CghzcGFjZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW'
    '50aXR5LnYxLlNwYWNlSWRSB3NwYWNlSWQ=');

@$core.Deprecated('Use putCommissioningFactDescriptor instead')
const PutCommissioningFact$json = {
  '1': 'PutCommissioningFact',
  '2': [
    {
      '1': 'fact',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.CommissioningFact',
      '10': 'fact'
    },
  ],
};

/// Descriptor for `PutCommissioningFact`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List putCommissioningFactDescriptor = $convert.base64Decode(
    'ChRQdXRDb21taXNzaW9uaW5nRmFjdBJDCgRmYWN0GAEgASgLMi8ua3VzaW50YS5pb3QuY29tbW'
    'lzc2lvbmluZy52MS5Db21taXNzaW9uaW5nRmFjdFIEZmFjdA==');

@$core.Deprecated('Use removeCommissioningFactDescriptor instead')
const RemoveCommissioningFact$json = {
  '1': 'RemoveCommissioningFact',
  '2': [
    {'1': 'fact_id', '3': 1, '4': 1, '5': 9, '10': 'factId'},
    {'1': 'revision', '3': 2, '4': 1, '5': 4, '10': 'revision'},
  ],
};

/// Descriptor for `RemoveCommissioningFact`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List removeCommissioningFactDescriptor =
    $convert.base64Decode(
        'ChdSZW1vdmVDb21taXNzaW9uaW5nRmFjdBIXCgdmYWN0X2lkGAEgASgJUgZmYWN0SWQSGgoIcm'
        'V2aXNpb24YAiABKARSCHJldmlzaW9u');

@$core.Deprecated('Use putHouseTemplateDescriptor instead')
const PutHouseTemplate$json = {
  '1': 'PutHouseTemplate',
  '2': [
    {
      '1': 'template',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.HouseTemplate',
      '10': 'template'
    },
  ],
};

/// Descriptor for `PutHouseTemplate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List putHouseTemplateDescriptor = $convert.base64Decode(
    'ChBQdXRIb3VzZVRlbXBsYXRlEkcKCHRlbXBsYXRlGAEgASgLMisua3VzaW50YS5pb3QuY29tbW'
    'lzc2lvbmluZy52MS5Ib3VzZVRlbXBsYXRlUgh0ZW1wbGF0ZQ==');

@$core.Deprecated('Use setHomeTemplateDescriptor instead')
const SetHomeTemplate$json = {
  '1': 'SetHomeTemplate',
  '2': [
    {
      '1': 'home_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'homeId'
    },
    {'1': 'template_id', '3': 2, '4': 1, '5': 9, '10': 'templateId'},
  ],
};

/// Descriptor for `SetHomeTemplate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setHomeTemplateDescriptor = $convert.base64Decode(
    'Cg9TZXRIb21lVGVtcGxhdGUSOQoHaG9tZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW50aX'
    'R5LnYxLlNwYWNlSWRSBmhvbWVJZBIfCgt0ZW1wbGF0ZV9pZBgCIAEoCVIKdGVtcGxhdGVJZA==');

@$core.Deprecated('Use runCommissioningTestDescriptor instead')
const RunCommissioningTest$json = {
  '1': 'RunCommissioningTest',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.TestKind',
      '10': 'kind'
    },
    {
      '1': 'binding',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.BindingRef',
      '10': 'binding'
    },
    {'1': 'hold_minutes', '3': 5, '4': 1, '5': 13, '10': 'holdMinutes'},
  ],
  '9': [
    {'1': 2, '2': 4},
  ],
  '10': ['record_id', 'field'],
};

/// Descriptor for `RunCommissioningTest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List runCommissioningTestDescriptor = $convert.base64Decode(
    'ChRSdW5Db21taXNzaW9uaW5nVGVzdBI6CgRraW5kGAEgASgOMiYua3VzaW50YS5pb3QuY29tbW'
    'lzc2lvbmluZy52MS5UZXN0S2luZFIEa2luZBJCCgdiaW5kaW5nGAQgASgLMigua3VzaW50YS5p'
    'b3QuY29tbWlzc2lvbmluZy52MS5CaW5kaW5nUmVmUgdiaW5kaW5nEiEKDGhvbGRfbWludXRlcx'
    'gFIAEoDVILaG9sZE1pbnV0ZXNKBAgCEARSCXJlY29yZF9pZFIFZmllbGQ=');

@$core.Deprecated('Use concludeCommissioningTestDescriptor instead')
const ConcludeCommissioningTest$json = {
  '1': 'ConcludeCommissioningTest',
  '2': [
    {'1': 'test_id', '3': 1, '4': 1, '5': 9, '10': 'testId'},
    {
      '1': 'verdict',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.TestState',
      '10': 'verdict'
    },
  ],
};

/// Descriptor for `ConcludeCommissioningTest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List concludeCommissioningTestDescriptor = $convert.base64Decode(
    'ChlDb25jbHVkZUNvbW1pc3Npb25pbmdUZXN0EhcKB3Rlc3RfaWQYASABKAlSBnRlc3RJZBJBCg'
    'd2ZXJkaWN0GAIgASgOMicua3VzaW50YS5pb3QuY29tbWlzc2lvbmluZy52MS5UZXN0U3RhdGVS'
    'B3ZlcmRpY3Q=');

@$core.Deprecated('Use listHomeSetupsDescriptor instead')
const ListHomeSetups$json = {
  '1': 'ListHomeSetups',
  '2': [
    {
      '1': 'root_space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'rootSpaceId'
    },
  ],
};

/// Descriptor for `ListHomeSetups`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listHomeSetupsDescriptor = $convert.base64Decode(
    'Cg5MaXN0SG9tZVNldHVwcxJECg1yb290X3NwYWNlX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaW'
    'RlbnRpdHkudjEuU3BhY2VJZFILcm9vdFNwYWNlSWQ=');

@$core.Deprecated('Use requestCommissioningGrantDescriptor instead')
const RequestCommissioningGrant$json = {
  '1': 'RequestCommissioningGrant',
  '2': [
    {
      '1': 'space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
  ],
};

/// Descriptor for `RequestCommissioningGrant`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List requestCommissioningGrantDescriptor =
    $convert.base64Decode(
        'ChlSZXF1ZXN0Q29tbWlzc2lvbmluZ0dyYW50EjsKCHNwYWNlX2lkGAEgASgLMiAua3VzaW50YS'
        '5pb3QuaWRlbnRpdHkudjEuU3BhY2VJZFIHc3BhY2VJZA==');

@$core.Deprecated('Use answerCommissioningGrantDescriptor instead')
const AnswerCommissioningGrant$json = {
  '1': 'AnswerCommissioningGrant',
  '2': [
    {'1': 'grant_id', '3': 1, '4': 1, '5': 9, '10': 'grantId'},
    {'1': 'accept', '3': 2, '4': 1, '5': 8, '10': 'accept'},
    {
      '1': 'starts_at',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startsAt'
    },
    {
      '1': 'ends_at',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'endsAt'
    },
  ],
};

/// Descriptor for `AnswerCommissioningGrant`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List answerCommissioningGrantDescriptor = $convert.base64Decode(
    'ChhBbnN3ZXJDb21taXNzaW9uaW5nR3JhbnQSGQoIZ3JhbnRfaWQYASABKAlSB2dyYW50SWQSFg'
    'oGYWNjZXB0GAIgASgIUgZhY2NlcHQSNwoJc3RhcnRzX2F0GAMgASgLMhouZ29vZ2xlLnByb3Rv'
    'YnVmLlRpbWVzdGFtcFIIc3RhcnRzQXQSMwoHZW5kc19hdBgEIAEoCzIaLmdvb2dsZS5wcm90b2'
    'J1Zi5UaW1lc3RhbXBSBmVuZHNBdA==');

@$core.Deprecated('Use endCommissioningGrantDescriptor instead')
const EndCommissioningGrant$json = {
  '1': 'EndCommissioningGrant',
  '2': [
    {'1': 'grant_id', '3': 1, '4': 1, '5': 9, '10': 'grantId'},
  ],
};

/// Descriptor for `EndCommissioningGrant`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List endCommissioningGrantDescriptor =
    $convert.base64Decode(
        'ChVFbmRDb21taXNzaW9uaW5nR3JhbnQSGQoIZ3JhbnRfaWQYASABKAlSB2dyYW50SWQ=');

@$core.Deprecated('Use listCommissioningGrantsDescriptor instead')
const ListCommissioningGrants$json = {
  '1': 'ListCommissioningGrants',
  '2': [
    {
      '1': 'root_space_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'rootSpaceId'
    },
  ],
};

/// Descriptor for `ListCommissioningGrants`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List listCommissioningGrantsDescriptor =
    $convert.base64Decode(
        'ChdMaXN0Q29tbWlzc2lvbmluZ0dyYW50cxJECg1yb290X3NwYWNlX2lkGAEgASgLMiAua3VzaW'
        '50YS5pb3QuaWRlbnRpdHkudjEuU3BhY2VJZFILcm9vdFNwYWNlSWQ=');

@$core.Deprecated('Use setAssetOwnerDescriptor instead')
const SetAssetOwner$json = {
  '1': 'SetAssetOwner',
  '2': [
    {
      '1': 'device_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'deviceId'
    },
    {
      '1': 'asset_owner',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.common.v1.AssetOwner',
      '10': 'assetOwner'
    },
  ],
};

/// Descriptor for `SetAssetOwner`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setAssetOwnerDescriptor = $convert.base64Decode(
    'Cg1TZXRBc3NldE93bmVyEj4KCWRldmljZV9pZBgBIAEoCzIhLmt1c2ludGEuaW90LmlkZW50aX'
    'R5LnYxLkRldmljZUlkUghkZXZpY2VJZBJCCgthc3NldF9vd25lchgCIAEoCzIhLmt1c2ludGEu'
    'aW90LmNvbW1vbi52MS5Bc3NldE93bmVyUgphc3NldE93bmVy');

@$core.Deprecated('Use getGatewaySettingsDescriptor instead')
const GetGatewaySettings$json = {
  '1': 'GetGatewaySettings',
};

/// Descriptor for `GetGatewaySettings`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getGatewaySettingsDescriptor =
    $convert.base64Decode('ChJHZXRHYXRld2F5U2V0dGluZ3M=');

@$core.Deprecated('Use setMakerTextLanguageDescriptor instead')
const SetMakerTextLanguage$json = {
  '1': 'SetMakerTextLanguage',
  '2': [
    {'1': 'language', '3': 1, '4': 1, '5': 9, '10': 'language'},
  ],
};

/// Descriptor for `SetMakerTextLanguage`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setMakerTextLanguageDescriptor =
    $convert.base64Decode(
        'ChRTZXRNYWtlclRleHRMYW5ndWFnZRIaCghsYW5ndWFnZRgBIAEoCVIIbGFuZ3VhZ2U=');

@$core.Deprecated('Use gatewaySettingsDescriptor instead')
const GatewaySettings$json = {
  '1': 'GatewaySettings',
  '2': [
    {
      '1': 'maker_text_language',
      '3': 1,
      '4': 1,
      '5': 9,
      '10': 'makerTextLanguage'
    },
  ],
};

/// Descriptor for `GatewaySettings`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List gatewaySettingsDescriptor = $convert.base64Decode(
    'Cg9HYXRld2F5U2V0dGluZ3MSLgoTbWFrZXJfdGV4dF9sYW5ndWFnZRgBIAEoCVIRbWFrZXJUZX'
    'h0TGFuZ3VhZ2U=');

@$core.Deprecated('Use getFloorBackupHoldsDescriptor instead')
const GetFloorBackupHolds$json = {
  '1': 'GetFloorBackupHolds',
  '2': [
    {
      '1': 'home_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'homeId'
    },
  ],
};

/// Descriptor for `GetFloorBackupHolds`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getFloorBackupHoldsDescriptor = $convert.base64Decode(
    'ChNHZXRGbG9vckJhY2t1cEhvbGRzEjkKB2hvbWVfaWQYASABKAsyIC5rdXNpbnRhLmlvdC5pZG'
    'VudGl0eS52MS5TcGFjZUlkUgZob21lSWQ=');

@$core.Deprecated('Use resetFloorBackupHoldDescriptor instead')
const ResetFloorBackupHold$json = {
  '1': 'ResetFloorBackupHold',
  '2': [
    {
      '1': 'home_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'homeId'
    },
    {'1': 'zone_id', '3': 2, '4': 1, '5': 9, '10': 'zoneId'},
  ],
};

/// Descriptor for `ResetFloorBackupHold`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List resetFloorBackupHoldDescriptor = $convert.base64Decode(
    'ChRSZXNldEZsb29yQmFja3VwSG9sZBI5Cgdob21lX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaW'
    'RlbnRpdHkudjEuU3BhY2VJZFIGaG9tZUlkEhcKB3pvbmVfaWQYAiABKAlSBnpvbmVJZA==');

@$core.Deprecated('Use deferOpenPlanAdviceDescriptor instead')
const DeferOpenPlanAdvice$json = {
  '1': 'DeferOpenPlanAdvice',
  '2': [
    {
      '1': 'home_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'homeId'
    },
    {'1': 'advice_id', '3': 2, '4': 1, '5': 9, '10': 'adviceId'},
    {'1': 'withdraw', '3': 3, '4': 1, '5': 8, '10': 'withdraw'},
  ],
};

/// Descriptor for `DeferOpenPlanAdvice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deferOpenPlanAdviceDescriptor = $convert.base64Decode(
    'ChNEZWZlck9wZW5QbGFuQWR2aWNlEjkKB2hvbWVfaWQYASABKAsyIC5rdXNpbnRhLmlvdC5pZG'
    'VudGl0eS52MS5TcGFjZUlkUgZob21lSWQSGwoJYWR2aWNlX2lkGAIgASgJUghhZHZpY2VJZBIa'
    'Cgh3aXRoZHJhdxgDIAEoCFIId2l0aGRyYXc=');

@$core.Deprecated('Use handOpenPlanAdviceDescriptor instead')
const HandOpenPlanAdvice$json = {
  '1': 'HandOpenPlanAdvice',
  '2': [
    {
      '1': 'home_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'homeId'
    },
    {'1': 'advice_id', '3': 2, '4': 1, '5': 9, '10': 'adviceId'},
    {
      '1': 'technician',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.UserId',
      '10': 'technician'
    },
    {'1': 'withdraw', '3': 4, '4': 1, '5': 8, '10': 'withdraw'},
  ],
};

/// Descriptor for `HandOpenPlanAdvice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List handOpenPlanAdviceDescriptor = $convert.base64Decode(
    'ChJIYW5kT3BlblBsYW5BZHZpY2USOQoHaG9tZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW'
    '50aXR5LnYxLlNwYWNlSWRSBmhvbWVJZBIbCglhZHZpY2VfaWQYAiABKAlSCGFkdmljZUlkEj8K'
    'CnRlY2huaWNpYW4YAyABKAsyHy5rdXNpbnRhLmlvdC5pZGVudGl0eS52MS5Vc2VySWRSCnRlY2'
    'huaWNpYW4SGgoId2l0aGRyYXcYBCABKAhSCHdpdGhkcmF3');

@$core.Deprecated('Use getHeatSourceHolidaysDescriptor instead')
const GetHeatSourceHolidays$json = {
  '1': 'GetHeatSourceHolidays',
  '2': [
    {
      '1': 'home_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'homeId'
    },
  ],
};

/// Descriptor for `GetHeatSourceHolidays`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getHeatSourceHolidaysDescriptor = $convert.base64Decode(
    'ChVHZXRIZWF0U291cmNlSG9saWRheXMSOQoHaG9tZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90Lm'
    'lkZW50aXR5LnYxLlNwYWNlSWRSBmhvbWVJZA==');

@$core.Deprecated('Use answerHeatSourceHolidayDescriptor instead')
const AnswerHeatSourceHoliday$json = {
  '1': 'AnswerHeatSourceHoliday',
  '2': [
    {
      '1': 'home_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'homeId'
    },
    {'1': 'plant_id', '3': 2, '4': 1, '5': 9, '10': 'plantId'},
    {
      '1': 'answer',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.heating.v1.HeatSourceHolidayAnswer',
      '10': 'answer'
    },
    {
      '1': 'ends_at',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'endsAt'
    },
    {'1': 'withdraw', '3': 5, '4': 1, '5': 8, '10': 'withdraw'},
    {
      '1': 'starts_at',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '9': 0,
      '10': 'startsAt',
      '17': true
    },
  ],
  '8': [
    {'1': '_starts_at'},
  ],
};

/// Descriptor for `AnswerHeatSourceHoliday`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List answerHeatSourceHolidayDescriptor = $convert.base64Decode(
    'ChdBbnN3ZXJIZWF0U291cmNlSG9saWRheRI5Cgdob21lX2lkGAEgASgLMiAua3VzaW50YS5pb3'
    'QuaWRlbnRpdHkudjEuU3BhY2VJZFIGaG9tZUlkEhkKCHBsYW50X2lkGAIgASgJUgdwbGFudElk'
    'EkcKBmFuc3dlchgDIAEoDjIvLmt1c2ludGEuaW90LmhlYXRpbmcudjEuSGVhdFNvdXJjZUhvbG'
    'lkYXlBbnN3ZXJSBmFuc3dlchIzCgdlbmRzX2F0GAQgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRp'
    'bWVzdGFtcFIGZW5kc0F0EhoKCHdpdGhkcmF3GAUgASgIUgh3aXRoZHJhdxI8CglzdGFydHNfYX'
    'QYBiABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wSABSCHN0YXJ0c0F0iAEBQgwKCl9z'
    'dGFydHNfYXQ=');

@$core.Deprecated('Use getHotWaterBusyTimesDescriptor instead')
const GetHotWaterBusyTimes$json = {
  '1': 'GetHotWaterBusyTimes',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
  ],
};

/// Descriptor for `GetHotWaterBusyTimes`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List getHotWaterBusyTimesDescriptor =
    $convert.base64Decode(
        'ChRHZXRIb3RXYXRlckJ1c3lUaW1lcxIZCghwbGFudF9pZBgBIAEoCVIHcGxhbnRJZA==');

@$core.Deprecated('Use setHotWaterBusyTimesDescriptor instead')
const SetHotWaterBusyTimes$json = {
  '1': 'SetHotWaterBusyTimes',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
    {'1': 'weekdays', '3': 2, '4': 1, '5': 13, '10': 'weekdays'},
    {'1': 'learnt_weekdays', '3': 3, '4': 1, '5': 13, '10': 'learntWeekdays'},
    {
      '1': 'busy_times',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.heating.v1.ComfortWindow',
      '10': 'busyTimes'
    },
    {
      '1': 'revision',
      '3': 5,
      '4': 1,
      '5': 4,
      '9': 0,
      '10': 'revision',
      '17': true
    },
  ],
  '8': [
    {'1': '_revision'},
  ],
};

/// Descriptor for `SetHotWaterBusyTimes`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setHotWaterBusyTimesDescriptor = $convert.base64Decode(
    'ChRTZXRIb3RXYXRlckJ1c3lUaW1lcxIZCghwbGFudF9pZBgBIAEoCVIHcGxhbnRJZBIaCgh3ZW'
    'VrZGF5cxgCIAEoDVIId2Vla2RheXMSJwoPbGVhcm50X3dlZWtkYXlzGAMgASgNUg5sZWFybnRX'
    'ZWVrZGF5cxJECgpidXN5X3RpbWVzGAQgAygLMiUua3VzaW50YS5pb3QuaGVhdGluZy52MS5Db2'
    '1mb3J0V2luZG93UglidXN5VGltZXMSHwoIcmV2aXNpb24YBSABKARIAFIIcmV2aXNpb26IAQFC'
    'CwoJX3JldmlzaW9u');

@$core.Deprecated('Use clearHotWaterBusyTimesDescriptor instead')
const ClearHotWaterBusyTimes$json = {
  '1': 'ClearHotWaterBusyTimes',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
  ],
};

/// Descriptor for `ClearHotWaterBusyTimes`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List clearHotWaterBusyTimesDescriptor =
    $convert.base64Decode(
        'ChZDbGVhckhvdFdhdGVyQnVzeVRpbWVzEhkKCHBsYW50X2lkGAEgASgJUgdwbGFudElk');

@$core.Deprecated('Use managementRequestDescriptor instead')
const ManagementRequest$json = {
  '1': 'ManagementRequest',
  '2': [
    {
      '1': 'create_space',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.CreateSpace',
      '9': 0,
      '10': 'createSpace'
    },
    {
      '1': 'update_space',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.UpdateSpace',
      '9': 0,
      '10': 'updateSpace'
    },
    {
      '1': 'delete_space',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.DeleteSpace',
      '9': 0,
      '10': 'deleteSpace'
    },
    {
      '1': 'assign_user_to_space',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.AssignUserToSpace',
      '9': 0,
      '10': 'assignUserToSpace'
    },
    {
      '1': 'remove_user_from_space',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RemoveUserFromSpace',
      '9': 0,
      '10': 'removeUserFromSpace'
    },
    {
      '1': 'place_device_in_space',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.PlaceDeviceInSpace',
      '9': 0,
      '10': 'placeDeviceInSpace'
    },
    {
      '1': 'remove_device_from_space',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RemoveDeviceFromSpace',
      '9': 0,
      '10': 'removeDeviceFromSpace'
    },
    {
      '1': 'claim_device',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ClaimDevice',
      '9': 0,
      '10': 'claimDevice'
    },
    {
      '1': 'release_device',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ReleaseDevice',
      '9': 0,
      '10': 'releaseDevice'
    },
    {
      '1': 'list_spaces',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListSpaces',
      '9': 0,
      '10': 'listSpaces'
    },
    {
      '1': 'create_device_link',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.CreateDeviceLink',
      '9': 0,
      '10': 'createDeviceLink'
    },
    {
      '1': 'remove_device_link',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RemoveDeviceLink',
      '9': 0,
      '10': 'removeDeviceLink'
    },
    {
      '1': 'list_device_links',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListDeviceLinks',
      '9': 0,
      '10': 'listDeviceLinks'
    },
    {
      '1': 'update_device_link',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.UpdateDeviceLink',
      '9': 0,
      '10': 'updateDeviceLink'
    },
    {
      '1': 'provision_device',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ProvisionDevice',
      '9': 0,
      '10': 'provisionDevice'
    },
    {
      '1': 'set_room_target',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetRoomTarget',
      '9': 0,
      '10': 'setRoomTarget'
    },
    {
      '1': 'configure_room_climate',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ConfigureRoomClimate',
      '9': 0,
      '10': 'configureRoomClimate'
    },
    {
      '1': 'set_climate_mode',
      '3': 18,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetClimateMode',
      '9': 0,
      '10': 'setClimateMode'
    },
    {
      '1': 'list_room_climates',
      '3': 19,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListRoomClimates',
      '9': 0,
      '10': 'listRoomClimates'
    },
    {
      '1': 'get_room_history',
      '3': 20,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetRoomHistory',
      '9': 0,
      '10': 'getRoomHistory'
    },
    {
      '1': 'get_privacy_disclosure',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetPrivacyDisclosure',
      '9': 0,
      '10': 'getPrivacyDisclosure'
    },
    {
      '1': 'get_apartment_climate_summary',
      '3': 22,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetApartmentClimateSummary',
      '9': 0,
      '10': 'getApartmentClimateSummary'
    },
    {
      '1': 'reconnect_connector',
      '3': 23,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ReconnectConnector',
      '9': 0,
      '10': 'reconnectConnector'
    },
    {
      '1': 'create_invite',
      '3': 24,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.CreateInvite',
      '9': 0,
      '10': 'createInvite'
    },
    {
      '1': 'resend_invite',
      '3': 25,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ResendInvite',
      '9': 0,
      '10': 'resendInvite'
    },
    {
      '1': 'revoke_invite',
      '3': 26,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RevokeInvite',
      '9': 0,
      '10': 'revokeInvite'
    },
    {
      '1': 'mark_invite_email_sent',
      '3': 27,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.MarkInviteEmailSent',
      '9': 0,
      '10': 'markInviteEmailSent'
    },
    {
      '1': 'list_space_invites',
      '3': 28,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListSpaceInvites',
      '9': 0,
      '10': 'listSpaceInvites'
    },
    {
      '1': 'approve_join_request',
      '3': 29,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ApproveJoinRequest',
      '9': 0,
      '10': 'approveJoinRequest'
    },
    {
      '1': 'deny_join_request',
      '3': 30,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.DenyJoinRequest',
      '9': 0,
      '10': 'denyJoinRequest'
    },
    {
      '1': 'list_gateway_members',
      '3': 31,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListGatewayMembers',
      '9': 0,
      '10': 'listGatewayMembers'
    },
    {
      '1': 'set_member_role',
      '3': 32,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetMemberRole',
      '9': 0,
      '10': 'setMemberRole'
    },
    {
      '1': 'remove_from_gateway',
      '3': 33,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RemoveFromGateway',
      '9': 0,
      '10': 'removeFromGateway'
    },
    {
      '1': 'set_access_until',
      '3': 34,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetAccessUntil',
      '9': 0,
      '10': 'setAccessUntil'
    },
    {
      '1': 'set_owner_organisation',
      '3': 35,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetOwnerOrganisation',
      '8': {'3': true},
      '9': 0,
      '10': 'setOwnerOrganisation',
    },
    {
      '1': 'request_promotion',
      '3': 36,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RequestPromotion',
      '9': 0,
      '10': 'requestPromotion'
    },
    {
      '1': 'answer_promotion',
      '3': 37,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.AnswerPromotion',
      '9': 0,
      '10': 'answerPromotion'
    },
    {
      '1': 'list_promotion_requests',
      '3': 38,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListPromotionRequests',
      '9': 0,
      '10': 'listPromotionRequests'
    },
    {
      '1': 'list_heating',
      '3': 39,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListHeating',
      '9': 0,
      '10': 'listHeating'
    },
    {
      '1': 'put_heating_plant',
      '3': 40,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.PutHeatingPlant',
      '9': 0,
      '10': 'putHeatingPlant'
    },
    {
      '1': 'put_heating_circuit',
      '3': 41,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.PutHeatingCircuit',
      '9': 0,
      '10': 'putHeatingCircuit'
    },
    {
      '1': 'put_floor_zone',
      '3': 42,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.PutFloorZone',
      '9': 0,
      '10': 'putFloorZone'
    },
    {
      '1': 'put_comfort_load',
      '3': 43,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.PutComfortLoad',
      '9': 0,
      '10': 'putComfortLoad'
    },
    {
      '1': 'remove_heating_record',
      '3': 44,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RemoveHeatingRecord',
      '9': 0,
      '10': 'removeHeatingRecord'
    },
    {
      '1': 'set_comfort_windows',
      '3': 45,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetComfortWindows',
      '9': 0,
      '10': 'setComfortWindows'
    },
    {
      '1': 'request_account_link_nonce',
      '3': 46,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RequestAccountLinkNonce',
      '9': 0,
      '10': 'requestAccountLinkNonce'
    },
    {
      '1': 'list_account_links',
      '3': 47,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListAccountLinks',
      '9': 0,
      '10': 'listAccountLinks'
    },
    {
      '1': 'unlink_account',
      '3': 48,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.UnlinkAccount',
      '9': 0,
      '10': 'unlinkAccount'
    },
    {
      '1': 'list_commissioning',
      '3': 49,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListCommissioning',
      '9': 0,
      '10': 'listCommissioning'
    },
    {
      '1': 'put_commissioning_fact',
      '3': 50,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.PutCommissioningFact',
      '9': 0,
      '10': 'putCommissioningFact'
    },
    {
      '1': 'remove_commissioning_fact',
      '3': 51,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RemoveCommissioningFact',
      '9': 0,
      '10': 'removeCommissioningFact'
    },
    {
      '1': 'put_house_template',
      '3': 52,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.PutHouseTemplate',
      '9': 0,
      '10': 'putHouseTemplate'
    },
    {
      '1': 'set_home_template',
      '3': 53,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetHomeTemplate',
      '9': 0,
      '10': 'setHomeTemplate'
    },
    {
      '1': 'run_commissioning_test',
      '3': 54,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RunCommissioningTest',
      '9': 0,
      '10': 'runCommissioningTest'
    },
    {
      '1': 'conclude_commissioning_test',
      '3': 55,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ConcludeCommissioningTest',
      '9': 0,
      '10': 'concludeCommissioningTest'
    },
    {
      '1': 'list_home_setups',
      '3': 56,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListHomeSetups',
      '9': 0,
      '10': 'listHomeSetups'
    },
    {
      '1': 'request_commissioning_grant',
      '3': 57,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.RequestCommissioningGrant',
      '9': 0,
      '10': 'requestCommissioningGrant'
    },
    {
      '1': 'answer_commissioning_grant',
      '3': 58,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.AnswerCommissioningGrant',
      '9': 0,
      '10': 'answerCommissioningGrant'
    },
    {
      '1': 'end_commissioning_grant',
      '3': 59,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.EndCommissioningGrant',
      '9': 0,
      '10': 'endCommissioningGrant'
    },
    {
      '1': 'list_commissioning_grants',
      '3': 60,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListCommissioningGrants',
      '9': 0,
      '10': 'listCommissioningGrants'
    },
    {
      '1': 'set_asset_owner',
      '3': 61,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetAssetOwner',
      '9': 0,
      '10': 'setAssetOwner'
    },
    {
      '1': 'demote_household_admin',
      '3': 62,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.DemoteHouseholdAdmin',
      '9': 0,
      '10': 'demoteHouseholdAdmin'
    },
    {
      '1': 'start_household_handover',
      '3': 63,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.StartHouseholdHandover',
      '9': 0,
      '10': 'startHouseholdHandover'
    },
    {
      '1': 'confirm_household_handover',
      '3': 64,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ConfirmHouseholdHandover',
      '9': 0,
      '10': 'confirmHouseholdHandover'
    },
    {
      '1': 'cancel_household_handover',
      '3': 65,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.CancelHouseholdHandover',
      '9': 0,
      '10': 'cancelHouseholdHandover'
    },
    {
      '1': 'list_household_handovers',
      '3': 66,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListHouseholdHandovers',
      '9': 0,
      '10': 'listHouseholdHandovers'
    },
    {
      '1': 'export_household_data',
      '3': 67,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ExportHouseholdData',
      '9': 0,
      '10': 'exportHouseholdData'
    },
    {
      '1': 'set_home_name',
      '3': 68,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetHomeName',
      '9': 0,
      '10': 'setHomeName'
    },
    {
      '1': 'clear_climate_history',
      '3': 69,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ClearClimateHistory',
      '9': 0,
      '10': 'clearClimateHistory'
    },
    {
      '1': 'set_inner_room_limits',
      '3': 70,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetInnerRoomLimits',
      '9': 0,
      '10': 'setInnerRoomLimits'
    },
    {
      '1': 'get_plant_history',
      '3': 71,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetPlantHistory',
      '9': 0,
      '10': 'getPlantHistory'
    },
    {
      '1': 'get_building_planning',
      '3': 72,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetBuildingPlanning',
      '9': 0,
      '10': 'getBuildingPlanning'
    },
    {
      '1': 'put_building_planning',
      '3': 73,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.PutBuildingPlanning',
      '9': 0,
      '10': 'putBuildingPlanning'
    },
    {
      '1': 'get_day_ahead_prices',
      '3': 74,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetDayAheadPrices',
      '9': 0,
      '10': 'getDayAheadPrices'
    },
    {
      '1': 'get_space_address',
      '3': 75,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetSpaceAddress',
      '9': 0,
      '10': 'getSpaceAddress'
    },
    {
      '1': 'put_space_address',
      '3': 76,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.PutSpaceAddress',
      '9': 0,
      '10': 'putSpaceAddress'
    },
    {
      '1': 'set_comfort_preference',
      '3': 77,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetComfortPreference',
      '9': 0,
      '10': 'setComfortPreference'
    },
    {
      '1': 'set_price_rule_mode',
      '3': 78,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetPriceRuleMode',
      '9': 0,
      '10': 'setPriceRuleMode'
    },
    {
      '1': 'release_heat_block',
      '3': 79,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ReleaseHeatBlock',
      '9': 0,
      '10': 'releaseHeatBlock'
    },
    {
      '1': 'list_heat_block_status',
      '3': 80,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListHeatBlockStatus',
      '9': 0,
      '10': 'listHeatBlockStatus'
    },
    {
      '1': 'get_heat_block_history',
      '3': 81,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetHeatBlockHistory',
      '9': 0,
      '10': 'getHeatBlockHistory'
    },
    {
      '1': 'get_shadow_summary',
      '3': 82,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetShadowSummary',
      '9': 0,
      '10': 'getShadowSummary'
    },
    {
      '1': 'get_energy_price_adder',
      '3': 83,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetEnergyPriceAdder',
      '9': 0,
      '10': 'getEnergyPriceAdder'
    },
    {
      '1': 'set_energy_price_adder',
      '3': 84,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetEnergyPriceAdder',
      '9': 0,
      '10': 'setEnergyPriceAdder'
    },
    {
      '1': 'get_heat_curve_view',
      '3': 85,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetHeatCurveView',
      '9': 0,
      '10': 'getHeatCurveView'
    },
    {
      '1': 'deprovision_device',
      '3': 86,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.DeprovisionDevice',
      '9': 0,
      '10': 'deprovisionDevice'
    },
    {
      '1': 'list_provisioned_devices',
      '3': 87,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ListProvisionedDevices',
      '9': 0,
      '10': 'listProvisionedDevices'
    },
    {
      '1': 'apply_heat_curve',
      '3': 88,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ApplyHeatCurve',
      '9': 0,
      '10': 'applyHeatCurve'
    },
    {
      '1': 'decline_heat_curve',
      '3': 89,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.DeclineHeatCurve',
      '9': 0,
      '10': 'declineHeatCurve'
    },
    {
      '1': 'set_heat_curve_automatic_savings',
      '3': 90,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetHeatCurveAutomaticSavings',
      '9': 0,
      '10': 'setHeatCurveAutomaticSavings'
    },
    {
      '1': 'hand_heat_curve_suggestion',
      '3': 91,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.HandHeatCurveSuggestion',
      '9': 0,
      '10': 'handHeatCurveSuggestion'
    },
    {
      '1': 'set_heat_curve_update_mode',
      '3': 92,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetHeatCurveUpdateMode',
      '9': 0,
      '10': 'setHeatCurveUpdateMode'
    },
    {
      '1': 'get_building_room_limits',
      '3': 93,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetBuildingRoomLimits',
      '9': 0,
      '10': 'getBuildingRoomLimits'
    },
    {
      '1': 'set_building_room_limits',
      '3': 94,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetBuildingRoomLimits',
      '9': 0,
      '10': 'setBuildingRoomLimits'
    },
    {
      '1': 'get_room_reason_summary',
      '3': 95,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetRoomReasonSummary',
      '9': 0,
      '10': 'getRoomReasonSummary'
    },
    {
      '1': 'put_electricity_meter',
      '3': 96,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.PutElectricityMeter',
      '9': 0,
      '10': 'putElectricityMeter'
    },
    {
      '1': 'get_space_electricity',
      '3': 97,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetSpaceElectricity',
      '9': 0,
      '10': 'getSpaceElectricity'
    },
    {
      '1': 'get_gateway_settings',
      '3': 98,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetGatewaySettings',
      '9': 0,
      '10': 'getGatewaySettings'
    },
    {
      '1': 'set_maker_text_language',
      '3': 99,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetMakerTextLanguage',
      '9': 0,
      '10': 'setMakerTextLanguage'
    },
    {
      '1': 'get_floor_backup_holds',
      '3': 100,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetFloorBackupHolds',
      '9': 0,
      '10': 'getFloorBackupHolds'
    },
    {
      '1': 'reset_floor_backup_hold',
      '3': 101,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ResetFloorBackupHold',
      '9': 0,
      '10': 'resetFloorBackupHold'
    },
    {
      '1': 'defer_open_plan_advice',
      '3': 102,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.DeferOpenPlanAdvice',
      '9': 0,
      '10': 'deferOpenPlanAdvice'
    },
    {
      '1': 'hand_open_plan_advice',
      '3': 103,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.HandOpenPlanAdvice',
      '9': 0,
      '10': 'handOpenPlanAdvice'
    },
    {
      '1': 'keep_hot_water_add_on_finding',
      '3': 104,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.KeepHotWaterAddOnFinding',
      '9': 0,
      '10': 'keepHotWaterAddOnFinding'
    },
    {
      '1': 'get_heat_source_holidays',
      '3': 105,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetHeatSourceHolidays',
      '9': 0,
      '10': 'getHeatSourceHolidays'
    },
    {
      '1': 'answer_heat_source_holiday',
      '3': 106,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.AnswerHeatSourceHoliday',
      '9': 0,
      '10': 'answerHeatSourceHoliday'
    },
    {
      '1': 'get_hot_water_busy_times',
      '3': 107,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.GetHotWaterBusyTimes',
      '9': 0,
      '10': 'getHotWaterBusyTimes'
    },
    {
      '1': 'set_hot_water_busy_times',
      '3': 108,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetHotWaterBusyTimes',
      '9': 0,
      '10': 'setHotWaterBusyTimes'
    },
    {
      '1': 'clear_hot_water_busy_times',
      '3': 109,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.ClearHotWaterBusyTimes',
      '9': 0,
      '10': 'clearHotWaterBusyTimes'
    },
    {
      '1': 'set_resident_sensors',
      '3': 110,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.webrtc.v1.SetResidentSensors',
      '9': 0,
      '10': 'setResidentSensors'
    },
  ],
  '8': [
    {'1': 'request'},
  ],
};

/// Descriptor for `ManagementRequest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List managementRequestDescriptor = $convert.base64Decode(
    'ChFNYW5hZ2VtZW50UmVxdWVzdBJHCgxjcmVhdGVfc3BhY2UYASABKAsyIi5rdXNpbnRhLmlvdC'
    '53ZWJydGMudjEuQ3JlYXRlU3BhY2VIAFILY3JlYXRlU3BhY2USRwoMdXBkYXRlX3NwYWNlGAIg'
    'ASgLMiIua3VzaW50YS5pb3Qud2VicnRjLnYxLlVwZGF0ZVNwYWNlSABSC3VwZGF0ZVNwYWNlEk'
    'cKDGRlbGV0ZV9zcGFjZRgDIAEoCzIiLmt1c2ludGEuaW90LndlYnJ0Yy52MS5EZWxldGVTcGFj'
    'ZUgAUgtkZWxldGVTcGFjZRJbChRhc3NpZ25fdXNlcl90b19zcGFjZRgEIAEoCzIoLmt1c2ludG'
    'EuaW90LndlYnJ0Yy52MS5Bc3NpZ25Vc2VyVG9TcGFjZUgAUhFhc3NpZ25Vc2VyVG9TcGFjZRJh'
    'ChZyZW1vdmVfdXNlcl9mcm9tX3NwYWNlGAUgASgLMioua3VzaW50YS5pb3Qud2VicnRjLnYxLl'
    'JlbW92ZVVzZXJGcm9tU3BhY2VIAFITcmVtb3ZlVXNlckZyb21TcGFjZRJeChVwbGFjZV9kZXZp'
    'Y2VfaW5fc3BhY2UYBiABKAsyKS5rdXNpbnRhLmlvdC53ZWJydGMudjEuUGxhY2VEZXZpY2VJbl'
    'NwYWNlSABSEnBsYWNlRGV2aWNlSW5TcGFjZRJnChhyZW1vdmVfZGV2aWNlX2Zyb21fc3BhY2UY'
    'ByABKAsyLC5rdXNpbnRhLmlvdC53ZWJydGMudjEuUmVtb3ZlRGV2aWNlRnJvbVNwYWNlSABSFX'
    'JlbW92ZURldmljZUZyb21TcGFjZRJHCgxjbGFpbV9kZXZpY2UYCCABKAsyIi5rdXNpbnRhLmlv'
    'dC53ZWJydGMudjEuQ2xhaW1EZXZpY2VIAFILY2xhaW1EZXZpY2USTQoOcmVsZWFzZV9kZXZpY2'
    'UYCSABKAsyJC5rdXNpbnRhLmlvdC53ZWJydGMudjEuUmVsZWFzZURldmljZUgAUg1yZWxlYXNl'
    'RGV2aWNlEkQKC2xpc3Rfc3BhY2VzGAogASgLMiEua3VzaW50YS5pb3Qud2VicnRjLnYxLkxpc3'
    'RTcGFjZXNIAFIKbGlzdFNwYWNlcxJXChJjcmVhdGVfZGV2aWNlX2xpbmsYCyABKAsyJy5rdXNp'
    'bnRhLmlvdC53ZWJydGMudjEuQ3JlYXRlRGV2aWNlTGlua0gAUhBjcmVhdGVEZXZpY2VMaW5rEl'
    'cKEnJlbW92ZV9kZXZpY2VfbGluaxgMIAEoCzInLmt1c2ludGEuaW90LndlYnJ0Yy52MS5SZW1v'
    'dmVEZXZpY2VMaW5rSABSEHJlbW92ZURldmljZUxpbmsSVAoRbGlzdF9kZXZpY2VfbGlua3MYDS'
    'ABKAsyJi5rdXNpbnRhLmlvdC53ZWJydGMudjEuTGlzdERldmljZUxpbmtzSABSD2xpc3REZXZp'
    'Y2VMaW5rcxJXChJ1cGRhdGVfZGV2aWNlX2xpbmsYDiABKAsyJy5rdXNpbnRhLmlvdC53ZWJydG'
    'MudjEuVXBkYXRlRGV2aWNlTGlua0gAUhB1cGRhdGVEZXZpY2VMaW5rElMKEHByb3Zpc2lvbl9k'
    'ZXZpY2UYDyABKAsyJi5rdXNpbnRhLmlvdC53ZWJydGMudjEuUHJvdmlzaW9uRGV2aWNlSABSD3'
    'Byb3Zpc2lvbkRldmljZRJOCg9zZXRfcm9vbV90YXJnZXQYECABKAsyJC5rdXNpbnRhLmlvdC53'
    'ZWJydGMudjEuU2V0Um9vbVRhcmdldEgAUg1zZXRSb29tVGFyZ2V0EmMKFmNvbmZpZ3VyZV9yb2'
    '9tX2NsaW1hdGUYESABKAsyKy5rdXNpbnRhLmlvdC53ZWJydGMudjEuQ29uZmlndXJlUm9vbUNs'
    'aW1hdGVIAFIUY29uZmlndXJlUm9vbUNsaW1hdGUSUQoQc2V0X2NsaW1hdGVfbW9kZRgSIAEoCz'
    'IlLmt1c2ludGEuaW90LndlYnJ0Yy52MS5TZXRDbGltYXRlTW9kZUgAUg5zZXRDbGltYXRlTW9k'
    'ZRJXChJsaXN0X3Jvb21fY2xpbWF0ZXMYEyABKAsyJy5rdXNpbnRhLmlvdC53ZWJydGMudjEuTG'
    'lzdFJvb21DbGltYXRlc0gAUhBsaXN0Um9vbUNsaW1hdGVzElEKEGdldF9yb29tX2hpc3RvcnkY'
    'FCABKAsyJS5rdXNpbnRhLmlvdC53ZWJydGMudjEuR2V0Um9vbUhpc3RvcnlIAFIOZ2V0Um9vbU'
    'hpc3RvcnkSYwoWZ2V0X3ByaXZhY3lfZGlzY2xvc3VyZRgVIAEoCzIrLmt1c2ludGEuaW90Lndl'
    'YnJ0Yy52MS5HZXRQcml2YWN5RGlzY2xvc3VyZUgAUhRnZXRQcml2YWN5RGlzY2xvc3VyZRJ2Ch'
    '1nZXRfYXBhcnRtZW50X2NsaW1hdGVfc3VtbWFyeRgWIAEoCzIxLmt1c2ludGEuaW90LndlYnJ0'
    'Yy52MS5HZXRBcGFydG1lbnRDbGltYXRlU3VtbWFyeUgAUhpnZXRBcGFydG1lbnRDbGltYXRlU3'
    'VtbWFyeRJcChNyZWNvbm5lY3RfY29ubmVjdG9yGBcgASgLMikua3VzaW50YS5pb3Qud2VicnRj'
    'LnYxLlJlY29ubmVjdENvbm5lY3RvckgAUhJyZWNvbm5lY3RDb25uZWN0b3ISSgoNY3JlYXRlX2'
    'ludml0ZRgYIAEoCzIjLmt1c2ludGEuaW90LndlYnJ0Yy52MS5DcmVhdGVJbnZpdGVIAFIMY3Jl'
    'YXRlSW52aXRlEkoKDXJlc2VuZF9pbnZpdGUYGSABKAsyIy5rdXNpbnRhLmlvdC53ZWJydGMudj'
    'EuUmVzZW5kSW52aXRlSABSDHJlc2VuZEludml0ZRJKCg1yZXZva2VfaW52aXRlGBogASgLMiMu'
    'a3VzaW50YS5pb3Qud2VicnRjLnYxLlJldm9rZUludml0ZUgAUgxyZXZva2VJbnZpdGUSYQoWbW'
    'Fya19pbnZpdGVfZW1haWxfc2VudBgbIAEoCzIqLmt1c2ludGEuaW90LndlYnJ0Yy52MS5NYXJr'
    'SW52aXRlRW1haWxTZW50SABSE21hcmtJbnZpdGVFbWFpbFNlbnQSVwoSbGlzdF9zcGFjZV9pbn'
    'ZpdGVzGBwgASgLMicua3VzaW50YS5pb3Qud2VicnRjLnYxLkxpc3RTcGFjZUludml0ZXNIAFIQ'
    'bGlzdFNwYWNlSW52aXRlcxJdChRhcHByb3ZlX2pvaW5fcmVxdWVzdBgdIAEoCzIpLmt1c2ludG'
    'EuaW90LndlYnJ0Yy52MS5BcHByb3ZlSm9pblJlcXVlc3RIAFISYXBwcm92ZUpvaW5SZXF1ZXN0'
    'ElQKEWRlbnlfam9pbl9yZXF1ZXN0GB4gASgLMiYua3VzaW50YS5pb3Qud2VicnRjLnYxLkRlbn'
    'lKb2luUmVxdWVzdEgAUg9kZW55Sm9pblJlcXVlc3QSXQoUbGlzdF9nYXRld2F5X21lbWJlcnMY'
    'HyABKAsyKS5rdXNpbnRhLmlvdC53ZWJydGMudjEuTGlzdEdhdGV3YXlNZW1iZXJzSABSEmxpc3'
    'RHYXRld2F5TWVtYmVycxJOCg9zZXRfbWVtYmVyX3JvbGUYICABKAsyJC5rdXNpbnRhLmlvdC53'
    'ZWJydGMudjEuU2V0TWVtYmVyUm9sZUgAUg1zZXRNZW1iZXJSb2xlEloKE3JlbW92ZV9mcm9tX2'
    'dhdGV3YXkYISABKAsyKC5rdXNpbnRhLmlvdC53ZWJydGMudjEuUmVtb3ZlRnJvbUdhdGV3YXlI'
    'AFIRcmVtb3ZlRnJvbUdhdGV3YXkSUQoQc2V0X2FjY2Vzc191bnRpbBgiIAEoCzIlLmt1c2ludG'
    'EuaW90LndlYnJ0Yy52MS5TZXRBY2Nlc3NVbnRpbEgAUg5zZXRBY2Nlc3NVbnRpbBJnChZzZXRf'
    'b3duZXJfb3JnYW5pc2F0aW9uGCMgASgLMisua3VzaW50YS5pb3Qud2VicnRjLnYxLlNldE93bm'
    'VyT3JnYW5pc2F0aW9uQgIYAUgAUhRzZXRPd25lck9yZ2FuaXNhdGlvbhJWChFyZXF1ZXN0X3By'
    'b21vdGlvbhgkIAEoCzInLmt1c2ludGEuaW90LndlYnJ0Yy52MS5SZXF1ZXN0UHJvbW90aW9uSA'
    'BSEHJlcXVlc3RQcm9tb3Rpb24SUwoQYW5zd2VyX3Byb21vdGlvbhglIAEoCzImLmt1c2ludGEu'
    'aW90LndlYnJ0Yy52MS5BbnN3ZXJQcm9tb3Rpb25IAFIPYW5zd2VyUHJvbW90aW9uEmYKF2xpc3'
    'RfcHJvbW90aW9uX3JlcXVlc3RzGCYgASgLMiwua3VzaW50YS5pb3Qud2VicnRjLnYxLkxpc3RQ'
    'cm9tb3Rpb25SZXF1ZXN0c0gAUhVsaXN0UHJvbW90aW9uUmVxdWVzdHMSRwoMbGlzdF9oZWF0aW'
    '5nGCcgASgLMiIua3VzaW50YS5pb3Qud2VicnRjLnYxLkxpc3RIZWF0aW5nSABSC2xpc3RIZWF0'
    'aW5nElQKEXB1dF9oZWF0aW5nX3BsYW50GCggASgLMiYua3VzaW50YS5pb3Qud2VicnRjLnYxLl'
    'B1dEhlYXRpbmdQbGFudEgAUg9wdXRIZWF0aW5nUGxhbnQSWgoTcHV0X2hlYXRpbmdfY2lyY3Vp'
    'dBgpIAEoCzIoLmt1c2ludGEuaW90LndlYnJ0Yy52MS5QdXRIZWF0aW5nQ2lyY3VpdEgAUhFwdX'
    'RIZWF0aW5nQ2lyY3VpdBJLCg5wdXRfZmxvb3Jfem9uZRgqIAEoCzIjLmt1c2ludGEuaW90Lndl'
    'YnJ0Yy52MS5QdXRGbG9vclpvbmVIAFIMcHV0Rmxvb3Jab25lElEKEHB1dF9jb21mb3J0X2xvYW'
    'QYKyABKAsyJS5rdXNpbnRhLmlvdC53ZWJydGMudjEuUHV0Q29tZm9ydExvYWRIAFIOcHV0Q29t'
    'Zm9ydExvYWQSYAoVcmVtb3ZlX2hlYXRpbmdfcmVjb3JkGCwgASgLMioua3VzaW50YS5pb3Qud2'
    'VicnRjLnYxLlJlbW92ZUhlYXRpbmdSZWNvcmRIAFITcmVtb3ZlSGVhdGluZ1JlY29yZBJaChNz'
    'ZXRfY29tZm9ydF93aW5kb3dzGC0gASgLMigua3VzaW50YS5pb3Qud2VicnRjLnYxLlNldENvbW'
    'ZvcnRXaW5kb3dzSABSEXNldENvbWZvcnRXaW5kb3dzEm0KGnJlcXVlc3RfYWNjb3VudF9saW5r'
    'X25vbmNlGC4gASgLMi4ua3VzaW50YS5pb3Qud2VicnRjLnYxLlJlcXVlc3RBY2NvdW50TGlua0'
    '5vbmNlSABSF3JlcXVlc3RBY2NvdW50TGlua05vbmNlElcKEmxpc3RfYWNjb3VudF9saW5rcxgv'
    'IAEoCzInLmt1c2ludGEuaW90LndlYnJ0Yy52MS5MaXN0QWNjb3VudExpbmtzSABSEGxpc3RBY2'
    'NvdW50TGlua3MSTQoOdW5saW5rX2FjY291bnQYMCABKAsyJC5rdXNpbnRhLmlvdC53ZWJydGMu'
    'djEuVW5saW5rQWNjb3VudEgAUg11bmxpbmtBY2NvdW50ElkKEmxpc3RfY29tbWlzc2lvbmluZx'
    'gxIAEoCzIoLmt1c2ludGEuaW90LndlYnJ0Yy52MS5MaXN0Q29tbWlzc2lvbmluZ0gAUhFsaXN0'
    'Q29tbWlzc2lvbmluZxJjChZwdXRfY29tbWlzc2lvbmluZ19mYWN0GDIgASgLMisua3VzaW50YS'
    '5pb3Qud2VicnRjLnYxLlB1dENvbW1pc3Npb25pbmdGYWN0SABSFHB1dENvbW1pc3Npb25pbmdG'
    'YWN0EmwKGXJlbW92ZV9jb21taXNzaW9uaW5nX2ZhY3QYMyABKAsyLi5rdXNpbnRhLmlvdC53ZW'
    'JydGMudjEuUmVtb3ZlQ29tbWlzc2lvbmluZ0ZhY3RIAFIXcmVtb3ZlQ29tbWlzc2lvbmluZ0Zh'
    'Y3QSVwoScHV0X2hvdXNlX3RlbXBsYXRlGDQgASgLMicua3VzaW50YS5pb3Qud2VicnRjLnYxLl'
    'B1dEhvdXNlVGVtcGxhdGVIAFIQcHV0SG91c2VUZW1wbGF0ZRJUChFzZXRfaG9tZV90ZW1wbGF0'
    'ZRg1IAEoCzImLmt1c2ludGEuaW90LndlYnJ0Yy52MS5TZXRIb21lVGVtcGxhdGVIAFIPc2V0SG'
    '9tZVRlbXBsYXRlEmMKFnJ1bl9jb21taXNzaW9uaW5nX3Rlc3QYNiABKAsyKy5rdXNpbnRhLmlv'
    'dC53ZWJydGMudjEuUnVuQ29tbWlzc2lvbmluZ1Rlc3RIAFIUcnVuQ29tbWlzc2lvbmluZ1Rlc3'
    'QScgobY29uY2x1ZGVfY29tbWlzc2lvbmluZ190ZXN0GDcgASgLMjAua3VzaW50YS5pb3Qud2Vi'
    'cnRjLnYxLkNvbmNsdWRlQ29tbWlzc2lvbmluZ1Rlc3RIAFIZY29uY2x1ZGVDb21taXNzaW9uaW'
    '5nVGVzdBJRChBsaXN0X2hvbWVfc2V0dXBzGDggASgLMiUua3VzaW50YS5pb3Qud2VicnRjLnYx'
    'Lkxpc3RIb21lU2V0dXBzSABSDmxpc3RIb21lU2V0dXBzEnIKG3JlcXVlc3RfY29tbWlzc2lvbm'
    'luZ19ncmFudBg5IAEoCzIwLmt1c2ludGEuaW90LndlYnJ0Yy52MS5SZXF1ZXN0Q29tbWlzc2lv'
    'bmluZ0dyYW50SABSGXJlcXVlc3RDb21taXNzaW9uaW5nR3JhbnQSbwoaYW5zd2VyX2NvbW1pc3'
    'Npb25pbmdfZ3JhbnQYOiABKAsyLy5rdXNpbnRhLmlvdC53ZWJydGMudjEuQW5zd2VyQ29tbWlz'
    'c2lvbmluZ0dyYW50SABSGGFuc3dlckNvbW1pc3Npb25pbmdHcmFudBJmChdlbmRfY29tbWlzc2'
    'lvbmluZ19ncmFudBg7IAEoCzIsLmt1c2ludGEuaW90LndlYnJ0Yy52MS5FbmRDb21taXNzaW9u'
    'aW5nR3JhbnRIAFIVZW5kQ29tbWlzc2lvbmluZ0dyYW50EmwKGWxpc3RfY29tbWlzc2lvbmluZ1'
    '9ncmFudHMYPCABKAsyLi5rdXNpbnRhLmlvdC53ZWJydGMudjEuTGlzdENvbW1pc3Npb25pbmdH'
    'cmFudHNIAFIXbGlzdENvbW1pc3Npb25pbmdHcmFudHMSTgoPc2V0X2Fzc2V0X293bmVyGD0gAS'
    'gLMiQua3VzaW50YS5pb3Qud2VicnRjLnYxLlNldEFzc2V0T3duZXJIAFINc2V0QXNzZXRPd25l'
    'chJjChZkZW1vdGVfaG91c2Vob2xkX2FkbWluGD4gASgLMisua3VzaW50YS5pb3Qud2VicnRjLn'
    'YxLkRlbW90ZUhvdXNlaG9sZEFkbWluSABSFGRlbW90ZUhvdXNlaG9sZEFkbWluEmkKGHN0YXJ0'
    'X2hvdXNlaG9sZF9oYW5kb3Zlchg/IAEoCzItLmt1c2ludGEuaW90LndlYnJ0Yy52MS5TdGFydE'
    'hvdXNlaG9sZEhhbmRvdmVySABSFnN0YXJ0SG91c2Vob2xkSGFuZG92ZXISbwoaY29uZmlybV9o'
    'b3VzZWhvbGRfaGFuZG92ZXIYQCABKAsyLy5rdXNpbnRhLmlvdC53ZWJydGMudjEuQ29uZmlybU'
    'hvdXNlaG9sZEhhbmRvdmVySABSGGNvbmZpcm1Ib3VzZWhvbGRIYW5kb3ZlchJsChljYW5jZWxf'
    'aG91c2Vob2xkX2hhbmRvdmVyGEEgASgLMi4ua3VzaW50YS5pb3Qud2VicnRjLnYxLkNhbmNlbE'
    'hvdXNlaG9sZEhhbmRvdmVySABSF2NhbmNlbEhvdXNlaG9sZEhhbmRvdmVyEmkKGGxpc3RfaG91'
    'c2Vob2xkX2hhbmRvdmVycxhCIAEoCzItLmt1c2ludGEuaW90LndlYnJ0Yy52MS5MaXN0SG91c2'
    'Vob2xkSGFuZG92ZXJzSABSFmxpc3RIb3VzZWhvbGRIYW5kb3ZlcnMSYAoVZXhwb3J0X2hvdXNl'
    'aG9sZF9kYXRhGEMgASgLMioua3VzaW50YS5pb3Qud2VicnRjLnYxLkV4cG9ydEhvdXNlaG9sZE'
    'RhdGFIAFITZXhwb3J0SG91c2Vob2xkRGF0YRJICg1zZXRfaG9tZV9uYW1lGEQgASgLMiIua3Vz'
    'aW50YS5pb3Qud2VicnRjLnYxLlNldEhvbWVOYW1lSABSC3NldEhvbWVOYW1lEmAKFWNsZWFyX2'
    'NsaW1hdGVfaGlzdG9yeRhFIAEoCzIqLmt1c2ludGEuaW90LndlYnJ0Yy52MS5DbGVhckNsaW1h'
    'dGVIaXN0b3J5SABSE2NsZWFyQ2xpbWF0ZUhpc3RvcnkSXgoVc2V0X2lubmVyX3Jvb21fbGltaX'
    'RzGEYgASgLMikua3VzaW50YS5pb3Qud2VicnRjLnYxLlNldElubmVyUm9vbUxpbWl0c0gAUhJz'
    'ZXRJbm5lclJvb21MaW1pdHMSVAoRZ2V0X3BsYW50X2hpc3RvcnkYRyABKAsyJi5rdXNpbnRhLm'
    'lvdC53ZWJydGMudjEuR2V0UGxhbnRIaXN0b3J5SABSD2dldFBsYW50SGlzdG9yeRJgChVnZXRf'
    'YnVpbGRpbmdfcGxhbm5pbmcYSCABKAsyKi5rdXNpbnRhLmlvdC53ZWJydGMudjEuR2V0QnVpbG'
    'RpbmdQbGFubmluZ0gAUhNnZXRCdWlsZGluZ1BsYW5uaW5nEmAKFXB1dF9idWlsZGluZ19wbGFu'
    'bmluZxhJIAEoCzIqLmt1c2ludGEuaW90LndlYnJ0Yy52MS5QdXRCdWlsZGluZ1BsYW5uaW5nSA'
    'BSE3B1dEJ1aWxkaW5nUGxhbm5pbmcSWwoUZ2V0X2RheV9haGVhZF9wcmljZXMYSiABKAsyKC5r'
    'dXNpbnRhLmlvdC53ZWJydGMudjEuR2V0RGF5QWhlYWRQcmljZXNIAFIRZ2V0RGF5QWhlYWRQcm'
    'ljZXMSVAoRZ2V0X3NwYWNlX2FkZHJlc3MYSyABKAsyJi5rdXNpbnRhLmlvdC53ZWJydGMudjEu'
    'R2V0U3BhY2VBZGRyZXNzSABSD2dldFNwYWNlQWRkcmVzcxJUChFwdXRfc3BhY2VfYWRkcmVzcx'
    'hMIAEoCzImLmt1c2ludGEuaW90LndlYnJ0Yy52MS5QdXRTcGFjZUFkZHJlc3NIAFIPcHV0U3Bh'
    'Y2VBZGRyZXNzEmMKFnNldF9jb21mb3J0X3ByZWZlcmVuY2UYTSABKAsyKy5rdXNpbnRhLmlvdC'
    '53ZWJydGMudjEuU2V0Q29tZm9ydFByZWZlcmVuY2VIAFIUc2V0Q29tZm9ydFByZWZlcmVuY2US'
    'WAoTc2V0X3ByaWNlX3J1bGVfbW9kZRhOIAEoCzInLmt1c2ludGEuaW90LndlYnJ0Yy52MS5TZX'
    'RQcmljZVJ1bGVNb2RlSABSEHNldFByaWNlUnVsZU1vZGUSVwoScmVsZWFzZV9oZWF0X2Jsb2Nr'
    'GE8gASgLMicua3VzaW50YS5pb3Qud2VicnRjLnYxLlJlbGVhc2VIZWF0QmxvY2tIAFIQcmVsZW'
    'FzZUhlYXRCbG9jaxJhChZsaXN0X2hlYXRfYmxvY2tfc3RhdHVzGFAgASgLMioua3VzaW50YS5p'
    'b3Qud2VicnRjLnYxLkxpc3RIZWF0QmxvY2tTdGF0dXNIAFITbGlzdEhlYXRCbG9ja1N0YXR1cx'
    'JhChZnZXRfaGVhdF9ibG9ja19oaXN0b3J5GFEgASgLMioua3VzaW50YS5pb3Qud2VicnRjLnYx'
    'LkdldEhlYXRCbG9ja0hpc3RvcnlIAFITZ2V0SGVhdEJsb2NrSGlzdG9yeRJXChJnZXRfc2hhZG'
    '93X3N1bW1hcnkYUiABKAsyJy5rdXNpbnRhLmlvdC53ZWJydGMudjEuR2V0U2hhZG93U3VtbWFy'
    'eUgAUhBnZXRTaGFkb3dTdW1tYXJ5EmEKFmdldF9lbmVyZ3lfcHJpY2VfYWRkZXIYUyABKAsyKi'
    '5rdXNpbnRhLmlvdC53ZWJydGMudjEuR2V0RW5lcmd5UHJpY2VBZGRlckgAUhNnZXRFbmVyZ3lQ'
    'cmljZUFkZGVyEmEKFnNldF9lbmVyZ3lfcHJpY2VfYWRkZXIYVCABKAsyKi5rdXNpbnRhLmlvdC'
    '53ZWJydGMudjEuU2V0RW5lcmd5UHJpY2VBZGRlckgAUhNzZXRFbmVyZ3lQcmljZUFkZGVyElgK'
    'E2dldF9oZWF0X2N1cnZlX3ZpZXcYVSABKAsyJy5rdXNpbnRhLmlvdC53ZWJydGMudjEuR2V0SG'
    'VhdEN1cnZlVmlld0gAUhBnZXRIZWF0Q3VydmVWaWV3ElkKEmRlcHJvdmlzaW9uX2RldmljZRhW'
    'IAEoCzIoLmt1c2ludGEuaW90LndlYnJ0Yy52MS5EZXByb3Zpc2lvbkRldmljZUgAUhFkZXByb3'
    'Zpc2lvbkRldmljZRJpChhsaXN0X3Byb3Zpc2lvbmVkX2RldmljZXMYVyABKAsyLS5rdXNpbnRh'
    'LmlvdC53ZWJydGMudjEuTGlzdFByb3Zpc2lvbmVkRGV2aWNlc0gAUhZsaXN0UHJvdmlzaW9uZW'
    'REZXZpY2VzElEKEGFwcGx5X2hlYXRfY3VydmUYWCABKAsyJS5rdXNpbnRhLmlvdC53ZWJydGMu'
    'djEuQXBwbHlIZWF0Q3VydmVIAFIOYXBwbHlIZWF0Q3VydmUSVwoSZGVjbGluZV9oZWF0X2N1cn'
    'ZlGFkgASgLMicua3VzaW50YS5pb3Qud2VicnRjLnYxLkRlY2xpbmVIZWF0Q3VydmVIAFIQZGVj'
    'bGluZUhlYXRDdXJ2ZRJ9CiBzZXRfaGVhdF9jdXJ2ZV9hdXRvbWF0aWNfc2F2aW5ncxhaIAEoCz'
    'IzLmt1c2ludGEuaW90LndlYnJ0Yy52MS5TZXRIZWF0Q3VydmVBdXRvbWF0aWNTYXZpbmdzSABS'
    'HHNldEhlYXRDdXJ2ZUF1dG9tYXRpY1NhdmluZ3MSbQoaaGFuZF9oZWF0X2N1cnZlX3N1Z2dlc3'
    'Rpb24YWyABKAsyLi5rdXNpbnRhLmlvdC53ZWJydGMudjEuSGFuZEhlYXRDdXJ2ZVN1Z2dlc3Rp'
    'b25IAFIXaGFuZEhlYXRDdXJ2ZVN1Z2dlc3Rpb24Sawoac2V0X2hlYXRfY3VydmVfdXBkYXRlX2'
    '1vZGUYXCABKAsyLS5rdXNpbnRhLmlvdC53ZWJydGMudjEuU2V0SGVhdEN1cnZlVXBkYXRlTW9k'
    'ZUgAUhZzZXRIZWF0Q3VydmVVcGRhdGVNb2RlEmcKGGdldF9idWlsZGluZ19yb29tX2xpbWl0cx'
    'hdIAEoCzIsLmt1c2ludGEuaW90LndlYnJ0Yy52MS5HZXRCdWlsZGluZ1Jvb21MaW1pdHNIAFIV'
    'Z2V0QnVpbGRpbmdSb29tTGltaXRzEmcKGHNldF9idWlsZGluZ19yb29tX2xpbWl0cxheIAEoCz'
    'IsLmt1c2ludGEuaW90LndlYnJ0Yy52MS5TZXRCdWlsZGluZ1Jvb21MaW1pdHNIAFIVc2V0QnVp'
    'bGRpbmdSb29tTGltaXRzEmQKF2dldF9yb29tX3JlYXNvbl9zdW1tYXJ5GF8gASgLMisua3VzaW'
    '50YS5pb3Qud2VicnRjLnYxLkdldFJvb21SZWFzb25TdW1tYXJ5SABSFGdldFJvb21SZWFzb25T'
    'dW1tYXJ5EmAKFXB1dF9lbGVjdHJpY2l0eV9tZXRlchhgIAEoCzIqLmt1c2ludGEuaW90LndlYn'
    'J0Yy52MS5QdXRFbGVjdHJpY2l0eU1ldGVySABSE3B1dEVsZWN0cmljaXR5TWV0ZXISYAoVZ2V0'
    'X3NwYWNlX2VsZWN0cmljaXR5GGEgASgLMioua3VzaW50YS5pb3Qud2VicnRjLnYxLkdldFNwYW'
    'NlRWxlY3RyaWNpdHlIAFITZ2V0U3BhY2VFbGVjdHJpY2l0eRJdChRnZXRfZ2F0ZXdheV9zZXR0'
    'aW5ncxhiIAEoCzIpLmt1c2ludGEuaW90LndlYnJ0Yy52MS5HZXRHYXRld2F5U2V0dGluZ3NIAF'
    'ISZ2V0R2F0ZXdheVNldHRpbmdzEmQKF3NldF9tYWtlcl90ZXh0X2xhbmd1YWdlGGMgASgLMisu'
    'a3VzaW50YS5pb3Qud2VicnRjLnYxLlNldE1ha2VyVGV4dExhbmd1YWdlSABSFHNldE1ha2VyVG'
    'V4dExhbmd1YWdlEmEKFmdldF9mbG9vcl9iYWNrdXBfaG9sZHMYZCABKAsyKi5rdXNpbnRhLmlv'
    'dC53ZWJydGMudjEuR2V0Rmxvb3JCYWNrdXBIb2xkc0gAUhNnZXRGbG9vckJhY2t1cEhvbGRzEm'
    'QKF3Jlc2V0X2Zsb29yX2JhY2t1cF9ob2xkGGUgASgLMisua3VzaW50YS5pb3Qud2VicnRjLnYx'
    'LlJlc2V0Rmxvb3JCYWNrdXBIb2xkSABSFHJlc2V0Rmxvb3JCYWNrdXBIb2xkEmEKFmRlZmVyX2'
    '9wZW5fcGxhbl9hZHZpY2UYZiABKAsyKi5rdXNpbnRhLmlvdC53ZWJydGMudjEuRGVmZXJPcGVu'
    'UGxhbkFkdmljZUgAUhNkZWZlck9wZW5QbGFuQWR2aWNlEl4KFWhhbmRfb3Blbl9wbGFuX2Fkdm'
    'ljZRhnIAEoCzIpLmt1c2ludGEuaW90LndlYnJ0Yy52MS5IYW5kT3BlblBsYW5BZHZpY2VIAFIS'
    'aGFuZE9wZW5QbGFuQWR2aWNlEnIKHWtlZXBfaG90X3dhdGVyX2FkZF9vbl9maW5kaW5nGGggAS'
    'gLMi8ua3VzaW50YS5pb3Qud2VicnRjLnYxLktlZXBIb3RXYXRlckFkZE9uRmluZGluZ0gAUhhr'
    'ZWVwSG90V2F0ZXJBZGRPbkZpbmRpbmcSZwoYZ2V0X2hlYXRfc291cmNlX2hvbGlkYXlzGGkgAS'
    'gLMiwua3VzaW50YS5pb3Qud2VicnRjLnYxLkdldEhlYXRTb3VyY2VIb2xpZGF5c0gAUhVnZXRI'
    'ZWF0U291cmNlSG9saWRheXMSbQoaYW5zd2VyX2hlYXRfc291cmNlX2hvbGlkYXkYaiABKAsyLi'
    '5rdXNpbnRhLmlvdC53ZWJydGMudjEuQW5zd2VySGVhdFNvdXJjZUhvbGlkYXlIAFIXYW5zd2Vy'
    'SGVhdFNvdXJjZUhvbGlkYXkSZQoYZ2V0X2hvdF93YXRlcl9idXN5X3RpbWVzGGsgASgLMisua3'
    'VzaW50YS5pb3Qud2VicnRjLnYxLkdldEhvdFdhdGVyQnVzeVRpbWVzSABSFGdldEhvdFdhdGVy'
    'QnVzeVRpbWVzEmUKGHNldF9ob3Rfd2F0ZXJfYnVzeV90aW1lcxhsIAEoCzIrLmt1c2ludGEuaW'
    '90LndlYnJ0Yy52MS5TZXRIb3RXYXRlckJ1c3lUaW1lc0gAUhRzZXRIb3RXYXRlckJ1c3lUaW1l'
    'cxJrChpjbGVhcl9ob3Rfd2F0ZXJfYnVzeV90aW1lcxhtIAEoCzItLmt1c2ludGEuaW90LndlYn'
    'J0Yy52MS5DbGVhckhvdFdhdGVyQnVzeVRpbWVzSABSFmNsZWFySG90V2F0ZXJCdXN5VGltZXMS'
    'XQoUc2V0X3Jlc2lkZW50X3NlbnNvcnMYbiABKAsyKS5rdXNpbnRhLmlvdC53ZWJydGMudjEuU2'
    'V0UmVzaWRlbnRTZW5zb3JzSABSEnNldFJlc2lkZW50U2Vuc29yc0IJCgdyZXF1ZXN0');
