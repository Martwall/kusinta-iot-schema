import datetime

from google.protobuf import timestamp_pb2 as _timestamp_pb2
from kusinta.iot.access.v1 import roles_pb2 as _roles_pb2
from kusinta.iot.identity.v1 import identity_pb2 as _identity_pb2
from google.protobuf.internal import containers as _containers
from google.protobuf.internal import enum_type_wrapper as _enum_type_wrapper
from google.protobuf import descriptor as _descriptor
from google.protobuf import message as _message
from collections.abc import Iterable as _Iterable, Mapping as _Mapping
from typing import ClassVar as _ClassVar, Optional as _Optional, Union as _Union

DESCRIPTOR: _descriptor.FileDescriptor

class RoomClimateCondition(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    ROOM_CLIMATE_CONDITION_UNSPECIFIED: _ClassVar[RoomClimateCondition]
    ROOM_CLIMATE_CONDITION_HOLDING: _ClassVar[RoomClimateCondition]
    ROOM_CLIMATE_CONDITION_NO_TARGET: _ClassVar[RoomClimateCondition]
    ROOM_CLIMATE_CONDITION_SENSOR_LOST: _ClassVar[RoomClimateCondition]
    ROOM_CLIMATE_CONDITION_WINDOW_OPEN: _ClassVar[RoomClimateCondition]
    ROOM_CLIMATE_CONDITION_NO_HEATING: _ClassVar[RoomClimateCondition]
    ROOM_CLIMATE_CONDITION_HEATING_UNREACHABLE: _ClassVar[RoomClimateCondition]
    ROOM_CLIMATE_CONDITION_NO_SENSOR: _ClassVar[RoomClimateCondition]

class ComfortPreset(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    COMFORT_PRESET_UNSPECIFIED: _ClassVar[ComfortPreset]
    COMFORT_PRESET_ECONOMY: _ClassVar[ComfortPreset]
    COMFORT_PRESET_NORMAL: _ClassVar[ComfortPreset]
    COMFORT_PRESET_COMFORT: _ClassVar[ComfortPreset]
    COMFORT_PRESET_CUSTOM: _ClassVar[ComfortPreset]

class OuterLimitKind(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    OUTER_LIMIT_KIND_UNSPECIFIED: _ClassVar[OuterLimitKind]
    OUTER_LIMIT_KIND_MIN: _ClassVar[OuterLimitKind]
    OUTER_LIMIT_KIND_MAX: _ClassVar[OuterLimitKind]
    OUTER_LIMIT_KIND_AWAY_MIN: _ClassVar[OuterLimitKind]

class OuterLimitsCoverage(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    OUTER_LIMITS_COVERAGE_UNSPECIFIED: _ClassVar[OuterLimitsCoverage]
    OUTER_LIMITS_COVERAGE_NONE: _ClassVar[OuterLimitsCoverage]
    OUTER_LIMITS_COVERAGE_SOME: _ClassVar[OuterLimitsCoverage]
    OUTER_LIMITS_COVERAGE_ALL: _ClassVar[OuterLimitsCoverage]

class RoomPlanning(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    ROOM_PLANNING_UNSPECIFIED: _ClassVar[RoomPlanning]
    ROOM_PLANNING_PLANNED: _ClassVar[RoomPlanning]
    ROOM_PLANNING_NOT_PLANNED: _ClassVar[RoomPlanning]
    ROOM_PLANNING_UNAVAILABLE: _ClassVar[RoomPlanning]

class ClimateExplanationKind(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    CLIMATE_EXPLANATION_KIND_UNSPECIFIED: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_PRE_HEAT: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_COASTING: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_PRICE_HIGH: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_PEAK_GUARD: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_HOT_WATER_PRIORITY: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_SHARED_POWER_BUDGET: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_DISTRICT_HEATING_PEAK: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_AT_COMFORT_CEILING: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_NO_READING: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_OUTSIDE_WINDOW: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_HEATING_BELOW_TARGET: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_OFF_AT_TARGET: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_TIME_SHARE: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_HELD_OFF_ABOVE_TARGET: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_ON_OFF_NO_MODEL: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_ZONE_TEST: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_KEPT_ON_FOR_PUMP: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_AT_REST_NOT_DRIVEN: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_WINDOW_OPEN: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_COMFORT_FALLBACK_COLD: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_COMFORT_FALLBACK_WARM: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_SETBACK_FLOOR_HEAT_SOURCE: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_SETBACK_FLOOR_SHARED_HEAT_SOURCE: _ClassVar[ClimateExplanationKind]
    CLIMATE_EXPLANATION_KIND_SETBACK_SHALLOWER_FOR_RETURN: _ClassVar[ClimateExplanationKind]

class ClimateExplanationSubject(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    CLIMATE_EXPLANATION_SUBJECT_UNSPECIFIED: _ClassVar[ClimateExplanationSubject]
    CLIMATE_EXPLANATION_SUBJECT_ROOM: _ClassVar[ClimateExplanationSubject]
    CLIMATE_EXPLANATION_SUBJECT_FLOOR_ZONE: _ClassVar[ClimateExplanationSubject]
    CLIMATE_EXPLANATION_SUBJECT_COMFORT_LOAD: _ClassVar[ClimateExplanationSubject]
    CLIMATE_EXPLANATION_SUBJECT_ADD_ON_HEATER: _ClassVar[ClimateExplanationSubject]

class ClimateModeKind(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    CLIMATE_MODE_KIND_UNSPECIFIED: _ClassVar[ClimateModeKind]
    CLIMATE_MODE_KIND_AWAY: _ClassVar[ClimateModeKind]
    CLIMATE_MODE_KIND_HOLIDAY: _ClassVar[ClimateModeKind]

class RoomHistoryResolution(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    ROOM_HISTORY_RESOLUTION_UNSPECIFIED: _ClassVar[RoomHistoryResolution]
    ROOM_HISTORY_RESOLUTION_QUARTER_HOUR: _ClassVar[RoomHistoryResolution]
    ROOM_HISTORY_RESOLUTION_HOUR: _ClassVar[RoomHistoryResolution]

class ClimateSummaryPeriod(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    CLIMATE_SUMMARY_PERIOD_UNSPECIFIED: _ClassVar[ClimateSummaryPeriod]
    CLIMATE_SUMMARY_PERIOD_DAY: _ClassVar[ClimateSummaryPeriod]
    CLIMATE_SUMMARY_PERIOD_WEEK: _ClassVar[ClimateSummaryPeriod]
    CLIMATE_SUMMARY_PERIOD_MONTH: _ClassVar[ClimateSummaryPeriod]

class ClimateSummaryWeighting(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    CLIMATE_SUMMARY_WEIGHTING_UNSPECIFIED: _ClassVar[ClimateSummaryWeighting]
    CLIMATE_SUMMARY_WEIGHTING_ROOMS_EQUAL: _ClassVar[ClimateSummaryWeighting]
ROOM_CLIMATE_CONDITION_UNSPECIFIED: RoomClimateCondition
ROOM_CLIMATE_CONDITION_HOLDING: RoomClimateCondition
ROOM_CLIMATE_CONDITION_NO_TARGET: RoomClimateCondition
ROOM_CLIMATE_CONDITION_SENSOR_LOST: RoomClimateCondition
ROOM_CLIMATE_CONDITION_WINDOW_OPEN: RoomClimateCondition
ROOM_CLIMATE_CONDITION_NO_HEATING: RoomClimateCondition
ROOM_CLIMATE_CONDITION_HEATING_UNREACHABLE: RoomClimateCondition
ROOM_CLIMATE_CONDITION_NO_SENSOR: RoomClimateCondition
COMFORT_PRESET_UNSPECIFIED: ComfortPreset
COMFORT_PRESET_ECONOMY: ComfortPreset
COMFORT_PRESET_NORMAL: ComfortPreset
COMFORT_PRESET_COMFORT: ComfortPreset
COMFORT_PRESET_CUSTOM: ComfortPreset
OUTER_LIMIT_KIND_UNSPECIFIED: OuterLimitKind
OUTER_LIMIT_KIND_MIN: OuterLimitKind
OUTER_LIMIT_KIND_MAX: OuterLimitKind
OUTER_LIMIT_KIND_AWAY_MIN: OuterLimitKind
OUTER_LIMITS_COVERAGE_UNSPECIFIED: OuterLimitsCoverage
OUTER_LIMITS_COVERAGE_NONE: OuterLimitsCoverage
OUTER_LIMITS_COVERAGE_SOME: OuterLimitsCoverage
OUTER_LIMITS_COVERAGE_ALL: OuterLimitsCoverage
ROOM_PLANNING_UNSPECIFIED: RoomPlanning
ROOM_PLANNING_PLANNED: RoomPlanning
ROOM_PLANNING_NOT_PLANNED: RoomPlanning
ROOM_PLANNING_UNAVAILABLE: RoomPlanning
CLIMATE_EXPLANATION_KIND_UNSPECIFIED: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_PRE_HEAT: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_COASTING: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_PRICE_HIGH: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_PEAK_GUARD: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_HOT_WATER_PRIORITY: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_SHARED_POWER_BUDGET: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_DISTRICT_HEATING_PEAK: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_AT_COMFORT_CEILING: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_NO_READING: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_OUTSIDE_WINDOW: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_HEATING_BELOW_TARGET: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_OFF_AT_TARGET: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_TIME_SHARE: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_HELD_OFF_ABOVE_TARGET: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_ON_OFF_NO_MODEL: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_ZONE_TEST: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_KEPT_ON_FOR_PUMP: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_AT_REST_NOT_DRIVEN: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_WINDOW_OPEN: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_COMFORT_FALLBACK_COLD: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_COMFORT_FALLBACK_WARM: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_SETBACK_FLOOR_HEAT_SOURCE: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_SETBACK_FLOOR_SHARED_HEAT_SOURCE: ClimateExplanationKind
CLIMATE_EXPLANATION_KIND_SETBACK_SHALLOWER_FOR_RETURN: ClimateExplanationKind
CLIMATE_EXPLANATION_SUBJECT_UNSPECIFIED: ClimateExplanationSubject
CLIMATE_EXPLANATION_SUBJECT_ROOM: ClimateExplanationSubject
CLIMATE_EXPLANATION_SUBJECT_FLOOR_ZONE: ClimateExplanationSubject
CLIMATE_EXPLANATION_SUBJECT_COMFORT_LOAD: ClimateExplanationSubject
CLIMATE_EXPLANATION_SUBJECT_ADD_ON_HEATER: ClimateExplanationSubject
CLIMATE_MODE_KIND_UNSPECIFIED: ClimateModeKind
CLIMATE_MODE_KIND_AWAY: ClimateModeKind
CLIMATE_MODE_KIND_HOLIDAY: ClimateModeKind
ROOM_HISTORY_RESOLUTION_UNSPECIFIED: RoomHistoryResolution
ROOM_HISTORY_RESOLUTION_QUARTER_HOUR: RoomHistoryResolution
ROOM_HISTORY_RESOLUTION_HOUR: RoomHistoryResolution
CLIMATE_SUMMARY_PERIOD_UNSPECIFIED: ClimateSummaryPeriod
CLIMATE_SUMMARY_PERIOD_DAY: ClimateSummaryPeriod
CLIMATE_SUMMARY_PERIOD_WEEK: ClimateSummaryPeriod
CLIMATE_SUMMARY_PERIOD_MONTH: ClimateSummaryPeriod
CLIMATE_SUMMARY_WEIGHTING_UNSPECIFIED: ClimateSummaryWeighting
CLIMATE_SUMMARY_WEIGHTING_ROOMS_EQUAL: ClimateSummaryWeighting

class TargetChange(_message.Message):
    __slots__ = ("at", "user", "device", "move_in")
    AT_FIELD_NUMBER: _ClassVar[int]
    USER_FIELD_NUMBER: _ClassVar[int]
    DEVICE_FIELD_NUMBER: _ClassVar[int]
    MOVE_IN_FIELD_NUMBER: _ClassVar[int]
    at: _timestamp_pb2.Timestamp
    user: _identity_pb2.UserId
    device: _identity_pb2.DeviceId
    move_in: bool
    def __init__(self, at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., user: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ..., device: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., move_in: _Optional[bool] = ...) -> None: ...

class RoomClimate(_message.Message):
    __slots__ = ("space_id", "target_centidegrees", "target_change", "effective_target_centidegrees", "overrides_mode", "mode_space_id", "min_centidegrees", "max_centidegrees", "sensor_ids", "sensors_configured", "measured_centidegrees", "measured_by", "condition", "lock_device_controls", "state_withheld", "explanations", "target_held_until", "planning", "comfort_band_low_centidegrees", "comfort_band_high_centidegrees", "outer_limits", "inner_limits", "outer_limit_clamp", "outer_limits_coverage", "outer_bound_device_ids", "comfort_preference", "home_comfort_preference", "home_bounds", "setback_floor", "warm_up_lead_minutes", "held_by_shared_floor_zone", "resident_sensors_configured")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    TARGET_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    TARGET_CHANGE_FIELD_NUMBER: _ClassVar[int]
    EFFECTIVE_TARGET_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    OVERRIDES_MODE_FIELD_NUMBER: _ClassVar[int]
    MODE_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    MIN_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    MAX_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    SENSOR_IDS_FIELD_NUMBER: _ClassVar[int]
    SENSORS_CONFIGURED_FIELD_NUMBER: _ClassVar[int]
    MEASURED_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    MEASURED_BY_FIELD_NUMBER: _ClassVar[int]
    CONDITION_FIELD_NUMBER: _ClassVar[int]
    LOCK_DEVICE_CONTROLS_FIELD_NUMBER: _ClassVar[int]
    STATE_WITHHELD_FIELD_NUMBER: _ClassVar[int]
    EXPLANATIONS_FIELD_NUMBER: _ClassVar[int]
    TARGET_HELD_UNTIL_FIELD_NUMBER: _ClassVar[int]
    PLANNING_FIELD_NUMBER: _ClassVar[int]
    COMFORT_BAND_LOW_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    COMFORT_BAND_HIGH_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    OUTER_LIMITS_FIELD_NUMBER: _ClassVar[int]
    INNER_LIMITS_FIELD_NUMBER: _ClassVar[int]
    OUTER_LIMIT_CLAMP_FIELD_NUMBER: _ClassVar[int]
    OUTER_LIMITS_COVERAGE_FIELD_NUMBER: _ClassVar[int]
    OUTER_BOUND_DEVICE_IDS_FIELD_NUMBER: _ClassVar[int]
    COMFORT_PREFERENCE_FIELD_NUMBER: _ClassVar[int]
    HOME_COMFORT_PREFERENCE_FIELD_NUMBER: _ClassVar[int]
    HOME_BOUNDS_FIELD_NUMBER: _ClassVar[int]
    SETBACK_FLOOR_FIELD_NUMBER: _ClassVar[int]
    WARM_UP_LEAD_MINUTES_FIELD_NUMBER: _ClassVar[int]
    HELD_BY_SHARED_FLOOR_ZONE_FIELD_NUMBER: _ClassVar[int]
    RESIDENT_SENSORS_CONFIGURED_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    target_centidegrees: int
    target_change: TargetChange
    effective_target_centidegrees: int
    overrides_mode: bool
    mode_space_id: _identity_pb2.SpaceId
    min_centidegrees: int
    max_centidegrees: int
    sensor_ids: _containers.RepeatedCompositeFieldContainer[_identity_pb2.DeviceId]
    sensors_configured: bool
    measured_centidegrees: int
    measured_by: _identity_pb2.DeviceId
    condition: RoomClimateCondition
    lock_device_controls: bool
    state_withheld: bool
    explanations: _containers.RepeatedCompositeFieldContainer[ClimateExplanation]
    target_held_until: _timestamp_pb2.Timestamp
    planning: RoomPlanning
    comfort_band_low_centidegrees: int
    comfort_band_high_centidegrees: int
    outer_limits: OuterRoomLimits
    inner_limits: InnerRoomLimits
    outer_limit_clamp: OuterLimitClamp
    outer_limits_coverage: OuterLimitsCoverage
    outer_bound_device_ids: _containers.RepeatedCompositeFieldContainer[_identity_pb2.DeviceId]
    comfort_preference: ComfortPreference
    home_comfort_preference: ComfortPreference
    home_bounds: BuildingLimits
    setback_floor: SetbackFloor
    warm_up_lead_minutes: int
    held_by_shared_floor_zone: bool
    resident_sensors_configured: bool
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., target_centidegrees: _Optional[int] = ..., target_change: _Optional[_Union[TargetChange, _Mapping]] = ..., effective_target_centidegrees: _Optional[int] = ..., overrides_mode: _Optional[bool] = ..., mode_space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., min_centidegrees: _Optional[int] = ..., max_centidegrees: _Optional[int] = ..., sensor_ids: _Optional[_Iterable[_Union[_identity_pb2.DeviceId, _Mapping]]] = ..., sensors_configured: _Optional[bool] = ..., measured_centidegrees: _Optional[int] = ..., measured_by: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., condition: _Optional[_Union[RoomClimateCondition, str]] = ..., lock_device_controls: _Optional[bool] = ..., state_withheld: _Optional[bool] = ..., explanations: _Optional[_Iterable[_Union[ClimateExplanation, _Mapping]]] = ..., target_held_until: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., planning: _Optional[_Union[RoomPlanning, str]] = ..., comfort_band_low_centidegrees: _Optional[int] = ..., comfort_band_high_centidegrees: _Optional[int] = ..., outer_limits: _Optional[_Union[OuterRoomLimits, _Mapping]] = ..., inner_limits: _Optional[_Union[InnerRoomLimits, _Mapping]] = ..., outer_limit_clamp: _Optional[_Union[OuterLimitClamp, _Mapping]] = ..., outer_limits_coverage: _Optional[_Union[OuterLimitsCoverage, str]] = ..., outer_bound_device_ids: _Optional[_Iterable[_Union[_identity_pb2.DeviceId, _Mapping]]] = ..., comfort_preference: _Optional[_Union[ComfortPreference, _Mapping]] = ..., home_comfort_preference: _Optional[_Union[ComfortPreference, _Mapping]] = ..., home_bounds: _Optional[_Union[BuildingLimits, _Mapping]] = ..., setback_floor: _Optional[_Union[SetbackFloor, _Mapping]] = ..., warm_up_lead_minutes: _Optional[int] = ..., held_by_shared_floor_zone: _Optional[bool] = ..., resident_sensors_configured: _Optional[bool] = ...) -> None: ...

class OuterLimit(_message.Message):
    __slots__ = ("centidegrees", "set_by_role", "set_at")
    CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    SET_BY_ROLE_FIELD_NUMBER: _ClassVar[int]
    SET_AT_FIELD_NUMBER: _ClassVar[int]
    centidegrees: int
    set_by_role: _roles_pb2.Role
    set_at: _timestamp_pb2.Timestamp
    def __init__(self, centidegrees: _Optional[int] = ..., set_by_role: _Optional[_Union[_roles_pb2.Role, str]] = ..., set_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class OuterRoomLimits(_message.Message):
    __slots__ = ("min", "max", "away_min", "move_in_target", "min_accepted_threshold_centidegrees")
    MIN_FIELD_NUMBER: _ClassVar[int]
    MAX_FIELD_NUMBER: _ClassVar[int]
    AWAY_MIN_FIELD_NUMBER: _ClassVar[int]
    MOVE_IN_TARGET_FIELD_NUMBER: _ClassVar[int]
    MIN_ACCEPTED_THRESHOLD_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    min: OuterLimit
    max: OuterLimit
    away_min: OuterLimit
    move_in_target: OuterLimit
    min_accepted_threshold_centidegrees: int
    def __init__(self, min: _Optional[_Union[OuterLimit, _Mapping]] = ..., max: _Optional[_Union[OuterLimit, _Mapping]] = ..., away_min: _Optional[_Union[OuterLimit, _Mapping]] = ..., move_in_target: _Optional[_Union[OuterLimit, _Mapping]] = ..., min_accepted_threshold_centidegrees: _Optional[int] = ...) -> None: ...

class BuildingLimits(_message.Message):
    __slots__ = ("min", "max", "min_accepted_threshold_centidegrees")
    MIN_FIELD_NUMBER: _ClassVar[int]
    MAX_FIELD_NUMBER: _ClassVar[int]
    MIN_ACCEPTED_THRESHOLD_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    min: OuterLimit
    max: OuterLimit
    min_accepted_threshold_centidegrees: int
    def __init__(self, min: _Optional[_Union[OuterLimit, _Mapping]] = ..., max: _Optional[_Union[OuterLimit, _Mapping]] = ..., min_accepted_threshold_centidegrees: _Optional[int] = ...) -> None: ...

class InnerRoomLimits(_message.Message):
    __slots__ = ("min_centidegrees", "max_centidegrees")
    MIN_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    MAX_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    min_centidegrees: int
    max_centidegrees: int
    def __init__(self, min_centidegrees: _Optional[int] = ..., max_centidegrees: _Optional[int] = ...) -> None: ...

class ComfortPreference(_message.Message):
    __slots__ = ("preset", "below_target_centidegrees", "above_target_centidegrees")
    PRESET_FIELD_NUMBER: _ClassVar[int]
    BELOW_TARGET_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    ABOVE_TARGET_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    preset: ComfortPreset
    below_target_centidegrees: int
    above_target_centidegrees: int
    def __init__(self, preset: _Optional[_Union[ComfortPreset, str]] = ..., below_target_centidegrees: _Optional[int] = ..., above_target_centidegrees: _Optional[int] = ...) -> None: ...

class OuterLimitClamp(_message.Message):
    __slots__ = ("limit", "unclamped_centidegrees")
    LIMIT_FIELD_NUMBER: _ClassVar[int]
    UNCLAMPED_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    limit: OuterLimitKind
    unclamped_centidegrees: int
    def __init__(self, limit: _Optional[_Union[OuterLimitKind, str]] = ..., unclamped_centidegrees: _Optional[int] = ...) -> None: ...

class SetbackFloor(_message.Message):
    __slots__ = ("centidegrees", "kind", "exhaust_air_limit_centidegrees")
    CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    KIND_FIELD_NUMBER: _ClassVar[int]
    EXHAUST_AIR_LIMIT_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    centidegrees: int
    kind: ClimateExplanationKind
    exhaust_air_limit_centidegrees: int
    def __init__(self, centidegrees: _Optional[int] = ..., kind: _Optional[_Union[ClimateExplanationKind, str]] = ..., exhaust_air_limit_centidegrees: _Optional[int] = ...) -> None: ...

class ClimateExplanation(_message.Message):
    __slots__ = ("kind", "subject", "ends_at", "started_at", "share_permille")
    KIND_FIELD_NUMBER: _ClassVar[int]
    SUBJECT_FIELD_NUMBER: _ClassVar[int]
    ENDS_AT_FIELD_NUMBER: _ClassVar[int]
    STARTED_AT_FIELD_NUMBER: _ClassVar[int]
    SHARE_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    kind: ClimateExplanationKind
    subject: ClimateExplanationSubject
    ends_at: _timestamp_pb2.Timestamp
    started_at: _timestamp_pb2.Timestamp
    share_permille: int
    def __init__(self, kind: _Optional[_Union[ClimateExplanationKind, str]] = ..., subject: _Optional[_Union[ClimateExplanationSubject, str]] = ..., ends_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., started_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., share_permille: _Optional[int] = ...) -> None: ...

class ClimateMode(_message.Message):
    __slots__ = ("space_id", "kind", "setback_centidegrees", "starts_at", "ends_at", "set_by", "warm_from")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    KIND_FIELD_NUMBER: _ClassVar[int]
    SETBACK_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    STARTS_AT_FIELD_NUMBER: _ClassVar[int]
    ENDS_AT_FIELD_NUMBER: _ClassVar[int]
    SET_BY_FIELD_NUMBER: _ClassVar[int]
    WARM_FROM_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    kind: ClimateModeKind
    setback_centidegrees: int
    starts_at: _timestamp_pb2.Timestamp
    ends_at: _timestamp_pb2.Timestamp
    set_by: _identity_pb2.UserId
    warm_from: _timestamp_pb2.Timestamp
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., kind: _Optional[_Union[ClimateModeKind, str]] = ..., setback_centidegrees: _Optional[int] = ..., starts_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., ends_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., set_by: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ..., warm_from: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class RoomClimateList(_message.Message):
    __slots__ = ("rooms", "modes")
    ROOMS_FIELD_NUMBER: _ClassVar[int]
    MODES_FIELD_NUMBER: _ClassVar[int]
    rooms: _containers.RepeatedCompositeFieldContainer[RoomClimate]
    modes: _containers.RepeatedCompositeFieldContainer[ClimateMode]
    def __init__(self, rooms: _Optional[_Iterable[_Union[RoomClimate, _Mapping]]] = ..., modes: _Optional[_Iterable[_Union[ClimateMode, _Mapping]]] = ...) -> None: ...

class RoomHistorySample(_message.Message):
    __slots__ = ("at", "measured_centidegrees", "target_centidegrees", "effective_target_centidegrees", "valve_open_permille", "valve_open_seconds", "floor_heating_seconds", "floor_heating_known_seconds", "valve_probe_centidegrees", "dominant_floor_zone_reason", "dominant_room_reason", "reasons")
    AT_FIELD_NUMBER: _ClassVar[int]
    MEASURED_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    TARGET_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    EFFECTIVE_TARGET_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    VALVE_OPEN_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    VALVE_OPEN_SECONDS_FIELD_NUMBER: _ClassVar[int]
    FLOOR_HEATING_SECONDS_FIELD_NUMBER: _ClassVar[int]
    FLOOR_HEATING_KNOWN_SECONDS_FIELD_NUMBER: _ClassVar[int]
    VALVE_PROBE_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    DOMINANT_FLOOR_ZONE_REASON_FIELD_NUMBER: _ClassVar[int]
    DOMINANT_ROOM_REASON_FIELD_NUMBER: _ClassVar[int]
    REASONS_FIELD_NUMBER: _ClassVar[int]
    at: _timestamp_pb2.Timestamp
    measured_centidegrees: int
    target_centidegrees: int
    effective_target_centidegrees: int
    valve_open_permille: int
    valve_open_seconds: int
    floor_heating_seconds: int
    floor_heating_known_seconds: int
    valve_probe_centidegrees: int
    dominant_floor_zone_reason: ClimateExplanationKind
    dominant_room_reason: ClimateExplanationKind
    reasons: _containers.RepeatedCompositeFieldContainer[ReasonTally]
    def __init__(self, at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., measured_centidegrees: _Optional[int] = ..., target_centidegrees: _Optional[int] = ..., effective_target_centidegrees: _Optional[int] = ..., valve_open_permille: _Optional[int] = ..., valve_open_seconds: _Optional[int] = ..., floor_heating_seconds: _Optional[int] = ..., floor_heating_known_seconds: _Optional[int] = ..., valve_probe_centidegrees: _Optional[int] = ..., dominant_floor_zone_reason: _Optional[_Union[ClimateExplanationKind, str]] = ..., dominant_room_reason: _Optional[_Union[ClimateExplanationKind, str]] = ..., reasons: _Optional[_Iterable[_Union[ReasonTally, _Mapping]]] = ...) -> None: ...

class ReasonTally(_message.Message):
    __slots__ = ("kind", "count", "seconds", "continued")
    KIND_FIELD_NUMBER: _ClassVar[int]
    COUNT_FIELD_NUMBER: _ClassVar[int]
    SECONDS_FIELD_NUMBER: _ClassVar[int]
    CONTINUED_FIELD_NUMBER: _ClassVar[int]
    kind: ClimateExplanationKind
    count: int
    seconds: int
    continued: int
    def __init__(self, kind: _Optional[_Union[ClimateExplanationKind, str]] = ..., count: _Optional[int] = ..., seconds: _Optional[int] = ..., continued: _Optional[int] = ...) -> None: ...

class RoomReasonPeriod(_message.Message):
    __slots__ = ("starts_at", "ends_at", "counted_to", "reasons")
    STARTS_AT_FIELD_NUMBER: _ClassVar[int]
    ENDS_AT_FIELD_NUMBER: _ClassVar[int]
    COUNTED_TO_FIELD_NUMBER: _ClassVar[int]
    REASONS_FIELD_NUMBER: _ClassVar[int]
    starts_at: _timestamp_pb2.Timestamp
    ends_at: _timestamp_pb2.Timestamp
    counted_to: _timestamp_pb2.Timestamp
    reasons: _containers.RepeatedCompositeFieldContainer[ReasonTally]
    def __init__(self, starts_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., ends_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., counted_to: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., reasons: _Optional[_Iterable[_Union[ReasonTally, _Mapping]]] = ...) -> None: ...

class RoomReasonSummary(_message.Message):
    __slots__ = ("room_id", "period", "kept_from", "periods")
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    PERIOD_FIELD_NUMBER: _ClassVar[int]
    KEPT_FROM_FIELD_NUMBER: _ClassVar[int]
    PERIODS_FIELD_NUMBER: _ClassVar[int]
    room_id: _identity_pb2.SpaceId
    period: ClimateSummaryPeriod
    kept_from: _timestamp_pb2.Timestamp
    periods: _containers.RepeatedCompositeFieldContainer[RoomReasonPeriod]
    def __init__(self, room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., period: _Optional[_Union[ClimateSummaryPeriod, str]] = ..., kept_from: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., periods: _Optional[_Iterable[_Union[RoomReasonPeriod, _Mapping]]] = ...) -> None: ...

class RoomHistory(_message.Message):
    __slots__ = ("room_id", "kept_from", "samples", "resolution", "covered_from", "covered_to")
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    KEPT_FROM_FIELD_NUMBER: _ClassVar[int]
    SAMPLES_FIELD_NUMBER: _ClassVar[int]
    RESOLUTION_FIELD_NUMBER: _ClassVar[int]
    COVERED_FROM_FIELD_NUMBER: _ClassVar[int]
    COVERED_TO_FIELD_NUMBER: _ClassVar[int]
    room_id: _identity_pb2.SpaceId
    kept_from: _timestamp_pb2.Timestamp
    samples: _containers.RepeatedCompositeFieldContainer[RoomHistorySample]
    resolution: RoomHistoryResolution
    covered_from: _timestamp_pb2.Timestamp
    covered_to: _timestamp_pb2.Timestamp
    def __init__(self, room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., kept_from: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., samples: _Optional[_Iterable[_Union[RoomHistorySample, _Mapping]]] = ..., resolution: _Optional[_Union[RoomHistoryResolution, str]] = ..., covered_from: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., covered_to: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class PlantHistorySample(_message.Message):
    __slots__ = ("at", "outdoor_centidegrees", "supply_centidegrees", "return_centidegrees", "calculated_supply_centidegrees", "hot_water_top_centidegrees", "outdoor_min_centidegrees", "outdoor_max_centidegrees", "degree_minutes", "add_on_heat_watts", "space_heating_permille", "hot_water_permille", "producing_nothing_permille", "compressor_running_permille", "compressor_blocked_permille", "alarms_begun", "meter_imported_mwh", "last_alarm_code")
    AT_FIELD_NUMBER: _ClassVar[int]
    OUTDOOR_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    SUPPLY_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    RETURN_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    CALCULATED_SUPPLY_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    HOT_WATER_TOP_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    OUTDOOR_MIN_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    OUTDOOR_MAX_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    DEGREE_MINUTES_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_HEAT_WATTS_FIELD_NUMBER: _ClassVar[int]
    SPACE_HEATING_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    HOT_WATER_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    PRODUCING_NOTHING_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    COMPRESSOR_RUNNING_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    COMPRESSOR_BLOCKED_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    ALARMS_BEGUN_FIELD_NUMBER: _ClassVar[int]
    METER_IMPORTED_MWH_FIELD_NUMBER: _ClassVar[int]
    LAST_ALARM_CODE_FIELD_NUMBER: _ClassVar[int]
    at: _timestamp_pb2.Timestamp
    outdoor_centidegrees: int
    supply_centidegrees: int
    return_centidegrees: int
    calculated_supply_centidegrees: int
    hot_water_top_centidegrees: int
    outdoor_min_centidegrees: int
    outdoor_max_centidegrees: int
    degree_minutes: int
    add_on_heat_watts: int
    space_heating_permille: int
    hot_water_permille: int
    producing_nothing_permille: int
    compressor_running_permille: int
    compressor_blocked_permille: int
    alarms_begun: int
    meter_imported_mwh: int
    last_alarm_code: int
    def __init__(self, at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., outdoor_centidegrees: _Optional[int] = ..., supply_centidegrees: _Optional[int] = ..., return_centidegrees: _Optional[int] = ..., calculated_supply_centidegrees: _Optional[int] = ..., hot_water_top_centidegrees: _Optional[int] = ..., outdoor_min_centidegrees: _Optional[int] = ..., outdoor_max_centidegrees: _Optional[int] = ..., degree_minutes: _Optional[int] = ..., add_on_heat_watts: _Optional[int] = ..., space_heating_permille: _Optional[int] = ..., hot_water_permille: _Optional[int] = ..., producing_nothing_permille: _Optional[int] = ..., compressor_running_permille: _Optional[int] = ..., compressor_blocked_permille: _Optional[int] = ..., alarms_begun: _Optional[int] = ..., meter_imported_mwh: _Optional[int] = ..., last_alarm_code: _Optional[int] = ...) -> None: ...

class PlantHistory(_message.Message):
    __slots__ = ("plant_id", "kept_from", "samples", "resolution", "covered_from", "covered_to")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    KEPT_FROM_FIELD_NUMBER: _ClassVar[int]
    SAMPLES_FIELD_NUMBER: _ClassVar[int]
    RESOLUTION_FIELD_NUMBER: _ClassVar[int]
    COVERED_FROM_FIELD_NUMBER: _ClassVar[int]
    COVERED_TO_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    kept_from: _timestamp_pb2.Timestamp
    samples: _containers.RepeatedCompositeFieldContainer[PlantHistorySample]
    resolution: RoomHistoryResolution
    covered_from: _timestamp_pb2.Timestamp
    covered_to: _timestamp_pb2.Timestamp
    def __init__(self, plant_id: _Optional[str] = ..., kept_from: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., samples: _Optional[_Iterable[_Union[PlantHistorySample, _Mapping]]] = ..., resolution: _Optional[_Union[RoomHistoryResolution, str]] = ..., covered_from: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., covered_to: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class ClimatePeriodMean(_message.Message):
    __slots__ = ("starts_at", "ends_at", "measured_centidegrees", "target_centidegrees", "measured_coverage_permille", "target_coverage_permille", "rooms_measured", "rooms")
    STARTS_AT_FIELD_NUMBER: _ClassVar[int]
    ENDS_AT_FIELD_NUMBER: _ClassVar[int]
    MEASURED_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    TARGET_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    MEASURED_COVERAGE_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    TARGET_COVERAGE_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    ROOMS_MEASURED_FIELD_NUMBER: _ClassVar[int]
    ROOMS_FIELD_NUMBER: _ClassVar[int]
    starts_at: _timestamp_pb2.Timestamp
    ends_at: _timestamp_pb2.Timestamp
    measured_centidegrees: int
    target_centidegrees: int
    measured_coverage_permille: int
    target_coverage_permille: int
    rooms_measured: int
    rooms: int
    def __init__(self, starts_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., ends_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., measured_centidegrees: _Optional[int] = ..., target_centidegrees: _Optional[int] = ..., measured_coverage_permille: _Optional[int] = ..., target_coverage_permille: _Optional[int] = ..., rooms_measured: _Optional[int] = ..., rooms: _Optional[int] = ...) -> None: ...

class ApartmentClimateSummary(_message.Message):
    __slots__ = ("apartment_id", "period", "weighting", "kept_from", "periods")
    APARTMENT_ID_FIELD_NUMBER: _ClassVar[int]
    PERIOD_FIELD_NUMBER: _ClassVar[int]
    WEIGHTING_FIELD_NUMBER: _ClassVar[int]
    KEPT_FROM_FIELD_NUMBER: _ClassVar[int]
    PERIODS_FIELD_NUMBER: _ClassVar[int]
    apartment_id: _identity_pb2.SpaceId
    period: ClimateSummaryPeriod
    weighting: ClimateSummaryWeighting
    kept_from: _timestamp_pb2.Timestamp
    periods: _containers.RepeatedCompositeFieldContainer[ClimatePeriodMean]
    def __init__(self, apartment_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., period: _Optional[_Union[ClimateSummaryPeriod, str]] = ..., weighting: _Optional[_Union[ClimateSummaryWeighting, str]] = ..., kept_from: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., periods: _Optional[_Iterable[_Union[ClimatePeriodMean, _Mapping]]] = ...) -> None: ...
