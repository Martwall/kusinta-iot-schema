// This is a generated file - do not edit.
//
// Generated from kusinta/iot/climate/v1/climate.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use roomClimateConditionDescriptor instead')
const RoomClimateCondition$json = {
  '1': 'RoomClimateCondition',
  '2': [
    {'1': 'ROOM_CLIMATE_CONDITION_UNSPECIFIED', '2': 0},
    {'1': 'ROOM_CLIMATE_CONDITION_HOLDING', '2': 1},
    {'1': 'ROOM_CLIMATE_CONDITION_NO_TARGET', '2': 2},
    {'1': 'ROOM_CLIMATE_CONDITION_SENSOR_LOST', '2': 3},
    {'1': 'ROOM_CLIMATE_CONDITION_WINDOW_OPEN', '2': 4},
    {'1': 'ROOM_CLIMATE_CONDITION_NO_HEATING', '2': 5},
    {'1': 'ROOM_CLIMATE_CONDITION_HEATING_UNREACHABLE', '2': 6},
    {'1': 'ROOM_CLIMATE_CONDITION_NO_SENSOR', '2': 7},
  ],
};

/// Descriptor for `RoomClimateCondition`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List roomClimateConditionDescriptor = $convert.base64Decode(
    'ChRSb29tQ2xpbWF0ZUNvbmRpdGlvbhImCiJST09NX0NMSU1BVEVfQ09ORElUSU9OX1VOU1BFQ0'
    'lGSUVEEAASIgoeUk9PTV9DTElNQVRFX0NPTkRJVElPTl9IT0xESU5HEAESJAogUk9PTV9DTElN'
    'QVRFX0NPTkRJVElPTl9OT19UQVJHRVQQAhImCiJST09NX0NMSU1BVEVfQ09ORElUSU9OX1NFTl'
    'NPUl9MT1NUEAMSJgoiUk9PTV9DTElNQVRFX0NPTkRJVElPTl9XSU5ET1dfT1BFThAEEiUKIVJP'
    'T01fQ0xJTUFURV9DT05ESVRJT05fTk9fSEVBVElORxAFEi4KKlJPT01fQ0xJTUFURV9DT05ESV'
    'RJT05fSEVBVElOR19VTlJFQUNIQUJMRRAGEiQKIFJPT01fQ0xJTUFURV9DT05ESVRJT05fTk9f'
    'U0VOU09SEAc=');

@$core.Deprecated('Use comfortPresetDescriptor instead')
const ComfortPreset$json = {
  '1': 'ComfortPreset',
  '2': [
    {'1': 'COMFORT_PRESET_UNSPECIFIED', '2': 0},
    {'1': 'COMFORT_PRESET_ECONOMY', '2': 1},
    {'1': 'COMFORT_PRESET_NORMAL', '2': 2},
    {'1': 'COMFORT_PRESET_COMFORT', '2': 3},
    {'1': 'COMFORT_PRESET_CUSTOM', '2': 4},
  ],
};

/// Descriptor for `ComfortPreset`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List comfortPresetDescriptor = $convert.base64Decode(
    'Cg1Db21mb3J0UHJlc2V0Eh4KGkNPTUZPUlRfUFJFU0VUX1VOU1BFQ0lGSUVEEAASGgoWQ09NRk'
    '9SVF9QUkVTRVRfRUNPTk9NWRABEhkKFUNPTUZPUlRfUFJFU0VUX05PUk1BTBACEhoKFkNPTUZP'
    'UlRfUFJFU0VUX0NPTUZPUlQQAxIZChVDT01GT1JUX1BSRVNFVF9DVVNUT00QBA==');

@$core.Deprecated('Use outerLimitKindDescriptor instead')
const OuterLimitKind$json = {
  '1': 'OuterLimitKind',
  '2': [
    {'1': 'OUTER_LIMIT_KIND_UNSPECIFIED', '2': 0},
    {'1': 'OUTER_LIMIT_KIND_MIN', '2': 1},
    {'1': 'OUTER_LIMIT_KIND_MAX', '2': 2},
    {'1': 'OUTER_LIMIT_KIND_AWAY_MIN', '2': 3},
  ],
};

/// Descriptor for `OuterLimitKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List outerLimitKindDescriptor = $convert.base64Decode(
    'Cg5PdXRlckxpbWl0S2luZBIgChxPVVRFUl9MSU1JVF9LSU5EX1VOU1BFQ0lGSUVEEAASGAoUT1'
    'VURVJfTElNSVRfS0lORF9NSU4QARIYChRPVVRFUl9MSU1JVF9LSU5EX01BWBACEh0KGU9VVEVS'
    'X0xJTUlUX0tJTkRfQVdBWV9NSU4QAw==');

@$core.Deprecated('Use outerLimitsCoverageDescriptor instead')
const OuterLimitsCoverage$json = {
  '1': 'OuterLimitsCoverage',
  '2': [
    {'1': 'OUTER_LIMITS_COVERAGE_UNSPECIFIED', '2': 0},
    {'1': 'OUTER_LIMITS_COVERAGE_NONE', '2': 1},
    {'1': 'OUTER_LIMITS_COVERAGE_SOME', '2': 2},
    {'1': 'OUTER_LIMITS_COVERAGE_ALL', '2': 3},
  ],
};

/// Descriptor for `OuterLimitsCoverage`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List outerLimitsCoverageDescriptor = $convert.base64Decode(
    'ChNPdXRlckxpbWl0c0NvdmVyYWdlEiUKIU9VVEVSX0xJTUlUU19DT1ZFUkFHRV9VTlNQRUNJRk'
    'lFRBAAEh4KGk9VVEVSX0xJTUlUU19DT1ZFUkFHRV9OT05FEAESHgoaT1VURVJfTElNSVRTX0NP'
    'VkVSQUdFX1NPTUUQAhIdChlPVVRFUl9MSU1JVFNfQ09WRVJBR0VfQUxMEAM=');

@$core.Deprecated('Use roomPlanningDescriptor instead')
const RoomPlanning$json = {
  '1': 'RoomPlanning',
  '2': [
    {'1': 'ROOM_PLANNING_UNSPECIFIED', '2': 0},
    {'1': 'ROOM_PLANNING_PLANNED', '2': 1},
    {'1': 'ROOM_PLANNING_NOT_PLANNED', '2': 2},
    {'1': 'ROOM_PLANNING_UNAVAILABLE', '2': 3},
  ],
};

/// Descriptor for `RoomPlanning`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List roomPlanningDescriptor = $convert.base64Decode(
    'CgxSb29tUGxhbm5pbmcSHQoZUk9PTV9QTEFOTklOR19VTlNQRUNJRklFRBAAEhkKFVJPT01fUE'
    'xBTk5JTkdfUExBTk5FRBABEh0KGVJPT01fUExBTk5JTkdfTk9UX1BMQU5ORUQQAhIdChlST09N'
    'X1BMQU5OSU5HX1VOQVZBSUxBQkxFEAM=');

@$core.Deprecated('Use climateExplanationKindDescriptor instead')
const ClimateExplanationKind$json = {
  '1': 'ClimateExplanationKind',
  '2': [
    {'1': 'CLIMATE_EXPLANATION_KIND_UNSPECIFIED', '2': 0},
    {'1': 'CLIMATE_EXPLANATION_KIND_PRE_HEAT', '2': 1},
    {'1': 'CLIMATE_EXPLANATION_KIND_COASTING', '2': 2},
    {'1': 'CLIMATE_EXPLANATION_KIND_PRICE_HIGH', '2': 3},
    {'1': 'CLIMATE_EXPLANATION_KIND_PEAK_GUARD', '2': 4},
    {'1': 'CLIMATE_EXPLANATION_KIND_HOT_WATER_PRIORITY', '2': 5},
    {'1': 'CLIMATE_EXPLANATION_KIND_SHARED_POWER_BUDGET', '2': 6},
    {'1': 'CLIMATE_EXPLANATION_KIND_DISTRICT_HEATING_PEAK', '2': 7},
    {'1': 'CLIMATE_EXPLANATION_KIND_AT_COMFORT_CEILING', '2': 8},
    {'1': 'CLIMATE_EXPLANATION_KIND_NO_READING', '2': 9},
    {'1': 'CLIMATE_EXPLANATION_KIND_OUTSIDE_WINDOW', '2': 10},
    {'1': 'CLIMATE_EXPLANATION_KIND_HEATING_BELOW_TARGET', '2': 11},
    {'1': 'CLIMATE_EXPLANATION_KIND_OFF_AT_TARGET', '2': 12},
    {'1': 'CLIMATE_EXPLANATION_KIND_TIME_SHARE', '2': 13},
    {'1': 'CLIMATE_EXPLANATION_KIND_HELD_OFF_ABOVE_TARGET', '2': 14},
    {'1': 'CLIMATE_EXPLANATION_KIND_ON_OFF_NO_MODEL', '2': 15},
    {'1': 'CLIMATE_EXPLANATION_KIND_ZONE_TEST', '2': 16},
    {'1': 'CLIMATE_EXPLANATION_KIND_KEPT_ON_FOR_PUMP', '2': 17},
    {'1': 'CLIMATE_EXPLANATION_KIND_AT_REST_NOT_DRIVEN', '2': 18},
    {'1': 'CLIMATE_EXPLANATION_KIND_WINDOW_OPEN', '2': 19},
    {'1': 'CLIMATE_EXPLANATION_KIND_COMFORT_FALLBACK_COLD', '2': 20},
    {'1': 'CLIMATE_EXPLANATION_KIND_COMFORT_FALLBACK_WARM', '2': 21},
    {'1': 'CLIMATE_EXPLANATION_KIND_SETBACK_FLOOR_HEAT_SOURCE', '2': 22},
    {'1': 'CLIMATE_EXPLANATION_KIND_SETBACK_FLOOR_SHARED_HEAT_SOURCE', '2': 23},
    {'1': 'CLIMATE_EXPLANATION_KIND_SETBACK_SHALLOWER_FOR_RETURN', '2': 24},
  ],
};

/// Descriptor for `ClimateExplanationKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List climateExplanationKindDescriptor = $convert.base64Decode(
    'ChZDbGltYXRlRXhwbGFuYXRpb25LaW5kEigKJENMSU1BVEVfRVhQTEFOQVRJT05fS0lORF9VTl'
    'NQRUNJRklFRBAAEiUKIUNMSU1BVEVfRVhQTEFOQVRJT05fS0lORF9QUkVfSEVBVBABEiUKIUNM'
    'SU1BVEVfRVhQTEFOQVRJT05fS0lORF9DT0FTVElORxACEicKI0NMSU1BVEVfRVhQTEFOQVRJT0'
    '5fS0lORF9QUklDRV9ISUdIEAMSJwojQ0xJTUFURV9FWFBMQU5BVElPTl9LSU5EX1BFQUtfR1VB'
    'UkQQBBIvCitDTElNQVRFX0VYUExBTkFUSU9OX0tJTkRfSE9UX1dBVEVSX1BSSU9SSVRZEAUSMA'
    'osQ0xJTUFURV9FWFBMQU5BVElPTl9LSU5EX1NIQVJFRF9QT1dFUl9CVURHRVQQBhIyCi5DTElN'
    'QVRFX0VYUExBTkFUSU9OX0tJTkRfRElTVFJJQ1RfSEVBVElOR19QRUFLEAcSLworQ0xJTUFURV'
    '9FWFBMQU5BVElPTl9LSU5EX0FUX0NPTUZPUlRfQ0VJTElORxAIEicKI0NMSU1BVEVfRVhQTEFO'
    'QVRJT05fS0lORF9OT19SRUFESU5HEAkSKwonQ0xJTUFURV9FWFBMQU5BVElPTl9LSU5EX09VVF'
    'NJREVfV0lORE9XEAoSMQotQ0xJTUFURV9FWFBMQU5BVElPTl9LSU5EX0hFQVRJTkdfQkVMT1df'
    'VEFSR0VUEAsSKgomQ0xJTUFURV9FWFBMQU5BVElPTl9LSU5EX09GRl9BVF9UQVJHRVQQDBInCi'
    'NDTElNQVRFX0VYUExBTkFUSU9OX0tJTkRfVElNRV9TSEFSRRANEjIKLkNMSU1BVEVfRVhQTEFO'
    'QVRJT05fS0lORF9IRUxEX09GRl9BQk9WRV9UQVJHRVQQDhIsCihDTElNQVRFX0VYUExBTkFUSU'
    '9OX0tJTkRfT05fT0ZGX05PX01PREVMEA8SJgoiQ0xJTUFURV9FWFBMQU5BVElPTl9LSU5EX1pP'
    'TkVfVEVTVBAQEi0KKUNMSU1BVEVfRVhQTEFOQVRJT05fS0lORF9LRVBUX09OX0ZPUl9QVU1QEB'
    'ESLworQ0xJTUFURV9FWFBMQU5BVElPTl9LSU5EX0FUX1JFU1RfTk9UX0RSSVZFThASEigKJENM'
    'SU1BVEVfRVhQTEFOQVRJT05fS0lORF9XSU5ET1dfT1BFThATEjIKLkNMSU1BVEVfRVhQTEFOQV'
    'RJT05fS0lORF9DT01GT1JUX0ZBTExCQUNLX0NPTEQQFBIyCi5DTElNQVRFX0VYUExBTkFUSU9O'
    'X0tJTkRfQ09NRk9SVF9GQUxMQkFDS19XQVJNEBUSNgoyQ0xJTUFURV9FWFBMQU5BVElPTl9LSU'
    '5EX1NFVEJBQ0tfRkxPT1JfSEVBVF9TT1VSQ0UQFhI9CjlDTElNQVRFX0VYUExBTkFUSU9OX0tJ'
    'TkRfU0VUQkFDS19GTE9PUl9TSEFSRURfSEVBVF9TT1VSQ0UQFxI5CjVDTElNQVRFX0VYUExBTk'
    'FUSU9OX0tJTkRfU0VUQkFDS19TSEFMTE9XRVJfRk9SX1JFVFVSThAY');

@$core.Deprecated('Use climateExplanationSubjectDescriptor instead')
const ClimateExplanationSubject$json = {
  '1': 'ClimateExplanationSubject',
  '2': [
    {'1': 'CLIMATE_EXPLANATION_SUBJECT_UNSPECIFIED', '2': 0},
    {'1': 'CLIMATE_EXPLANATION_SUBJECT_ROOM', '2': 1},
    {'1': 'CLIMATE_EXPLANATION_SUBJECT_FLOOR_ZONE', '2': 2},
    {'1': 'CLIMATE_EXPLANATION_SUBJECT_COMFORT_LOAD', '2': 3},
    {'1': 'CLIMATE_EXPLANATION_SUBJECT_ADD_ON_HEATER', '2': 4},
  ],
};

/// Descriptor for `ClimateExplanationSubject`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List climateExplanationSubjectDescriptor = $convert.base64Decode(
    'ChlDbGltYXRlRXhwbGFuYXRpb25TdWJqZWN0EisKJ0NMSU1BVEVfRVhQTEFOQVRJT05fU1VCSk'
    'VDVF9VTlNQRUNJRklFRBAAEiQKIENMSU1BVEVfRVhQTEFOQVRJT05fU1VCSkVDVF9ST09NEAES'
    'KgomQ0xJTUFURV9FWFBMQU5BVElPTl9TVUJKRUNUX0ZMT09SX1pPTkUQAhIsCihDTElNQVRFX0'
    'VYUExBTkFUSU9OX1NVQkpFQ1RfQ09NRk9SVF9MT0FEEAMSLQopQ0xJTUFURV9FWFBMQU5BVElP'
    'Tl9TVUJKRUNUX0FERF9PTl9IRUFURVIQBA==');

@$core.Deprecated('Use climateModeKindDescriptor instead')
const ClimateModeKind$json = {
  '1': 'ClimateModeKind',
  '2': [
    {'1': 'CLIMATE_MODE_KIND_UNSPECIFIED', '2': 0},
    {'1': 'CLIMATE_MODE_KIND_AWAY', '2': 1},
    {'1': 'CLIMATE_MODE_KIND_HOLIDAY', '2': 2},
  ],
};

/// Descriptor for `ClimateModeKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List climateModeKindDescriptor = $convert.base64Decode(
    'Cg9DbGltYXRlTW9kZUtpbmQSIQodQ0xJTUFURV9NT0RFX0tJTkRfVU5TUEVDSUZJRUQQABIaCh'
    'ZDTElNQVRFX01PREVfS0lORF9BV0FZEAESHQoZQ0xJTUFURV9NT0RFX0tJTkRfSE9MSURBWRAC');

@$core.Deprecated('Use roomHistoryResolutionDescriptor instead')
const RoomHistoryResolution$json = {
  '1': 'RoomHistoryResolution',
  '2': [
    {'1': 'ROOM_HISTORY_RESOLUTION_UNSPECIFIED', '2': 0},
    {'1': 'ROOM_HISTORY_RESOLUTION_QUARTER_HOUR', '2': 1},
    {'1': 'ROOM_HISTORY_RESOLUTION_HOUR', '2': 2},
  ],
};

/// Descriptor for `RoomHistoryResolution`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List roomHistoryResolutionDescriptor = $convert.base64Decode(
    'ChVSb29tSGlzdG9yeVJlc29sdXRpb24SJwojUk9PTV9ISVNUT1JZX1JFU09MVVRJT05fVU5TUE'
    'VDSUZJRUQQABIoCiRST09NX0hJU1RPUllfUkVTT0xVVElPTl9RVUFSVEVSX0hPVVIQARIgChxS'
    'T09NX0hJU1RPUllfUkVTT0xVVElPTl9IT1VSEAI=');

@$core.Deprecated('Use climateSummaryPeriodDescriptor instead')
const ClimateSummaryPeriod$json = {
  '1': 'ClimateSummaryPeriod',
  '2': [
    {'1': 'CLIMATE_SUMMARY_PERIOD_UNSPECIFIED', '2': 0},
    {'1': 'CLIMATE_SUMMARY_PERIOD_DAY', '2': 1},
    {'1': 'CLIMATE_SUMMARY_PERIOD_WEEK', '2': 2},
    {'1': 'CLIMATE_SUMMARY_PERIOD_MONTH', '2': 3},
  ],
};

/// Descriptor for `ClimateSummaryPeriod`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List climateSummaryPeriodDescriptor = $convert.base64Decode(
    'ChRDbGltYXRlU3VtbWFyeVBlcmlvZBImCiJDTElNQVRFX1NVTU1BUllfUEVSSU9EX1VOU1BFQ0'
    'lGSUVEEAASHgoaQ0xJTUFURV9TVU1NQVJZX1BFUklPRF9EQVkQARIfChtDTElNQVRFX1NVTU1B'
    'UllfUEVSSU9EX1dFRUsQAhIgChxDTElNQVRFX1NVTU1BUllfUEVSSU9EX01PTlRIEAM=');

@$core.Deprecated('Use climateSummaryWeightingDescriptor instead')
const ClimateSummaryWeighting$json = {
  '1': 'ClimateSummaryWeighting',
  '2': [
    {'1': 'CLIMATE_SUMMARY_WEIGHTING_UNSPECIFIED', '2': 0},
    {'1': 'CLIMATE_SUMMARY_WEIGHTING_ROOMS_EQUAL', '2': 1},
  ],
};

/// Descriptor for `ClimateSummaryWeighting`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List climateSummaryWeightingDescriptor = $convert.base64Decode(
    'ChdDbGltYXRlU3VtbWFyeVdlaWdodGluZxIpCiVDTElNQVRFX1NVTU1BUllfV0VJR0hUSU5HX1'
    'VOU1BFQ0lGSUVEEAASKQolQ0xJTUFURV9TVU1NQVJZX1dFSUdIVElOR19ST09NU19FUVVBTBAB');

@$core.Deprecated('Use targetChangeDescriptor instead')
const TargetChange$json = {
  '1': 'TargetChange',
  '2': [
    {
      '1': 'at',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'at'
    },
    {
      '1': 'user',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.UserId',
      '9': 0,
      '10': 'user'
    },
    {
      '1': 'device',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '9': 0,
      '10': 'device'
    },
    {'1': 'move_in', '3': 4, '4': 1, '5': 8, '9': 0, '10': 'moveIn'},
  ],
  '8': [
    {'1': 'by'},
  ],
};

/// Descriptor for `TargetChange`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List targetChangeDescriptor = $convert.base64Decode(
    'CgxUYXJnZXRDaGFuZ2USKgoCYXQYASABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUg'
    'JhdBI1CgR1c2VyGAIgASgLMh8ua3VzaW50YS5pb3QuaWRlbnRpdHkudjEuVXNlcklkSABSBHVz'
    'ZXISOwoGZGV2aWNlGAMgASgLMiEua3VzaW50YS5pb3QuaWRlbnRpdHkudjEuRGV2aWNlSWRIAF'
    'IGZGV2aWNlEhkKB21vdmVfaW4YBCABKAhIAFIGbW92ZUluQgQKAmJ5');

@$core.Deprecated('Use roomClimateDescriptor instead')
const RoomClimate$json = {
  '1': 'RoomClimate',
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
      '1': 'target_centidegrees',
      '3': 2,
      '4': 1,
      '5': 17,
      '9': 0,
      '10': 'targetCentidegrees',
      '17': true
    },
    {
      '1': 'target_change',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.TargetChange',
      '10': 'targetChange'
    },
    {
      '1': 'effective_target_centidegrees',
      '3': 4,
      '4': 1,
      '5': 17,
      '9': 1,
      '10': 'effectiveTargetCentidegrees',
      '17': true
    },
    {'1': 'overrides_mode', '3': 5, '4': 1, '5': 8, '10': 'overridesMode'},
    {
      '1': 'mode_space_id',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'modeSpaceId'
    },
    {
      '1': 'min_centidegrees',
      '3': 6,
      '4': 1,
      '5': 17,
      '8': {'3': true},
      '9': 2,
      '10': 'minCentidegrees',
      '17': true,
    },
    {
      '1': 'max_centidegrees',
      '3': 7,
      '4': 1,
      '5': 17,
      '8': {'3': true},
      '9': 3,
      '10': 'maxCentidegrees',
      '17': true,
    },
    {
      '1': 'sensor_ids',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'sensorIds'
    },
    {
      '1': 'sensors_configured',
      '3': 14,
      '4': 1,
      '5': 8,
      '10': 'sensorsConfigured'
    },
    {
      '1': 'measured_centidegrees',
      '3': 9,
      '4': 1,
      '5': 17,
      '9': 4,
      '10': 'measuredCentidegrees',
      '17': true
    },
    {
      '1': 'measured_by',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'measuredBy'
    },
    {
      '1': 'condition',
      '3': 11,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.RoomClimateCondition',
      '10': 'condition'
    },
    {
      '1': 'lock_device_controls',
      '3': 12,
      '4': 1,
      '5': 8,
      '10': 'lockDeviceControls'
    },
    {'1': 'state_withheld', '3': 15, '4': 1, '5': 8, '10': 'stateWithheld'},
    {
      '1': 'explanations',
      '3': 16,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.ClimateExplanation',
      '10': 'explanations'
    },
    {
      '1': 'target_held_until',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'targetHeldUntil'
    },
    {
      '1': 'planning',
      '3': 18,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.RoomPlanning',
      '10': 'planning'
    },
    {
      '1': 'comfort_band_low_centidegrees',
      '3': 19,
      '4': 1,
      '5': 17,
      '9': 5,
      '10': 'comfortBandLowCentidegrees',
      '17': true
    },
    {
      '1': 'comfort_band_high_centidegrees',
      '3': 20,
      '4': 1,
      '5': 17,
      '9': 6,
      '10': 'comfortBandHighCentidegrees',
      '17': true
    },
    {
      '1': 'outer_limits',
      '3': 21,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.OuterRoomLimits',
      '10': 'outerLimits'
    },
    {
      '1': 'inner_limits',
      '3': 22,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.InnerRoomLimits',
      '10': 'innerLimits'
    },
    {
      '1': 'outer_limit_clamp',
      '3': 23,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.OuterLimitClamp',
      '10': 'outerLimitClamp'
    },
    {
      '1': 'outer_limits_coverage',
      '3': 24,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.OuterLimitsCoverage',
      '10': 'outerLimitsCoverage'
    },
    {
      '1': 'outer_bound_device_ids',
      '3': 25,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'outerBoundDeviceIds'
    },
    {
      '1': 'comfort_preference',
      '3': 26,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.ComfortPreference',
      '10': 'comfortPreference'
    },
    {
      '1': 'home_comfort_preference',
      '3': 27,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.ComfortPreference',
      '10': 'homeComfortPreference'
    },
    {
      '1': 'home_bounds',
      '3': 28,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.BuildingLimits',
      '10': 'homeBounds'
    },
    {
      '1': 'setback_floor',
      '3': 29,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.SetbackFloor',
      '10': 'setbackFloor'
    },
    {
      '1': 'warm_up_lead_minutes',
      '3': 30,
      '4': 1,
      '5': 13,
      '9': 7,
      '10': 'warmUpLeadMinutes',
      '17': true
    },
    {
      '1': 'held_by_shared_floor_zone',
      '3': 31,
      '4': 1,
      '5': 8,
      '10': 'heldBySharedFloorZone'
    },
    {
      '1': 'resident_sensors_configured',
      '3': 32,
      '4': 1,
      '5': 8,
      '9': 8,
      '10': 'residentSensorsConfigured',
      '17': true
    },
  ],
  '8': [
    {'1': '_target_centidegrees'},
    {'1': '_effective_target_centidegrees'},
    {'1': '_min_centidegrees'},
    {'1': '_max_centidegrees'},
    {'1': '_measured_centidegrees'},
    {'1': '_comfort_band_low_centidegrees'},
    {'1': '_comfort_band_high_centidegrees'},
    {'1': '_warm_up_lead_minutes'},
    {'1': '_resident_sensors_configured'},
  ],
};

/// Descriptor for `RoomClimate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List roomClimateDescriptor = $convert.base64Decode(
    'CgtSb29tQ2xpbWF0ZRI7CghzcGFjZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW50aXR5Ln'
    'YxLlNwYWNlSWRSB3NwYWNlSWQSNAoTdGFyZ2V0X2NlbnRpZGVncmVlcxgCIAEoEUgAUhJ0YXJn'
    'ZXRDZW50aWRlZ3JlZXOIAQESSQoNdGFyZ2V0X2NoYW5nZRgDIAEoCzIkLmt1c2ludGEuaW90Lm'
    'NsaW1hdGUudjEuVGFyZ2V0Q2hhbmdlUgx0YXJnZXRDaGFuZ2USRwodZWZmZWN0aXZlX3Rhcmdl'
    'dF9jZW50aWRlZ3JlZXMYBCABKBFIAVIbZWZmZWN0aXZlVGFyZ2V0Q2VudGlkZWdyZWVziAEBEi'
    'UKDm92ZXJyaWRlc19tb2RlGAUgASgIUg1vdmVycmlkZXNNb2RlEkQKDW1vZGVfc3BhY2VfaWQY'
    'DSABKAsyIC5rdXNpbnRhLmlvdC5pZGVudGl0eS52MS5TcGFjZUlkUgttb2RlU3BhY2VJZBIyCh'
    'BtaW5fY2VudGlkZWdyZWVzGAYgASgRQgIYAUgCUg9taW5DZW50aWRlZ3JlZXOIAQESMgoQbWF4'
    'X2NlbnRpZGVncmVlcxgHIAEoEUICGAFIA1IPbWF4Q2VudGlkZWdyZWVziAEBEkAKCnNlbnNvcl'
    '9pZHMYCCADKAsyIS5rdXNpbnRhLmlvdC5pZGVudGl0eS52MS5EZXZpY2VJZFIJc2Vuc29ySWRz'
    'Ei0KEnNlbnNvcnNfY29uZmlndXJlZBgOIAEoCFIRc2Vuc29yc0NvbmZpZ3VyZWQSOAoVbWVhc3'
    'VyZWRfY2VudGlkZWdyZWVzGAkgASgRSARSFG1lYXN1cmVkQ2VudGlkZWdyZWVziAEBEkIKC21l'
    'YXN1cmVkX2J5GAogASgLMiEua3VzaW50YS5pb3QuaWRlbnRpdHkudjEuRGV2aWNlSWRSCm1lYX'
    'N1cmVkQnkSSgoJY29uZGl0aW9uGAsgASgOMiwua3VzaW50YS5pb3QuY2xpbWF0ZS52MS5Sb29t'
    'Q2xpbWF0ZUNvbmRpdGlvblIJY29uZGl0aW9uEjAKFGxvY2tfZGV2aWNlX2NvbnRyb2xzGAwgAS'
    'gIUhJsb2NrRGV2aWNlQ29udHJvbHMSJQoOc3RhdGVfd2l0aGhlbGQYDyABKAhSDXN0YXRlV2l0'
    'aGhlbGQSTgoMZXhwbGFuYXRpb25zGBAgAygLMioua3VzaW50YS5pb3QuY2xpbWF0ZS52MS5DbG'
    'ltYXRlRXhwbGFuYXRpb25SDGV4cGxhbmF0aW9ucxJGChF0YXJnZXRfaGVsZF91bnRpbBgRIAEo'
    'CzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSD3RhcmdldEhlbGRVbnRpbBJACghwbGFubm'
    'luZxgSIAEoDjIkLmt1c2ludGEuaW90LmNsaW1hdGUudjEuUm9vbVBsYW5uaW5nUghwbGFubmlu'
    'ZxJGCh1jb21mb3J0X2JhbmRfbG93X2NlbnRpZGVncmVlcxgTIAEoEUgFUhpjb21mb3J0QmFuZE'
    'xvd0NlbnRpZGVncmVlc4gBARJICh5jb21mb3J0X2JhbmRfaGlnaF9jZW50aWRlZ3JlZXMYFCAB'
    'KBFIBlIbY29tZm9ydEJhbmRIaWdoQ2VudGlkZWdyZWVziAEBEkoKDG91dGVyX2xpbWl0cxgVIA'
    'EoCzInLmt1c2ludGEuaW90LmNsaW1hdGUudjEuT3V0ZXJSb29tTGltaXRzUgtvdXRlckxpbWl0'
    'cxJKCgxpbm5lcl9saW1pdHMYFiABKAsyJy5rdXNpbnRhLmlvdC5jbGltYXRlLnYxLklubmVyUm'
    '9vbUxpbWl0c1ILaW5uZXJMaW1pdHMSUwoRb3V0ZXJfbGltaXRfY2xhbXAYFyABKAsyJy5rdXNp'
    'bnRhLmlvdC5jbGltYXRlLnYxLk91dGVyTGltaXRDbGFtcFIPb3V0ZXJMaW1pdENsYW1wEl8KFW'
    '91dGVyX2xpbWl0c19jb3ZlcmFnZRgYIAEoDjIrLmt1c2ludGEuaW90LmNsaW1hdGUudjEuT3V0'
    'ZXJMaW1pdHNDb3ZlcmFnZVITb3V0ZXJMaW1pdHNDb3ZlcmFnZRJWChZvdXRlcl9ib3VuZF9kZX'
    'ZpY2VfaWRzGBkgAygLMiEua3VzaW50YS5pb3QuaWRlbnRpdHkudjEuRGV2aWNlSWRSE291dGVy'
    'Qm91bmREZXZpY2VJZHMSWAoSY29tZm9ydF9wcmVmZXJlbmNlGBogASgLMikua3VzaW50YS5pb3'
    'QuY2xpbWF0ZS52MS5Db21mb3J0UHJlZmVyZW5jZVIRY29tZm9ydFByZWZlcmVuY2USYQoXaG9t'
    'ZV9jb21mb3J0X3ByZWZlcmVuY2UYGyABKAsyKS5rdXNpbnRhLmlvdC5jbGltYXRlLnYxLkNvbW'
    'ZvcnRQcmVmZXJlbmNlUhVob21lQ29tZm9ydFByZWZlcmVuY2USRwoLaG9tZV9ib3VuZHMYHCAB'
    'KAsyJi5rdXNpbnRhLmlvdC5jbGltYXRlLnYxLkJ1aWxkaW5nTGltaXRzUgpob21lQm91bmRzEk'
    'kKDXNldGJhY2tfZmxvb3IYHSABKAsyJC5rdXNpbnRhLmlvdC5jbGltYXRlLnYxLlNldGJhY2tG'
    'bG9vclIMc2V0YmFja0Zsb29yEjQKFHdhcm1fdXBfbGVhZF9taW51dGVzGB4gASgNSAdSEXdhcm'
    '1VcExlYWRNaW51dGVziAEBEjgKGWhlbGRfYnlfc2hhcmVkX2Zsb29yX3pvbmUYHyABKAhSFWhl'
    'bGRCeVNoYXJlZEZsb29yWm9uZRJDChtyZXNpZGVudF9zZW5zb3JzX2NvbmZpZ3VyZWQYICABKA'
    'hICFIZcmVzaWRlbnRTZW5zb3JzQ29uZmlndXJlZIgBAUIWChRfdGFyZ2V0X2NlbnRpZGVncmVl'
    'c0IgCh5fZWZmZWN0aXZlX3RhcmdldF9jZW50aWRlZ3JlZXNCEwoRX21pbl9jZW50aWRlZ3JlZX'
    'NCEwoRX21heF9jZW50aWRlZ3JlZXNCGAoWX21lYXN1cmVkX2NlbnRpZGVncmVlc0IgCh5fY29t'
    'Zm9ydF9iYW5kX2xvd19jZW50aWRlZ3JlZXNCIQofX2NvbWZvcnRfYmFuZF9oaWdoX2NlbnRpZG'
    'VncmVlc0IXChVfd2FybV91cF9sZWFkX21pbnV0ZXNCHgocX3Jlc2lkZW50X3NlbnNvcnNfY29u'
    'ZmlndXJlZA==');

@$core.Deprecated('Use outerLimitDescriptor instead')
const OuterLimit$json = {
  '1': 'OuterLimit',
  '2': [
    {'1': 'centidegrees', '3': 1, '4': 1, '5': 17, '10': 'centidegrees'},
    {
      '1': 'set_by_role',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.access.v1.Role',
      '10': 'setByRole'
    },
    {
      '1': 'set_at',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'setAt'
    },
  ],
};

/// Descriptor for `OuterLimit`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List outerLimitDescriptor = $convert.base64Decode(
    'CgpPdXRlckxpbWl0EiIKDGNlbnRpZGVncmVlcxgBIAEoEVIMY2VudGlkZWdyZWVzEjsKC3NldF'
    '9ieV9yb2xlGAIgASgOMhsua3VzaW50YS5pb3QuYWNjZXNzLnYxLlJvbGVSCXNldEJ5Um9sZRIx'
    'CgZzZXRfYXQYAyABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgVzZXRBdA==');

@$core.Deprecated('Use outerRoomLimitsDescriptor instead')
const OuterRoomLimits$json = {
  '1': 'OuterRoomLimits',
  '2': [
    {
      '1': 'min',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.OuterLimit',
      '10': 'min'
    },
    {
      '1': 'max',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.OuterLimit',
      '10': 'max'
    },
    {
      '1': 'away_min',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.OuterLimit',
      '10': 'awayMin'
    },
    {
      '1': 'move_in_target',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.OuterLimit',
      '10': 'moveInTarget'
    },
    {
      '1': 'min_accepted_threshold_centidegrees',
      '3': 5,
      '4': 1,
      '5': 17,
      '9': 0,
      '10': 'minAcceptedThresholdCentidegrees',
      '17': true
    },
  ],
  '8': [
    {'1': '_min_accepted_threshold_centidegrees'},
  ],
};

/// Descriptor for `OuterRoomLimits`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List outerRoomLimitsDescriptor = $convert.base64Decode(
    'Cg9PdXRlclJvb21MaW1pdHMSNAoDbWluGAEgASgLMiIua3VzaW50YS5pb3QuY2xpbWF0ZS52MS'
    '5PdXRlckxpbWl0UgNtaW4SNAoDbWF4GAIgASgLMiIua3VzaW50YS5pb3QuY2xpbWF0ZS52MS5P'
    'dXRlckxpbWl0UgNtYXgSPQoIYXdheV9taW4YAyABKAsyIi5rdXNpbnRhLmlvdC5jbGltYXRlLn'
    'YxLk91dGVyTGltaXRSB2F3YXlNaW4SSAoObW92ZV9pbl90YXJnZXQYBCABKAsyIi5rdXNpbnRh'
    'LmlvdC5jbGltYXRlLnYxLk91dGVyTGltaXRSDG1vdmVJblRhcmdldBJSCiNtaW5fYWNjZXB0ZW'
    'RfdGhyZXNob2xkX2NlbnRpZGVncmVlcxgFIAEoEUgAUiBtaW5BY2NlcHRlZFRocmVzaG9sZENl'
    'bnRpZGVncmVlc4gBAUImCiRfbWluX2FjY2VwdGVkX3RocmVzaG9sZF9jZW50aWRlZ3JlZXM=');

@$core.Deprecated('Use buildingLimitsDescriptor instead')
const BuildingLimits$json = {
  '1': 'BuildingLimits',
  '2': [
    {
      '1': 'min',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.OuterLimit',
      '10': 'min'
    },
    {
      '1': 'max',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.OuterLimit',
      '10': 'max'
    },
    {
      '1': 'min_accepted_threshold_centidegrees',
      '3': 3,
      '4': 1,
      '5': 17,
      '9': 0,
      '10': 'minAcceptedThresholdCentidegrees',
      '17': true
    },
  ],
  '8': [
    {'1': '_min_accepted_threshold_centidegrees'},
  ],
};

/// Descriptor for `BuildingLimits`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List buildingLimitsDescriptor = $convert.base64Decode(
    'Cg5CdWlsZGluZ0xpbWl0cxI0CgNtaW4YASABKAsyIi5rdXNpbnRhLmlvdC5jbGltYXRlLnYxLk'
    '91dGVyTGltaXRSA21pbhI0CgNtYXgYAiABKAsyIi5rdXNpbnRhLmlvdC5jbGltYXRlLnYxLk91'
    'dGVyTGltaXRSA21heBJSCiNtaW5fYWNjZXB0ZWRfdGhyZXNob2xkX2NlbnRpZGVncmVlcxgDIA'
    'EoEUgAUiBtaW5BY2NlcHRlZFRocmVzaG9sZENlbnRpZGVncmVlc4gBAUImCiRfbWluX2FjY2Vw'
    'dGVkX3RocmVzaG9sZF9jZW50aWRlZ3JlZXM=');

@$core.Deprecated('Use innerRoomLimitsDescriptor instead')
const InnerRoomLimits$json = {
  '1': 'InnerRoomLimits',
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

/// Descriptor for `InnerRoomLimits`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List innerRoomLimitsDescriptor = $convert.base64Decode(
    'Cg9Jbm5lclJvb21MaW1pdHMSLgoQbWluX2NlbnRpZGVncmVlcxgBIAEoEUgAUg9taW5DZW50aW'
    'RlZ3JlZXOIAQESLgoQbWF4X2NlbnRpZGVncmVlcxgCIAEoEUgBUg9tYXhDZW50aWRlZ3JlZXOI'
    'AQFCEwoRX21pbl9jZW50aWRlZ3JlZXNCEwoRX21heF9jZW50aWRlZ3JlZXM=');

@$core.Deprecated('Use comfortPreferenceDescriptor instead')
const ComfortPreference$json = {
  '1': 'ComfortPreference',
  '2': [
    {
      '1': 'preset',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.ComfortPreset',
      '10': 'preset'
    },
    {
      '1': 'below_target_centidegrees',
      '3': 2,
      '4': 1,
      '5': 13,
      '10': 'belowTargetCentidegrees'
    },
    {
      '1': 'above_target_centidegrees',
      '3': 3,
      '4': 1,
      '5': 13,
      '10': 'aboveTargetCentidegrees'
    },
  ],
};

/// Descriptor for `ComfortPreference`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List comfortPreferenceDescriptor = $convert.base64Decode(
    'ChFDb21mb3J0UHJlZmVyZW5jZRI9CgZwcmVzZXQYASABKA4yJS5rdXNpbnRhLmlvdC5jbGltYX'
    'RlLnYxLkNvbWZvcnRQcmVzZXRSBnByZXNldBI6ChliZWxvd190YXJnZXRfY2VudGlkZWdyZWVz'
    'GAIgASgNUhdiZWxvd1RhcmdldENlbnRpZGVncmVlcxI6ChlhYm92ZV90YXJnZXRfY2VudGlkZW'
    'dyZWVzGAMgASgNUhdhYm92ZVRhcmdldENlbnRpZGVncmVlcw==');

@$core.Deprecated('Use outerLimitClampDescriptor instead')
const OuterLimitClamp$json = {
  '1': 'OuterLimitClamp',
  '2': [
    {
      '1': 'limit',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.OuterLimitKind',
      '10': 'limit'
    },
    {
      '1': 'unclamped_centidegrees',
      '3': 2,
      '4': 1,
      '5': 17,
      '9': 0,
      '10': 'unclampedCentidegrees',
      '17': true
    },
  ],
  '8': [
    {'1': '_unclamped_centidegrees'},
  ],
};

/// Descriptor for `OuterLimitClamp`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List outerLimitClampDescriptor = $convert.base64Decode(
    'Cg9PdXRlckxpbWl0Q2xhbXASPAoFbGltaXQYASABKA4yJi5rdXNpbnRhLmlvdC5jbGltYXRlLn'
    'YxLk91dGVyTGltaXRLaW5kUgVsaW1pdBI6ChZ1bmNsYW1wZWRfY2VudGlkZWdyZWVzGAIgASgR'
    'SABSFXVuY2xhbXBlZENlbnRpZGVncmVlc4gBAUIZChdfdW5jbGFtcGVkX2NlbnRpZGVncmVlcw'
    '==');

@$core.Deprecated('Use setbackFloorDescriptor instead')
const SetbackFloor$json = {
  '1': 'SetbackFloor',
  '2': [
    {'1': 'centidegrees', '3': 1, '4': 1, '5': 17, '10': 'centidegrees'},
    {
      '1': 'kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.ClimateExplanationKind',
      '10': 'kind'
    },
    {
      '1': 'exhaust_air_limit_centidegrees',
      '3': 3,
      '4': 1,
      '5': 17,
      '9': 0,
      '10': 'exhaustAirLimitCentidegrees',
      '17': true
    },
  ],
  '8': [
    {'1': '_exhaust_air_limit_centidegrees'},
  ],
};

/// Descriptor for `SetbackFloor`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List setbackFloorDescriptor = $convert.base64Decode(
    'CgxTZXRiYWNrRmxvb3ISIgoMY2VudGlkZWdyZWVzGAEgASgRUgxjZW50aWRlZ3JlZXMSQgoEa2'
    'luZBgCIAEoDjIuLmt1c2ludGEuaW90LmNsaW1hdGUudjEuQ2xpbWF0ZUV4cGxhbmF0aW9uS2lu'
    'ZFIEa2luZBJICh5leGhhdXN0X2Fpcl9saW1pdF9jZW50aWRlZ3JlZXMYAyABKBFIAFIbZXhoYX'
    'VzdEFpckxpbWl0Q2VudGlkZWdyZWVziAEBQiEKH19leGhhdXN0X2Fpcl9saW1pdF9jZW50aWRl'
    'Z3JlZXM=');

@$core.Deprecated('Use climateExplanationDescriptor instead')
const ClimateExplanation$json = {
  '1': 'ClimateExplanation',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.ClimateExplanationKind',
      '10': 'kind'
    },
    {
      '1': 'subject',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.ClimateExplanationSubject',
      '10': 'subject'
    },
    {
      '1': 'ends_at',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'endsAt'
    },
    {
      '1': 'started_at',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startedAt'
    },
    {'1': 'share_permille', '3': 5, '4': 1, '5': 13, '10': 'sharePermille'},
  ],
};

/// Descriptor for `ClimateExplanation`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List climateExplanationDescriptor = $convert.base64Decode(
    'ChJDbGltYXRlRXhwbGFuYXRpb24SQgoEa2luZBgBIAEoDjIuLmt1c2ludGEuaW90LmNsaW1hdG'
    'UudjEuQ2xpbWF0ZUV4cGxhbmF0aW9uS2luZFIEa2luZBJLCgdzdWJqZWN0GAIgASgOMjEua3Vz'
    'aW50YS5pb3QuY2xpbWF0ZS52MS5DbGltYXRlRXhwbGFuYXRpb25TdWJqZWN0UgdzdWJqZWN0Ej'
    'MKB2VuZHNfYXQYAyABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgZlbmRzQXQSOQoK'
    'c3RhcnRlZF9hdBgEIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCXN0YXJ0ZWRBdB'
    'IlCg5zaGFyZV9wZXJtaWxsZRgFIAEoDVINc2hhcmVQZXJtaWxsZQ==');

@$core.Deprecated('Use climateModeDescriptor instead')
const ClimateMode$json = {
  '1': 'ClimateMode',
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
    {
      '1': 'set_by',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.UserId',
      '10': 'setBy'
    },
    {
      '1': 'warm_from',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '9': 1,
      '10': 'warmFrom',
      '17': true
    },
  ],
  '8': [
    {'1': '_setback_centidegrees'},
    {'1': '_warm_from'},
  ],
};

/// Descriptor for `ClimateMode`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List climateModeDescriptor = $convert.base64Decode(
    'CgtDbGltYXRlTW9kZRI7CghzcGFjZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW50aXR5Ln'
    'YxLlNwYWNlSWRSB3NwYWNlSWQSOwoEa2luZBgCIAEoDjInLmt1c2ludGEuaW90LmNsaW1hdGUu'
    'djEuQ2xpbWF0ZU1vZGVLaW5kUgRraW5kEjYKFHNldGJhY2tfY2VudGlkZWdyZWVzGAMgASgRSA'
    'BSE3NldGJhY2tDZW50aWRlZ3JlZXOIAQESNwoJc3RhcnRzX2F0GAQgASgLMhouZ29vZ2xlLnBy'
    'b3RvYnVmLlRpbWVzdGFtcFIIc3RhcnRzQXQSMwoHZW5kc19hdBgFIAEoCzIaLmdvb2dsZS5wcm'
    '90b2J1Zi5UaW1lc3RhbXBSBmVuZHNBdBI2CgZzZXRfYnkYBiABKAsyHy5rdXNpbnRhLmlvdC5p'
    'ZGVudGl0eS52MS5Vc2VySWRSBXNldEJ5EjwKCXdhcm1fZnJvbRgHIAEoCzIaLmdvb2dsZS5wcm'
    '90b2J1Zi5UaW1lc3RhbXBIAVIId2FybUZyb22IAQFCFwoVX3NldGJhY2tfY2VudGlkZWdyZWVz'
    'QgwKCl93YXJtX2Zyb20=');

@$core.Deprecated('Use roomClimateListDescriptor instead')
const RoomClimateList$json = {
  '1': 'RoomClimateList',
  '2': [
    {
      '1': 'rooms',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.RoomClimate',
      '10': 'rooms'
    },
    {
      '1': 'modes',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.ClimateMode',
      '10': 'modes'
    },
  ],
};

/// Descriptor for `RoomClimateList`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List roomClimateListDescriptor = $convert.base64Decode(
    'Cg9Sb29tQ2xpbWF0ZUxpc3QSOQoFcm9vbXMYASADKAsyIy5rdXNpbnRhLmlvdC5jbGltYXRlLn'
    'YxLlJvb21DbGltYXRlUgVyb29tcxI5CgVtb2RlcxgCIAMoCzIjLmt1c2ludGEuaW90LmNsaW1h'
    'dGUudjEuQ2xpbWF0ZU1vZGVSBW1vZGVz');

@$core.Deprecated('Use roomHistorySampleDescriptor instead')
const RoomHistorySample$json = {
  '1': 'RoomHistorySample',
  '2': [
    {
      '1': 'at',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'at'
    },
    {
      '1': 'measured_centidegrees',
      '3': 2,
      '4': 1,
      '5': 17,
      '9': 0,
      '10': 'measuredCentidegrees',
      '17': true
    },
    {
      '1': 'target_centidegrees',
      '3': 3,
      '4': 1,
      '5': 17,
      '9': 1,
      '10': 'targetCentidegrees',
      '17': true
    },
    {
      '1': 'effective_target_centidegrees',
      '3': 4,
      '4': 1,
      '5': 17,
      '9': 2,
      '10': 'effectiveTargetCentidegrees',
      '17': true
    },
    {
      '1': 'valve_open_permille',
      '3': 5,
      '4': 1,
      '5': 13,
      '9': 3,
      '10': 'valveOpenPermille',
      '17': true
    },
    {
      '1': 'valve_open_seconds',
      '3': 6,
      '4': 1,
      '5': 13,
      '9': 4,
      '10': 'valveOpenSeconds',
      '17': true
    },
    {
      '1': 'floor_heating_seconds',
      '3': 7,
      '4': 1,
      '5': 13,
      '9': 5,
      '10': 'floorHeatingSeconds',
      '17': true
    },
    {
      '1': 'floor_heating_known_seconds',
      '3': 12,
      '4': 1,
      '5': 13,
      '9': 6,
      '10': 'floorHeatingKnownSeconds',
      '17': true
    },
    {
      '1': 'valve_probe_centidegrees',
      '3': 8,
      '4': 1,
      '5': 17,
      '9': 7,
      '10': 'valveProbeCentidegrees',
      '17': true
    },
    {
      '1': 'dominant_floor_zone_reason',
      '3': 9,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.ClimateExplanationKind',
      '10': 'dominantFloorZoneReason'
    },
    {
      '1': 'dominant_room_reason',
      '3': 10,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.ClimateExplanationKind',
      '10': 'dominantRoomReason'
    },
    {
      '1': 'reasons',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.ReasonTally',
      '10': 'reasons'
    },
  ],
  '8': [
    {'1': '_measured_centidegrees'},
    {'1': '_target_centidegrees'},
    {'1': '_effective_target_centidegrees'},
    {'1': '_valve_open_permille'},
    {'1': '_valve_open_seconds'},
    {'1': '_floor_heating_seconds'},
    {'1': '_floor_heating_known_seconds'},
    {'1': '_valve_probe_centidegrees'},
  ],
};

/// Descriptor for `RoomHistorySample`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List roomHistorySampleDescriptor = $convert.base64Decode(
    'ChFSb29tSGlzdG9yeVNhbXBsZRIqCgJhdBgBIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3'
    'RhbXBSAmF0EjgKFW1lYXN1cmVkX2NlbnRpZGVncmVlcxgCIAEoEUgAUhRtZWFzdXJlZENlbnRp'
    'ZGVncmVlc4gBARI0ChN0YXJnZXRfY2VudGlkZWdyZWVzGAMgASgRSAFSEnRhcmdldENlbnRpZG'
    'VncmVlc4gBARJHCh1lZmZlY3RpdmVfdGFyZ2V0X2NlbnRpZGVncmVlcxgEIAEoEUgCUhtlZmZl'
    'Y3RpdmVUYXJnZXRDZW50aWRlZ3JlZXOIAQESMwoTdmFsdmVfb3Blbl9wZXJtaWxsZRgFIAEoDU'
    'gDUhF2YWx2ZU9wZW5QZXJtaWxsZYgBARIxChJ2YWx2ZV9vcGVuX3NlY29uZHMYBiABKA1IBFIQ'
    'dmFsdmVPcGVuU2Vjb25kc4gBARI3ChVmbG9vcl9oZWF0aW5nX3NlY29uZHMYByABKA1IBVITZm'
    'xvb3JIZWF0aW5nU2Vjb25kc4gBARJCChtmbG9vcl9oZWF0aW5nX2tub3duX3NlY29uZHMYDCAB'
    'KA1IBlIYZmxvb3JIZWF0aW5nS25vd25TZWNvbmRziAEBEj0KGHZhbHZlX3Byb2JlX2NlbnRpZG'
    'VncmVlcxgIIAEoEUgHUhZ2YWx2ZVByb2JlQ2VudGlkZWdyZWVziAEBEmsKGmRvbWluYW50X2Zs'
    'b29yX3pvbmVfcmVhc29uGAkgASgOMi4ua3VzaW50YS5pb3QuY2xpbWF0ZS52MS5DbGltYXRlRX'
    'hwbGFuYXRpb25LaW5kUhdkb21pbmFudEZsb29yWm9uZVJlYXNvbhJgChRkb21pbmFudF9yb29t'
    'X3JlYXNvbhgKIAEoDjIuLmt1c2ludGEuaW90LmNsaW1hdGUudjEuQ2xpbWF0ZUV4cGxhbmF0aW'
    '9uS2luZFISZG9taW5hbnRSb29tUmVhc29uEj0KB3JlYXNvbnMYCyADKAsyIy5rdXNpbnRhLmlv'
    'dC5jbGltYXRlLnYxLlJlYXNvblRhbGx5UgdyZWFzb25zQhgKFl9tZWFzdXJlZF9jZW50aWRlZ3'
    'JlZXNCFgoUX3RhcmdldF9jZW50aWRlZ3JlZXNCIAoeX2VmZmVjdGl2ZV90YXJnZXRfY2VudGlk'
    'ZWdyZWVzQhYKFF92YWx2ZV9vcGVuX3Blcm1pbGxlQhUKE192YWx2ZV9vcGVuX3NlY29uZHNCGA'
    'oWX2Zsb29yX2hlYXRpbmdfc2Vjb25kc0IeChxfZmxvb3JfaGVhdGluZ19rbm93bl9zZWNvbmRz'
    'QhsKGV92YWx2ZV9wcm9iZV9jZW50aWRlZ3JlZXM=');

@$core.Deprecated('Use reasonTallyDescriptor instead')
const ReasonTally$json = {
  '1': 'ReasonTally',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.ClimateExplanationKind',
      '10': 'kind'
    },
    {'1': 'count', '3': 2, '4': 1, '5': 13, '10': 'count'},
    {'1': 'seconds', '3': 3, '4': 1, '5': 13, '10': 'seconds'},
    {'1': 'continued', '3': 4, '4': 1, '5': 13, '10': 'continued'},
  ],
};

/// Descriptor for `ReasonTally`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List reasonTallyDescriptor = $convert.base64Decode(
    'CgtSZWFzb25UYWxseRJCCgRraW5kGAEgASgOMi4ua3VzaW50YS5pb3QuY2xpbWF0ZS52MS5DbG'
    'ltYXRlRXhwbGFuYXRpb25LaW5kUgRraW5kEhQKBWNvdW50GAIgASgNUgVjb3VudBIYCgdzZWNv'
    'bmRzGAMgASgNUgdzZWNvbmRzEhwKCWNvbnRpbnVlZBgEIAEoDVIJY29udGludWVk');

@$core.Deprecated('Use roomReasonPeriodDescriptor instead')
const RoomReasonPeriod$json = {
  '1': 'RoomReasonPeriod',
  '2': [
    {
      '1': 'starts_at',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startsAt'
    },
    {
      '1': 'ends_at',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'endsAt'
    },
    {
      '1': 'counted_to',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'countedTo'
    },
    {
      '1': 'reasons',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.ReasonTally',
      '10': 'reasons'
    },
  ],
};

/// Descriptor for `RoomReasonPeriod`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List roomReasonPeriodDescriptor = $convert.base64Decode(
    'ChBSb29tUmVhc29uUGVyaW9kEjcKCXN0YXJ0c19hdBgBIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi'
    '5UaW1lc3RhbXBSCHN0YXJ0c0F0EjMKB2VuZHNfYXQYAiABKAsyGi5nb29nbGUucHJvdG9idWYu'
    'VGltZXN0YW1wUgZlbmRzQXQSOQoKY291bnRlZF90bxgDIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi'
    '5UaW1lc3RhbXBSCWNvdW50ZWRUbxI9CgdyZWFzb25zGAQgAygLMiMua3VzaW50YS5pb3QuY2xp'
    'bWF0ZS52MS5SZWFzb25UYWxseVIHcmVhc29ucw==');

@$core.Deprecated('Use roomReasonSummaryDescriptor instead')
const RoomReasonSummary$json = {
  '1': 'RoomReasonSummary',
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
      '1': 'kept_from',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'keptFrom'
    },
    {
      '1': 'periods',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.RoomReasonPeriod',
      '10': 'periods'
    },
  ],
};

/// Descriptor for `RoomReasonSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List roomReasonSummaryDescriptor = $convert.base64Decode(
    'ChFSb29tUmVhc29uU3VtbWFyeRI5Cgdyb29tX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaWRlbn'
    'RpdHkudjEuU3BhY2VJZFIGcm9vbUlkEkQKBnBlcmlvZBgCIAEoDjIsLmt1c2ludGEuaW90LmNs'
    'aW1hdGUudjEuQ2xpbWF0ZVN1bW1hcnlQZXJpb2RSBnBlcmlvZBI3CglrZXB0X2Zyb20YAyABKA'
    'syGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUghrZXB0RnJvbRJCCgdwZXJpb2RzGAQgAygL'
    'Migua3VzaW50YS5pb3QuY2xpbWF0ZS52MS5Sb29tUmVhc29uUGVyaW9kUgdwZXJpb2Rz');

@$core.Deprecated('Use roomHistoryDescriptor instead')
const RoomHistory$json = {
  '1': 'RoomHistory',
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
      '1': 'kept_from',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'keptFrom'
    },
    {
      '1': 'samples',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.RoomHistorySample',
      '10': 'samples'
    },
    {
      '1': 'resolution',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.RoomHistoryResolution',
      '10': 'resolution'
    },
    {
      '1': 'covered_from',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'coveredFrom'
    },
    {
      '1': 'covered_to',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'coveredTo'
    },
  ],
};

/// Descriptor for `RoomHistory`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List roomHistoryDescriptor = $convert.base64Decode(
    'CgtSb29tSGlzdG9yeRI5Cgdyb29tX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaWRlbnRpdHkudj'
    'EuU3BhY2VJZFIGcm9vbUlkEjcKCWtlcHRfZnJvbRgCIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5U'
    'aW1lc3RhbXBSCGtlcHRGcm9tEkMKB3NhbXBsZXMYAyADKAsyKS5rdXNpbnRhLmlvdC5jbGltYX'
    'RlLnYxLlJvb21IaXN0b3J5U2FtcGxlUgdzYW1wbGVzEk0KCnJlc29sdXRpb24YBCABKA4yLS5r'
    'dXNpbnRhLmlvdC5jbGltYXRlLnYxLlJvb21IaXN0b3J5UmVzb2x1dGlvblIKcmVzb2x1dGlvbh'
    'I9Cgxjb3ZlcmVkX2Zyb20YBSABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgtjb3Zl'
    'cmVkRnJvbRI5Cgpjb3ZlcmVkX3RvGAYgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcF'
    'IJY292ZXJlZFRv');

@$core.Deprecated('Use plantHistorySampleDescriptor instead')
const PlantHistorySample$json = {
  '1': 'PlantHistorySample',
  '2': [
    {
      '1': 'at',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'at'
    },
    {
      '1': 'outdoor_centidegrees',
      '3': 2,
      '4': 1,
      '5': 17,
      '9': 0,
      '10': 'outdoorCentidegrees',
      '17': true
    },
    {
      '1': 'supply_centidegrees',
      '3': 3,
      '4': 1,
      '5': 17,
      '9': 1,
      '10': 'supplyCentidegrees',
      '17': true
    },
    {
      '1': 'return_centidegrees',
      '3': 4,
      '4': 1,
      '5': 17,
      '9': 2,
      '10': 'returnCentidegrees',
      '17': true
    },
    {
      '1': 'calculated_supply_centidegrees',
      '3': 5,
      '4': 1,
      '5': 17,
      '9': 3,
      '10': 'calculatedSupplyCentidegrees',
      '17': true
    },
    {
      '1': 'hot_water_top_centidegrees',
      '3': 6,
      '4': 1,
      '5': 17,
      '9': 4,
      '10': 'hotWaterTopCentidegrees',
      '17': true
    },
    {
      '1': 'outdoor_min_centidegrees',
      '3': 7,
      '4': 1,
      '5': 17,
      '9': 5,
      '10': 'outdoorMinCentidegrees',
      '17': true
    },
    {
      '1': 'outdoor_max_centidegrees',
      '3': 8,
      '4': 1,
      '5': 17,
      '9': 6,
      '10': 'outdoorMaxCentidegrees',
      '17': true
    },
    {
      '1': 'degree_minutes',
      '3': 9,
      '4': 1,
      '5': 17,
      '9': 7,
      '10': 'degreeMinutes',
      '17': true
    },
    {
      '1': 'add_on_heat_watts',
      '3': 10,
      '4': 1,
      '5': 13,
      '9': 8,
      '10': 'addOnHeatWatts',
      '17': true
    },
    {
      '1': 'space_heating_permille',
      '3': 11,
      '4': 1,
      '5': 13,
      '9': 9,
      '10': 'spaceHeatingPermille',
      '17': true
    },
    {
      '1': 'hot_water_permille',
      '3': 12,
      '4': 1,
      '5': 13,
      '9': 10,
      '10': 'hotWaterPermille',
      '17': true
    },
    {
      '1': 'producing_nothing_permille',
      '3': 13,
      '4': 1,
      '5': 13,
      '9': 11,
      '10': 'producingNothingPermille',
      '17': true
    },
    {
      '1': 'compressor_running_permille',
      '3': 14,
      '4': 1,
      '5': 13,
      '9': 12,
      '10': 'compressorRunningPermille',
      '17': true
    },
    {
      '1': 'compressor_blocked_permille',
      '3': 15,
      '4': 1,
      '5': 13,
      '9': 13,
      '10': 'compressorBlockedPermille',
      '17': true
    },
    {
      '1': 'alarms_begun',
      '3': 16,
      '4': 1,
      '5': 13,
      '9': 14,
      '10': 'alarmsBegun',
      '17': true
    },
    {
      '1': 'meter_imported_mwh',
      '3': 17,
      '4': 1,
      '5': 4,
      '9': 15,
      '10': 'meterImportedMwh',
      '17': true
    },
    {
      '1': 'last_alarm_code',
      '3': 18,
      '4': 1,
      '5': 13,
      '9': 16,
      '10': 'lastAlarmCode',
      '17': true
    },
  ],
  '8': [
    {'1': '_outdoor_centidegrees'},
    {'1': '_supply_centidegrees'},
    {'1': '_return_centidegrees'},
    {'1': '_calculated_supply_centidegrees'},
    {'1': '_hot_water_top_centidegrees'},
    {'1': '_outdoor_min_centidegrees'},
    {'1': '_outdoor_max_centidegrees'},
    {'1': '_degree_minutes'},
    {'1': '_add_on_heat_watts'},
    {'1': '_space_heating_permille'},
    {'1': '_hot_water_permille'},
    {'1': '_producing_nothing_permille'},
    {'1': '_compressor_running_permille'},
    {'1': '_compressor_blocked_permille'},
    {'1': '_alarms_begun'},
    {'1': '_meter_imported_mwh'},
    {'1': '_last_alarm_code'},
  ],
};

/// Descriptor for `PlantHistorySample`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List plantHistorySampleDescriptor = $convert.base64Decode(
    'ChJQbGFudEhpc3RvcnlTYW1wbGUSKgoCYXQYASABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZX'
    'N0YW1wUgJhdBI2ChRvdXRkb29yX2NlbnRpZGVncmVlcxgCIAEoEUgAUhNvdXRkb29yQ2VudGlk'
    'ZWdyZWVziAEBEjQKE3N1cHBseV9jZW50aWRlZ3JlZXMYAyABKBFIAVISc3VwcGx5Q2VudGlkZW'
    'dyZWVziAEBEjQKE3JldHVybl9jZW50aWRlZ3JlZXMYBCABKBFIAlIScmV0dXJuQ2VudGlkZWdy'
    'ZWVziAEBEkkKHmNhbGN1bGF0ZWRfc3VwcGx5X2NlbnRpZGVncmVlcxgFIAEoEUgDUhxjYWxjdW'
    'xhdGVkU3VwcGx5Q2VudGlkZWdyZWVziAEBEkAKGmhvdF93YXRlcl90b3BfY2VudGlkZWdyZWVz'
    'GAYgASgRSARSF2hvdFdhdGVyVG9wQ2VudGlkZWdyZWVziAEBEj0KGG91dGRvb3JfbWluX2Nlbn'
    'RpZGVncmVlcxgHIAEoEUgFUhZvdXRkb29yTWluQ2VudGlkZWdyZWVziAEBEj0KGG91dGRvb3Jf'
    'bWF4X2NlbnRpZGVncmVlcxgIIAEoEUgGUhZvdXRkb29yTWF4Q2VudGlkZWdyZWVziAEBEioKDm'
    'RlZ3JlZV9taW51dGVzGAkgASgRSAdSDWRlZ3JlZU1pbnV0ZXOIAQESLgoRYWRkX29uX2hlYXRf'
    'd2F0dHMYCiABKA1ICFIOYWRkT25IZWF0V2F0dHOIAQESOQoWc3BhY2VfaGVhdGluZ19wZXJtaW'
    'xsZRgLIAEoDUgJUhRzcGFjZUhlYXRpbmdQZXJtaWxsZYgBARIxChJob3Rfd2F0ZXJfcGVybWls'
    'bGUYDCABKA1IClIQaG90V2F0ZXJQZXJtaWxsZYgBARJBChpwcm9kdWNpbmdfbm90aGluZ19wZX'
    'JtaWxsZRgNIAEoDUgLUhhwcm9kdWNpbmdOb3RoaW5nUGVybWlsbGWIAQESQwobY29tcHJlc3Nv'
    'cl9ydW5uaW5nX3Blcm1pbGxlGA4gASgNSAxSGWNvbXByZXNzb3JSdW5uaW5nUGVybWlsbGWIAQ'
    'ESQwobY29tcHJlc3Nvcl9ibG9ja2VkX3Blcm1pbGxlGA8gASgNSA1SGWNvbXByZXNzb3JCbG9j'
    'a2VkUGVybWlsbGWIAQESJgoMYWxhcm1zX2JlZ3VuGBAgASgNSA5SC2FsYXJtc0JlZ3VuiAEBEj'
    'EKEm1ldGVyX2ltcG9ydGVkX213aBgRIAEoBEgPUhBtZXRlckltcG9ydGVkTXdoiAEBEisKD2xh'
    'c3RfYWxhcm1fY29kZRgSIAEoDUgQUg1sYXN0QWxhcm1Db2RliAEBQhcKFV9vdXRkb29yX2Nlbn'
    'RpZGVncmVlc0IWChRfc3VwcGx5X2NlbnRpZGVncmVlc0IWChRfcmV0dXJuX2NlbnRpZGVncmVl'
    'c0IhCh9fY2FsY3VsYXRlZF9zdXBwbHlfY2VudGlkZWdyZWVzQh0KG19ob3Rfd2F0ZXJfdG9wX2'
    'NlbnRpZGVncmVlc0IbChlfb3V0ZG9vcl9taW5fY2VudGlkZWdyZWVzQhsKGV9vdXRkb29yX21h'
    'eF9jZW50aWRlZ3JlZXNCEQoPX2RlZ3JlZV9taW51dGVzQhQKEl9hZGRfb25faGVhdF93YXR0c0'
    'IZChdfc3BhY2VfaGVhdGluZ19wZXJtaWxsZUIVChNfaG90X3dhdGVyX3Blcm1pbGxlQh0KG19w'
    'cm9kdWNpbmdfbm90aGluZ19wZXJtaWxsZUIeChxfY29tcHJlc3Nvcl9ydW5uaW5nX3Blcm1pbG'
    'xlQh4KHF9jb21wcmVzc29yX2Jsb2NrZWRfcGVybWlsbGVCDwoNX2FsYXJtc19iZWd1bkIVChNf'
    'bWV0ZXJfaW1wb3J0ZWRfbXdoQhIKEF9sYXN0X2FsYXJtX2NvZGU=');

@$core.Deprecated('Use plantHistoryDescriptor instead')
const PlantHistory$json = {
  '1': 'PlantHistory',
  '2': [
    {'1': 'plant_id', '3': 1, '4': 1, '5': 9, '10': 'plantId'},
    {
      '1': 'kept_from',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'keptFrom'
    },
    {
      '1': 'samples',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.PlantHistorySample',
      '10': 'samples'
    },
    {
      '1': 'resolution',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.RoomHistoryResolution',
      '10': 'resolution'
    },
    {
      '1': 'covered_from',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'coveredFrom'
    },
    {
      '1': 'covered_to',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'coveredTo'
    },
  ],
};

/// Descriptor for `PlantHistory`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List plantHistoryDescriptor = $convert.base64Decode(
    'CgxQbGFudEhpc3RvcnkSGQoIcGxhbnRfaWQYASABKAlSB3BsYW50SWQSNwoJa2VwdF9mcm9tGA'
    'IgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIIa2VwdEZyb20SRAoHc2FtcGxlcxgD'
    'IAMoCzIqLmt1c2ludGEuaW90LmNsaW1hdGUudjEuUGxhbnRIaXN0b3J5U2FtcGxlUgdzYW1wbG'
    'VzEk0KCnJlc29sdXRpb24YBCABKA4yLS5rdXNpbnRhLmlvdC5jbGltYXRlLnYxLlJvb21IaXN0'
    'b3J5UmVzb2x1dGlvblIKcmVzb2x1dGlvbhI9Cgxjb3ZlcmVkX2Zyb20YBSABKAsyGi5nb29nbG'
    'UucHJvdG9idWYuVGltZXN0YW1wUgtjb3ZlcmVkRnJvbRI5Cgpjb3ZlcmVkX3RvGAYgASgLMhou'
    'Z29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIJY292ZXJlZFRv');

@$core.Deprecated('Use climatePeriodMeanDescriptor instead')
const ClimatePeriodMean$json = {
  '1': 'ClimatePeriodMean',
  '2': [
    {
      '1': 'starts_at',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startsAt'
    },
    {
      '1': 'ends_at',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'endsAt'
    },
    {
      '1': 'measured_centidegrees',
      '3': 3,
      '4': 1,
      '5': 17,
      '9': 0,
      '10': 'measuredCentidegrees',
      '17': true
    },
    {
      '1': 'target_centidegrees',
      '3': 4,
      '4': 1,
      '5': 17,
      '9': 1,
      '10': 'targetCentidegrees',
      '17': true
    },
    {
      '1': 'measured_coverage_permille',
      '3': 5,
      '4': 1,
      '5': 13,
      '10': 'measuredCoveragePermille'
    },
    {
      '1': 'target_coverage_permille',
      '3': 6,
      '4': 1,
      '5': 13,
      '10': 'targetCoveragePermille'
    },
    {'1': 'rooms_measured', '3': 7, '4': 1, '5': 13, '10': 'roomsMeasured'},
    {'1': 'rooms', '3': 8, '4': 1, '5': 13, '10': 'rooms'},
  ],
  '8': [
    {'1': '_measured_centidegrees'},
    {'1': '_target_centidegrees'},
  ],
};

/// Descriptor for `ClimatePeriodMean`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List climatePeriodMeanDescriptor = $convert.base64Decode(
    'ChFDbGltYXRlUGVyaW9kTWVhbhI3CglzdGFydHNfYXQYASABKAsyGi5nb29nbGUucHJvdG9idW'
    'YuVGltZXN0YW1wUghzdGFydHNBdBIzCgdlbmRzX2F0GAIgASgLMhouZ29vZ2xlLnByb3RvYnVm'
    'LlRpbWVzdGFtcFIGZW5kc0F0EjgKFW1lYXN1cmVkX2NlbnRpZGVncmVlcxgDIAEoEUgAUhRtZW'
    'FzdXJlZENlbnRpZGVncmVlc4gBARI0ChN0YXJnZXRfY2VudGlkZWdyZWVzGAQgASgRSAFSEnRh'
    'cmdldENlbnRpZGVncmVlc4gBARI8ChptZWFzdXJlZF9jb3ZlcmFnZV9wZXJtaWxsZRgFIAEoDV'
    'IYbWVhc3VyZWRDb3ZlcmFnZVBlcm1pbGxlEjgKGHRhcmdldF9jb3ZlcmFnZV9wZXJtaWxsZRgG'
    'IAEoDVIWdGFyZ2V0Q292ZXJhZ2VQZXJtaWxsZRIlCg5yb29tc19tZWFzdXJlZBgHIAEoDVINcm'
    '9vbXNNZWFzdXJlZBIUCgVyb29tcxgIIAEoDVIFcm9vbXNCGAoWX21lYXN1cmVkX2NlbnRpZGVn'
    'cmVlc0IWChRfdGFyZ2V0X2NlbnRpZGVncmVlcw==');

@$core.Deprecated('Use apartmentClimateSummaryDescriptor instead')
const ApartmentClimateSummary$json = {
  '1': 'ApartmentClimateSummary',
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
      '1': 'weighting',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.climate.v1.ClimateSummaryWeighting',
      '10': 'weighting'
    },
    {
      '1': 'kept_from',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'keptFrom'
    },
    {
      '1': 'periods',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.ClimatePeriodMean',
      '10': 'periods'
    },
  ],
};

/// Descriptor for `ApartmentClimateSummary`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List apartmentClimateSummaryDescriptor = $convert.base64Decode(
    'ChdBcGFydG1lbnRDbGltYXRlU3VtbWFyeRJDCgxhcGFydG1lbnRfaWQYASABKAsyIC5rdXNpbn'
    'RhLmlvdC5pZGVudGl0eS52MS5TcGFjZUlkUgthcGFydG1lbnRJZBJECgZwZXJpb2QYAiABKA4y'
    'LC5rdXNpbnRhLmlvdC5jbGltYXRlLnYxLkNsaW1hdGVTdW1tYXJ5UGVyaW9kUgZwZXJpb2QSTQ'
    'oJd2VpZ2h0aW5nGAMgASgOMi8ua3VzaW50YS5pb3QuY2xpbWF0ZS52MS5DbGltYXRlU3VtbWFy'
    'eVdlaWdodGluZ1IJd2VpZ2h0aW5nEjcKCWtlcHRfZnJvbRgEIAEoCzIaLmdvb2dsZS5wcm90b2'
    'J1Zi5UaW1lc3RhbXBSCGtlcHRGcm9tEkMKB3BlcmlvZHMYBSADKAsyKS5rdXNpbnRhLmlvdC5j'
    'bGltYXRlLnYxLkNsaW1hdGVQZXJpb2RNZWFuUgdwZXJpb2Rz');
