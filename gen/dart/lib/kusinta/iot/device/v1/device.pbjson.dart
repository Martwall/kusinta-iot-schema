// This is a generated file - do not edit.
//
// Generated from kusinta/iot/device/v1/device.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use heatSourceProductionDescriptor instead')
const HeatSourceProduction$json = {
  '1': 'HeatSourceProduction',
  '2': [
    {'1': 'HEAT_SOURCE_PRODUCTION_UNSPECIFIED', '2': 0},
    {'1': 'HEAT_SOURCE_PRODUCTION_OFF', '2': 1},
    {'1': 'HEAT_SOURCE_PRODUCTION_SPACE_HEATING', '2': 2},
    {'1': 'HEAT_SOURCE_PRODUCTION_HOT_WATER', '2': 3},
    {'1': 'HEAT_SOURCE_PRODUCTION_POOL', '2': 4},
    {'1': 'HEAT_SOURCE_PRODUCTION_COOLING', '2': 5},
    {'1': 'HEAT_SOURCE_PRODUCTION_OTHER', '2': 6},
    {'1': 'HEAT_SOURCE_PRODUCTION_TRANSFER', '2': 7},
  ],
};

/// Descriptor for `HeatSourceProduction`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List heatSourceProductionDescriptor = $convert.base64Decode(
    'ChRIZWF0U291cmNlUHJvZHVjdGlvbhImCiJIRUFUX1NPVVJDRV9QUk9EVUNUSU9OX1VOU1BFQ0'
    'lGSUVEEAASHgoaSEVBVF9TT1VSQ0VfUFJPRFVDVElPTl9PRkYQARIoCiRIRUFUX1NPVVJDRV9Q'
    'Uk9EVUNUSU9OX1NQQUNFX0hFQVRJTkcQAhIkCiBIRUFUX1NPVVJDRV9QUk9EVUNUSU9OX0hPVF'
    '9XQVRFUhADEh8KG0hFQVRfU09VUkNFX1BST0RVQ1RJT05fUE9PTBAEEiIKHkhFQVRfU09VUkNF'
    'X1BST0RVQ1RJT05fQ09PTElORxAFEiAKHEhFQVRfU09VUkNFX1BST0RVQ1RJT05fT1RIRVIQBh'
    'IjCh9IRUFUX1NPVVJDRV9QUk9EVUNUSU9OX1RSQU5TRkVSEAc=');

@$core.Deprecated('Use heatSourceOperatingModeDescriptor instead')
const HeatSourceOperatingMode$json = {
  '1': 'HeatSourceOperatingMode',
  '2': [
    {'1': 'HEAT_SOURCE_OPERATING_MODE_UNSPECIFIED', '2': 0},
    {'1': 'HEAT_SOURCE_OPERATING_MODE_AUTOMATIC', '2': 1},
    {'1': 'HEAT_SOURCE_OPERATING_MODE_MANUAL', '2': 2},
    {'1': 'HEAT_SOURCE_OPERATING_MODE_ADD_ON_ONLY', '2': 3},
    {'1': 'HEAT_SOURCE_OPERATING_MODE_OTHER', '2': 4},
  ],
};

/// Descriptor for `HeatSourceOperatingMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List heatSourceOperatingModeDescriptor = $convert.base64Decode(
    'ChdIZWF0U291cmNlT3BlcmF0aW5nTW9kZRIqCiZIRUFUX1NPVVJDRV9PUEVSQVRJTkdfTU9ERV'
    '9VTlNQRUNJRklFRBAAEigKJEhFQVRfU09VUkNFX09QRVJBVElOR19NT0RFX0FVVE9NQVRJQxAB'
    'EiUKIUhFQVRfU09VUkNFX09QRVJBVElOR19NT0RFX01BTlVBTBACEioKJkhFQVRfU09VUkNFX0'
    '9QRVJBVElOR19NT0RFX0FERF9PTl9PTkxZEAMSJAogSEVBVF9TT1VSQ0VfT1BFUkFUSU5HX01P'
    'REVfT1RIRVIQBA==');

@$core.Deprecated('Use hotWaterComfortModeDescriptor instead')
const HotWaterComfortMode$json = {
  '1': 'HotWaterComfortMode',
  '2': [
    {'1': 'HOT_WATER_COMFORT_MODE_UNSPECIFIED', '2': 0},
    {'1': 'HOT_WATER_COMFORT_MODE_ECONOMY', '2': 1},
    {'1': 'HOT_WATER_COMFORT_MODE_NORMAL', '2': 2},
    {'1': 'HOT_WATER_COMFORT_MODE_LUXURY', '2': 3},
    {'1': 'HOT_WATER_COMFORT_MODE_OTHER', '2': 4},
  ],
};

/// Descriptor for `HotWaterComfortMode`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List hotWaterComfortModeDescriptor = $convert.base64Decode(
    'ChNIb3RXYXRlckNvbWZvcnRNb2RlEiYKIkhPVF9XQVRFUl9DT01GT1JUX01PREVfVU5TUEVDSU'
    'ZJRUQQABIiCh5IT1RfV0FURVJfQ09NRk9SVF9NT0RFX0VDT05PTVkQARIhCh1IT1RfV0FURVJf'
    'Q09NRk9SVF9NT0RFX05PUk1BTBACEiEKHUhPVF9XQVRFUl9DT01GT1JUX01PREVfTFVYVVJZEA'
    'MSIAocSE9UX1dBVEVSX0NPTUZPUlRfTU9ERV9PVEhFUhAE');

@$core.Deprecated('Use compressorStateDescriptor instead')
const CompressorState$json = {
  '1': 'CompressorState',
  '2': [
    {'1': 'COMPRESSOR_STATE_UNSPECIFIED', '2': 0},
    {'1': 'COMPRESSOR_STATE_STOPPED', '2': 1},
    {'1': 'COMPRESSOR_STATE_STARTING', '2': 2},
    {'1': 'COMPRESSOR_STATE_RUNNING', '2': 3},
    {'1': 'COMPRESSOR_STATE_STOPPING', '2': 4},
    {'1': 'COMPRESSOR_STATE_BLOCKED', '2': 5},
  ],
};

/// Descriptor for `CompressorState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List compressorStateDescriptor = $convert.base64Decode(
    'Cg9Db21wcmVzc29yU3RhdGUSIAocQ09NUFJFU1NPUl9TVEFURV9VTlNQRUNJRklFRBAAEhwKGE'
    'NPTVBSRVNTT1JfU1RBVEVfU1RPUFBFRBABEh0KGUNPTVBSRVNTT1JfU1RBVEVfU1RBUlRJTkcQ'
    'AhIcChhDT01QUkVTU09SX1NUQVRFX1JVTk5JTkcQAxIdChlDT01QUkVTU09SX1NUQVRFX1NUT1'
    'BQSU5HEAQSHAoYQ09NUFJFU1NPUl9TVEFURV9CTE9DS0VEEAU=');

@$core.Deprecated('Use addOnHeatStateDescriptor instead')
const AddOnHeatState$json = {
  '1': 'AddOnHeatState',
  '2': [
    {'1': 'ADD_ON_HEAT_STATE_UNSPECIFIED', '2': 0},
    {'1': 'ADD_ON_HEAT_STATE_OFF', '2': 1},
    {'1': 'ADD_ON_HEAT_STATE_ACTIVE', '2': 2},
    {'1': 'ADD_ON_HEAT_STATE_BLOCKED', '2': 3},
    {'1': 'ADD_ON_HEAT_STATE_ALARM', '2': 4},
  ],
};

/// Descriptor for `AddOnHeatState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List addOnHeatStateDescriptor = $convert.base64Decode(
    'Cg5BZGRPbkhlYXRTdGF0ZRIhCh1BRERfT05fSEVBVF9TVEFURV9VTlNQRUNJRklFRBAAEhkKFU'
    'FERF9PTl9IRUFUX1NUQVRFX09GRhABEhwKGEFERF9PTl9IRUFUX1NUQVRFX0FDVElWRRACEh0K'
    'GUFERF9PTl9IRUFUX1NUQVRFX0JMT0NLRUQQAxIbChdBRERfT05fSEVBVF9TVEFURV9BTEFSTR'
    'AE');

@$core.Deprecated('Use radioQualityDescriptor instead')
const RadioQuality$json = {
  '1': 'RadioQuality',
  '2': [
    {'1': 'RADIO_QUALITY_UNSPECIFIED', '2': 0},
    {'1': 'RADIO_QUALITY_GOOD', '2': 1},
    {'1': 'RADIO_QUALITY_FAIR', '2': 2},
    {'1': 'RADIO_QUALITY_POOR', '2': 3},
  ],
};

/// Descriptor for `RadioQuality`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List radioQualityDescriptor = $convert.base64Decode(
    'CgxSYWRpb1F1YWxpdHkSHQoZUkFESU9fUVVBTElUWV9VTlNQRUNJRklFRBAAEhYKElJBRElPX1'
    'FVQUxJVFlfR09PRBABEhYKElJBRElPX1FVQUxJVFlfRkFJUhACEhYKElJBRElPX1FVQUxJVFlf'
    'UE9PUhAD');

@$core.Deprecated('Use attentionReasonDescriptor instead')
const AttentionReason$json = {
  '1': 'AttentionReason',
  '2': [
    {'1': 'ATTENTION_REASON_UNSPECIFIED', '2': 0},
    {'1': 'ATTENTION_REASON_VALVE_NOT_CALIBRATED', '2': 1},
    {'1': 'ATTENTION_REASON_TEMPERATURE_SENSOR_FAILED', '2': 2},
  ],
};

/// Descriptor for `AttentionReason`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List attentionReasonDescriptor = $convert.base64Decode(
    'Cg9BdHRlbnRpb25SZWFzb24SIAocQVRURU5USU9OX1JFQVNPTl9VTlNQRUNJRklFRBAAEikKJU'
    'FUVEVOVElPTl9SRUFTT05fVkFMVkVfTk9UX0NBTElCUkFURUQQARIuCipBVFRFTlRJT05fUkVB'
    'U09OX1RFTVBFUkFUVVJFX1NFTlNPUl9GQUlMRUQQAg==');

@$core.Deprecated('Use endpointDescriptor instead')
const Endpoint$json = {
  '1': 'Endpoint',
  '2': [
    {'1': 'endpoint_id', '3': 1, '4': 1, '5': 13, '10': 'endpointId'},
    {
      '1': 'matter_device_type_id',
      '3': 2,
      '4': 1,
      '5': 13,
      '10': 'matterDeviceTypeId'
    },
    {
      '1': 'thermostat',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.ThermostatProperties',
      '9': 0,
      '10': 'thermostat'
    },
    {
      '1': 'temperature_sensor',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.TemperatureSensorProperties',
      '9': 0,
      '10': 'temperatureSensor'
    },
    {
      '1': 'humidity_sensor',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.HumiditySensorProperties',
      '9': 0,
      '10': 'humiditySensor'
    },
    {
      '1': 'occupancy_sensor',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.OccupancySensorProperties',
      '9': 0,
      '10': 'occupancySensor'
    },
    {
      '1': 'contact_sensor',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.ContactSensorProperties',
      '9': 0,
      '10': 'contactSensor'
    },
    {
      '1': 'window_covering',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.WindowCoveringProperties',
      '9': 0,
      '10': 'windowCovering'
    },
    {
      '1': 'door_lock',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.DoorLockProperties',
      '9': 0,
      '10': 'doorLock'
    },
    {
      '1': 'on_off_light',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.OnOffLightProperties',
      '9': 0,
      '10': 'onOffLight'
    },
    {
      '1': 'dimmable_light',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.DimmableLightProperties',
      '9': 0,
      '10': 'dimmableLight'
    },
    {
      '1': 'color_temp_light',
      '3': 12,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.ColorTemperatureLightProperties',
      '9': 0,
      '10': 'colorTempLight'
    },
    {
      '1': 'energy_sensor',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.EnergySensorProperties',
      '9': 0,
      '10': 'energySensor'
    },
    {
      '1': 'pressure_sensor',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.PressureSensorProperties',
      '9': 0,
      '10': 'pressureSensor'
    },
    {
      '1': 'power_source',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.PowerSourceProperties',
      '9': 0,
      '10': 'powerSource'
    },
    {
      '1': 'hm_thermostat',
      '3': 50,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.vendor.homematic.v1.HmThermostatProps',
      '9': 1,
      '10': 'hmThermostat'
    },
    {
      '1': 'hm_maintenance',
      '3': 51,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.vendor.homematic.v1.HmMaintenanceProps',
      '9': 1,
      '10': 'hmMaintenance'
    },
    {
      '1': 'radio_link',
      '3': 52,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.RadioLink',
      '10': 'radioLink'
    },
    {
      '1': 'heat_source',
      '3': 53,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.HeatSourceReadings',
      '10': 'heatSource'
    },
    {
      '1': 'attention',
      '3': 54,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.DeviceAttention',
      '10': 'attention'
    },
    {
      '1': 'clusters',
      '3': 16,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.device.v1.ClusterState',
      '10': 'clusters'
    },
    {
      '1': 'vendor_attribute_names',
      '3': 17,
      '4': 3,
      '5': 9,
      '10': 'vendorAttributeNames'
    },
    {
      '1': 'vendor_attribute_behaviours',
      '3': 18,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.device.v1.Endpoint.VendorAttributeBehavioursEntry',
      '10': 'vendorAttributeBehaviours'
    },
  ],
  '3': [Endpoint_VendorAttributeBehavioursEntry$json],
  '8': [
    {'1': 'matter_properties'},
    {'1': 'vendor_properties'},
  ],
};

@$core.Deprecated('Use endpointDescriptor instead')
const Endpoint_VendorAttributeBehavioursEntry$json = {
  '1': 'VendorAttributeBehavioursEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {
      '1': 'value',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.AttributeBehaviour',
      '10': 'value'
    },
  ],
  '7': {'7': true},
};

/// Descriptor for `Endpoint`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List endpointDescriptor = $convert.base64Decode(
    'CghFbmRwb2ludBIfCgtlbmRwb2ludF9pZBgBIAEoDVIKZW5kcG9pbnRJZBIxChVtYXR0ZXJfZG'
    'V2aWNlX3R5cGVfaWQYAiABKA1SEm1hdHRlckRldmljZVR5cGVJZBJNCgp0aGVybW9zdGF0GAMg'
    'ASgLMisua3VzaW50YS5pb3QuZGV2aWNlLnYxLlRoZXJtb3N0YXRQcm9wZXJ0aWVzSABSCnRoZX'
    'Jtb3N0YXQSYwoSdGVtcGVyYXR1cmVfc2Vuc29yGAQgASgLMjIua3VzaW50YS5pb3QuZGV2aWNl'
    'LnYxLlRlbXBlcmF0dXJlU2Vuc29yUHJvcGVydGllc0gAUhF0ZW1wZXJhdHVyZVNlbnNvchJaCg'
    '9odW1pZGl0eV9zZW5zb3IYBSABKAsyLy5rdXNpbnRhLmlvdC5kZXZpY2UudjEuSHVtaWRpdHlT'
    'ZW5zb3JQcm9wZXJ0aWVzSABSDmh1bWlkaXR5U2Vuc29yEl0KEG9jY3VwYW5jeV9zZW5zb3IYBi'
    'ABKAsyMC5rdXNpbnRhLmlvdC5kZXZpY2UudjEuT2NjdXBhbmN5U2Vuc29yUHJvcGVydGllc0gA'
    'Ug9vY2N1cGFuY3lTZW5zb3ISVwoOY29udGFjdF9zZW5zb3IYByABKAsyLi5rdXNpbnRhLmlvdC'
    '5kZXZpY2UudjEuQ29udGFjdFNlbnNvclByb3BlcnRpZXNIAFINY29udGFjdFNlbnNvchJaCg93'
    'aW5kb3dfY292ZXJpbmcYCCABKAsyLy5rdXNpbnRhLmlvdC5kZXZpY2UudjEuV2luZG93Q292ZX'
    'JpbmdQcm9wZXJ0aWVzSABSDndpbmRvd0NvdmVyaW5nEkgKCWRvb3JfbG9jaxgJIAEoCzIpLmt1'
    'c2ludGEuaW90LmRldmljZS52MS5Eb29yTG9ja1Byb3BlcnRpZXNIAFIIZG9vckxvY2sSTwoMb2'
    '5fb2ZmX2xpZ2h0GAogASgLMisua3VzaW50YS5pb3QuZGV2aWNlLnYxLk9uT2ZmTGlnaHRQcm9w'
    'ZXJ0aWVzSABSCm9uT2ZmTGlnaHQSVwoOZGltbWFibGVfbGlnaHQYCyABKAsyLi5rdXNpbnRhLm'
    'lvdC5kZXZpY2UudjEuRGltbWFibGVMaWdodFByb3BlcnRpZXNIAFINZGltbWFibGVMaWdodBJi'
    'ChBjb2xvcl90ZW1wX2xpZ2h0GAwgASgLMjYua3VzaW50YS5pb3QuZGV2aWNlLnYxLkNvbG9yVG'
    'VtcGVyYXR1cmVMaWdodFByb3BlcnRpZXNIAFIOY29sb3JUZW1wTGlnaHQSVAoNZW5lcmd5X3Nl'
    'bnNvchgNIAEoCzItLmt1c2ludGEuaW90LmRldmljZS52MS5FbmVyZ3lTZW5zb3JQcm9wZXJ0aW'
    'VzSABSDGVuZXJneVNlbnNvchJaCg9wcmVzc3VyZV9zZW5zb3IYDiABKAsyLy5rdXNpbnRhLmlv'
    'dC5kZXZpY2UudjEuUHJlc3N1cmVTZW5zb3JQcm9wZXJ0aWVzSABSDnByZXNzdXJlU2Vuc29yEl'
    'EKDHBvd2VyX3NvdXJjZRgPIAEoCzIsLmt1c2ludGEuaW90LmRldmljZS52MS5Qb3dlclNvdXJj'
    'ZVByb3BlcnRpZXNIAFILcG93ZXJTb3VyY2USWQoNaG1fdGhlcm1vc3RhdBgyIAEoCzIyLmt1c2'
    'ludGEuaW90LnZlbmRvci5ob21lbWF0aWMudjEuSG1UaGVybW9zdGF0UHJvcHNIAVIMaG1UaGVy'
    'bW9zdGF0ElwKDmhtX21haW50ZW5hbmNlGDMgASgLMjMua3VzaW50YS5pb3QudmVuZG9yLmhvbW'
    'VtYXRpYy52MS5IbU1haW50ZW5hbmNlUHJvcHNIAVINaG1NYWludGVuYW5jZRI/CgpyYWRpb19s'
    'aW5rGDQgASgLMiAua3VzaW50YS5pb3QuZGV2aWNlLnYxLlJhZGlvTGlua1IJcmFkaW9MaW5rEk'
    'oKC2hlYXRfc291cmNlGDUgASgLMikua3VzaW50YS5pb3QuZGV2aWNlLnYxLkhlYXRTb3VyY2VS'
    'ZWFkaW5nc1IKaGVhdFNvdXJjZRJECglhdHRlbnRpb24YNiABKAsyJi5rdXNpbnRhLmlvdC5kZX'
    'ZpY2UudjEuRGV2aWNlQXR0ZW50aW9uUglhdHRlbnRpb24SPwoIY2x1c3RlcnMYECADKAsyIy5r'
    'dXNpbnRhLmlvdC5kZXZpY2UudjEuQ2x1c3RlclN0YXRlUghjbHVzdGVycxI0ChZ2ZW5kb3JfYX'
    'R0cmlidXRlX25hbWVzGBEgAygJUhR2ZW5kb3JBdHRyaWJ1dGVOYW1lcxJ+Cht2ZW5kb3JfYXR0'
    'cmlidXRlX2JlaGF2aW91cnMYEiADKAsyPi5rdXNpbnRhLmlvdC5kZXZpY2UudjEuRW5kcG9pbn'
    'QuVmVuZG9yQXR0cmlidXRlQmVoYXZpb3Vyc0VudHJ5Uhl2ZW5kb3JBdHRyaWJ1dGVCZWhhdmlv'
    'dXJzGncKHlZlbmRvckF0dHJpYnV0ZUJlaGF2aW91cnNFbnRyeRIQCgNrZXkYASABKAlSA2tleR'
    'I/CgV2YWx1ZRgCIAEoCzIpLmt1c2ludGEuaW90LmRldmljZS52MS5BdHRyaWJ1dGVCZWhhdmlv'
    'dXJSBXZhbHVlOgI4AUITChFtYXR0ZXJfcHJvcGVydGllc0ITChF2ZW5kb3JfcHJvcGVydGllcw'
    '==');

@$core.Deprecated('Use deviceDescriptor instead')
const Device$json = {
  '1': 'Device',
  '2': [
    {
      '1': 'descriptor',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.DeviceDescriptor',
      '10': 'descriptor'
    },
    {
      '1': 'endpoints',
      '3': 14,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.device.v1.Endpoint',
      '10': 'endpoints'
    },
    {
      '1': 'min_write_interval_seconds',
      '3': 15,
      '4': 1,
      '5': 13,
      '9': 0,
      '10': 'minWriteIntervalSeconds',
      '17': true
    },
    {
      '1': 'max_write_delay_seconds',
      '3': 16,
      '4': 1,
      '5': 13,
      '9': 1,
      '10': 'maxWriteDelaySeconds',
      '17': true
    },
    {
      '1': 'last_seen',
      '3': 20,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'lastSeen'
    },
    {
      '1': 'last_updated',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'lastUpdated'
    },
  ],
  '8': [
    {'1': '_min_write_interval_seconds'},
    {'1': '_max_write_delay_seconds'},
  ],
  '9': [
    {'1': 2, '2': 14},
    {'1': 50, '2': 51},
  ],
  '10': [
    'thermostat',
    'temperature_sensor',
    'humidity_sensor',
    'occupancy_sensor',
    'contact_sensor',
    'window_covering',
    'door_lock',
    'on_off_light',
    'dimmable_light',
    'color_temp_light',
    'energy_sensor',
    'pressure_sensor',
    'homematic'
  ],
};

/// Descriptor for `Device`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceDescriptor = $convert.base64Decode(
    'CgZEZXZpY2USRwoKZGVzY3JpcHRvchgBIAEoCzInLmt1c2ludGEuaW90LmRldmljZS52MS5EZX'
    'ZpY2VEZXNjcmlwdG9yUgpkZXNjcmlwdG9yEj0KCWVuZHBvaW50cxgOIAMoCzIfLmt1c2ludGEu'
    'aW90LmRldmljZS52MS5FbmRwb2ludFIJZW5kcG9pbnRzEkAKGm1pbl93cml0ZV9pbnRlcnZhbF'
    '9zZWNvbmRzGA8gASgNSABSF21pbldyaXRlSW50ZXJ2YWxTZWNvbmRziAEBEjoKF21heF93cml0'
    'ZV9kZWxheV9zZWNvbmRzGBAgASgNSAFSFG1heFdyaXRlRGVsYXlTZWNvbmRziAEBEjcKCWxhc3'
    'Rfc2VlbhgUIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCGxhc3RTZWVuEj0KDGxh'
    'c3RfdXBkYXRlZBgVIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSC2xhc3RVcGRhdG'
    'VkQh0KG19taW5fd3JpdGVfaW50ZXJ2YWxfc2Vjb25kc0IaChhfbWF4X3dyaXRlX2RlbGF5X3Nl'
    'Y29uZHNKBAgCEA5KBAgyEDNSCnRoZXJtb3N0YXRSEnRlbXBlcmF0dXJlX3NlbnNvclIPaHVtaW'
    'RpdHlfc2Vuc29yUhBvY2N1cGFuY3lfc2Vuc29yUg5jb250YWN0X3NlbnNvclIPd2luZG93X2Nv'
    'dmVyaW5nUglkb29yX2xvY2tSDG9uX29mZl9saWdodFIOZGltbWFibGVfbGlnaHRSEGNvbG9yX3'
    'RlbXBfbGlnaHRSDWVuZXJneV9zZW5zb3JSD3ByZXNzdXJlX3NlbnNvclIJaG9tZW1hdGlj');

@$core.Deprecated('Use heatSourceReadingsDescriptor instead')
const HeatSourceReadings$json = {
  '1': 'HeatSourceReadings',
  '2': [
    {
      '1': 'outdoor_centidegrees',
      '3': 1,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 0,
      '10': 'outdoorCentidegrees',
      '17': true
    },
    {
      '1': 'supply_centidegrees',
      '3': 2,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 1,
      '10': 'supplyCentidegrees',
      '17': true
    },
    {
      '1': 'return_centidegrees',
      '3': 3,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 2,
      '10': 'returnCentidegrees',
      '17': true
    },
    {
      '1': 'hot_water_top_centidegrees',
      '3': 4,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 3,
      '10': 'hotWaterTopCentidegrees',
      '17': true
    },
    {
      '1': 'hot_water_charging_centidegrees',
      '3': 5,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 4,
      '10': 'hotWaterChargingCentidegrees',
      '17': true
    },
    {
      '1': 'calculated_supply_centidegrees',
      '3': 6,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 5,
      '10': 'calculatedSupplyCentidegrees',
      '17': true
    },
    {
      '1': 'producing',
      '3': 7,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 6,
      '10': 'producing',
      '17': true
    },
    {
      '1': 'compressor_state',
      '3': 8,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 7,
      '10': 'compressorState',
      '17': true
    },
    {
      '1': 'compressor_phase',
      '3': 39,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 8,
      '10': 'compressorPhase',
      '17': true
    },
    {
      '1': 'compressor_starts',
      '3': 32,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 9,
      '10': 'compressorStarts',
      '17': true
    },
    {
      '1': 'compressor_operating_hours',
      '3': 33,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 10,
      '10': 'compressorOperatingHours',
      '17': true
    },
    {
      '1': 'compressor_hot_water_operating_hours',
      '3': 34,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 11,
      '10': 'compressorHotWaterOperatingHours',
      '17': true
    },
    {
      '1': 'degree_minutes',
      '3': 9,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 12,
      '10': 'degreeMinutes',
      '17': true
    },
    {
      '1': 'alarm_active',
      '3': 10,
      '4': 1,
      '5': 8,
      '8': {},
      '9': 13,
      '10': 'alarmActive',
      '17': true
    },
    {
      '1': 'alarm_code',
      '3': 11,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 14,
      '10': 'alarmCode',
      '17': true
    },
    {
      '1': 'alarm_header',
      '3': 42,
      '4': 1,
      '5': 9,
      '8': {},
      '9': 15,
      '10': 'alarmHeader',
      '17': true
    },
    {
      '1': 'alarm_description',
      '3': 43,
      '4': 1,
      '5': 9,
      '8': {},
      '9': 16,
      '10': 'alarmDescription',
      '17': true
    },
    {
      '1': 'compressor_module_alarm_code',
      '3': 41,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 17,
      '10': 'compressorModuleAlarmCode',
      '17': true
    },
    {
      '1': 'add_on_heat_watts',
      '3': 12,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 18,
      '10': 'addOnHeatWatts',
      '17': true
    },
    {
      '1': 'add_on_heat_state',
      '3': 40,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 19,
      '10': 'addOnHeatState',
      '17': true
    },
    {
      '1': 'add_on_heat_medium_centidegrees',
      '3': 38,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 20,
      '10': 'addOnHeatMediumCentidegrees',
      '17': true
    },
    {
      '1': 'external_adjustment_active',
      '3': 30,
      '4': 1,
      '5': 8,
      '8': {},
      '9': 21,
      '10': 'externalAdjustmentActive',
      '17': true
    },
    {
      '1': 'operating_mode',
      '3': 13,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 22,
      '10': 'operatingMode',
      '17': true
    },
    {
      '1': 'heating_stop_outdoor_centidegrees',
      '3': 14,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 23,
      '10': 'heatingStopOutdoorCentidegrees',
      '17': true
    },
    {
      '1': 'add_on_stop_outdoor_centidegrees',
      '3': 15,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 24,
      '10': 'addOnStopOutdoorCentidegrees',
      '17': true
    },
    {
      '1': 'outdoor_filter_hours',
      '3': 16,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 25,
      '10': 'outdoorFilterHours',
      '17': true
    },
    {
      '1': 'add_on_max_watts',
      '3': 17,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 26,
      '10': 'addOnMaxWatts',
      '17': true
    },
    {
      '1': 'own_curve_in_force',
      '3': 31,
      '4': 1,
      '5': 8,
      '8': {},
      '9': 27,
      '10': 'ownCurveInForce',
      '17': true
    },
    {
      '1': 'heating_curve',
      '3': 18,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 28,
      '10': 'heatingCurve',
      '17': true
    },
    {
      '1': 'heating_curve_offset',
      '3': 19,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 29,
      '10': 'heatingCurveOffset',
      '17': true
    },
    {
      '1': 'min_supply_centidegrees',
      '3': 20,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 30,
      '10': 'minSupplyCentidegrees',
      '17': true
    },
    {
      '1': 'own_curve_supply_plus_30_centidegrees',
      '3': 21,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 31,
      '10': 'ownCurveSupplyPlus30Centidegrees',
      '17': true
    },
    {
      '1': 'own_curve_supply_plus_20_centidegrees',
      '3': 22,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 32,
      '10': 'ownCurveSupplyPlus20Centidegrees',
      '17': true
    },
    {
      '1': 'own_curve_supply_plus_10_centidegrees',
      '3': 23,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 33,
      '10': 'ownCurveSupplyPlus10Centidegrees',
      '17': true
    },
    {
      '1': 'own_curve_supply_0_centidegrees',
      '3': 24,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 34,
      '10': 'ownCurveSupply0Centidegrees',
      '17': true
    },
    {
      '1': 'own_curve_supply_minus_10_centidegrees',
      '3': 25,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 35,
      '10': 'ownCurveSupplyMinus10Centidegrees',
      '17': true
    },
    {
      '1': 'own_curve_supply_minus_20_centidegrees',
      '3': 26,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 36,
      '10': 'ownCurveSupplyMinus20Centidegrees',
      '17': true
    },
    {
      '1': 'own_curve_supply_minus_30_centidegrees',
      '3': 27,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 37,
      '10': 'ownCurveSupplyMinus30Centidegrees',
      '17': true
    },
    {
      '1': 'curve_point_outdoor_centidegrees',
      '3': 28,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 38,
      '10': 'curvePointOutdoorCentidegrees',
      '17': true
    },
    {
      '1': 'curve_point_offset_centidegrees',
      '3': 29,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 39,
      '10': 'curvePointOffsetCentidegrees',
      '17': true
    },
    {
      '1': 'periodic_increase_enabled',
      '3': 35,
      '4': 1,
      '5': 8,
      '8': {},
      '9': 40,
      '10': 'periodicIncreaseEnabled',
      '17': true
    },
    {
      '1': 'periodic_increase_interval_days',
      '3': 36,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 41,
      '10': 'periodicIncreaseIntervalDays',
      '17': true
    },
    {
      '1': 'periodic_increase_stop_centidegrees',
      '3': 37,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 42,
      '10': 'periodicIncreaseStopCentidegrees',
      '17': true
    },
    {
      '1': 'hot_water_comfort_mode',
      '3': 44,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 43,
      '10': 'hotWaterComfortMode',
      '17': true
    },
    {
      '1': 'hot_water_economy_start_centidegrees',
      '3': 45,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 44,
      '10': 'hotWaterEconomyStartCentidegrees',
      '17': true
    },
    {
      '1': 'hot_water_economy_stop_centidegrees',
      '3': 46,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 45,
      '10': 'hotWaterEconomyStopCentidegrees',
      '17': true
    },
    {
      '1': 'hot_water_normal_start_centidegrees',
      '3': 47,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 46,
      '10': 'hotWaterNormalStartCentidegrees',
      '17': true
    },
    {
      '1': 'hot_water_normal_stop_centidegrees',
      '3': 48,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 47,
      '10': 'hotWaterNormalStopCentidegrees',
      '17': true
    },
    {
      '1': 'hot_water_luxury_start_centidegrees',
      '3': 49,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 48,
      '10': 'hotWaterLuxuryStartCentidegrees',
      '17': true
    },
    {
      '1': 'hot_water_luxury_stop_centidegrees',
      '3': 50,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 49,
      '10': 'hotWaterLuxuryStopCentidegrees',
      '17': true
    },
  ],
  '7': {},
  '8': [
    {'1': '_outdoor_centidegrees'},
    {'1': '_supply_centidegrees'},
    {'1': '_return_centidegrees'},
    {'1': '_hot_water_top_centidegrees'},
    {'1': '_hot_water_charging_centidegrees'},
    {'1': '_calculated_supply_centidegrees'},
    {'1': '_producing'},
    {'1': '_compressor_state'},
    {'1': '_compressor_phase'},
    {'1': '_compressor_starts'},
    {'1': '_compressor_operating_hours'},
    {'1': '_compressor_hot_water_operating_hours'},
    {'1': '_degree_minutes'},
    {'1': '_alarm_active'},
    {'1': '_alarm_code'},
    {'1': '_alarm_header'},
    {'1': '_alarm_description'},
    {'1': '_compressor_module_alarm_code'},
    {'1': '_add_on_heat_watts'},
    {'1': '_add_on_heat_state'},
    {'1': '_add_on_heat_medium_centidegrees'},
    {'1': '_external_adjustment_active'},
    {'1': '_operating_mode'},
    {'1': '_heating_stop_outdoor_centidegrees'},
    {'1': '_add_on_stop_outdoor_centidegrees'},
    {'1': '_outdoor_filter_hours'},
    {'1': '_add_on_max_watts'},
    {'1': '_own_curve_in_force'},
    {'1': '_heating_curve'},
    {'1': '_heating_curve_offset'},
    {'1': '_min_supply_centidegrees'},
    {'1': '_own_curve_supply_plus_30_centidegrees'},
    {'1': '_own_curve_supply_plus_20_centidegrees'},
    {'1': '_own_curve_supply_plus_10_centidegrees'},
    {'1': '_own_curve_supply_0_centidegrees'},
    {'1': '_own_curve_supply_minus_10_centidegrees'},
    {'1': '_own_curve_supply_minus_20_centidegrees'},
    {'1': '_own_curve_supply_minus_30_centidegrees'},
    {'1': '_curve_point_outdoor_centidegrees'},
    {'1': '_curve_point_offset_centidegrees'},
    {'1': '_periodic_increase_enabled'},
    {'1': '_periodic_increase_interval_days'},
    {'1': '_periodic_increase_stop_centidegrees'},
    {'1': '_hot_water_comfort_mode'},
    {'1': '_hot_water_economy_start_centidegrees'},
    {'1': '_hot_water_economy_stop_centidegrees'},
    {'1': '_hot_water_normal_start_centidegrees'},
    {'1': '_hot_water_normal_stop_centidegrees'},
    {'1': '_hot_water_luxury_start_centidegrees'},
    {'1': '_hot_water_luxury_stop_centidegrees'},
  ],
};

/// Descriptor for `HeatSourceReadings`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List heatSourceReadingsDescriptor = $convert.base64Decode(
    'ChJIZWF0U291cmNlUmVhZGluZ3MSVAoUb3V0ZG9vcl9jZW50aWRlZ3JlZXMYASABKBFCHKK1GB'
    'RvdXRkb29yX2NlbnRpZGVncmVlc9C1GAVIAFITb3V0ZG9vckNlbnRpZGVncmVlc4gBARJRChNz'
    'dXBwbHlfY2VudGlkZWdyZWVzGAIgASgRQhuitRgTc3VwcGx5X2NlbnRpZGVncmVlc9C1GAVIAV'
    'ISc3VwcGx5Q2VudGlkZWdyZWVziAEBElEKE3JldHVybl9jZW50aWRlZ3JlZXMYAyABKBFCG6K1'
    'GBNyZXR1cm5fY2VudGlkZWdyZWVz0LUYBUgCUhJyZXR1cm5DZW50aWRlZ3JlZXOIAQESZAoaaG'
    '90X3dhdGVyX3RvcF9jZW50aWRlZ3JlZXMYBCABKBFCIqK1GBpob3Rfd2F0ZXJfdG9wX2NlbnRp'
    'ZGVncmVlc9C1GAVIA1IXaG90V2F0ZXJUb3BDZW50aWRlZ3JlZXOIAQEScwofaG90X3dhdGVyX2'
    'NoYXJnaW5nX2NlbnRpZGVncmVlcxgFIAEoEUInorUYH2hvdF93YXRlcl9jaGFyZ2luZ19jZW50'
    'aWRlZ3JlZXPQtRgFSARSHGhvdFdhdGVyQ2hhcmdpbmdDZW50aWRlZ3JlZXOIAQEScQoeY2FsY3'
    'VsYXRlZF9zdXBwbHlfY2VudGlkZWdyZWVzGAYgASgRQiaitRgeY2FsY3VsYXRlZF9zdXBwbHlf'
    'Y2VudGlkZWdyZWVz0LUYBUgFUhxjYWxjdWxhdGVkU3VwcGx5Q2VudGlkZWdyZWVziAEBEjQKCX'
    'Byb2R1Y2luZxgHIAEoDUIRorUYCXByb2R1Y2luZ9C1GAVIBlIJcHJvZHVjaW5niAEBEkgKEGNv'
    'bXByZXNzb3Jfc3RhdGUYCCABKA1CGKK1GBBjb21wcmVzc29yX3N0YXRl0LUYBUgHUg9jb21wcm'
    'Vzc29yU3RhdGWIAQESSAoQY29tcHJlc3Nvcl9waGFzZRgnIAEoDUIYorUYEGNvbXByZXNzb3Jf'
    'cGhhc2XQtRgFSAhSD2NvbXByZXNzb3JQaGFzZYgBARJLChFjb21wcmVzc29yX3N0YXJ0cxggIA'
    'EoDUIZorUYEWNvbXByZXNzb3Jfc3RhcnRz0LUYBUgJUhBjb21wcmVzc29yU3RhcnRziAEBEmUK'
    'GmNvbXByZXNzb3Jfb3BlcmF0aW5nX2hvdXJzGCEgASgNQiKitRgaY29tcHJlc3Nvcl9vcGVyYX'
    'RpbmdfaG91cnPQtRgFSApSGGNvbXByZXNzb3JPcGVyYXRpbmdIb3Vyc4gBARKBAQokY29tcHJl'
    'c3Nvcl9ob3Rfd2F0ZXJfb3BlcmF0aW5nX2hvdXJzGCIgASgNQiyitRgkY29tcHJlc3Nvcl9ob3'
    'Rfd2F0ZXJfb3BlcmF0aW5nX2hvdXJz0LUYBUgLUiBjb21wcmVzc29ySG90V2F0ZXJPcGVyYXRp'
    'bmdIb3Vyc4gBARJCCg5kZWdyZWVfbWludXRlcxgJIAEoEUIWorUYDmRlZ3JlZV9taW51dGVz0L'
    'UYBUgMUg1kZWdyZWVNaW51dGVziAEBEjwKDGFsYXJtX2FjdGl2ZRgKIAEoCEIUorUYDGFsYXJt'
    'X2FjdGl2ZdC1GAVIDVILYWxhcm1BY3RpdmWIAQESNgoKYWxhcm1fY29kZRgLIAEoDUISorUYCm'
    'FsYXJtX2NvZGXQtRgFSA5SCWFsYXJtQ29kZYgBARI8CgxhbGFybV9oZWFkZXIYKiABKAlCFKK1'
    'GAxhbGFybV9oZWFkZXLQtRgFSA9SC2FsYXJtSGVhZGVyiAEBEksKEWFsYXJtX2Rlc2NyaXB0aW'
    '9uGCsgASgJQhmitRgRYWxhcm1fZGVzY3JpcHRpb27QtRgFSBBSEGFsYXJtRGVzY3JpcHRpb26I'
    'AQESagocY29tcHJlc3Nvcl9tb2R1bGVfYWxhcm1fY29kZRgpIAEoDUIkorUYHGNvbXByZXNzb3'
    'JfbW9kdWxlX2FsYXJtX2NvZGXQtRgFSBFSGWNvbXByZXNzb3JNb2R1bGVBbGFybUNvZGWIAQES'
    'SQoRYWRkX29uX2hlYXRfd2F0dHMYDCABKA1CGaK1GBFhZGRfb25faGVhdF93YXR0c9C1GAVIEl'
    'IOYWRkT25IZWF0V2F0dHOIAQESSQoRYWRkX29uX2hlYXRfc3RhdGUYKCABKA1CGaK1GBFhZGRf'
    'b25faGVhdF9zdGF0ZdC1GAVIE1IOYWRkT25IZWF0U3RhdGWIAQEScgofYWRkX29uX2hlYXRfbW'
    'VkaXVtX2NlbnRpZGVncmVlcxgmIAEoEUInorUYH2FkZF9vbl9oZWF0X21lZGl1bV9jZW50aWRl'
    'Z3JlZXPQtRgFSBRSG2FkZE9uSGVhdE1lZGl1bUNlbnRpZGVncmVlc4gBARJlChpleHRlcm5hbF'
    '9hZGp1c3RtZW50X2FjdGl2ZRgeIAEoCEIiorUYGmV4dGVybmFsX2FkanVzdG1lbnRfYWN0aXZl'
    '0LUYBUgVUhhleHRlcm5hbEFkanVzdG1lbnRBY3RpdmWIAQESQgoOb3BlcmF0aW5nX21vZGUYDS'
    'ABKA1CFqK1GA5vcGVyYXRpbmdfbW9kZdC1GAVIFlINb3BlcmF0aW5nTW9kZYgBARJ5CiFoZWF0'
    'aW5nX3N0b3Bfb3V0ZG9vcl9jZW50aWRlZ3JlZXMYDiABKBFCKaK1GCFoZWF0aW5nX3N0b3Bfb3'
    'V0ZG9vcl9jZW50aWRlZ3JlZXPQtRgFSBdSHmhlYXRpbmdTdG9wT3V0ZG9vckNlbnRpZGVncmVl'
    'c4gBARJ1CiBhZGRfb25fc3RvcF9vdXRkb29yX2NlbnRpZGVncmVlcxgPIAEoEUIoorUYIGFkZF'
    '9vbl9zdG9wX291dGRvb3JfY2VudGlkZWdyZWVz0LUYBUgYUhxhZGRPblN0b3BPdXRkb29yQ2Vu'
    'dGlkZWdyZWVziAEBElMKFG91dGRvb3JfZmlsdGVyX2hvdXJzGBAgASgNQhyitRgUb3V0ZG9vcl'
    '9maWx0ZXJfaG91cnPQtRgFSBlSEm91dGRvb3JGaWx0ZXJIb3Vyc4gBARJGChBhZGRfb25fbWF4'
    'X3dhdHRzGBEgASgNQhiitRgQYWRkX29uX21heF93YXR0c9C1GAVIGlINYWRkT25NYXhXYXR0c4'
    'gBARJMChJvd25fY3VydmVfaW5fZm9yY2UYHyABKAhCGqK1GBJvd25fY3VydmVfaW5fZm9yY2XQ'
    'tRgFSBtSD293bkN1cnZlSW5Gb3JjZYgBARI/Cg1oZWF0aW5nX2N1cnZlGBIgASgNQhWitRgNaG'
    'VhdGluZ19jdXJ2ZdC1GAVIHFIMaGVhdGluZ0N1cnZliAEBElMKFGhlYXRpbmdfY3VydmVfb2Zm'
    'c2V0GBMgASgRQhyitRgUaGVhdGluZ19jdXJ2ZV9vZmZzZXTQtRgFSB1SEmhlYXRpbmdDdXJ2ZU'
    '9mZnNldIgBARJcChdtaW5fc3VwcGx5X2NlbnRpZGVncmVlcxgUIAEoEUIforUYF21pbl9zdXBw'
    'bHlfY2VudGlkZWdyZWVz0LUYBUgeUhVtaW5TdXBwbHlDZW50aWRlZ3JlZXOIAQESgwEKJW93bl'
    '9jdXJ2ZV9zdXBwbHlfcGx1c18zMF9jZW50aWRlZ3JlZXMYFSABKBFCLaK1GCVvd25fY3VydmVf'
    'c3VwcGx5X3BsdXNfMzBfY2VudGlkZWdyZWVz0LUYBUgfUiBvd25DdXJ2ZVN1cHBseVBsdXMzME'
    'NlbnRpZGVncmVlc4gBARKDAQolb3duX2N1cnZlX3N1cHBseV9wbHVzXzIwX2NlbnRpZGVncmVl'
    'cxgWIAEoEUItorUYJW93bl9jdXJ2ZV9zdXBwbHlfcGx1c18yMF9jZW50aWRlZ3JlZXPQtRgFSC'
    'BSIG93bkN1cnZlU3VwcGx5UGx1czIwQ2VudGlkZWdyZWVziAEBEoMBCiVvd25fY3VydmVfc3Vw'
    'cGx5X3BsdXNfMTBfY2VudGlkZWdyZWVzGBcgASgRQi2itRglb3duX2N1cnZlX3N1cHBseV9wbH'
    'VzXzEwX2NlbnRpZGVncmVlc9C1GAVIIVIgb3duQ3VydmVTdXBwbHlQbHVzMTBDZW50aWRlZ3Jl'
    'ZXOIAQEScgofb3duX2N1cnZlX3N1cHBseV8wX2NlbnRpZGVncmVlcxgYIAEoEUInorUYH293bl'
    '9jdXJ2ZV9zdXBwbHlfMF9jZW50aWRlZ3JlZXPQtRgFSCJSG293bkN1cnZlU3VwcGx5MENlbnRp'
    'ZGVncmVlc4gBARKGAQomb3duX2N1cnZlX3N1cHBseV9taW51c18xMF9jZW50aWRlZ3JlZXMYGS'
    'ABKBFCLqK1GCZvd25fY3VydmVfc3VwcGx5X21pbnVzXzEwX2NlbnRpZGVncmVlc9C1GAVII1Ih'
    'b3duQ3VydmVTdXBwbHlNaW51czEwQ2VudGlkZWdyZWVziAEBEoYBCiZvd25fY3VydmVfc3VwcG'
    'x5X21pbnVzXzIwX2NlbnRpZGVncmVlcxgaIAEoEUIuorUYJm93bl9jdXJ2ZV9zdXBwbHlfbWlu'
    'dXNfMjBfY2VudGlkZWdyZWVz0LUYBUgkUiFvd25DdXJ2ZVN1cHBseU1pbnVzMjBDZW50aWRlZ3'
    'JlZXOIAQEShgEKJm93bl9jdXJ2ZV9zdXBwbHlfbWludXNfMzBfY2VudGlkZWdyZWVzGBsgASgR'
    'Qi6itRgmb3duX2N1cnZlX3N1cHBseV9taW51c18zMF9jZW50aWRlZ3JlZXPQtRgFSCVSIW93bk'
    'N1cnZlU3VwcGx5TWludXMzMENlbnRpZGVncmVlc4gBARJ2CiBjdXJ2ZV9wb2ludF9vdXRkb29y'
    'X2NlbnRpZGVncmVlcxgcIAEoEUIoorUYIGN1cnZlX3BvaW50X291dGRvb3JfY2VudGlkZWdyZW'
    'Vz0LUYBUgmUh1jdXJ2ZVBvaW50T3V0ZG9vckNlbnRpZGVncmVlc4gBARJzCh9jdXJ2ZV9wb2lu'
    'dF9vZmZzZXRfY2VudGlkZWdyZWVzGB0gASgRQieitRgfY3VydmVfcG9pbnRfb2Zmc2V0X2Nlbn'
    'RpZGVncmVlc9C1GAVIJ1IcY3VydmVQb2ludE9mZnNldENlbnRpZGVncmVlc4gBARJiChlwZXJp'
    'b2RpY19pbmNyZWFzZV9lbmFibGVkGCMgASgIQiGitRgZcGVyaW9kaWNfaW5jcmVhc2VfZW5hYm'
    'xlZNC1GAVIKFIXcGVyaW9kaWNJbmNyZWFzZUVuYWJsZWSIAQEScwofcGVyaW9kaWNfaW5jcmVh'
    'c2VfaW50ZXJ2YWxfZGF5cxgkIAEoDUInorUYH3BlcmlvZGljX2luY3JlYXNlX2ludGVydmFsX2'
    'RheXPQtRgFSClSHHBlcmlvZGljSW5jcmVhc2VJbnRlcnZhbERheXOIAQESfwojcGVyaW9kaWNf'
    'aW5jcmVhc2Vfc3RvcF9jZW50aWRlZ3JlZXMYJSABKBFCK6K1GCNwZXJpb2RpY19pbmNyZWFzZV'
    '9zdG9wX2NlbnRpZGVncmVlc9C1GAVIKlIgcGVyaW9kaWNJbmNyZWFzZVN0b3BDZW50aWRlZ3Jl'
    'ZXOIAQESWAoWaG90X3dhdGVyX2NvbWZvcnRfbW9kZRgsIAEoDUIeorUYFmhvdF93YXRlcl9jb2'
    '1mb3J0X21vZGXQtRgFSCtSE2hvdFdhdGVyQ29tZm9ydE1vZGWIAQESgQEKJGhvdF93YXRlcl9l'
    'Y29ub215X3N0YXJ0X2NlbnRpZGVncmVlcxgtIAEoEUIsorUYJGhvdF93YXRlcl9lY29ub215X3'
    'N0YXJ0X2NlbnRpZGVncmVlc9C1GAVILFIgaG90V2F0ZXJFY29ub215U3RhcnRDZW50aWRlZ3Jl'
    'ZXOIAQESfgojaG90X3dhdGVyX2Vjb25vbXlfc3RvcF9jZW50aWRlZ3JlZXMYLiABKBFCK6K1GC'
    'Nob3Rfd2F0ZXJfZWNvbm9teV9zdG9wX2NlbnRpZGVncmVlc9C1GAVILVIfaG90V2F0ZXJFY29u'
    'b215U3RvcENlbnRpZGVncmVlc4gBARJ+CiNob3Rfd2F0ZXJfbm9ybWFsX3N0YXJ0X2NlbnRpZG'
    'VncmVlcxgvIAEoEUIrorUYI2hvdF93YXRlcl9ub3JtYWxfc3RhcnRfY2VudGlkZWdyZWVz0LUY'
    'BUguUh9ob3RXYXRlck5vcm1hbFN0YXJ0Q2VudGlkZWdyZWVziAEBEnsKImhvdF93YXRlcl9ub3'
    'JtYWxfc3RvcF9jZW50aWRlZ3JlZXMYMCABKBFCKqK1GCJob3Rfd2F0ZXJfbm9ybWFsX3N0b3Bf'
    'Y2VudGlkZWdyZWVz0LUYBUgvUh5ob3RXYXRlck5vcm1hbFN0b3BDZW50aWRlZ3JlZXOIAQESfg'
    'ojaG90X3dhdGVyX2x1eHVyeV9zdGFydF9jZW50aWRlZ3JlZXMYMSABKBFCK6K1GCNob3Rfd2F0'
    'ZXJfbHV4dXJ5X3N0YXJ0X2NlbnRpZGVncmVlc9C1GAVIMFIfaG90V2F0ZXJMdXh1cnlTdGFydE'
    'NlbnRpZGVncmVlc4gBARJ7CiJob3Rfd2F0ZXJfbHV4dXJ5X3N0b3BfY2VudGlkZWdyZWVzGDIg'
    'ASgRQiqitRgiaG90X3dhdGVyX2x1eHVyeV9zdG9wX2NlbnRpZGVncmVlc9C1GAVIMVIeaG90V2'
    'F0ZXJMdXh1cnlTdG9wQ2VudGlkZWdyZWVziAEBOheqtRgTa3VzaW50YS5oZWF0X3NvdXJjZUIX'
    'ChVfb3V0ZG9vcl9jZW50aWRlZ3JlZXNCFgoUX3N1cHBseV9jZW50aWRlZ3JlZXNCFgoUX3JldH'
    'Vybl9jZW50aWRlZ3JlZXNCHQobX2hvdF93YXRlcl90b3BfY2VudGlkZWdyZWVzQiIKIF9ob3Rf'
    'd2F0ZXJfY2hhcmdpbmdfY2VudGlkZWdyZWVzQiEKH19jYWxjdWxhdGVkX3N1cHBseV9jZW50aW'
    'RlZ3JlZXNCDAoKX3Byb2R1Y2luZ0ITChFfY29tcHJlc3Nvcl9zdGF0ZUITChFfY29tcHJlc3Nv'
    'cl9waGFzZUIUChJfY29tcHJlc3Nvcl9zdGFydHNCHQobX2NvbXByZXNzb3Jfb3BlcmF0aW5nX2'
    'hvdXJzQicKJV9jb21wcmVzc29yX2hvdF93YXRlcl9vcGVyYXRpbmdfaG91cnNCEQoPX2RlZ3Jl'
    'ZV9taW51dGVzQg8KDV9hbGFybV9hY3RpdmVCDQoLX2FsYXJtX2NvZGVCDwoNX2FsYXJtX2hlYW'
    'RlckIUChJfYWxhcm1fZGVzY3JpcHRpb25CHwodX2NvbXByZXNzb3JfbW9kdWxlX2FsYXJtX2Nv'
    'ZGVCFAoSX2FkZF9vbl9oZWF0X3dhdHRzQhQKEl9hZGRfb25faGVhdF9zdGF0ZUIiCiBfYWRkX2'
    '9uX2hlYXRfbWVkaXVtX2NlbnRpZGVncmVlc0IdChtfZXh0ZXJuYWxfYWRqdXN0bWVudF9hY3Rp'
    'dmVCEQoPX29wZXJhdGluZ19tb2RlQiQKIl9oZWF0aW5nX3N0b3Bfb3V0ZG9vcl9jZW50aWRlZ3'
    'JlZXNCIwohX2FkZF9vbl9zdG9wX291dGRvb3JfY2VudGlkZWdyZWVzQhcKFV9vdXRkb29yX2Zp'
    'bHRlcl9ob3Vyc0ITChFfYWRkX29uX21heF93YXR0c0IVChNfb3duX2N1cnZlX2luX2ZvcmNlQh'
    'AKDl9oZWF0aW5nX2N1cnZlQhcKFV9oZWF0aW5nX2N1cnZlX29mZnNldEIaChhfbWluX3N1cHBs'
    'eV9jZW50aWRlZ3JlZXNCKAomX293bl9jdXJ2ZV9zdXBwbHlfcGx1c18zMF9jZW50aWRlZ3JlZX'
    'NCKAomX293bl9jdXJ2ZV9zdXBwbHlfcGx1c18yMF9jZW50aWRlZ3JlZXNCKAomX293bl9jdXJ2'
    'ZV9zdXBwbHlfcGx1c18xMF9jZW50aWRlZ3JlZXNCIgogX293bl9jdXJ2ZV9zdXBwbHlfMF9jZW'
    '50aWRlZ3JlZXNCKQonX293bl9jdXJ2ZV9zdXBwbHlfbWludXNfMTBfY2VudGlkZWdyZWVzQikK'
    'J19vd25fY3VydmVfc3VwcGx5X21pbnVzXzIwX2NlbnRpZGVncmVlc0IpCidfb3duX2N1cnZlX3'
    'N1cHBseV9taW51c18zMF9jZW50aWRlZ3JlZXNCIwohX2N1cnZlX3BvaW50X291dGRvb3JfY2Vu'
    'dGlkZWdyZWVzQiIKIF9jdXJ2ZV9wb2ludF9vZmZzZXRfY2VudGlkZWdyZWVzQhwKGl9wZXJpb2'
    'RpY19pbmNyZWFzZV9lbmFibGVkQiIKIF9wZXJpb2RpY19pbmNyZWFzZV9pbnRlcnZhbF9kYXlz'
    'QiYKJF9wZXJpb2RpY19pbmNyZWFzZV9zdG9wX2NlbnRpZGVncmVlc0IZChdfaG90X3dhdGVyX2'
    'NvbWZvcnRfbW9kZUInCiVfaG90X3dhdGVyX2Vjb25vbXlfc3RhcnRfY2VudGlkZWdyZWVzQiYK'
    'JF9ob3Rfd2F0ZXJfZWNvbm9teV9zdG9wX2NlbnRpZGVncmVlc0ImCiRfaG90X3dhdGVyX25vcm'
    '1hbF9zdGFydF9jZW50aWRlZ3JlZXNCJQojX2hvdF93YXRlcl9ub3JtYWxfc3RvcF9jZW50aWRl'
    'Z3JlZXNCJgokX2hvdF93YXRlcl9sdXh1cnlfc3RhcnRfY2VudGlkZWdyZWVzQiUKI19ob3Rfd2'
    'F0ZXJfbHV4dXJ5X3N0b3BfY2VudGlkZWdyZWVz');

@$core.Deprecated('Use deviceAttentionDescriptor instead')
const DeviceAttention$json = {
  '1': 'DeviceAttention',
  '2': [
    {
      '1': 'attention_reason',
      '3': 1,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 0,
      '10': 'attentionReason',
      '17': true
    },
  ],
  '7': {},
  '8': [
    {'1': '_attention_reason'},
  ],
};

/// Descriptor for `DeviceAttention`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List deviceAttentionDescriptor = $convert.base64Decode(
    'Cg9EZXZpY2VBdHRlbnRpb24SSAoQYXR0ZW50aW9uX3JlYXNvbhgBIAEoDUIYorUYEGF0dGVudG'
    'lvbl9yZWFzb27QtRgFSABSD2F0dGVudGlvblJlYXNvbogBAToVqrUYEWt1c2ludGEuYXR0ZW50'
    'aW9uQhMKEV9hdHRlbnRpb25fcmVhc29u');

@$core.Deprecated('Use radioLinkDescriptor instead')
const RadioLink$json = {
  '1': 'RadioLink',
  '2': [
    {
      '1': 'quality',
      '3': 1,
      '4': 1,
      '5': 13,
      '8': {},
      '9': 0,
      '10': 'quality',
      '17': true
    },
    {
      '1': 'rssi_dbm',
      '3': 2,
      '4': 1,
      '5': 17,
      '8': {},
      '9': 1,
      '10': 'rssiDbm',
      '17': true
    },
    {
      '1': 'snr_db',
      '3': 3,
      '4': 1,
      '5': 2,
      '8': {},
      '9': 2,
      '10': 'snrDb',
      '17': true
    },
  ],
  '7': {},
  '8': [
    {'1': '_quality'},
    {'1': '_rssi_dbm'},
    {'1': '_snr_db'},
  ],
};

/// Descriptor for `RadioLink`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List radioLinkDescriptor = $convert.base64Decode(
    'CglSYWRpb0xpbmsSLgoHcXVhbGl0eRgBIAEoDUIPorUYB3F1YWxpdHnQtRgFSABSB3F1YWxpdH'
    'mIAQESMAoIcnNzaV9kYm0YAiABKBFCEKK1GAhyc3NpX2RibdC1GAVIAVIHcnNzaURibYgBARIq'
    'CgZzbnJfZGIYAyABKAJCDqK1GAZzbnJfZGLQtRgFSAJSBXNuckRiiAEBOhGqtRgNa3VzaW50YS'
    '5yYWRpb0IKCghfcXVhbGl0eUILCglfcnNzaV9kYm1CCQoHX3Nucl9kYg==');
