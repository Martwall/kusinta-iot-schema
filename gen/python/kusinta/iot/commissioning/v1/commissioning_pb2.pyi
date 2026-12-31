import datetime

from google.protobuf import timestamp_pb2 as _timestamp_pb2
from kusinta.iot.climate.v1 import climate_pb2 as _climate_pb2
from kusinta.iot.device.v1 import cluster_state_pb2 as _cluster_state_pb2
from kusinta.iot.heating.v1 import heating_pb2 as _heating_pb2
from kusinta.iot.identity.v1 import identity_pb2 as _identity_pb2
from google.protobuf.internal import containers as _containers
from google.protobuf.internal import enum_type_wrapper as _enum_type_wrapper
from google.protobuf import descriptor as _descriptor
from google.protobuf import message as _message
from collections.abc import Iterable as _Iterable, Mapping as _Mapping
from typing import ClassVar as _ClassVar, Optional as _Optional, Union as _Union

DESCRIPTOR: _descriptor.FileDescriptor

class Party(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    PARTY_UNSPECIFIED: _ClassVar[Party]
    PARTY_OWNER_ORGANISATION: _ClassVar[Party]
    PARTY_HOUSEHOLD: _ClassVar[Party]
    PARTY_INSTALLER: _ClassVar[Party]
    PARTY_AUTOMATIC: _ClassVar[Party]

class Necessity(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    NECESSITY_UNSPECIFIED: _ClassVar[Necessity]
    NECESSITY_REQUIRED: _ClassVar[Necessity]
    NECESSITY_FOR_FEATURE: _ClassVar[Necessity]
    NECESSITY_OPTIONAL: _ClassVar[Necessity]

class Evidence(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    EVIDENCE_UNSPECIFIED: _ClassVar[Evidence]
    EVIDENCE_STATED: _ClassVar[Evidence]
    EVIDENCE_PHOTO: _ClassVar[Evidence]
    EVIDENCE_DRAWING: _ClassVar[Evidence]
    EVIDENCE_INSPECTED: _ClassVar[Evidence]
    EVIDENCE_MEASURED: _ClassVar[Evidence]
    EVIDENCE_DERIVED: _ClassVar[Evidence]

class FactTopic(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    FACT_TOPIC_UNSPECIFIED: _ClassVar[FactTopic]
    FACT_TOPIC_BUILDING: _ClassVar[FactTopic]
    FACT_TOPIC_ROOMS: _ClassVar[FactTopic]
    FACT_TOPIC_HEAT_SOURCE: _ClassVar[FactTopic]
    FACT_TOPIC_FLOOR_HEATING: _ClassVar[FactTopic]
    FACT_TOPIC_COMFORT_LOADS: _ClassVar[FactTopic]
    FACT_TOPIC_ELECTRICITY: _ClassVar[FactTopic]
    FACT_TOPIC_DISTRICT_HEATING: _ClassVar[FactTopic]
    FACT_TOPIC_CONNECTIVITY: _ClassVar[FactTopic]
    FACT_TOPIC_COMFORT: _ClassVar[FactTopic]

class Feature(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    FEATURE_UNSPECIFIED: _ClassVar[Feature]
    FEATURE_FLOOR_ZONES: _ClassVar[Feature]
    FEATURE_PLANT: _ClassVar[Feature]
    FEATURE_COMFORT_LOADS: _ClassVar[Feature]
    FEATURE_COST: _ClassVar[Feature]
    FEATURE_PEAK_GUARD: _ClassVar[Feature]
    FEATURE_PLANNING: _ClassVar[Feature]

class FeatureState(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    FEATURE_STATE_UNSPECIFIED: _ClassVar[FeatureState]
    FEATURE_STATE_WORKS: _ClassVar[FeatureState]
    FEATURE_STATE_NEEDS: _ClassVar[FeatureState]
    FEATURE_STATE_BLOCKED_FOR_SAFETY: _ClassVar[FeatureState]

class BlockReason(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    BLOCK_REASON_UNSPECIFIED: _ClassVar[BlockReason]
    BLOCK_REASON_TEST_FAILED: _ClassVar[BlockReason]
    BLOCK_REASON_OUTPUT_NOT_LEASED: _ClassVar[BlockReason]
    BLOCK_REASON_POWER_ON_NOT_AT_REST: _ClassVar[BlockReason]
    BLOCK_REASON_DEVICE_GONE: _ClassVar[BlockReason]
    BLOCK_REASON_CONTROL_ROOM_GONE: _ClassVar[BlockReason]
    BLOCK_REASON_LEASE_TOO_LONG: _ClassVar[BlockReason]
    BLOCK_REASON_DEVICE_ACROSS_HOME: _ClassVar[BlockReason]
    BLOCK_REASON_ZONE_HAS_NO_ROOMS: _ClassVar[BlockReason]
    BLOCK_REASON_CONTROL_ROOM_NO_SENSOR: _ClassVar[BlockReason]

class ReadinessGateKind(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    READINESS_GATE_KIND_UNSPECIFIED: _ClassVar[ReadinessGateKind]
    READINESS_GATE_KIND_MODELLED_BLOCKS: _ClassVar[ReadinessGateKind]
    READINESS_GATE_KIND_PRICED_DAYS: _ClassVar[ReadinessGateKind]
    READINESS_GATE_KIND_ROOMS_JUDGED: _ClassVar[ReadinessGateKind]
    READINESS_GATE_KIND_NO_COMFORT_COST: _ClassVar[ReadinessGateKind]
    READINESS_GATE_KIND_SAVING_AFTER_COSTS: _ClassVar[ReadinessGateKind]
    READINESS_GATE_KIND_EXTRA_COMPRESSOR_STARTS: _ClassVar[ReadinessGateKind]
    READINESS_GATE_KIND_NEAR_TARGET: _ClassVar[ReadinessGateKind]
    READINESS_GATE_KIND_ABOVE_TARGET: _ClassVar[ReadinessGateKind]

class TestKind(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    TEST_KIND_UNSPECIFIED: _ClassVar[TestKind]
    TEST_KIND_OUTPUT_LEASE: _ClassVar[TestKind]
    TEST_KIND_ZONE_EFFECT: _ClassVar[TestKind]
    TEST_KIND_PUMP_ALL_ZONES_OFF: _ClassVar[TestKind]
    TEST_KIND_OUTPUT_HOLD: _ClassVar[TestKind]

class TestState(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    TEST_STATE_UNSPECIFIED: _ClassVar[TestState]
    TEST_STATE_RUNNING: _ClassVar[TestState]
    TEST_STATE_PASSED: _ClassVar[TestState]
    TEST_STATE_FAILED: _ClassVar[TestState]
    TEST_STATE_ABORTED: _ClassVar[TestState]

class TestFailure(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    TEST_FAILURE_UNSPECIFIED: _ClassVar[TestFailure]
    TEST_FAILURE_POWER_ON_NOT_AT_REST: _ClassVar[TestFailure]
    TEST_FAILURE_NO_STATE_CHANGE: _ClassVar[TestFailure]
    TEST_FAILURE_LEASE_NOT_RENEWED: _ClassVar[TestFailure]
    TEST_FAILURE_DID_NOT_RETURN_TO_REST: _ClassVar[TestFailure]
    TEST_FAILURE_DEVICE_UNREACHABLE: _ClassVar[TestFailure]
    TEST_FAILURE_NO_EFFECT: _ClassVar[TestFailure]
    TEST_FAILURE_OBSERVED: _ClassVar[TestFailure]

class OutputHoldEnd(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    OUTPUT_HOLD_END_UNSPECIFIED: _ClassVar[OutputHoldEnd]
    OUTPUT_HOLD_END_COMPLETED: _ClassVar[OutputHoldEnd]
    OUTPUT_HOLD_END_STOPPED: _ClassVar[OutputHoldEnd]
    OUTPUT_HOLD_END_ALARM: _ClassVar[OutputHoldEnd]
    OUTPUT_HOLD_END_TANK_LOW: _ClassVar[OutputHoldEnd]
    OUTPUT_HOLD_END_ROOM_COLD: _ClassVar[OutputHoldEnd]
    OUTPUT_HOLD_END_COMPRESSOR: _ClassVar[OutputHoldEnd]
    OUTPUT_HOLD_END_PERIODIC_INCREASE: _ClassVar[OutputHoldEnd]
    OUTPUT_HOLD_END_READING_MISSING: _ClassVar[OutputHoldEnd]
    OUTPUT_HOLD_END_OUTPUT: _ClassVar[OutputHoldEnd]
    OUTPUT_HOLD_END_GRANT_ENDED: _ClassVar[OutputHoldEnd]
    OUTPUT_HOLD_END_GATEWAY_RESTARTED: _ClassVar[OutputHoldEnd]
    OUTPUT_HOLD_END_UNSTATED: _ClassVar[OutputHoldEnd]

class ModelFitBand(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    MODEL_FIT_BAND_UNSPECIFIED: _ClassVar[ModelFitBand]
    MODEL_FIT_BAND_NOT_ENOUGH_DATA: _ClassVar[ModelFitBand]
    MODEL_FIT_BAND_POOR: _ClassVar[ModelFitBand]
    MODEL_FIT_BAND_FAIR: _ClassVar[ModelFitBand]
    MODEL_FIT_BAND_GOOD: _ClassVar[ModelFitBand]

class ModelFitGap(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    MODEL_FIT_GAP_UNSPECIFIED: _ClassVar[ModelFitGap]
    MODEL_FIT_GAP_NO_EXCITATION: _ClassVar[ModelFitGap]
    MODEL_FIT_GAP_NO_PLANT: _ClassVar[ModelFitGap]
    MODEL_FIT_GAP_NO_RETURNS: _ClassVar[ModelFitGap]
    MODEL_FIT_GAP_NOT_GATEWAY_DRIVEN: _ClassVar[ModelFitGap]
    MODEL_FIT_GAP_NOT_PHYSICAL: _ClassVar[ModelFitGap]
    MODEL_FIT_GAP_RETURNS_SHARED: _ClassVar[ModelFitGap]
    MODEL_FIT_GAP_TOO_FEW_NIGHTS: _ClassVar[ModelFitGap]
    MODEL_FIT_GAP_SETUP_CHANGED: _ClassVar[ModelFitGap]
    MODEL_FIT_GAP_LEARNING_RETURNS: _ClassVar[ModelFitGap]
    MODEL_FIT_GAP_OTHER_ZONES_UNKNOWN: _ClassVar[ModelFitGap]
    MODEL_FIT_GAP_NO_SUPPLY: _ClassVar[ModelFitGap]
    MODEL_FIT_GAP_NEAR_BOUND: _ClassVar[ModelFitGap]

class SetupMissing(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    SETUP_MISSING_UNSPECIFIED: _ClassVar[SetupMissing]
    SETUP_MISSING_ROOM_QUESTIONS: _ClassVar[SetupMissing]
    SETUP_MISSING_OUTPUT_TEST: _ClassVar[SetupMissing]
    SETUP_MISSING_NO_ROOMS: _ClassVar[SetupMissing]

class CommissioningGrantState(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    COMMISSIONING_GRANT_STATE_UNSPECIFIED: _ClassVar[CommissioningGrantState]
    COMMISSIONING_GRANT_STATE_REQUESTED: _ClassVar[CommissioningGrantState]
    COMMISSIONING_GRANT_STATE_GRANTED: _ClassVar[CommissioningGrantState]
PARTY_UNSPECIFIED: Party
PARTY_OWNER_ORGANISATION: Party
PARTY_HOUSEHOLD: Party
PARTY_INSTALLER: Party
PARTY_AUTOMATIC: Party
NECESSITY_UNSPECIFIED: Necessity
NECESSITY_REQUIRED: Necessity
NECESSITY_FOR_FEATURE: Necessity
NECESSITY_OPTIONAL: Necessity
EVIDENCE_UNSPECIFIED: Evidence
EVIDENCE_STATED: Evidence
EVIDENCE_PHOTO: Evidence
EVIDENCE_DRAWING: Evidence
EVIDENCE_INSPECTED: Evidence
EVIDENCE_MEASURED: Evidence
EVIDENCE_DERIVED: Evidence
FACT_TOPIC_UNSPECIFIED: FactTopic
FACT_TOPIC_BUILDING: FactTopic
FACT_TOPIC_ROOMS: FactTopic
FACT_TOPIC_HEAT_SOURCE: FactTopic
FACT_TOPIC_FLOOR_HEATING: FactTopic
FACT_TOPIC_COMFORT_LOADS: FactTopic
FACT_TOPIC_ELECTRICITY: FactTopic
FACT_TOPIC_DISTRICT_HEATING: FactTopic
FACT_TOPIC_CONNECTIVITY: FactTopic
FACT_TOPIC_COMFORT: FactTopic
FEATURE_UNSPECIFIED: Feature
FEATURE_FLOOR_ZONES: Feature
FEATURE_PLANT: Feature
FEATURE_COMFORT_LOADS: Feature
FEATURE_COST: Feature
FEATURE_PEAK_GUARD: Feature
FEATURE_PLANNING: Feature
FEATURE_STATE_UNSPECIFIED: FeatureState
FEATURE_STATE_WORKS: FeatureState
FEATURE_STATE_NEEDS: FeatureState
FEATURE_STATE_BLOCKED_FOR_SAFETY: FeatureState
BLOCK_REASON_UNSPECIFIED: BlockReason
BLOCK_REASON_TEST_FAILED: BlockReason
BLOCK_REASON_OUTPUT_NOT_LEASED: BlockReason
BLOCK_REASON_POWER_ON_NOT_AT_REST: BlockReason
BLOCK_REASON_DEVICE_GONE: BlockReason
BLOCK_REASON_CONTROL_ROOM_GONE: BlockReason
BLOCK_REASON_LEASE_TOO_LONG: BlockReason
BLOCK_REASON_DEVICE_ACROSS_HOME: BlockReason
BLOCK_REASON_ZONE_HAS_NO_ROOMS: BlockReason
BLOCK_REASON_CONTROL_ROOM_NO_SENSOR: BlockReason
READINESS_GATE_KIND_UNSPECIFIED: ReadinessGateKind
READINESS_GATE_KIND_MODELLED_BLOCKS: ReadinessGateKind
READINESS_GATE_KIND_PRICED_DAYS: ReadinessGateKind
READINESS_GATE_KIND_ROOMS_JUDGED: ReadinessGateKind
READINESS_GATE_KIND_NO_COMFORT_COST: ReadinessGateKind
READINESS_GATE_KIND_SAVING_AFTER_COSTS: ReadinessGateKind
READINESS_GATE_KIND_EXTRA_COMPRESSOR_STARTS: ReadinessGateKind
READINESS_GATE_KIND_NEAR_TARGET: ReadinessGateKind
READINESS_GATE_KIND_ABOVE_TARGET: ReadinessGateKind
TEST_KIND_UNSPECIFIED: TestKind
TEST_KIND_OUTPUT_LEASE: TestKind
TEST_KIND_ZONE_EFFECT: TestKind
TEST_KIND_PUMP_ALL_ZONES_OFF: TestKind
TEST_KIND_OUTPUT_HOLD: TestKind
TEST_STATE_UNSPECIFIED: TestState
TEST_STATE_RUNNING: TestState
TEST_STATE_PASSED: TestState
TEST_STATE_FAILED: TestState
TEST_STATE_ABORTED: TestState
TEST_FAILURE_UNSPECIFIED: TestFailure
TEST_FAILURE_POWER_ON_NOT_AT_REST: TestFailure
TEST_FAILURE_NO_STATE_CHANGE: TestFailure
TEST_FAILURE_LEASE_NOT_RENEWED: TestFailure
TEST_FAILURE_DID_NOT_RETURN_TO_REST: TestFailure
TEST_FAILURE_DEVICE_UNREACHABLE: TestFailure
TEST_FAILURE_NO_EFFECT: TestFailure
TEST_FAILURE_OBSERVED: TestFailure
OUTPUT_HOLD_END_UNSPECIFIED: OutputHoldEnd
OUTPUT_HOLD_END_COMPLETED: OutputHoldEnd
OUTPUT_HOLD_END_STOPPED: OutputHoldEnd
OUTPUT_HOLD_END_ALARM: OutputHoldEnd
OUTPUT_HOLD_END_TANK_LOW: OutputHoldEnd
OUTPUT_HOLD_END_ROOM_COLD: OutputHoldEnd
OUTPUT_HOLD_END_COMPRESSOR: OutputHoldEnd
OUTPUT_HOLD_END_PERIODIC_INCREASE: OutputHoldEnd
OUTPUT_HOLD_END_READING_MISSING: OutputHoldEnd
OUTPUT_HOLD_END_OUTPUT: OutputHoldEnd
OUTPUT_HOLD_END_GRANT_ENDED: OutputHoldEnd
OUTPUT_HOLD_END_GATEWAY_RESTARTED: OutputHoldEnd
OUTPUT_HOLD_END_UNSTATED: OutputHoldEnd
MODEL_FIT_BAND_UNSPECIFIED: ModelFitBand
MODEL_FIT_BAND_NOT_ENOUGH_DATA: ModelFitBand
MODEL_FIT_BAND_POOR: ModelFitBand
MODEL_FIT_BAND_FAIR: ModelFitBand
MODEL_FIT_BAND_GOOD: ModelFitBand
MODEL_FIT_GAP_UNSPECIFIED: ModelFitGap
MODEL_FIT_GAP_NO_EXCITATION: ModelFitGap
MODEL_FIT_GAP_NO_PLANT: ModelFitGap
MODEL_FIT_GAP_NO_RETURNS: ModelFitGap
MODEL_FIT_GAP_NOT_GATEWAY_DRIVEN: ModelFitGap
MODEL_FIT_GAP_NOT_PHYSICAL: ModelFitGap
MODEL_FIT_GAP_RETURNS_SHARED: ModelFitGap
MODEL_FIT_GAP_TOO_FEW_NIGHTS: ModelFitGap
MODEL_FIT_GAP_SETUP_CHANGED: ModelFitGap
MODEL_FIT_GAP_LEARNING_RETURNS: ModelFitGap
MODEL_FIT_GAP_OTHER_ZONES_UNKNOWN: ModelFitGap
MODEL_FIT_GAP_NO_SUPPLY: ModelFitGap
MODEL_FIT_GAP_NEAR_BOUND: ModelFitGap
SETUP_MISSING_UNSPECIFIED: SetupMissing
SETUP_MISSING_ROOM_QUESTIONS: SetupMissing
SETUP_MISSING_OUTPUT_TEST: SetupMissing
SETUP_MISSING_NO_ROOMS: SetupMissing
COMMISSIONING_GRANT_STATE_UNSPECIFIED: CommissioningGrantState
COMMISSIONING_GRANT_STATE_REQUESTED: CommissioningGrantState
COMMISSIONING_GRANT_STATE_GRANTED: CommissioningGrantState

class Provenance(_message.Message):
    __slots__ = ("party", "evidence", "at", "by")
    PARTY_FIELD_NUMBER: _ClassVar[int]
    EVIDENCE_FIELD_NUMBER: _ClassVar[int]
    AT_FIELD_NUMBER: _ClassVar[int]
    BY_FIELD_NUMBER: _ClassVar[int]
    party: Party
    evidence: Evidence
    at: _timestamp_pb2.Timestamp
    by: _identity_pb2.UserId
    def __init__(self, party: _Optional[_Union[Party, str]] = ..., evidence: _Optional[_Union[Evidence, str]] = ..., at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., by: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ...) -> None: ...

class BindingRef(_message.Message):
    __slots__ = ("record_id", "field")
    RECORD_ID_FIELD_NUMBER: _ClassVar[int]
    FIELD_FIELD_NUMBER: _ClassVar[int]
    record_id: str
    field: str
    def __init__(self, record_id: _Optional[str] = ..., field: _Optional[str] = ...) -> None: ...

class TemplateRef(_message.Message):
    __slots__ = ("template_id", "version")
    TEMPLATE_ID_FIELD_NUMBER: _ClassVar[int]
    VERSION_FIELD_NUMBER: _ClassVar[int]
    template_id: str
    version: int
    def __init__(self, template_id: _Optional[str] = ..., version: _Optional[int] = ...) -> None: ...

class CommissioningFact(_message.Message):
    __slots__ = ("fact_id", "space_id", "record_id", "key", "value", "unknown", "answerer", "necessity", "feature", "provenance", "revision", "deviates_from", "topic")
    FACT_ID_FIELD_NUMBER: _ClassVar[int]
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    RECORD_ID_FIELD_NUMBER: _ClassVar[int]
    KEY_FIELD_NUMBER: _ClassVar[int]
    VALUE_FIELD_NUMBER: _ClassVar[int]
    UNKNOWN_FIELD_NUMBER: _ClassVar[int]
    ANSWERER_FIELD_NUMBER: _ClassVar[int]
    NECESSITY_FIELD_NUMBER: _ClassVar[int]
    FEATURE_FIELD_NUMBER: _ClassVar[int]
    PROVENANCE_FIELD_NUMBER: _ClassVar[int]
    REVISION_FIELD_NUMBER: _ClassVar[int]
    DEVIATES_FROM_FIELD_NUMBER: _ClassVar[int]
    TOPIC_FIELD_NUMBER: _ClassVar[int]
    fact_id: str
    space_id: _identity_pb2.SpaceId
    record_id: str
    key: str
    value: _cluster_state_pb2.AttributeValue
    unknown: bool
    answerer: Party
    necessity: Necessity
    feature: Feature
    provenance: Provenance
    revision: int
    deviates_from: TemplateRef
    topic: FactTopic
    def __init__(self, fact_id: _Optional[str] = ..., space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., record_id: _Optional[str] = ..., key: _Optional[str] = ..., value: _Optional[_Union[_cluster_state_pb2.AttributeValue, _Mapping]] = ..., unknown: _Optional[bool] = ..., answerer: _Optional[_Union[Party, str]] = ..., necessity: _Optional[_Union[Necessity, str]] = ..., feature: _Optional[_Union[Feature, str]] = ..., provenance: _Optional[_Union[Provenance, _Mapping]] = ..., revision: _Optional[int] = ..., deviates_from: _Optional[_Union[TemplateRef, _Mapping]] = ..., topic: _Optional[_Union[FactTopic, str]] = ...) -> None: ...

class TemplateFact(_message.Message):
    __slots__ = ("key", "subject_label", "value")
    KEY_FIELD_NUMBER: _ClassVar[int]
    SUBJECT_LABEL_FIELD_NUMBER: _ClassVar[int]
    VALUE_FIELD_NUMBER: _ClassVar[int]
    key: str
    subject_label: str
    value: _cluster_state_pb2.AttributeValue
    def __init__(self, key: _Optional[str] = ..., subject_label: _Optional[str] = ..., value: _Optional[_Union[_cluster_state_pb2.AttributeValue, _Mapping]] = ...) -> None: ...

class HouseTemplate(_message.Message):
    __slots__ = ("template_id", "building_id", "name", "version", "facts", "provenance")
    TEMPLATE_ID_FIELD_NUMBER: _ClassVar[int]
    BUILDING_ID_FIELD_NUMBER: _ClassVar[int]
    NAME_FIELD_NUMBER: _ClassVar[int]
    VERSION_FIELD_NUMBER: _ClassVar[int]
    FACTS_FIELD_NUMBER: _ClassVar[int]
    PROVENANCE_FIELD_NUMBER: _ClassVar[int]
    template_id: str
    building_id: _identity_pb2.SpaceId
    name: str
    version: int
    facts: _containers.RepeatedCompositeFieldContainer[TemplateFact]
    provenance: Provenance
    def __init__(self, template_id: _Optional[str] = ..., building_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., name: _Optional[str] = ..., version: _Optional[int] = ..., facts: _Optional[_Iterable[_Union[TemplateFact, _Mapping]]] = ..., provenance: _Optional[_Union[Provenance, _Mapping]] = ...) -> None: ...

class Need(_message.Message):
    __slots__ = ("fact_key", "test", "space_id", "answerer", "binding", "fact_topic")
    FACT_KEY_FIELD_NUMBER: _ClassVar[int]
    TEST_FIELD_NUMBER: _ClassVar[int]
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    ANSWERER_FIELD_NUMBER: _ClassVar[int]
    BINDING_FIELD_NUMBER: _ClassVar[int]
    FACT_TOPIC_FIELD_NUMBER: _ClassVar[int]
    fact_key: str
    test: TestKind
    space_id: _identity_pb2.SpaceId
    answerer: Party
    binding: BindingRef
    fact_topic: FactTopic
    def __init__(self, fact_key: _Optional[str] = ..., test: _Optional[_Union[TestKind, str]] = ..., space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., answerer: _Optional[_Union[Party, str]] = ..., binding: _Optional[_Union[BindingRef, _Mapping]] = ..., fact_topic: _Optional[_Union[FactTopic, str]] = ...) -> None: ...

class FeatureBlock(_message.Message):
    __slots__ = ("reason", "device_id", "binding")
    REASON_FIELD_NUMBER: _ClassVar[int]
    DEVICE_ID_FIELD_NUMBER: _ClassVar[int]
    BINDING_FIELD_NUMBER: _ClassVar[int]
    reason: BlockReason
    device_id: _identity_pb2.DeviceId
    binding: BindingRef
    def __init__(self, reason: _Optional[_Union[BlockReason, str]] = ..., device_id: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., binding: _Optional[_Union[BindingRef, _Mapping]] = ...) -> None: ...

class FeatureStatus(_message.Message):
    __slots__ = ("feature", "state", "needs", "blocks", "price_rule_readiness")
    FEATURE_FIELD_NUMBER: _ClassVar[int]
    STATE_FIELD_NUMBER: _ClassVar[int]
    NEEDS_FIELD_NUMBER: _ClassVar[int]
    BLOCKS_FIELD_NUMBER: _ClassVar[int]
    PRICE_RULE_READINESS_FIELD_NUMBER: _ClassVar[int]
    feature: Feature
    state: FeatureState
    needs: _containers.RepeatedCompositeFieldContainer[Need]
    blocks: _containers.RepeatedCompositeFieldContainer[FeatureBlock]
    price_rule_readiness: _containers.RepeatedCompositeFieldContainer[PriceRuleReadiness]
    def __init__(self, feature: _Optional[_Union[Feature, str]] = ..., state: _Optional[_Union[FeatureState, str]] = ..., needs: _Optional[_Iterable[_Union[Need, _Mapping]]] = ..., blocks: _Optional[_Iterable[_Union[FeatureBlock, _Mapping]]] = ..., price_rule_readiness: _Optional[_Iterable[_Union[PriceRuleReadiness, _Mapping]]] = ...) -> None: ...

class PriceRuleReadiness(_message.Message):
    __slots__ = ("plant_id", "rule", "ready", "gates", "rooms_left_out", "days_without_prices", "window_days", "ready_since", "wider_comfort", "peak_charge_included", "comfort_cost_seen_on", "own_band_room_ids", "live_holds", "earliest_ready_on", "rooms_without_model")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    RULE_FIELD_NUMBER: _ClassVar[int]
    READY_FIELD_NUMBER: _ClassVar[int]
    GATES_FIELD_NUMBER: _ClassVar[int]
    ROOMS_LEFT_OUT_FIELD_NUMBER: _ClassVar[int]
    DAYS_WITHOUT_PRICES_FIELD_NUMBER: _ClassVar[int]
    WINDOW_DAYS_FIELD_NUMBER: _ClassVar[int]
    READY_SINCE_FIELD_NUMBER: _ClassVar[int]
    WIDER_COMFORT_FIELD_NUMBER: _ClassVar[int]
    PEAK_CHARGE_INCLUDED_FIELD_NUMBER: _ClassVar[int]
    COMFORT_COST_SEEN_ON_FIELD_NUMBER: _ClassVar[int]
    OWN_BAND_ROOM_IDS_FIELD_NUMBER: _ClassVar[int]
    LIVE_HOLDS_FIELD_NUMBER: _ClassVar[int]
    EARLIEST_READY_ON_FIELD_NUMBER: _ClassVar[int]
    ROOMS_WITHOUT_MODEL_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    rule: _heating_pb2.PriceRule
    ready: bool
    gates: _containers.RepeatedCompositeFieldContainer[ReadinessGate]
    rooms_left_out: int
    days_without_prices: int
    window_days: int
    ready_since: _timestamp_pb2.Timestamp
    wider_comfort: _climate_pb2.ComfortPreference
    peak_charge_included: bool
    comfort_cost_seen_on: str
    own_band_room_ids: _containers.RepeatedCompositeFieldContainer[_identity_pb2.SpaceId]
    live_holds: _containers.RepeatedCompositeFieldContainer[LiveHold]
    earliest_ready_on: str
    rooms_without_model: int
    def __init__(self, plant_id: _Optional[str] = ..., rule: _Optional[_Union[_heating_pb2.PriceRule, str]] = ..., ready: _Optional[bool] = ..., gates: _Optional[_Iterable[_Union[ReadinessGate, _Mapping]]] = ..., rooms_left_out: _Optional[int] = ..., days_without_prices: _Optional[int] = ..., window_days: _Optional[int] = ..., ready_since: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., wider_comfort: _Optional[_Union[_climate_pb2.ComfortPreference, _Mapping]] = ..., peak_charge_included: _Optional[bool] = ..., comfort_cost_seen_on: _Optional[str] = ..., own_band_room_ids: _Optional[_Iterable[_Union[_identity_pb2.SpaceId, _Mapping]]] = ..., live_holds: _Optional[_Iterable[_Union[LiveHold, _Mapping]]] = ..., earliest_ready_on: _Optional[str] = ..., rooms_without_model: _Optional[int] = ...) -> None: ...

class LiveHold(_message.Message):
    __slots__ = ("reason", "metadata")
    class MetadataEntry(_message.Message):
        __slots__ = ("key", "value")
        KEY_FIELD_NUMBER: _ClassVar[int]
        VALUE_FIELD_NUMBER: _ClassVar[int]
        key: str
        value: str
        def __init__(self, key: _Optional[str] = ..., value: _Optional[str] = ...) -> None: ...
    REASON_FIELD_NUMBER: _ClassVar[int]
    METADATA_FIELD_NUMBER: _ClassVar[int]
    reason: str
    metadata: _containers.ScalarMap[str, str]
    def __init__(self, reason: _Optional[str] = ..., metadata: _Optional[_Mapping[str, str]] = ...) -> None: ...

class ReadinessGate(_message.Message):
    __slots__ = ("kind", "met", "have", "need")
    KIND_FIELD_NUMBER: _ClassVar[int]
    MET_FIELD_NUMBER: _ClassVar[int]
    HAVE_FIELD_NUMBER: _ClassVar[int]
    NEED_FIELD_NUMBER: _ClassVar[int]
    kind: ReadinessGateKind
    met: bool
    have: int
    need: int
    def __init__(self, kind: _Optional[_Union[ReadinessGateKind, str]] = ..., met: _Optional[bool] = ..., have: _Optional[int] = ..., need: _Optional[int] = ...) -> None: ...

class OutputHold(_message.Message):
    __slots__ = ("minutes", "end", "end_room_id", "seen_at_rest_at", "not_seen_at_rest", "rests_until", "recorded_until", "known_held_until")
    MINUTES_FIELD_NUMBER: _ClassVar[int]
    END_FIELD_NUMBER: _ClassVar[int]
    END_ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    SEEN_AT_REST_AT_FIELD_NUMBER: _ClassVar[int]
    NOT_SEEN_AT_REST_FIELD_NUMBER: _ClassVar[int]
    RESTS_UNTIL_FIELD_NUMBER: _ClassVar[int]
    RECORDED_UNTIL_FIELD_NUMBER: _ClassVar[int]
    KNOWN_HELD_UNTIL_FIELD_NUMBER: _ClassVar[int]
    minutes: int
    end: OutputHoldEnd
    end_room_id: _identity_pb2.SpaceId
    seen_at_rest_at: _timestamp_pb2.Timestamp
    not_seen_at_rest: bool
    rests_until: _timestamp_pb2.Timestamp
    recorded_until: _timestamp_pb2.Timestamp
    known_held_until: _timestamp_pb2.Timestamp
    def __init__(self, minutes: _Optional[int] = ..., end: _Optional[_Union[OutputHoldEnd, str]] = ..., end_room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., seen_at_rest_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., not_seen_at_rest: _Optional[bool] = ..., rests_until: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., recorded_until: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., known_held_until: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class CommissioningTest(_message.Message):
    __slots__ = ("test_id", "kind", "binding", "device_id", "state", "failure", "started_at", "ends_at", "finished_at", "provenance", "superseded", "conclude_by", "evidence", "output", "output_hold")
    TEST_ID_FIELD_NUMBER: _ClassVar[int]
    KIND_FIELD_NUMBER: _ClassVar[int]
    BINDING_FIELD_NUMBER: _ClassVar[int]
    DEVICE_ID_FIELD_NUMBER: _ClassVar[int]
    STATE_FIELD_NUMBER: _ClassVar[int]
    FAILURE_FIELD_NUMBER: _ClassVar[int]
    STARTED_AT_FIELD_NUMBER: _ClassVar[int]
    ENDS_AT_FIELD_NUMBER: _ClassVar[int]
    FINISHED_AT_FIELD_NUMBER: _ClassVar[int]
    PROVENANCE_FIELD_NUMBER: _ClassVar[int]
    SUPERSEDED_FIELD_NUMBER: _ClassVar[int]
    CONCLUDE_BY_FIELD_NUMBER: _ClassVar[int]
    EVIDENCE_FIELD_NUMBER: _ClassVar[int]
    OUTPUT_FIELD_NUMBER: _ClassVar[int]
    OUTPUT_HOLD_FIELD_NUMBER: _ClassVar[int]
    test_id: str
    kind: TestKind
    binding: BindingRef
    device_id: _identity_pb2.DeviceId
    state: TestState
    failure: TestFailure
    started_at: _timestamp_pb2.Timestamp
    ends_at: _timestamp_pb2.Timestamp
    finished_at: _timestamp_pb2.Timestamp
    provenance: Provenance
    superseded: bool
    conclude_by: _timestamp_pb2.Timestamp
    evidence: _containers.RepeatedCompositeFieldContainer[TestEvidence]
    output: _heating_pb2.DeviceAttribute
    output_hold: OutputHold
    def __init__(self, test_id: _Optional[str] = ..., kind: _Optional[_Union[TestKind, str]] = ..., binding: _Optional[_Union[BindingRef, _Mapping]] = ..., device_id: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., state: _Optional[_Union[TestState, str]] = ..., failure: _Optional[_Union[TestFailure, str]] = ..., started_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., ends_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., finished_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., provenance: _Optional[_Union[Provenance, _Mapping]] = ..., superseded: _Optional[bool] = ..., conclude_by: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., evidence: _Optional[_Iterable[_Union[TestEvidence, _Mapping]]] = ..., output: _Optional[_Union[_heating_pb2.DeviceAttribute, _Mapping]] = ..., output_hold: _Optional[_Union[OutputHold, _Mapping]] = ...) -> None: ...

class TestEvidence(_message.Message):
    __slots__ = ("reading", "value", "observed_at")
    READING_FIELD_NUMBER: _ClassVar[int]
    VALUE_FIELD_NUMBER: _ClassVar[int]
    OBSERVED_AT_FIELD_NUMBER: _ClassVar[int]
    reading: str
    value: int
    observed_at: _timestamp_pb2.Timestamp
    def __init__(self, reading: _Optional[str] = ..., value: _Optional[int] = ..., observed_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class CommissioningProfile(_message.Message):
    __slots__ = ("space_id", "facts", "tests", "features", "template", "needs_withheld", "model_fits", "price_rule_readiness_withheld", "fit_questions", "open_plan_advice")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    FACTS_FIELD_NUMBER: _ClassVar[int]
    TESTS_FIELD_NUMBER: _ClassVar[int]
    FEATURES_FIELD_NUMBER: _ClassVar[int]
    TEMPLATE_FIELD_NUMBER: _ClassVar[int]
    NEEDS_WITHHELD_FIELD_NUMBER: _ClassVar[int]
    MODEL_FITS_FIELD_NUMBER: _ClassVar[int]
    PRICE_RULE_READINESS_WITHHELD_FIELD_NUMBER: _ClassVar[int]
    FIT_QUESTIONS_FIELD_NUMBER: _ClassVar[int]
    OPEN_PLAN_ADVICE_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    facts: _containers.RepeatedCompositeFieldContainer[CommissioningFact]
    tests: _containers.RepeatedCompositeFieldContainer[CommissioningTest]
    features: _containers.RepeatedCompositeFieldContainer[FeatureStatus]
    template: HouseTemplate
    needs_withheld: bool
    model_fits: _containers.RepeatedCompositeFieldContainer[ModelFit]
    price_rule_readiness_withheld: bool
    fit_questions: _containers.RepeatedCompositeFieldContainer[FitQuestion]
    open_plan_advice: _containers.RepeatedCompositeFieldContainer[OpenPlanAdvice]
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., facts: _Optional[_Iterable[_Union[CommissioningFact, _Mapping]]] = ..., tests: _Optional[_Iterable[_Union[CommissioningTest, _Mapping]]] = ..., features: _Optional[_Iterable[_Union[FeatureStatus, _Mapping]]] = ..., template: _Optional[_Union[HouseTemplate, _Mapping]] = ..., needs_withheld: _Optional[bool] = ..., model_fits: _Optional[_Iterable[_Union[ModelFit, _Mapping]]] = ..., price_rule_readiness_withheld: _Optional[bool] = ..., fit_questions: _Optional[_Iterable[_Union[FitQuestion, _Mapping]]] = ..., open_plan_advice: _Optional[_Iterable[_Union[OpenPlanAdvice, _Mapping]]] = ...) -> None: ...

class ModelFit(_message.Message):
    __slots__ = ("room_id", "floor_zone_id", "band", "gap")
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    FLOOR_ZONE_ID_FIELD_NUMBER: _ClassVar[int]
    BAND_FIELD_NUMBER: _ClassVar[int]
    GAP_FIELD_NUMBER: _ClassVar[int]
    room_id: _identity_pb2.SpaceId
    floor_zone_id: str
    band: ModelFitBand
    gap: ModelFitGap
    def __init__(self, room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., floor_zone_id: _Optional[str] = ..., band: _Optional[_Union[ModelFitBand, str]] = ..., gap: _Optional[_Union[ModelFitGap, str]] = ...) -> None: ...

class FitQuestion(_message.Message):
    __slots__ = ("room_id", "fact_key", "open_to_candidates")
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    FACT_KEY_FIELD_NUMBER: _ClassVar[int]
    OPEN_TO_CANDIDATES_FIELD_NUMBER: _ClassVar[int]
    room_id: _identity_pb2.SpaceId
    fact_key: str
    open_to_candidates: _containers.RepeatedCompositeFieldContainer[_identity_pb2.SpaceId]
    def __init__(self, room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., fact_key: _Optional[str] = ..., open_to_candidates: _Optional[_Iterable[_Union[_identity_pb2.SpaceId, _Mapping]]] = ...) -> None: ...

class OpenPlanAdvice(_message.Message):
    __slots__ = ("advice_id", "room_ids", "zone_ids", "deferred", "hand_over")
    ADVICE_ID_FIELD_NUMBER: _ClassVar[int]
    ROOM_IDS_FIELD_NUMBER: _ClassVar[int]
    ZONE_IDS_FIELD_NUMBER: _ClassVar[int]
    DEFERRED_FIELD_NUMBER: _ClassVar[int]
    HAND_OVER_FIELD_NUMBER: _ClassVar[int]
    advice_id: str
    room_ids: _containers.RepeatedCompositeFieldContainer[_identity_pb2.SpaceId]
    zone_ids: _containers.RepeatedScalarFieldContainer[str]
    deferred: bool
    hand_over: OpenPlanAdviceHandOver
    def __init__(self, advice_id: _Optional[str] = ..., room_ids: _Optional[_Iterable[_Union[_identity_pb2.SpaceId, _Mapping]]] = ..., zone_ids: _Optional[_Iterable[str]] = ..., deferred: _Optional[bool] = ..., hand_over: _Optional[_Union[OpenPlanAdviceHandOver, _Mapping]] = ...) -> None: ...

class OpenPlanAdviceHandOver(_message.Message):
    __slots__ = ("technician", "since")
    TECHNICIAN_FIELD_NUMBER: _ClassVar[int]
    SINCE_FIELD_NUMBER: _ClassVar[int]
    technician: _identity_pb2.UserId
    since: _timestamp_pb2.Timestamp
    def __init__(self, technician: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ..., since: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class HomeSetup(_message.Message):
    __slots__ = ("home_id", "set_up", "missing", "rooms_with_questions", "fit_question_open")
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    SET_UP_FIELD_NUMBER: _ClassVar[int]
    MISSING_FIELD_NUMBER: _ClassVar[int]
    ROOMS_WITH_QUESTIONS_FIELD_NUMBER: _ClassVar[int]
    FIT_QUESTION_OPEN_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    set_up: bool
    missing: _containers.RepeatedScalarFieldContainer[SetupMissing]
    rooms_with_questions: int
    fit_question_open: bool
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., set_up: _Optional[bool] = ..., missing: _Optional[_Iterable[_Union[SetupMissing, str]]] = ..., rooms_with_questions: _Optional[int] = ..., fit_question_open: _Optional[bool] = ...) -> None: ...

class HomeSetups(_message.Message):
    __slots__ = ("homes",)
    HOMES_FIELD_NUMBER: _ClassVar[int]
    homes: _containers.RepeatedCompositeFieldContainer[HomeSetup]
    def __init__(self, homes: _Optional[_Iterable[_Union[HomeSetup, _Mapping]]] = ...) -> None: ...

class CommissioningRecord(_message.Message):
    __slots__ = ("fact", "test", "template")
    FACT_FIELD_NUMBER: _ClassVar[int]
    TEST_FIELD_NUMBER: _ClassVar[int]
    TEMPLATE_FIELD_NUMBER: _ClassVar[int]
    fact: CommissioningFact
    test: CommissioningTest
    template: HouseTemplate
    def __init__(self, fact: _Optional[_Union[CommissioningFact, _Mapping]] = ..., test: _Optional[_Union[CommissioningTest, _Mapping]] = ..., template: _Optional[_Union[HouseTemplate, _Mapping]] = ...) -> None: ...

class CommissioningGrant(_message.Message):
    __slots__ = ("grant_id", "space_id", "installer", "installer_name", "state", "requested_at", "expires_at", "starts_at", "ends_at", "granted_by", "granted_at")
    GRANT_ID_FIELD_NUMBER: _ClassVar[int]
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    INSTALLER_FIELD_NUMBER: _ClassVar[int]
    INSTALLER_NAME_FIELD_NUMBER: _ClassVar[int]
    STATE_FIELD_NUMBER: _ClassVar[int]
    REQUESTED_AT_FIELD_NUMBER: _ClassVar[int]
    EXPIRES_AT_FIELD_NUMBER: _ClassVar[int]
    STARTS_AT_FIELD_NUMBER: _ClassVar[int]
    ENDS_AT_FIELD_NUMBER: _ClassVar[int]
    GRANTED_BY_FIELD_NUMBER: _ClassVar[int]
    GRANTED_AT_FIELD_NUMBER: _ClassVar[int]
    grant_id: str
    space_id: _identity_pb2.SpaceId
    installer: _identity_pb2.UserId
    installer_name: str
    state: CommissioningGrantState
    requested_at: _timestamp_pb2.Timestamp
    expires_at: _timestamp_pb2.Timestamp
    starts_at: _timestamp_pb2.Timestamp
    ends_at: _timestamp_pb2.Timestamp
    granted_by: _identity_pb2.UserId
    granted_at: _timestamp_pb2.Timestamp
    def __init__(self, grant_id: _Optional[str] = ..., space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., installer: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ..., installer_name: _Optional[str] = ..., state: _Optional[_Union[CommissioningGrantState, str]] = ..., requested_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., expires_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., starts_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., ends_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., granted_by: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ..., granted_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class CommissioningGrants(_message.Message):
    __slots__ = ("space_id", "grants")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    GRANTS_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    grants: _containers.RepeatedCompositeFieldContainer[CommissioningGrant]
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., grants: _Optional[_Iterable[_Union[CommissioningGrant, _Mapping]]] = ...) -> None: ...

class CommissioningGrantRecord(_message.Message):
    __slots__ = ("installer_name", "granted_at", "starts_at", "ended_at")
    INSTALLER_NAME_FIELD_NUMBER: _ClassVar[int]
    GRANTED_AT_FIELD_NUMBER: _ClassVar[int]
    STARTS_AT_FIELD_NUMBER: _ClassVar[int]
    ENDED_AT_FIELD_NUMBER: _ClassVar[int]
    installer_name: str
    granted_at: _timestamp_pb2.Timestamp
    starts_at: _timestamp_pb2.Timestamp
    ended_at: _timestamp_pb2.Timestamp
    def __init__(self, installer_name: _Optional[str] = ..., granted_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., starts_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., ended_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...
