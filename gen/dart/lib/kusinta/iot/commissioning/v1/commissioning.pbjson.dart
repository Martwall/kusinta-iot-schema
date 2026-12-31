// This is a generated file - do not edit.
//
// Generated from kusinta/iot/commissioning/v1/commissioning.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names, unused_import

import 'dart:convert' as $convert;
import 'dart:core' as $core;
import 'dart:typed_data' as $typed_data;

@$core.Deprecated('Use partyDescriptor instead')
const Party$json = {
  '1': 'Party',
  '2': [
    {'1': 'PARTY_UNSPECIFIED', '2': 0},
    {'1': 'PARTY_OWNER_ORGANISATION', '2': 1},
    {'1': 'PARTY_HOUSEHOLD', '2': 2},
    {'1': 'PARTY_INSTALLER', '2': 3},
    {'1': 'PARTY_AUTOMATIC', '2': 4},
  ],
};

/// Descriptor for `Party`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List partyDescriptor = $convert.base64Decode(
    'CgVQYXJ0eRIVChFQQVJUWV9VTlNQRUNJRklFRBAAEhwKGFBBUlRZX09XTkVSX09SR0FOSVNBVE'
    'lPThABEhMKD1BBUlRZX0hPVVNFSE9MRBACEhMKD1BBUlRZX0lOU1RBTExFUhADEhMKD1BBUlRZ'
    'X0FVVE9NQVRJQxAE');

@$core.Deprecated('Use necessityDescriptor instead')
const Necessity$json = {
  '1': 'Necessity',
  '2': [
    {'1': 'NECESSITY_UNSPECIFIED', '2': 0},
    {'1': 'NECESSITY_REQUIRED', '2': 1},
    {'1': 'NECESSITY_FOR_FEATURE', '2': 2},
    {'1': 'NECESSITY_OPTIONAL', '2': 3},
  ],
};

/// Descriptor for `Necessity`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List necessityDescriptor = $convert.base64Decode(
    'CglOZWNlc3NpdHkSGQoVTkVDRVNTSVRZX1VOU1BFQ0lGSUVEEAASFgoSTkVDRVNTSVRZX1JFUV'
    'VJUkVEEAESGQoVTkVDRVNTSVRZX0ZPUl9GRUFUVVJFEAISFgoSTkVDRVNTSVRZX09QVElPTkFM'
    'EAM=');

@$core.Deprecated('Use evidenceDescriptor instead')
const Evidence$json = {
  '1': 'Evidence',
  '2': [
    {'1': 'EVIDENCE_UNSPECIFIED', '2': 0},
    {'1': 'EVIDENCE_STATED', '2': 1},
    {'1': 'EVIDENCE_PHOTO', '2': 2},
    {'1': 'EVIDENCE_DRAWING', '2': 3},
    {'1': 'EVIDENCE_INSPECTED', '2': 4},
    {'1': 'EVIDENCE_MEASURED', '2': 5},
    {'1': 'EVIDENCE_DERIVED', '2': 6},
  ],
};

/// Descriptor for `Evidence`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List evidenceDescriptor = $convert.base64Decode(
    'CghFdmlkZW5jZRIYChRFVklERU5DRV9VTlNQRUNJRklFRBAAEhMKD0VWSURFTkNFX1NUQVRFRB'
    'ABEhIKDkVWSURFTkNFX1BIT1RPEAISFAoQRVZJREVOQ0VfRFJBV0lORxADEhYKEkVWSURFTkNF'
    'X0lOU1BFQ1RFRBAEEhUKEUVWSURFTkNFX01FQVNVUkVEEAUSFAoQRVZJREVOQ0VfREVSSVZFRB'
    'AG');

@$core.Deprecated('Use factTopicDescriptor instead')
const FactTopic$json = {
  '1': 'FactTopic',
  '2': [
    {'1': 'FACT_TOPIC_UNSPECIFIED', '2': 0},
    {'1': 'FACT_TOPIC_BUILDING', '2': 1},
    {'1': 'FACT_TOPIC_ROOMS', '2': 2},
    {'1': 'FACT_TOPIC_HEAT_SOURCE', '2': 3},
    {'1': 'FACT_TOPIC_FLOOR_HEATING', '2': 4},
    {'1': 'FACT_TOPIC_COMFORT_LOADS', '2': 5},
    {'1': 'FACT_TOPIC_ELECTRICITY', '2': 6},
    {'1': 'FACT_TOPIC_DISTRICT_HEATING', '2': 7},
    {'1': 'FACT_TOPIC_CONNECTIVITY', '2': 8},
    {'1': 'FACT_TOPIC_COMFORT', '2': 9},
  ],
};

/// Descriptor for `FactTopic`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List factTopicDescriptor = $convert.base64Decode(
    'CglGYWN0VG9waWMSGgoWRkFDVF9UT1BJQ19VTlNQRUNJRklFRBAAEhcKE0ZBQ1RfVE9QSUNfQl'
    'VJTERJTkcQARIUChBGQUNUX1RPUElDX1JPT01TEAISGgoWRkFDVF9UT1BJQ19IRUFUX1NPVVJD'
    'RRADEhwKGEZBQ1RfVE9QSUNfRkxPT1JfSEVBVElORxAEEhwKGEZBQ1RfVE9QSUNfQ09NRk9SVF'
    '9MT0FEUxAFEhoKFkZBQ1RfVE9QSUNfRUxFQ1RSSUNJVFkQBhIfChtGQUNUX1RPUElDX0RJU1RS'
    'SUNUX0hFQVRJTkcQBxIbChdGQUNUX1RPUElDX0NPTk5FQ1RJVklUWRAIEhYKEkZBQ1RfVE9QSU'
    'NfQ09NRk9SVBAJ');

@$core.Deprecated('Use featureDescriptor instead')
const Feature$json = {
  '1': 'Feature',
  '2': [
    {'1': 'FEATURE_UNSPECIFIED', '2': 0},
    {'1': 'FEATURE_FLOOR_ZONES', '2': 1},
    {'1': 'FEATURE_PLANT', '2': 2},
    {'1': 'FEATURE_COMFORT_LOADS', '2': 3},
    {'1': 'FEATURE_COST', '2': 4},
    {'1': 'FEATURE_PEAK_GUARD', '2': 5},
    {'1': 'FEATURE_PLANNING', '2': 6},
  ],
};

/// Descriptor for `Feature`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List featureDescriptor = $convert.base64Decode(
    'CgdGZWF0dXJlEhcKE0ZFQVRVUkVfVU5TUEVDSUZJRUQQABIXChNGRUFUVVJFX0ZMT09SX1pPTk'
    'VTEAESEQoNRkVBVFVSRV9QTEFOVBACEhkKFUZFQVRVUkVfQ09NRk9SVF9MT0FEUxADEhAKDEZF'
    'QVRVUkVfQ09TVBAEEhYKEkZFQVRVUkVfUEVBS19HVUFSRBAFEhQKEEZFQVRVUkVfUExBTk5JTk'
    'cQBg==');

@$core.Deprecated('Use featureStateDescriptor instead')
const FeatureState$json = {
  '1': 'FeatureState',
  '2': [
    {'1': 'FEATURE_STATE_UNSPECIFIED', '2': 0},
    {'1': 'FEATURE_STATE_WORKS', '2': 1},
    {'1': 'FEATURE_STATE_NEEDS', '2': 2},
    {'1': 'FEATURE_STATE_BLOCKED_FOR_SAFETY', '2': 3},
  ],
};

/// Descriptor for `FeatureState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List featureStateDescriptor = $convert.base64Decode(
    'CgxGZWF0dXJlU3RhdGUSHQoZRkVBVFVSRV9TVEFURV9VTlNQRUNJRklFRBAAEhcKE0ZFQVRVUk'
    'VfU1RBVEVfV09SS1MQARIXChNGRUFUVVJFX1NUQVRFX05FRURTEAISJAogRkVBVFVSRV9TVEFU'
    'RV9CTE9DS0VEX0ZPUl9TQUZFVFkQAw==');

@$core.Deprecated('Use blockReasonDescriptor instead')
const BlockReason$json = {
  '1': 'BlockReason',
  '2': [
    {'1': 'BLOCK_REASON_UNSPECIFIED', '2': 0},
    {'1': 'BLOCK_REASON_TEST_FAILED', '2': 1},
    {'1': 'BLOCK_REASON_OUTPUT_NOT_LEASED', '2': 2},
    {'1': 'BLOCK_REASON_POWER_ON_NOT_AT_REST', '2': 3},
    {'1': 'BLOCK_REASON_DEVICE_GONE', '2': 4},
    {'1': 'BLOCK_REASON_CONTROL_ROOM_GONE', '2': 5},
    {'1': 'BLOCK_REASON_LEASE_TOO_LONG', '2': 6},
    {'1': 'BLOCK_REASON_DEVICE_ACROSS_HOME', '2': 7},
    {'1': 'BLOCK_REASON_ZONE_HAS_NO_ROOMS', '2': 8},
    {'1': 'BLOCK_REASON_CONTROL_ROOM_NO_SENSOR', '2': 9},
  ],
};

/// Descriptor for `BlockReason`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List blockReasonDescriptor = $convert.base64Decode(
    'CgtCbG9ja1JlYXNvbhIcChhCTE9DS19SRUFTT05fVU5TUEVDSUZJRUQQABIcChhCTE9DS19SRU'
    'FTT05fVEVTVF9GQUlMRUQQARIiCh5CTE9DS19SRUFTT05fT1VUUFVUX05PVF9MRUFTRUQQAhIl'
    'CiFCTE9DS19SRUFTT05fUE9XRVJfT05fTk9UX0FUX1JFU1QQAxIcChhCTE9DS19SRUFTT05fRE'
    'VWSUNFX0dPTkUQBBIiCh5CTE9DS19SRUFTT05fQ09OVFJPTF9ST09NX0dPTkUQBRIfChtCTE9D'
    'S19SRUFTT05fTEVBU0VfVE9PX0xPTkcQBhIjCh9CTE9DS19SRUFTT05fREVWSUNFX0FDUk9TU1'
    '9IT01FEAcSIgoeQkxPQ0tfUkVBU09OX1pPTkVfSEFTX05PX1JPT01TEAgSJwojQkxPQ0tfUkVB'
    'U09OX0NPTlRST0xfUk9PTV9OT19TRU5TT1IQCQ==');

@$core.Deprecated('Use readinessGateKindDescriptor instead')
const ReadinessGateKind$json = {
  '1': 'ReadinessGateKind',
  '2': [
    {'1': 'READINESS_GATE_KIND_UNSPECIFIED', '2': 0},
    {'1': 'READINESS_GATE_KIND_MODELLED_BLOCKS', '2': 1},
    {'1': 'READINESS_GATE_KIND_PRICED_DAYS', '2': 2},
    {'1': 'READINESS_GATE_KIND_ROOMS_JUDGED', '2': 3},
    {'1': 'READINESS_GATE_KIND_NO_COMFORT_COST', '2': 4},
    {'1': 'READINESS_GATE_KIND_SAVING_AFTER_COSTS', '2': 5},
    {'1': 'READINESS_GATE_KIND_EXTRA_COMPRESSOR_STARTS', '2': 6},
    {'1': 'READINESS_GATE_KIND_NEAR_TARGET', '2': 7},
    {'1': 'READINESS_GATE_KIND_ABOVE_TARGET', '2': 8},
  ],
};

/// Descriptor for `ReadinessGateKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List readinessGateKindDescriptor = $convert.base64Decode(
    'ChFSZWFkaW5lc3NHYXRlS2luZBIjCh9SRUFESU5FU1NfR0FURV9LSU5EX1VOU1BFQ0lGSUVEEA'
    'ASJwojUkVBRElORVNTX0dBVEVfS0lORF9NT0RFTExFRF9CTE9DS1MQARIjCh9SRUFESU5FU1Nf'
    'R0FURV9LSU5EX1BSSUNFRF9EQVlTEAISJAogUkVBRElORVNTX0dBVEVfS0lORF9ST09NU19KVU'
    'RHRUQQAxInCiNSRUFESU5FU1NfR0FURV9LSU5EX05PX0NPTUZPUlRfQ09TVBAEEioKJlJFQURJ'
    'TkVTU19HQVRFX0tJTkRfU0FWSU5HX0FGVEVSX0NPU1RTEAUSLworUkVBRElORVNTX0dBVEVfS0'
    'lORF9FWFRSQV9DT01QUkVTU09SX1NUQVJUUxAGEiMKH1JFQURJTkVTU19HQVRFX0tJTkRfTkVB'
    'Ul9UQVJHRVQQBxIkCiBSRUFESU5FU1NfR0FURV9LSU5EX0FCT1ZFX1RBUkdFVBAI');

@$core.Deprecated('Use testKindDescriptor instead')
const TestKind$json = {
  '1': 'TestKind',
  '2': [
    {'1': 'TEST_KIND_UNSPECIFIED', '2': 0},
    {'1': 'TEST_KIND_OUTPUT_LEASE', '2': 1},
    {'1': 'TEST_KIND_ZONE_EFFECT', '2': 2},
    {'1': 'TEST_KIND_PUMP_ALL_ZONES_OFF', '2': 3},
    {'1': 'TEST_KIND_OUTPUT_HOLD', '2': 4},
  ],
};

/// Descriptor for `TestKind`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List testKindDescriptor = $convert.base64Decode(
    'CghUZXN0S2luZBIZChVURVNUX0tJTkRfVU5TUEVDSUZJRUQQABIaChZURVNUX0tJTkRfT1VUUF'
    'VUX0xFQVNFEAESGQoVVEVTVF9LSU5EX1pPTkVfRUZGRUNUEAISIAocVEVTVF9LSU5EX1BVTVBf'
    'QUxMX1pPTkVTX09GRhADEhkKFVRFU1RfS0lORF9PVVRQVVRfSE9MRBAE');

@$core.Deprecated('Use testStateDescriptor instead')
const TestState$json = {
  '1': 'TestState',
  '2': [
    {'1': 'TEST_STATE_UNSPECIFIED', '2': 0},
    {'1': 'TEST_STATE_RUNNING', '2': 1},
    {'1': 'TEST_STATE_PASSED', '2': 2},
    {'1': 'TEST_STATE_FAILED', '2': 3},
    {'1': 'TEST_STATE_ABORTED', '2': 4},
  ],
};

/// Descriptor for `TestState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List testStateDescriptor = $convert.base64Decode(
    'CglUZXN0U3RhdGUSGgoWVEVTVF9TVEFURV9VTlNQRUNJRklFRBAAEhYKElRFU1RfU1RBVEVfUl'
    'VOTklORxABEhUKEVRFU1RfU1RBVEVfUEFTU0VEEAISFQoRVEVTVF9TVEFURV9GQUlMRUQQAxIW'
    'ChJURVNUX1NUQVRFX0FCT1JURUQQBA==');

@$core.Deprecated('Use testFailureDescriptor instead')
const TestFailure$json = {
  '1': 'TestFailure',
  '2': [
    {'1': 'TEST_FAILURE_UNSPECIFIED', '2': 0},
    {'1': 'TEST_FAILURE_POWER_ON_NOT_AT_REST', '2': 1},
    {'1': 'TEST_FAILURE_NO_STATE_CHANGE', '2': 2},
    {'1': 'TEST_FAILURE_LEASE_NOT_RENEWED', '2': 3},
    {'1': 'TEST_FAILURE_DID_NOT_RETURN_TO_REST', '2': 4},
    {'1': 'TEST_FAILURE_DEVICE_UNREACHABLE', '2': 5},
    {'1': 'TEST_FAILURE_NO_EFFECT', '2': 6},
    {'1': 'TEST_FAILURE_OBSERVED', '2': 7},
  ],
};

/// Descriptor for `TestFailure`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List testFailureDescriptor = $convert.base64Decode(
    'CgtUZXN0RmFpbHVyZRIcChhURVNUX0ZBSUxVUkVfVU5TUEVDSUZJRUQQABIlCiFURVNUX0ZBSU'
    'xVUkVfUE9XRVJfT05fTk9UX0FUX1JFU1QQARIgChxURVNUX0ZBSUxVUkVfTk9fU1RBVEVfQ0hB'
    'TkdFEAISIgoeVEVTVF9GQUlMVVJFX0xFQVNFX05PVF9SRU5FV0VEEAMSJwojVEVTVF9GQUlMVV'
    'JFX0RJRF9OT1RfUkVUVVJOX1RPX1JFU1QQBBIjCh9URVNUX0ZBSUxVUkVfREVWSUNFX1VOUkVB'
    'Q0hBQkxFEAUSGgoWVEVTVF9GQUlMVVJFX05PX0VGRkVDVBAGEhkKFVRFU1RfRkFJTFVSRV9PQl'
    'NFUlZFRBAH');

@$core.Deprecated('Use outputHoldEndDescriptor instead')
const OutputHoldEnd$json = {
  '1': 'OutputHoldEnd',
  '2': [
    {'1': 'OUTPUT_HOLD_END_UNSPECIFIED', '2': 0},
    {'1': 'OUTPUT_HOLD_END_COMPLETED', '2': 1},
    {'1': 'OUTPUT_HOLD_END_STOPPED', '2': 2},
    {'1': 'OUTPUT_HOLD_END_ALARM', '2': 3},
    {'1': 'OUTPUT_HOLD_END_TANK_LOW', '2': 4},
    {'1': 'OUTPUT_HOLD_END_ROOM_COLD', '2': 5},
    {'1': 'OUTPUT_HOLD_END_COMPRESSOR', '2': 6},
    {'1': 'OUTPUT_HOLD_END_PERIODIC_INCREASE', '2': 7},
    {'1': 'OUTPUT_HOLD_END_READING_MISSING', '2': 8},
    {'1': 'OUTPUT_HOLD_END_OUTPUT', '2': 9},
    {'1': 'OUTPUT_HOLD_END_GRANT_ENDED', '2': 10},
    {'1': 'OUTPUT_HOLD_END_GATEWAY_RESTARTED', '2': 11},
    {'1': 'OUTPUT_HOLD_END_UNSTATED', '2': 12},
  ],
};

/// Descriptor for `OutputHoldEnd`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List outputHoldEndDescriptor = $convert.base64Decode(
    'Cg1PdXRwdXRIb2xkRW5kEh8KG09VVFBVVF9IT0xEX0VORF9VTlNQRUNJRklFRBAAEh0KGU9VVF'
    'BVVF9IT0xEX0VORF9DT01QTEVURUQQARIbChdPVVRQVVRfSE9MRF9FTkRfU1RPUFBFRBACEhkK'
    'FU9VVFBVVF9IT0xEX0VORF9BTEFSTRADEhwKGE9VVFBVVF9IT0xEX0VORF9UQU5LX0xPVxAEEh'
    '0KGU9VVFBVVF9IT0xEX0VORF9ST09NX0NPTEQQBRIeChpPVVRQVVRfSE9MRF9FTkRfQ09NUFJF'
    'U1NPUhAGEiUKIU9VVFBVVF9IT0xEX0VORF9QRVJJT0RJQ19JTkNSRUFTRRAHEiMKH09VVFBVVF'
    '9IT0xEX0VORF9SRUFESU5HX01JU1NJTkcQCBIaChZPVVRQVVRfSE9MRF9FTkRfT1VUUFVUEAkS'
    'HwobT1VUUFVUX0hPTERfRU5EX0dSQU5UX0VOREVEEAoSJQohT1VUUFVUX0hPTERfRU5EX0dBVE'
    'VXQVlfUkVTVEFSVEVEEAsSHAoYT1VUUFVUX0hPTERfRU5EX1VOU1RBVEVEEAw=');

@$core.Deprecated('Use modelFitBandDescriptor instead')
const ModelFitBand$json = {
  '1': 'ModelFitBand',
  '2': [
    {'1': 'MODEL_FIT_BAND_UNSPECIFIED', '2': 0},
    {'1': 'MODEL_FIT_BAND_NOT_ENOUGH_DATA', '2': 1},
    {'1': 'MODEL_FIT_BAND_POOR', '2': 2},
    {'1': 'MODEL_FIT_BAND_FAIR', '2': 3},
    {'1': 'MODEL_FIT_BAND_GOOD', '2': 4},
  ],
};

/// Descriptor for `ModelFitBand`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List modelFitBandDescriptor = $convert.base64Decode(
    'CgxNb2RlbEZpdEJhbmQSHgoaTU9ERUxfRklUX0JBTkRfVU5TUEVDSUZJRUQQABIiCh5NT0RFTF'
    '9GSVRfQkFORF9OT1RfRU5PVUdIX0RBVEEQARIXChNNT0RFTF9GSVRfQkFORF9QT09SEAISFwoT'
    'TU9ERUxfRklUX0JBTkRfRkFJUhADEhcKE01PREVMX0ZJVF9CQU5EX0dPT0QQBA==');

@$core.Deprecated('Use modelFitGapDescriptor instead')
const ModelFitGap$json = {
  '1': 'ModelFitGap',
  '2': [
    {'1': 'MODEL_FIT_GAP_UNSPECIFIED', '2': 0},
    {'1': 'MODEL_FIT_GAP_NO_EXCITATION', '2': 1},
    {'1': 'MODEL_FIT_GAP_NO_PLANT', '2': 2},
    {'1': 'MODEL_FIT_GAP_NO_RETURNS', '2': 3},
    {'1': 'MODEL_FIT_GAP_NOT_GATEWAY_DRIVEN', '2': 4},
    {'1': 'MODEL_FIT_GAP_NOT_PHYSICAL', '2': 5},
    {'1': 'MODEL_FIT_GAP_RETURNS_SHARED', '2': 6},
    {'1': 'MODEL_FIT_GAP_TOO_FEW_NIGHTS', '2': 7},
    {'1': 'MODEL_FIT_GAP_SETUP_CHANGED', '2': 8},
    {'1': 'MODEL_FIT_GAP_LEARNING_RETURNS', '2': 9},
    {'1': 'MODEL_FIT_GAP_OTHER_ZONES_UNKNOWN', '2': 10},
    {'1': 'MODEL_FIT_GAP_NO_SUPPLY', '2': 11},
    {'1': 'MODEL_FIT_GAP_NEAR_BOUND', '2': 12},
  ],
};

/// Descriptor for `ModelFitGap`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List modelFitGapDescriptor = $convert.base64Decode(
    'CgtNb2RlbEZpdEdhcBIdChlNT0RFTF9GSVRfR0FQX1VOU1BFQ0lGSUVEEAASHwobTU9ERUxfRk'
    'lUX0dBUF9OT19FWENJVEFUSU9OEAESGgoWTU9ERUxfRklUX0dBUF9OT19QTEFOVBACEhwKGE1P'
    'REVMX0ZJVF9HQVBfTk9fUkVUVVJOUxADEiQKIE1PREVMX0ZJVF9HQVBfTk9UX0dBVEVXQVlfRF'
    'JJVkVOEAQSHgoaTU9ERUxfRklUX0dBUF9OT1RfUEhZU0lDQUwQBRIgChxNT0RFTF9GSVRfR0FQ'
    'X1JFVFVSTlNfU0hBUkVEEAYSIAocTU9ERUxfRklUX0dBUF9UT09fRkVXX05JR0hUUxAHEh8KG0'
    '1PREVMX0ZJVF9HQVBfU0VUVVBfQ0hBTkdFRBAIEiIKHk1PREVMX0ZJVF9HQVBfTEVBUk5JTkdf'
    'UkVUVVJOUxAJEiUKIU1PREVMX0ZJVF9HQVBfT1RIRVJfWk9ORVNfVU5LTk9XThAKEhsKF01PRE'
    'VMX0ZJVF9HQVBfTk9fU1VQUExZEAsSHAoYTU9ERUxfRklUX0dBUF9ORUFSX0JPVU5EEAw=');

@$core.Deprecated('Use setupMissingDescriptor instead')
const SetupMissing$json = {
  '1': 'SetupMissing',
  '2': [
    {'1': 'SETUP_MISSING_UNSPECIFIED', '2': 0},
    {'1': 'SETUP_MISSING_ROOM_QUESTIONS', '2': 1},
    {'1': 'SETUP_MISSING_OUTPUT_TEST', '2': 2},
    {'1': 'SETUP_MISSING_NO_ROOMS', '2': 3},
  ],
};

/// Descriptor for `SetupMissing`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List setupMissingDescriptor = $convert.base64Decode(
    'CgxTZXR1cE1pc3NpbmcSHQoZU0VUVVBfTUlTU0lOR19VTlNQRUNJRklFRBAAEiAKHFNFVFVQX0'
    '1JU1NJTkdfUk9PTV9RVUVTVElPTlMQARIdChlTRVRVUF9NSVNTSU5HX09VVFBVVF9URVNUEAIS'
    'GgoWU0VUVVBfTUlTU0lOR19OT19ST09NUxAD');

@$core.Deprecated('Use commissioningGrantStateDescriptor instead')
const CommissioningGrantState$json = {
  '1': 'CommissioningGrantState',
  '2': [
    {'1': 'COMMISSIONING_GRANT_STATE_UNSPECIFIED', '2': 0},
    {'1': 'COMMISSIONING_GRANT_STATE_REQUESTED', '2': 1},
    {'1': 'COMMISSIONING_GRANT_STATE_GRANTED', '2': 2},
  ],
};

/// Descriptor for `CommissioningGrantState`. Decode as a `google.protobuf.EnumDescriptorProto`.
final $typed_data.Uint8List commissioningGrantStateDescriptor = $convert.base64Decode(
    'ChdDb21taXNzaW9uaW5nR3JhbnRTdGF0ZRIpCiVDT01NSVNTSU9OSU5HX0dSQU5UX1NUQVRFX1'
    'VOU1BFQ0lGSUVEEAASJwojQ09NTUlTU0lPTklOR19HUkFOVF9TVEFURV9SRVFVRVNURUQQARIl'
    'CiFDT01NSVNTSU9OSU5HX0dSQU5UX1NUQVRFX0dSQU5URUQQAg==');

@$core.Deprecated('Use provenanceDescriptor instead')
const Provenance$json = {
  '1': 'Provenance',
  '2': [
    {
      '1': 'party',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.Party',
      '10': 'party'
    },
    {
      '1': 'evidence',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.Evidence',
      '10': 'evidence'
    },
    {
      '1': 'at',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'at'
    },
    {
      '1': 'by',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.UserId',
      '10': 'by'
    },
  ],
};

/// Descriptor for `Provenance`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List provenanceDescriptor = $convert.base64Decode(
    'CgpQcm92ZW5hbmNlEjkKBXBhcnR5GAEgASgOMiMua3VzaW50YS5pb3QuY29tbWlzc2lvbmluZy'
    '52MS5QYXJ0eVIFcGFydHkSQgoIZXZpZGVuY2UYAiABKA4yJi5rdXNpbnRhLmlvdC5jb21taXNz'
    'aW9uaW5nLnYxLkV2aWRlbmNlUghldmlkZW5jZRIqCgJhdBgDIAEoCzIaLmdvb2dsZS5wcm90b2'
    'J1Zi5UaW1lc3RhbXBSAmF0Ei8KAmJ5GAQgASgLMh8ua3VzaW50YS5pb3QuaWRlbnRpdHkudjEu'
    'VXNlcklkUgJieQ==');

@$core.Deprecated('Use bindingRefDescriptor instead')
const BindingRef$json = {
  '1': 'BindingRef',
  '2': [
    {'1': 'record_id', '3': 1, '4': 1, '5': 9, '10': 'recordId'},
    {'1': 'field', '3': 2, '4': 1, '5': 9, '10': 'field'},
  ],
};

/// Descriptor for `BindingRef`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List bindingRefDescriptor = $convert.base64Decode(
    'CgpCaW5kaW5nUmVmEhsKCXJlY29yZF9pZBgBIAEoCVIIcmVjb3JkSWQSFAoFZmllbGQYAiABKA'
    'lSBWZpZWxk');

@$core.Deprecated('Use templateRefDescriptor instead')
const TemplateRef$json = {
  '1': 'TemplateRef',
  '2': [
    {'1': 'template_id', '3': 1, '4': 1, '5': 9, '10': 'templateId'},
    {'1': 'version', '3': 2, '4': 1, '5': 13, '10': 'version'},
  ],
};

/// Descriptor for `TemplateRef`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List templateRefDescriptor = $convert.base64Decode(
    'CgtUZW1wbGF0ZVJlZhIfCgt0ZW1wbGF0ZV9pZBgBIAEoCVIKdGVtcGxhdGVJZBIYCgd2ZXJzaW'
    '9uGAIgASgNUgd2ZXJzaW9u');

@$core.Deprecated('Use commissioningFactDescriptor instead')
const CommissioningFact$json = {
  '1': 'CommissioningFact',
  '2': [
    {'1': 'fact_id', '3': 1, '4': 1, '5': 9, '10': 'factId'},
    {
      '1': 'space_id',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {'1': 'record_id', '3': 3, '4': 1, '5': 9, '10': 'recordId'},
    {'1': 'key', '3': 4, '4': 1, '5': 9, '10': 'key'},
    {
      '1': 'value',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.AttributeValue',
      '9': 0,
      '10': 'value'
    },
    {'1': 'unknown', '3': 6, '4': 1, '5': 8, '9': 0, '10': 'unknown'},
    {
      '1': 'answerer',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.Party',
      '10': 'answerer'
    },
    {
      '1': 'necessity',
      '3': 8,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.Necessity',
      '10': 'necessity'
    },
    {
      '1': 'feature',
      '3': 9,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.Feature',
      '10': 'feature'
    },
    {
      '1': 'provenance',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.Provenance',
      '10': 'provenance'
    },
    {'1': 'revision', '3': 13, '4': 1, '5': 4, '10': 'revision'},
    {
      '1': 'deviates_from',
      '3': 15,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.TemplateRef',
      '10': 'deviatesFrom'
    },
    {
      '1': 'topic',
      '3': 16,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.FactTopic',
      '10': 'topic'
    },
  ],
  '8': [
    {'1': 'answer'},
  ],
  '9': [
    {'1': 11, '2': 13},
    {'1': 14, '2': 15},
  ],
  '10': ['scope', 'template_version', 'template_id'],
};

/// Descriptor for `CommissioningFact`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commissioningFactDescriptor = $convert.base64Decode(
    'ChFDb21taXNzaW9uaW5nRmFjdBIXCgdmYWN0X2lkGAEgASgJUgZmYWN0SWQSOwoIc3BhY2VfaW'
    'QYAiABKAsyIC5rdXNpbnRhLmlvdC5pZGVudGl0eS52MS5TcGFjZUlkUgdzcGFjZUlkEhsKCXJl'
    'Y29yZF9pZBgDIAEoCVIIcmVjb3JkSWQSEAoDa2V5GAQgASgJUgNrZXkSPQoFdmFsdWUYBSABKA'
    'syJS5rdXNpbnRhLmlvdC5kZXZpY2UudjEuQXR0cmlidXRlVmFsdWVIAFIFdmFsdWUSGgoHdW5r'
    'bm93bhgGIAEoCEgAUgd1bmtub3duEj8KCGFuc3dlcmVyGAcgASgOMiMua3VzaW50YS5pb3QuY2'
    '9tbWlzc2lvbmluZy52MS5QYXJ0eVIIYW5zd2VyZXISRQoJbmVjZXNzaXR5GAggASgOMicua3Vz'
    'aW50YS5pb3QuY29tbWlzc2lvbmluZy52MS5OZWNlc3NpdHlSCW5lY2Vzc2l0eRI/CgdmZWF0dX'
    'JlGAkgASgOMiUua3VzaW50YS5pb3QuY29tbWlzc2lvbmluZy52MS5GZWF0dXJlUgdmZWF0dXJl'
    'EkgKCnByb3ZlbmFuY2UYCiABKAsyKC5rdXNpbnRhLmlvdC5jb21taXNzaW9uaW5nLnYxLlByb3'
    'ZlbmFuY2VSCnByb3ZlbmFuY2USGgoIcmV2aXNpb24YDSABKARSCHJldmlzaW9uEk4KDWRldmlh'
    'dGVzX2Zyb20YDyABKAsyKS5rdXNpbnRhLmlvdC5jb21taXNzaW9uaW5nLnYxLlRlbXBsYXRlUm'
    'VmUgxkZXZpYXRlc0Zyb20SPQoFdG9waWMYECABKA4yJy5rdXNpbnRhLmlvdC5jb21taXNzaW9u'
    'aW5nLnYxLkZhY3RUb3BpY1IFdG9waWNCCAoGYW5zd2VySgQICxANSgQIDhAPUgVzY29wZVIQdG'
    'VtcGxhdGVfdmVyc2lvblILdGVtcGxhdGVfaWQ=');

@$core.Deprecated('Use templateFactDescriptor instead')
const TemplateFact$json = {
  '1': 'TemplateFact',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'subject_label', '3': 2, '4': 1, '5': 9, '10': 'subjectLabel'},
    {
      '1': 'value',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.device.v1.AttributeValue',
      '10': 'value'
    },
  ],
  '9': [
    {'1': 4, '2': 5},
  ],
  '10': ['provenance'],
};

/// Descriptor for `TemplateFact`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List templateFactDescriptor = $convert.base64Decode(
    'CgxUZW1wbGF0ZUZhY3QSEAoDa2V5GAEgASgJUgNrZXkSIwoNc3ViamVjdF9sYWJlbBgCIAEoCV'
    'IMc3ViamVjdExhYmVsEjsKBXZhbHVlGAMgASgLMiUua3VzaW50YS5pb3QuZGV2aWNlLnYxLkF0'
    'dHJpYnV0ZVZhbHVlUgV2YWx1ZUoECAQQBVIKcHJvdmVuYW5jZQ==');

@$core.Deprecated('Use houseTemplateDescriptor instead')
const HouseTemplate$json = {
  '1': 'HouseTemplate',
  '2': [
    {'1': 'template_id', '3': 1, '4': 1, '5': 9, '10': 'templateId'},
    {
      '1': 'building_id',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'buildingId'
    },
    {'1': 'name', '3': 3, '4': 1, '5': 9, '10': 'name'},
    {'1': 'version', '3': 4, '4': 1, '5': 13, '10': 'version'},
    {
      '1': 'facts',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.TemplateFact',
      '10': 'facts'
    },
    {
      '1': 'provenance',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.Provenance',
      '10': 'provenance'
    },
  ],
};

/// Descriptor for `HouseTemplate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List houseTemplateDescriptor = $convert.base64Decode(
    'Cg1Ib3VzZVRlbXBsYXRlEh8KC3RlbXBsYXRlX2lkGAEgASgJUgp0ZW1wbGF0ZUlkEkEKC2J1aW'
    'xkaW5nX2lkGAIgASgLMiAua3VzaW50YS5pb3QuaWRlbnRpdHkudjEuU3BhY2VJZFIKYnVpbGRp'
    'bmdJZBISCgRuYW1lGAMgASgJUgRuYW1lEhgKB3ZlcnNpb24YBCABKA1SB3ZlcnNpb24SQAoFZm'
    'FjdHMYBSADKAsyKi5rdXNpbnRhLmlvdC5jb21taXNzaW9uaW5nLnYxLlRlbXBsYXRlRmFjdFIF'
    'ZmFjdHMSSAoKcHJvdmVuYW5jZRgGIAEoCzIoLmt1c2ludGEuaW90LmNvbW1pc3Npb25pbmcudj'
    'EuUHJvdmVuYW5jZVIKcHJvdmVuYW5jZQ==');

@$core.Deprecated('Use needDescriptor instead')
const Need$json = {
  '1': 'Need',
  '2': [
    {'1': 'fact_key', '3': 1, '4': 1, '5': 9, '9': 0, '10': 'factKey'},
    {
      '1': 'test',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.TestKind',
      '9': 0,
      '10': 'test'
    },
    {
      '1': 'space_id',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'answerer',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.Party',
      '10': 'answerer'
    },
    {
      '1': 'binding',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.BindingRef',
      '10': 'binding'
    },
    {
      '1': 'fact_topic',
      '3': 8,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.FactTopic',
      '10': 'factTopic'
    },
  ],
  '8': [
    {'1': 'what'},
  ],
  '9': [
    {'1': 4, '2': 5},
    {'1': 6, '2': 7},
  ],
  '10': ['record_id', 'field'],
};

/// Descriptor for `Need`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List needDescriptor = $convert.base64Decode(
    'CgROZWVkEhsKCGZhY3Rfa2V5GAEgASgJSABSB2ZhY3RLZXkSPAoEdGVzdBgCIAEoDjImLmt1c2'
    'ludGEuaW90LmNvbW1pc3Npb25pbmcudjEuVGVzdEtpbmRIAFIEdGVzdBI7CghzcGFjZV9pZBgD'
    'IAEoCzIgLmt1c2ludGEuaW90LmlkZW50aXR5LnYxLlNwYWNlSWRSB3NwYWNlSWQSPwoIYW5zd2'
    'VyZXIYBSABKA4yIy5rdXNpbnRhLmlvdC5jb21taXNzaW9uaW5nLnYxLlBhcnR5UghhbnN3ZXJl'
    'chJCCgdiaW5kaW5nGAcgASgLMigua3VzaW50YS5pb3QuY29tbWlzc2lvbmluZy52MS5CaW5kaW'
    '5nUmVmUgdiaW5kaW5nEkYKCmZhY3RfdG9waWMYCCABKA4yJy5rdXNpbnRhLmlvdC5jb21taXNz'
    'aW9uaW5nLnYxLkZhY3RUb3BpY1IJZmFjdFRvcGljQgYKBHdoYXRKBAgEEAVKBAgGEAdSCXJlY2'
    '9yZF9pZFIFZmllbGQ=');

@$core.Deprecated('Use featureBlockDescriptor instead')
const FeatureBlock$json = {
  '1': 'FeatureBlock',
  '2': [
    {
      '1': 'reason',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.BlockReason',
      '10': 'reason'
    },
    {
      '1': 'device_id',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'deviceId'
    },
    {
      '1': 'binding',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.BindingRef',
      '10': 'binding'
    },
  ],
  '9': [
    {'1': 2, '2': 3},
    {'1': 4, '2': 5},
  ],
  '10': ['record_id', 'field'],
};

/// Descriptor for `FeatureBlock`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List featureBlockDescriptor = $convert.base64Decode(
    'CgxGZWF0dXJlQmxvY2sSQQoGcmVhc29uGAEgASgOMikua3VzaW50YS5pb3QuY29tbWlzc2lvbm'
    'luZy52MS5CbG9ja1JlYXNvblIGcmVhc29uEj4KCWRldmljZV9pZBgDIAEoCzIhLmt1c2ludGEu'
    'aW90LmlkZW50aXR5LnYxLkRldmljZUlkUghkZXZpY2VJZBJCCgdiaW5kaW5nGAUgASgLMigua3'
    'VzaW50YS5pb3QuY29tbWlzc2lvbmluZy52MS5CaW5kaW5nUmVmUgdiaW5kaW5nSgQIAhADSgQI'
    'BBAFUglyZWNvcmRfaWRSBWZpZWxk');

@$core.Deprecated('Use featureStatusDescriptor instead')
const FeatureStatus$json = {
  '1': 'FeatureStatus',
  '2': [
    {
      '1': 'feature',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.Feature',
      '10': 'feature'
    },
    {
      '1': 'state',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.FeatureState',
      '10': 'state'
    },
    {
      '1': 'needs',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.Need',
      '10': 'needs'
    },
    {
      '1': 'blocks',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.FeatureBlock',
      '10': 'blocks'
    },
    {
      '1': 'price_rule_readiness',
      '3': 5,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.PriceRuleReadiness',
      '10': 'priceRuleReadiness'
    },
  ],
};

/// Descriptor for `FeatureStatus`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List featureStatusDescriptor = $convert.base64Decode(
    'Cg1GZWF0dXJlU3RhdHVzEj8KB2ZlYXR1cmUYASABKA4yJS5rdXNpbnRhLmlvdC5jb21taXNzaW'
    '9uaW5nLnYxLkZlYXR1cmVSB2ZlYXR1cmUSQAoFc3RhdGUYAiABKA4yKi5rdXNpbnRhLmlvdC5j'
    'b21taXNzaW9uaW5nLnYxLkZlYXR1cmVTdGF0ZVIFc3RhdGUSOAoFbmVlZHMYAyADKAsyIi5rdX'
    'NpbnRhLmlvdC5jb21taXNzaW9uaW5nLnYxLk5lZWRSBW5lZWRzEkIKBmJsb2NrcxgEIAMoCzIq'
    'Lmt1c2ludGEuaW90LmNvbW1pc3Npb25pbmcudjEuRmVhdHVyZUJsb2NrUgZibG9ja3MSYgoUcH'
    'JpY2VfcnVsZV9yZWFkaW5lc3MYBSADKAsyMC5rdXNpbnRhLmlvdC5jb21taXNzaW9uaW5nLnYx'
    'LlByaWNlUnVsZVJlYWRpbmVzc1IScHJpY2VSdWxlUmVhZGluZXNz');

@$core.Deprecated('Use priceRuleReadinessDescriptor instead')
const PriceRuleReadiness$json = {
  '1': 'PriceRuleReadiness',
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
    {'1': 'ready', '3': 3, '4': 1, '5': 8, '10': 'ready'},
    {
      '1': 'gates',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.ReadinessGate',
      '10': 'gates'
    },
    {'1': 'rooms_left_out', '3': 5, '4': 1, '5': 13, '10': 'roomsLeftOut'},
    {
      '1': 'days_without_prices',
      '3': 6,
      '4': 1,
      '5': 13,
      '10': 'daysWithoutPrices'
    },
    {'1': 'window_days', '3': 7, '4': 1, '5': 13, '10': 'windowDays'},
    {
      '1': 'ready_since',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'readySince'
    },
    {
      '1': 'wider_comfort',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.climate.v1.ComfortPreference',
      '10': 'widerComfort'
    },
    {
      '1': 'peak_charge_included',
      '3': 10,
      '4': 1,
      '5': 8,
      '10': 'peakChargeIncluded'
    },
    {
      '1': 'comfort_cost_seen_on',
      '3': 11,
      '4': 1,
      '5': 9,
      '10': 'comfortCostSeenOn'
    },
    {
      '1': 'own_band_room_ids',
      '3': 12,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'ownBandRoomIds'
    },
    {
      '1': 'live_holds',
      '3': 13,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.LiveHold',
      '10': 'liveHolds'
    },
    {
      '1': 'earliest_ready_on',
      '3': 14,
      '4': 1,
      '5': 9,
      '10': 'earliestReadyOn'
    },
    {
      '1': 'rooms_without_model',
      '3': 15,
      '4': 1,
      '5': 13,
      '10': 'roomsWithoutModel'
    },
  ],
};

/// Descriptor for `PriceRuleReadiness`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List priceRuleReadinessDescriptor = $convert.base64Decode(
    'ChJQcmljZVJ1bGVSZWFkaW5lc3MSGQoIcGxhbnRfaWQYASABKAlSB3BsYW50SWQSNQoEcnVsZR'
    'gCIAEoDjIhLmt1c2ludGEuaW90LmhlYXRpbmcudjEuUHJpY2VSdWxlUgRydWxlEhQKBXJlYWR5'
    'GAMgASgIUgVyZWFkeRJBCgVnYXRlcxgEIAMoCzIrLmt1c2ludGEuaW90LmNvbW1pc3Npb25pbm'
    'cudjEuUmVhZGluZXNzR2F0ZVIFZ2F0ZXMSJAoOcm9vbXNfbGVmdF9vdXQYBSABKA1SDHJvb21z'
    'TGVmdE91dBIuChNkYXlzX3dpdGhvdXRfcHJpY2VzGAYgASgNUhFkYXlzV2l0aG91dFByaWNlcx'
    'IfCgt3aW5kb3dfZGF5cxgHIAEoDVIKd2luZG93RGF5cxI7CgtyZWFkeV9zaW5jZRgIIAEoCzIa'
    'Lmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCnJlYWR5U2luY2USTgoNd2lkZXJfY29tZm9ydB'
    'gJIAEoCzIpLmt1c2ludGEuaW90LmNsaW1hdGUudjEuQ29tZm9ydFByZWZlcmVuY2VSDHdpZGVy'
    'Q29tZm9ydBIwChRwZWFrX2NoYXJnZV9pbmNsdWRlZBgKIAEoCFIScGVha0NoYXJnZUluY2x1ZG'
    'VkEi8KFGNvbWZvcnRfY29zdF9zZWVuX29uGAsgASgJUhFjb21mb3J0Q29zdFNlZW5PbhJLChFv'
    'd25fYmFuZF9yb29tX2lkcxgMIAMoCzIgLmt1c2ludGEuaW90LmlkZW50aXR5LnYxLlNwYWNlSW'
    'RSDm93bkJhbmRSb29tSWRzEkUKCmxpdmVfaG9sZHMYDSADKAsyJi5rdXNpbnRhLmlvdC5jb21t'
    'aXNzaW9uaW5nLnYxLkxpdmVIb2xkUglsaXZlSG9sZHMSKgoRZWFybGllc3RfcmVhZHlfb24YDi'
    'ABKAlSD2VhcmxpZXN0UmVhZHlPbhIuChNyb29tc193aXRob3V0X21vZGVsGA8gASgNUhFyb29t'
    'c1dpdGhvdXRNb2RlbA==');

@$core.Deprecated('Use liveHoldDescriptor instead')
const LiveHold$json = {
  '1': 'LiveHold',
  '2': [
    {'1': 'reason', '3': 1, '4': 1, '5': 9, '10': 'reason'},
    {
      '1': 'metadata',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.LiveHold.MetadataEntry',
      '10': 'metadata'
    },
  ],
  '3': [LiveHold_MetadataEntry$json],
};

@$core.Deprecated('Use liveHoldDescriptor instead')
const LiveHold_MetadataEntry$json = {
  '1': 'MetadataEntry',
  '2': [
    {'1': 'key', '3': 1, '4': 1, '5': 9, '10': 'key'},
    {'1': 'value', '3': 2, '4': 1, '5': 9, '10': 'value'},
  ],
  '7': {'7': true},
};

/// Descriptor for `LiveHold`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List liveHoldDescriptor = $convert.base64Decode(
    'CghMaXZlSG9sZBIWCgZyZWFzb24YASABKAlSBnJlYXNvbhJQCghtZXRhZGF0YRgCIAMoCzI0Lm'
    't1c2ludGEuaW90LmNvbW1pc3Npb25pbmcudjEuTGl2ZUhvbGQuTWV0YWRhdGFFbnRyeVIIbWV0'
    'YWRhdGEaOwoNTWV0YWRhdGFFbnRyeRIQCgNrZXkYASABKAlSA2tleRIUCgV2YWx1ZRgCIAEoCV'
    'IFdmFsdWU6AjgB');

@$core.Deprecated('Use readinessGateDescriptor instead')
const ReadinessGate$json = {
  '1': 'ReadinessGate',
  '2': [
    {
      '1': 'kind',
      '3': 1,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.ReadinessGateKind',
      '10': 'kind'
    },
    {'1': 'met', '3': 2, '4': 1, '5': 8, '10': 'met'},
    {'1': 'have', '3': 3, '4': 1, '5': 13, '10': 'have'},
    {'1': 'need', '3': 4, '4': 1, '5': 13, '10': 'need'},
  ],
};

/// Descriptor for `ReadinessGate`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List readinessGateDescriptor = $convert.base64Decode(
    'Cg1SZWFkaW5lc3NHYXRlEkMKBGtpbmQYASABKA4yLy5rdXNpbnRhLmlvdC5jb21taXNzaW9uaW'
    '5nLnYxLlJlYWRpbmVzc0dhdGVLaW5kUgRraW5kEhAKA21ldBgCIAEoCFIDbWV0EhIKBGhhdmUY'
    'AyABKA1SBGhhdmUSEgoEbmVlZBgEIAEoDVIEbmVlZA==');

@$core.Deprecated('Use outputHoldDescriptor instead')
const OutputHold$json = {
  '1': 'OutputHold',
  '2': [
    {'1': 'minutes', '3': 1, '4': 1, '5': 13, '10': 'minutes'},
    {
      '1': 'end',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.OutputHoldEnd',
      '10': 'end'
    },
    {
      '1': 'end_room_id',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'endRoomId'
    },
    {
      '1': 'seen_at_rest_at',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'seenAtRestAt'
    },
    {'1': 'not_seen_at_rest', '3': 5, '4': 1, '5': 8, '10': 'notSeenAtRest'},
    {
      '1': 'rests_until',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'restsUntil'
    },
    {
      '1': 'recorded_until',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'recordedUntil'
    },
    {
      '1': 'known_held_until',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'knownHeldUntil'
    },
  ],
};

/// Descriptor for `OutputHold`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List outputHoldDescriptor = $convert.base64Decode(
    'CgpPdXRwdXRIb2xkEhgKB21pbnV0ZXMYASABKA1SB21pbnV0ZXMSPQoDZW5kGAIgASgOMisua3'
    'VzaW50YS5pb3QuY29tbWlzc2lvbmluZy52MS5PdXRwdXRIb2xkRW5kUgNlbmQSQAoLZW5kX3Jv'
    'b21faWQYAyABKAsyIC5rdXNpbnRhLmlvdC5pZGVudGl0eS52MS5TcGFjZUlkUgllbmRSb29tSW'
    'QSQQoPc2Vlbl9hdF9yZXN0X2F0GAQgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIM'
    'c2VlbkF0UmVzdEF0EicKEG5vdF9zZWVuX2F0X3Jlc3QYBSABKAhSDW5vdFNlZW5BdFJlc3QSOw'
    'oLcmVzdHNfdW50aWwYBiABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgpyZXN0c1Vu'
    'dGlsEkEKDnJlY29yZGVkX3VudGlsGAcgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcF'
    'INcmVjb3JkZWRVbnRpbBJEChBrbm93bl9oZWxkX3VudGlsGAggASgLMhouZ29vZ2xlLnByb3Rv'
    'YnVmLlRpbWVzdGFtcFIOa25vd25IZWxkVW50aWw=');

@$core.Deprecated('Use commissioningTestDescriptor instead')
const CommissioningTest$json = {
  '1': 'CommissioningTest',
  '2': [
    {'1': 'test_id', '3': 1, '4': 1, '5': 9, '10': 'testId'},
    {
      '1': 'kind',
      '3': 2,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.TestKind',
      '10': 'kind'
    },
    {
      '1': 'binding',
      '3': 13,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.BindingRef',
      '10': 'binding'
    },
    {
      '1': 'device_id',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.DeviceId',
      '10': 'deviceId'
    },
    {
      '1': 'state',
      '3': 6,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.TestState',
      '10': 'state'
    },
    {
      '1': 'failure',
      '3': 7,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.TestFailure',
      '10': 'failure'
    },
    {
      '1': 'started_at',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startedAt'
    },
    {
      '1': 'ends_at',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'endsAt'
    },
    {
      '1': 'finished_at',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'finishedAt'
    },
    {
      '1': 'provenance',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.Provenance',
      '10': 'provenance'
    },
    {'1': 'superseded', '3': 12, '4': 1, '5': 8, '10': 'superseded'},
    {
      '1': 'conclude_by',
      '3': 14,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'concludeBy'
    },
    {
      '1': 'evidence',
      '3': 15,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.TestEvidence',
      '10': 'evidence'
    },
    {
      '1': 'output',
      '3': 16,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.heating.v1.DeviceAttribute',
      '10': 'output'
    },
    {
      '1': 'output_hold',
      '3': 17,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.OutputHold',
      '10': 'outputHold'
    },
  ],
  '9': [
    {'1': 3, '2': 5},
  ],
  '10': ['record_id', 'field'],
};

/// Descriptor for `CommissioningTest`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commissioningTestDescriptor = $convert.base64Decode(
    'ChFDb21taXNzaW9uaW5nVGVzdBIXCgd0ZXN0X2lkGAEgASgJUgZ0ZXN0SWQSOgoEa2luZBgCIA'
    'EoDjImLmt1c2ludGEuaW90LmNvbW1pc3Npb25pbmcudjEuVGVzdEtpbmRSBGtpbmQSQgoHYmlu'
    'ZGluZxgNIAEoCzIoLmt1c2ludGEuaW90LmNvbW1pc3Npb25pbmcudjEuQmluZGluZ1JlZlIHYm'
    'luZGluZxI+CglkZXZpY2VfaWQYBSABKAsyIS5rdXNpbnRhLmlvdC5pZGVudGl0eS52MS5EZXZp'
    'Y2VJZFIIZGV2aWNlSWQSPQoFc3RhdGUYBiABKA4yJy5rdXNpbnRhLmlvdC5jb21taXNzaW9uaW'
    '5nLnYxLlRlc3RTdGF0ZVIFc3RhdGUSQwoHZmFpbHVyZRgHIAEoDjIpLmt1c2ludGEuaW90LmNv'
    'bW1pc3Npb25pbmcudjEuVGVzdEZhaWx1cmVSB2ZhaWx1cmUSOQoKc3RhcnRlZF9hdBgIIAEoCz'
    'IaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3RhbXBSCXN0YXJ0ZWRBdBIzCgdlbmRzX2F0GAkgASgL'
    'MhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIGZW5kc0F0EjsKC2ZpbmlzaGVkX2F0GAogAS'
    'gLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVzdGFtcFIKZmluaXNoZWRBdBJICgpwcm92ZW5hbmNl'
    'GAsgASgLMigua3VzaW50YS5pb3QuY29tbWlzc2lvbmluZy52MS5Qcm92ZW5hbmNlUgpwcm92ZW'
    '5hbmNlEh4KCnN1cGVyc2VkZWQYDCABKAhSCnN1cGVyc2VkZWQSOwoLY29uY2x1ZGVfYnkYDiAB'
    'KAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1wUgpjb25jbHVkZUJ5EkYKCGV2aWRlbmNlGA'
    '8gAygLMioua3VzaW50YS5pb3QuY29tbWlzc2lvbmluZy52MS5UZXN0RXZpZGVuY2VSCGV2aWRl'
    'bmNlEj8KBm91dHB1dBgQIAEoCzInLmt1c2ludGEuaW90LmhlYXRpbmcudjEuRGV2aWNlQXR0cm'
    'lidXRlUgZvdXRwdXQSSQoLb3V0cHV0X2hvbGQYESABKAsyKC5rdXNpbnRhLmlvdC5jb21taXNz'
    'aW9uaW5nLnYxLk91dHB1dEhvbGRSCm91dHB1dEhvbGRKBAgDEAVSCXJlY29yZF9pZFIFZmllbG'
    'Q=');

@$core.Deprecated('Use testEvidenceDescriptor instead')
const TestEvidence$json = {
  '1': 'TestEvidence',
  '2': [
    {'1': 'reading', '3': 1, '4': 1, '5': 9, '10': 'reading'},
    {'1': 'value', '3': 2, '4': 1, '5': 18, '10': 'value'},
    {
      '1': 'observed_at',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'observedAt'
    },
  ],
};

/// Descriptor for `TestEvidence`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List testEvidenceDescriptor = $convert.base64Decode(
    'CgxUZXN0RXZpZGVuY2USGAoHcmVhZGluZxgBIAEoCVIHcmVhZGluZxIUCgV2YWx1ZRgCIAEoEl'
    'IFdmFsdWUSOwoLb2JzZXJ2ZWRfYXQYAyABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZXN0YW1w'
    'UgpvYnNlcnZlZEF0');

@$core.Deprecated('Use commissioningProfileDescriptor instead')
const CommissioningProfile$json = {
  '1': 'CommissioningProfile',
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
      '1': 'facts',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.CommissioningFact',
      '10': 'facts'
    },
    {
      '1': 'tests',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.CommissioningTest',
      '10': 'tests'
    },
    {
      '1': 'features',
      '3': 4,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.FeatureStatus',
      '10': 'features'
    },
    {
      '1': 'template',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.HouseTemplate',
      '10': 'template'
    },
    {'1': 'needs_withheld', '3': 7, '4': 1, '5': 8, '10': 'needsWithheld'},
    {
      '1': 'model_fits',
      '3': 8,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.ModelFit',
      '10': 'modelFits'
    },
    {
      '1': 'price_rule_readiness_withheld',
      '3': 9,
      '4': 1,
      '5': 8,
      '10': 'priceRuleReadinessWithheld'
    },
    {
      '1': 'fit_questions',
      '3': 10,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.FitQuestion',
      '10': 'fitQuestions'
    },
    {
      '1': 'open_plan_advice',
      '3': 11,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.OpenPlanAdvice',
      '10': 'openPlanAdvice'
    },
  ],
  '9': [
    {'1': 5, '2': 6},
  ],
  '10': ['template_id'],
};

/// Descriptor for `CommissioningProfile`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commissioningProfileDescriptor = $convert.base64Decode(
    'ChRDb21taXNzaW9uaW5nUHJvZmlsZRI7CghzcGFjZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90Lm'
    'lkZW50aXR5LnYxLlNwYWNlSWRSB3NwYWNlSWQSRQoFZmFjdHMYAiADKAsyLy5rdXNpbnRhLmlv'
    'dC5jb21taXNzaW9uaW5nLnYxLkNvbW1pc3Npb25pbmdGYWN0UgVmYWN0cxJFCgV0ZXN0cxgDIA'
    'MoCzIvLmt1c2ludGEuaW90LmNvbW1pc3Npb25pbmcudjEuQ29tbWlzc2lvbmluZ1Rlc3RSBXRl'
    'c3RzEkcKCGZlYXR1cmVzGAQgAygLMisua3VzaW50YS5pb3QuY29tbWlzc2lvbmluZy52MS5GZW'
    'F0dXJlU3RhdHVzUghmZWF0dXJlcxJHCgh0ZW1wbGF0ZRgGIAEoCzIrLmt1c2ludGEuaW90LmNv'
    'bW1pc3Npb25pbmcudjEuSG91c2VUZW1wbGF0ZVIIdGVtcGxhdGUSJQoObmVlZHNfd2l0aGhlbG'
    'QYByABKAhSDW5lZWRzV2l0aGhlbGQSRQoKbW9kZWxfZml0cxgIIAMoCzImLmt1c2ludGEuaW90'
    'LmNvbW1pc3Npb25pbmcudjEuTW9kZWxGaXRSCW1vZGVsRml0cxJBCh1wcmljZV9ydWxlX3JlYW'
    'RpbmVzc193aXRoaGVsZBgJIAEoCFIacHJpY2VSdWxlUmVhZGluZXNzV2l0aGhlbGQSTgoNZml0'
    'X3F1ZXN0aW9ucxgKIAMoCzIpLmt1c2ludGEuaW90LmNvbW1pc3Npb25pbmcudjEuRml0UXVlc3'
    'Rpb25SDGZpdFF1ZXN0aW9ucxJWChBvcGVuX3BsYW5fYWR2aWNlGAsgAygLMiwua3VzaW50YS5p'
    'b3QuY29tbWlzc2lvbmluZy52MS5PcGVuUGxhbkFkdmljZVIOb3BlblBsYW5BZHZpY2VKBAgFEA'
    'ZSC3RlbXBsYXRlX2lk');

@$core.Deprecated('Use modelFitDescriptor instead')
const ModelFit$json = {
  '1': 'ModelFit',
  '2': [
    {
      '1': 'room_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '9': 0,
      '10': 'roomId'
    },
    {'1': 'floor_zone_id', '3': 2, '4': 1, '5': 9, '9': 0, '10': 'floorZoneId'},
    {
      '1': 'band',
      '3': 3,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.ModelFitBand',
      '10': 'band'
    },
    {
      '1': 'gap',
      '3': 4,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.ModelFitGap',
      '10': 'gap'
    },
  ],
  '8': [
    {'1': 'subject'},
  ],
};

/// Descriptor for `ModelFit`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List modelFitDescriptor = $convert.base64Decode(
    'CghNb2RlbEZpdBI7Cgdyb29tX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaWRlbnRpdHkudjEuU3'
    'BhY2VJZEgAUgZyb29tSWQSJAoNZmxvb3Jfem9uZV9pZBgCIAEoCUgAUgtmbG9vclpvbmVJZBI+'
    'CgRiYW5kGAMgASgOMioua3VzaW50YS5pb3QuY29tbWlzc2lvbmluZy52MS5Nb2RlbEZpdEJhbm'
    'RSBGJhbmQSOwoDZ2FwGAQgASgOMikua3VzaW50YS5pb3QuY29tbWlzc2lvbmluZy52MS5Nb2Rl'
    'bEZpdEdhcFIDZ2FwQgkKB3N1YmplY3Q=');

@$core.Deprecated('Use fitQuestionDescriptor instead')
const FitQuestion$json = {
  '1': 'FitQuestion',
  '2': [
    {
      '1': 'room_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'roomId'
    },
    {'1': 'fact_key', '3': 2, '4': 1, '5': 9, '10': 'factKey'},
    {
      '1': 'open_to_candidates',
      '3': 3,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'openToCandidates'
    },
  ],
};

/// Descriptor for `FitQuestion`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List fitQuestionDescriptor = $convert.base64Decode(
    'CgtGaXRRdWVzdGlvbhI5Cgdyb29tX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaWRlbnRpdHkudj'
    'EuU3BhY2VJZFIGcm9vbUlkEhkKCGZhY3Rfa2V5GAIgASgJUgdmYWN0S2V5Ek4KEm9wZW5fdG9f'
    'Y2FuZGlkYXRlcxgDIAMoCzIgLmt1c2ludGEuaW90LmlkZW50aXR5LnYxLlNwYWNlSWRSEG9wZW'
    '5Ub0NhbmRpZGF0ZXM=');

@$core.Deprecated('Use openPlanAdviceDescriptor instead')
const OpenPlanAdvice$json = {
  '1': 'OpenPlanAdvice',
  '2': [
    {'1': 'advice_id', '3': 1, '4': 1, '5': 9, '10': 'adviceId'},
    {
      '1': 'room_ids',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'roomIds'
    },
    {'1': 'zone_ids', '3': 3, '4': 3, '5': 9, '10': 'zoneIds'},
    {'1': 'deferred', '3': 4, '4': 1, '5': 8, '10': 'deferred'},
    {
      '1': 'hand_over',
      '3': 5,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.OpenPlanAdviceHandOver',
      '10': 'handOver'
    },
  ],
};

/// Descriptor for `OpenPlanAdvice`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List openPlanAdviceDescriptor = $convert.base64Decode(
    'Cg5PcGVuUGxhbkFkdmljZRIbCglhZHZpY2VfaWQYASABKAlSCGFkdmljZUlkEjsKCHJvb21faW'
    'RzGAIgAygLMiAua3VzaW50YS5pb3QuaWRlbnRpdHkudjEuU3BhY2VJZFIHcm9vbUlkcxIZCgh6'
    'b25lX2lkcxgDIAMoCVIHem9uZUlkcxIaCghkZWZlcnJlZBgEIAEoCFIIZGVmZXJyZWQSUQoJaG'
    'FuZF9vdmVyGAUgASgLMjQua3VzaW50YS5pb3QuY29tbWlzc2lvbmluZy52MS5PcGVuUGxhbkFk'
    'dmljZUhhbmRPdmVyUghoYW5kT3Zlcg==');

@$core.Deprecated('Use openPlanAdviceHandOverDescriptor instead')
const OpenPlanAdviceHandOver$json = {
  '1': 'OpenPlanAdviceHandOver',
  '2': [
    {
      '1': 'technician',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.UserId',
      '10': 'technician'
    },
    {
      '1': 'since',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'since'
    },
  ],
};

/// Descriptor for `OpenPlanAdviceHandOver`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List openPlanAdviceHandOverDescriptor = $convert.base64Decode(
    'ChZPcGVuUGxhbkFkdmljZUhhbmRPdmVyEj8KCnRlY2huaWNpYW4YASABKAsyHy5rdXNpbnRhLm'
    'lvdC5pZGVudGl0eS52MS5Vc2VySWRSCnRlY2huaWNpYW4SMAoFc2luY2UYAiABKAsyGi5nb29n'
    'bGUucHJvdG9idWYuVGltZXN0YW1wUgVzaW5jZQ==');

@$core.Deprecated('Use homeSetupDescriptor instead')
const HomeSetup$json = {
  '1': 'HomeSetup',
  '2': [
    {
      '1': 'home_id',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'homeId'
    },
    {'1': 'set_up', '3': 2, '4': 1, '5': 8, '10': 'setUp'},
    {
      '1': 'missing',
      '3': 3,
      '4': 3,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.SetupMissing',
      '10': 'missing'
    },
    {
      '1': 'rooms_with_questions',
      '3': 4,
      '4': 1,
      '5': 13,
      '9': 0,
      '10': 'roomsWithQuestions',
      '17': true
    },
    {'1': 'fit_question_open', '3': 5, '4': 1, '5': 8, '10': 'fitQuestionOpen'},
  ],
  '8': [
    {'1': '_rooms_with_questions'},
  ],
};

/// Descriptor for `HomeSetup`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List homeSetupDescriptor = $convert.base64Decode(
    'CglIb21lU2V0dXASOQoHaG9tZV9pZBgBIAEoCzIgLmt1c2ludGEuaW90LmlkZW50aXR5LnYxLl'
    'NwYWNlSWRSBmhvbWVJZBIVCgZzZXRfdXAYAiABKAhSBXNldFVwEkQKB21pc3NpbmcYAyADKA4y'
    'Ki5rdXNpbnRhLmlvdC5jb21taXNzaW9uaW5nLnYxLlNldHVwTWlzc2luZ1IHbWlzc2luZxI1Ch'
    'Ryb29tc193aXRoX3F1ZXN0aW9ucxgEIAEoDUgAUhJyb29tc1dpdGhRdWVzdGlvbnOIAQESKgoR'
    'Zml0X3F1ZXN0aW9uX29wZW4YBSABKAhSD2ZpdFF1ZXN0aW9uT3BlbkIXChVfcm9vbXNfd2l0aF'
    '9xdWVzdGlvbnM=');

@$core.Deprecated('Use homeSetupsDescriptor instead')
const HomeSetups$json = {
  '1': 'HomeSetups',
  '2': [
    {
      '1': 'homes',
      '3': 1,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.HomeSetup',
      '10': 'homes'
    },
  ],
};

/// Descriptor for `HomeSetups`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List homeSetupsDescriptor = $convert.base64Decode(
    'CgpIb21lU2V0dXBzEj0KBWhvbWVzGAEgAygLMicua3VzaW50YS5pb3QuY29tbWlzc2lvbmluZy'
    '52MS5Ib21lU2V0dXBSBWhvbWVz');

@$core.Deprecated('Use commissioningRecordDescriptor instead')
const CommissioningRecord$json = {
  '1': 'CommissioningRecord',
  '2': [
    {
      '1': 'fact',
      '3': 1,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.CommissioningFact',
      '9': 0,
      '10': 'fact'
    },
    {
      '1': 'test',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.CommissioningTest',
      '9': 0,
      '10': 'test'
    },
    {
      '1': 'template',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.HouseTemplate',
      '9': 0,
      '10': 'template'
    },
  ],
  '8': [
    {'1': 'record'},
  ],
};

/// Descriptor for `CommissioningRecord`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commissioningRecordDescriptor = $convert.base64Decode(
    'ChNDb21taXNzaW9uaW5nUmVjb3JkEkUKBGZhY3QYASABKAsyLy5rdXNpbnRhLmlvdC5jb21taX'
    'NzaW9uaW5nLnYxLkNvbW1pc3Npb25pbmdGYWN0SABSBGZhY3QSRQoEdGVzdBgCIAEoCzIvLmt1'
    'c2ludGEuaW90LmNvbW1pc3Npb25pbmcudjEuQ29tbWlzc2lvbmluZ1Rlc3RIAFIEdGVzdBJJCg'
    'h0ZW1wbGF0ZRgDIAEoCzIrLmt1c2ludGEuaW90LmNvbW1pc3Npb25pbmcudjEuSG91c2VUZW1w'
    'bGF0ZUgAUgh0ZW1wbGF0ZUIICgZyZWNvcmQ=');

@$core.Deprecated('Use commissioningGrantDescriptor instead')
const CommissioningGrant$json = {
  '1': 'CommissioningGrant',
  '2': [
    {'1': 'grant_id', '3': 1, '4': 1, '5': 9, '10': 'grantId'},
    {
      '1': 'space_id',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.SpaceId',
      '10': 'spaceId'
    },
    {
      '1': 'installer',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.UserId',
      '10': 'installer'
    },
    {'1': 'installer_name', '3': 4, '4': 1, '5': 9, '10': 'installerName'},
    {
      '1': 'state',
      '3': 5,
      '4': 1,
      '5': 14,
      '6': '.kusinta.iot.commissioning.v1.CommissioningGrantState',
      '10': 'state'
    },
    {
      '1': 'requested_at',
      '3': 6,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'requestedAt'
    },
    {
      '1': 'expires_at',
      '3': 7,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'expiresAt'
    },
    {
      '1': 'starts_at',
      '3': 8,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startsAt'
    },
    {
      '1': 'ends_at',
      '3': 9,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'endsAt'
    },
    {
      '1': 'granted_by',
      '3': 10,
      '4': 1,
      '5': 11,
      '6': '.kusinta.iot.identity.v1.UserId',
      '10': 'grantedBy'
    },
    {
      '1': 'granted_at',
      '3': 11,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'grantedAt'
    },
  ],
};

/// Descriptor for `CommissioningGrant`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commissioningGrantDescriptor = $convert.base64Decode(
    'ChJDb21taXNzaW9uaW5nR3JhbnQSGQoIZ3JhbnRfaWQYASABKAlSB2dyYW50SWQSOwoIc3BhY2'
    'VfaWQYAiABKAsyIC5rdXNpbnRhLmlvdC5pZGVudGl0eS52MS5TcGFjZUlkUgdzcGFjZUlkEj0K'
    'CWluc3RhbGxlchgDIAEoCzIfLmt1c2ludGEuaW90LmlkZW50aXR5LnYxLlVzZXJJZFIJaW5zdG'
    'FsbGVyEiUKDmluc3RhbGxlcl9uYW1lGAQgASgJUg1pbnN0YWxsZXJOYW1lEksKBXN0YXRlGAUg'
    'ASgOMjUua3VzaW50YS5pb3QuY29tbWlzc2lvbmluZy52MS5Db21taXNzaW9uaW5nR3JhbnRTdG'
    'F0ZVIFc3RhdGUSPQoMcmVxdWVzdGVkX2F0GAYgASgLMhouZ29vZ2xlLnByb3RvYnVmLlRpbWVz'
    'dGFtcFILcmVxdWVzdGVkQXQSOQoKZXhwaXJlc19hdBgHIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi'
    '5UaW1lc3RhbXBSCWV4cGlyZXNBdBI3CglzdGFydHNfYXQYCCABKAsyGi5nb29nbGUucHJvdG9i'
    'dWYuVGltZXN0YW1wUghzdGFydHNBdBIzCgdlbmRzX2F0GAkgASgLMhouZ29vZ2xlLnByb3RvYn'
    'VmLlRpbWVzdGFtcFIGZW5kc0F0Ej4KCmdyYW50ZWRfYnkYCiABKAsyHy5rdXNpbnRhLmlvdC5p'
    'ZGVudGl0eS52MS5Vc2VySWRSCWdyYW50ZWRCeRI5CgpncmFudGVkX2F0GAsgASgLMhouZ29vZ2'
    'xlLnByb3RvYnVmLlRpbWVzdGFtcFIJZ3JhbnRlZEF0');

@$core.Deprecated('Use commissioningGrantsDescriptor instead')
const CommissioningGrants$json = {
  '1': 'CommissioningGrants',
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
      '1': 'grants',
      '3': 2,
      '4': 3,
      '5': 11,
      '6': '.kusinta.iot.commissioning.v1.CommissioningGrant',
      '10': 'grants'
    },
  ],
};

/// Descriptor for `CommissioningGrants`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commissioningGrantsDescriptor = $convert.base64Decode(
    'ChNDb21taXNzaW9uaW5nR3JhbnRzEjsKCHNwYWNlX2lkGAEgASgLMiAua3VzaW50YS5pb3QuaW'
    'RlbnRpdHkudjEuU3BhY2VJZFIHc3BhY2VJZBJICgZncmFudHMYAiADKAsyMC5rdXNpbnRhLmlv'
    'dC5jb21taXNzaW9uaW5nLnYxLkNvbW1pc3Npb25pbmdHcmFudFIGZ3JhbnRz');

@$core.Deprecated('Use commissioningGrantRecordDescriptor instead')
const CommissioningGrantRecord$json = {
  '1': 'CommissioningGrantRecord',
  '2': [
    {'1': 'installer_name', '3': 1, '4': 1, '5': 9, '10': 'installerName'},
    {
      '1': 'granted_at',
      '3': 2,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'grantedAt'
    },
    {
      '1': 'starts_at',
      '3': 3,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'startsAt'
    },
    {
      '1': 'ended_at',
      '3': 4,
      '4': 1,
      '5': 11,
      '6': '.google.protobuf.Timestamp',
      '10': 'endedAt'
    },
  ],
};

/// Descriptor for `CommissioningGrantRecord`. Decode as a `google.protobuf.DescriptorProto`.
final $typed_data.Uint8List commissioningGrantRecordDescriptor = $convert.base64Decode(
    'ChhDb21taXNzaW9uaW5nR3JhbnRSZWNvcmQSJQoOaW5zdGFsbGVyX25hbWUYASABKAlSDWluc3'
    'RhbGxlck5hbWUSOQoKZ3JhbnRlZF9hdBgCIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1lc3Rh'
    'bXBSCWdyYW50ZWRBdBI3CglzdGFydHNfYXQYAyABKAsyGi5nb29nbGUucHJvdG9idWYuVGltZX'
    'N0YW1wUghzdGFydHNBdBI1CghlbmRlZF9hdBgEIAEoCzIaLmdvb2dsZS5wcm90b2J1Zi5UaW1l'
    'c3RhbXBSB2VuZGVkQXQ=');
