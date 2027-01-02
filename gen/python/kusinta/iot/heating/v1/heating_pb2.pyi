import datetime

from google.protobuf import timestamp_pb2 as _timestamp_pb2
from kusinta.iot.access.v1 import acl_pb2 as _acl_pb2
from kusinta.iot.access.v1 import roles_pb2 as _roles_pb2
from kusinta.iot.climate.v1 import climate_pb2 as _climate_pb2
from kusinta.iot.device.v1 import cluster_state_pb2 as _cluster_state_pb2
from kusinta.iot.device.v1 import device_pb2 as _device_pb2
from kusinta.iot.identity.v1 import identity_pb2 as _identity_pb2
from kusinta.iot.planning.v1 import planning_pb2 as _planning_pb2
from google.protobuf.internal import containers as _containers
from google.protobuf.internal import enum_type_wrapper as _enum_type_wrapper
from google.protobuf import descriptor as _descriptor
from google.protobuf import message as _message
from collections.abc import Iterable as _Iterable, Mapping as _Mapping
from typing import ClassVar as _ClassVar, Optional as _Optional, Union as _Union

DESCRIPTOR: _descriptor.FileDescriptor

class HeatSourceKind(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_SOURCE_KIND_UNSPECIFIED: _ClassVar[HeatSourceKind]
    HEAT_SOURCE_KIND_EXHAUST_AIR_HEAT_PUMP: _ClassVar[HeatSourceKind]
    HEAT_SOURCE_KIND_GROUND_SOURCE_HEAT_PUMP: _ClassVar[HeatSourceKind]
    HEAT_SOURCE_KIND_AIR_WATER_HEAT_PUMP: _ClassVar[HeatSourceKind]
    HEAT_SOURCE_KIND_DISTRICT_HEATING: _ClassVar[HeatSourceKind]
    HEAT_SOURCE_KIND_ELECTRIC_BOILER: _ClassVar[HeatSourceKind]
    HEAT_SOURCE_KIND_FUEL_BOILER: _ClassVar[HeatSourceKind]

class CircuitMixing(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    CIRCUIT_MIXING_UNSPECIFIED: _ClassVar[CircuitMixing]
    CIRCUIT_MIXING_MIXED: _ClassVar[CircuitMixing]
    CIRCUIT_MIXING_UNMIXED: _ClassVar[CircuitMixing]

class PriceRule(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    PRICE_RULE_UNSPECIFIED: _ClassVar[PriceRule]
    PRICE_RULE_ADD_ON_HEATER_BLOCK: _ClassVar[PriceRule]
    PRICE_RULE_FLOOR_PRE_HEAT: _ClassVar[PriceRule]
    PRICE_RULE_HOT_WATER: _ClassVar[PriceRule]
    PRICE_RULE_FLOOR_TIME_SHARE: _ClassVar[PriceRule]

class PriceRuleMode(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    PRICE_RULE_MODE_UNSPECIFIED: _ClassVar[PriceRuleMode]
    PRICE_RULE_MODE_OFF: _ClassVar[PriceRuleMode]
    PRICE_RULE_MODE_SHADOW: _ClassVar[PriceRuleMode]
    PRICE_RULE_MODE_LIVE: _ClassVar[PriceRuleMode]

class HeatBlockEnd(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_BLOCK_END_UNSPECIFIED: _ClassVar[HeatBlockEnd]
    HEAT_BLOCK_END_PLANNED: _ClassVar[HeatBlockEnd]
    HEAT_BLOCK_END_ROOM_BELOW_BAND: _ClassVar[HeatBlockEnd]
    HEAT_BLOCK_END_HOT_WATER_LOW: _ClassVar[HeatBlockEnd]
    HEAT_BLOCK_END_RELEASED: _ClassVar[HeatBlockEnd]
    HEAT_BLOCK_END_RULE_SWITCHED: _ClassVar[HeatBlockEnd]
    HEAT_BLOCK_END_INTERRUPTED: _ClassVar[HeatBlockEnd]
    HEAT_BLOCK_END_UNSTATED: _ClassVar[HeatBlockEnd]

class ShadowPriceBasis(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    SHADOW_PRICE_BASIS_UNSPECIFIED: _ClassVar[ShadowPriceBasis]
    SHADOW_PRICE_BASIS_SPOT: _ClassVar[ShadowPriceBasis]
    SHADOW_PRICE_BASIS_PAYER: _ClassVar[ShadowPriceBasis]

class EnergyPriceAdderSource(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    ENERGY_PRICE_ADDER_SOURCE_UNSPECIFIED: _ClassVar[EnergyPriceAdderSource]
    ENERGY_PRICE_ADDER_SOURCE_DEFAULT: _ClassVar[EnergyPriceAdderSource]
    ENERGY_PRICE_ADDER_SOURCE_STATED: _ClassVar[EnergyPriceAdderSource]

class HeatCurveLimitReason(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_LIMIT_REASON_UNSPECIFIED: _ClassVar[HeatCurveLimitReason]
    HEAT_CURVE_LIMIT_REASON_HYDRAULIC_BALANCE: _ClassVar[HeatCurveLimitReason]
    HEAT_CURVE_LIMIT_REASON_DEMAND: _ClassVar[HeatCurveLimitReason]

class HeatCurveZoneKind(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_ZONE_KIND_UNSPECIFIED: _ClassVar[HeatCurveZoneKind]
    HEAT_CURVE_ZONE_KIND_RADIATOR: _ClassVar[HeatCurveZoneKind]
    HEAT_CURVE_ZONE_KIND_FLOOR_ZONE: _ClassVar[HeatCurveZoneKind]
    HEAT_CURVE_ZONE_KIND_FLOOR_ZONES_TOGETHER: _ClassVar[HeatCurveZoneKind]

class HeatCurveUpdateMode(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_UPDATE_MODE_UNSPECIFIED: _ClassVar[HeatCurveUpdateMode]
    HEAT_CURVE_UPDATE_MODE_ONGOING: _ClassVar[HeatCurveUpdateMode]
    HEAT_CURVE_UPDATE_MODE_ONCE_PER_SEASON: _ClassVar[HeatCurveUpdateMode]

class HeatingSeasonBasis(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEATING_SEASON_BASIS_UNSPECIFIED: _ClassVar[HeatingSeasonBasis]
    HEATING_SEASON_BASIS_SPACE_HEATING: _ClassVar[HeatingSeasonBasis]
    HEATING_SEASON_BASIS_OUTDOOR_BELOW_STOP: _ClassVar[HeatingSeasonBasis]
    HEATING_SEASON_BASIS_JOINED: _ClassVar[HeatingSeasonBasis]

class HeatCurveHotWaterAddOnFinding(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_UNSPECIFIED: _ClassVar[HeatCurveHotWaterAddOnFinding]
    HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_JOINS_AT_START: _ClassVar[HeatCurveHotWaterAddOnFinding]
    HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_STOP_ABOVE_COMPRESSOR: _ClassVar[HeatCurveHotWaterAddOnFinding]

class HeatCurveAutomaticSavings(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_AUTOMATIC_SAVINGS_UNSPECIFIED: _ClassVar[HeatCurveAutomaticSavings]
    HEAT_CURVE_AUTOMATIC_SAVINGS_ON: _ClassVar[HeatCurveAutomaticSavings]
    HEAT_CURVE_AUTOMATIC_SAVINGS_OFF: _ClassVar[HeatCurveAutomaticSavings]

class HeatCurvePointConfidence(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_POINT_CONFIDENCE_UNSPECIFIED: _ClassVar[HeatCurvePointConfidence]
    HEAT_CURVE_POINT_CONFIDENCE_SEEN: _ClassVar[HeatCurvePointConfidence]
    HEAT_CURVE_POINT_CONFIDENCE_ESTIMATED: _ClassVar[HeatCurvePointConfidence]
    HEAT_CURVE_POINT_CONFIDENCE_FIRM: _ClassVar[HeatCurvePointConfidence]

class HeatCurveNoSuggestionReason(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_NO_SUGGESTION_REASON_UNSPECIFIED: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_TOO_LITTLE_SEEN: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_COLD_END_UNKNOWN: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_ROOMS_SHORT: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_OWN_CURVE_CLOSE: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_SHIFT_UNKNOWN: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_CURVE_UNKNOWN: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_CURVE_CLOSE: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_OFFSET_AT_LIMIT: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_NOTHING_FIRM_YET: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_WAITING_FOR_SEASON_END: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_UPDATE_HELD: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_RAISE_NOT_FIRM_YET: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_LOWER_CURVE_WAS_TOO_LOW: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_ROOM_WITHOUT_SENSOR: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_SLOPE_TOO_FLAT: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_ROOM_NOT_HEARD: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_CAUSE_NOT_GIVEN: _ClassVar[HeatCurveNoSuggestionReason]
    HEAT_CURVE_NO_SUGGESTION_REASON_SET_BACK_TOO_OFTEN: _ClassVar[HeatCurveNoSuggestionReason]

class HeatCurveRoomsShortCause(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_ROOMS_SHORT_CAUSE_UNSPECIFIED: _ClassVar[HeatCurveRoomsShortCause]
    HEAT_CURVE_ROOMS_SHORT_CAUSE_HEAT_SOURCE_BELOW_CURVE: _ClassVar[HeatCurveRoomsShortCause]
    HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_DID_NOT_HELP: _ClassVar[HeatCurveRoomsShortCause]
    HEAT_CURVE_ROOMS_SHORT_CAUSE_MIXING_VALVE_BELOW_SUPPLY: _ClassVar[HeatCurveRoomsShortCause]
    HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_NOT_POSSIBLE: _ClassVar[HeatCurveRoomsShortCause]
    HEAT_CURVE_ROOMS_SHORT_CAUSE_EMITTERS_AT_HIGHEST: _ClassVar[HeatCurveRoomsShortCause]
    HEAT_CURVE_ROOMS_SHORT_CAUSE_CURVE_NOT_READ: _ClassVar[HeatCurveRoomsShortCause]
    HEAT_CURVE_ROOMS_SHORT_CAUSE_ONE_ROOM_SHORT: _ClassVar[HeatCurveRoomsShortCause]
    HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_NOT_STATED: _ClassVar[HeatCurveRoomsShortCause]
    HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_TO_STATE_AGAIN: _ClassVar[HeatCurveRoomsShortCause]
    HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_EXCEEDED: _ClassVar[HeatCurveRoomsShortCause]
    HEAT_CURVE_ROOMS_SHORT_CAUSE_HEAT_SOURCE_AT_HIGHEST: _ClassVar[HeatCurveRoomsShortCause]
    HEAT_CURVE_ROOMS_SHORT_CAUSE_SOME_ROOMS_SHORT: _ClassVar[HeatCurveRoomsShortCause]

class HeatCurveSuggestionKind(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_SUGGESTION_KIND_UNSPECIFIED: _ClassVar[HeatCurveSuggestionKind]
    HEAT_CURVE_SUGGESTION_KIND_CURVE: _ClassVar[HeatCurveSuggestionKind]
    HEAT_CURVE_SUGGESTION_KIND_SHIFT: _ClassVar[HeatCurveSuggestionKind]

class HeatCurveHistoryOutcome(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_HISTORY_OUTCOME_UNSPECIFIED: _ClassVar[HeatCurveHistoryOutcome]
    HEAT_CURVE_HISTORY_OUTCOME_APPLIED: _ClassVar[HeatCurveHistoryOutcome]
    HEAT_CURVE_HISTORY_OUTCOME_REVERTED: _ClassVar[HeatCurveHistoryOutcome]
    HEAT_CURVE_HISTORY_OUTCOME_DECLINED: _ClassVar[HeatCurveHistoryOutcome]
    HEAT_CURVE_HISTORY_OUTCOME_SUPERSEDED: _ClassVar[HeatCurveHistoryOutcome]

class HeatCurveApplyMode(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_APPLY_MODE_UNSPECIFIED: _ClassVar[HeatCurveApplyMode]
    HEAT_CURVE_APPLY_MODE_WRITTEN: _ClassVar[HeatCurveApplyMode]
    HEAT_CURVE_APPLY_MODE_BY_HAND: _ClassVar[HeatCurveApplyMode]
    HEAT_CURVE_APPLY_MODE_GATEWAY: _ClassVar[HeatCurveApplyMode]

class HeatCurveVerification(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_VERIFICATION_UNSPECIFIED: _ClassVar[HeatCurveVerification]
    HEAT_CURVE_VERIFICATION_PENDING: _ClassVar[HeatCurveVerification]
    HEAT_CURVE_VERIFICATION_VERIFIED: _ClassVar[HeatCurveVerification]
    HEAT_CURVE_VERIFICATION_MISMATCH: _ClassVar[HeatCurveVerification]
    HEAT_CURVE_VERIFICATION_UNVERIFIABLE: _ClassVar[HeatCurveVerification]

class HeatCurveVerifiedBy(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_VERIFIED_BY_UNSPECIFIED: _ClassVar[HeatCurveVerifiedBy]
    HEAT_CURVE_VERIFIED_BY_READ_BACK: _ClassVar[HeatCurveVerifiedBy]
    HEAT_CURVE_VERIFIED_BY_MEASURED_SUPPLY: _ClassVar[HeatCurveVerifiedBy]
    HEAT_CURVE_VERIFIED_BY_CALCULATED_SUPPLY: _ClassVar[HeatCurveVerifiedBy]

class HeatCurveMismatchKind(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_MISMATCH_KIND_UNSPECIFIED: _ClassVar[HeatCurveMismatchKind]
    HEAT_CURVE_MISMATCH_KIND_SHIFT_NOT_ZERO: _ClassVar[HeatCurveMismatchKind]
    HEAT_CURVE_MISMATCH_KIND_OWN_CURVE_NOT_IN_FORCE: _ClassVar[HeatCurveMismatchKind]
    HEAT_CURVE_MISMATCH_KIND_POINT: _ClassVar[HeatCurveMismatchKind]
    HEAT_CURVE_MISMATCH_KIND_SHIFT: _ClassVar[HeatCurveMismatchKind]
    HEAT_CURVE_MISMATCH_KIND_SUPPLY: _ClassVar[HeatCurveMismatchKind]
    HEAT_CURVE_MISMATCH_KIND_BEND_NOT_NEUTRAL: _ClassVar[HeatCurveMismatchKind]
    HEAT_CURVE_MISMATCH_KIND_NUMBERED_CURVE: _ClassVar[HeatCurveMismatchKind]

class HeatCurveConfirmBy(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_CURVE_CONFIRM_BY_UNSPECIFIED: _ClassVar[HeatCurveConfirmBy]
    HEAT_CURVE_CONFIRM_BY_READ_BACK: _ClassVar[HeatCurveConfirmBy]
    HEAT_CURVE_CONFIRM_BY_SUPPLY: _ClassVar[HeatCurveConfirmBy]
    HEAT_CURVE_CONFIRM_BY_NONE: _ClassVar[HeatCurveConfirmBy]

class ElectricityResolution(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    ELECTRICITY_RESOLUTION_UNSPECIFIED: _ClassVar[ElectricityResolution]
    ELECTRICITY_RESOLUTION_RAW: _ClassVar[ElectricityResolution]
    ELECTRICITY_RESOLUTION_QUARTER_HOUR: _ClassVar[ElectricityResolution]
    ELECTRICITY_RESOLUTION_HOUR: _ClassVar[ElectricityResolution]
    ELECTRICITY_RESOLUTION_DAY: _ClassVar[ElectricityResolution]

class HeatSourceHolidayAnswer(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HEAT_SOURCE_HOLIDAY_ANSWER_UNSPECIFIED: _ClassVar[HeatSourceHolidayAnswer]
    HEAT_SOURCE_HOLIDAY_ANSWER_YES: _ClassVar[HeatSourceHolidayAnswer]
    HEAT_SOURCE_HOLIDAY_ANSWER_NO: _ClassVar[HeatSourceHolidayAnswer]

class HotWaterPlanOutcome(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HOT_WATER_PLAN_OUTCOME_UNSPECIFIED: _ClassVar[HotWaterPlanOutcome]
    HOT_WATER_PLAN_OUTCOME_PLANNED: _ClassVar[HotWaterPlanOutcome]
    HOT_WATER_PLAN_OUTCOME_COMPRESSOR_FIRST: _ClassVar[HotWaterPlanOutcome]
    HOT_WATER_PLAN_OUTCOME_NO_TANK_READING: _ClassVar[HotWaterPlanOutcome]
    HOT_WATER_PLAN_OUTCOME_NO_PLAN: _ClassVar[HotWaterPlanOutcome]
    HOT_WATER_PLAN_OUTCOME_NO_BLOCK_CAP: _ClassVar[HotWaterPlanOutcome]

class HotWaterBusyTimesWithheld(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HOT_WATER_BUSY_TIMES_WITHHELD_UNSPECIFIED: _ClassVar[HotWaterBusyTimesWithheld]
    HOT_WATER_BUSY_TIMES_WITHHELD_LEARNING: _ClassVar[HotWaterBusyTimesWithheld]
    HOT_WATER_BUSY_TIMES_WITHHELD_TOO_FEW_HOMES: _ClassVar[HotWaterBusyTimesWithheld]
HEAT_SOURCE_KIND_UNSPECIFIED: HeatSourceKind
HEAT_SOURCE_KIND_EXHAUST_AIR_HEAT_PUMP: HeatSourceKind
HEAT_SOURCE_KIND_GROUND_SOURCE_HEAT_PUMP: HeatSourceKind
HEAT_SOURCE_KIND_AIR_WATER_HEAT_PUMP: HeatSourceKind
HEAT_SOURCE_KIND_DISTRICT_HEATING: HeatSourceKind
HEAT_SOURCE_KIND_ELECTRIC_BOILER: HeatSourceKind
HEAT_SOURCE_KIND_FUEL_BOILER: HeatSourceKind
CIRCUIT_MIXING_UNSPECIFIED: CircuitMixing
CIRCUIT_MIXING_MIXED: CircuitMixing
CIRCUIT_MIXING_UNMIXED: CircuitMixing
PRICE_RULE_UNSPECIFIED: PriceRule
PRICE_RULE_ADD_ON_HEATER_BLOCK: PriceRule
PRICE_RULE_FLOOR_PRE_HEAT: PriceRule
PRICE_RULE_HOT_WATER: PriceRule
PRICE_RULE_FLOOR_TIME_SHARE: PriceRule
PRICE_RULE_MODE_UNSPECIFIED: PriceRuleMode
PRICE_RULE_MODE_OFF: PriceRuleMode
PRICE_RULE_MODE_SHADOW: PriceRuleMode
PRICE_RULE_MODE_LIVE: PriceRuleMode
HEAT_BLOCK_END_UNSPECIFIED: HeatBlockEnd
HEAT_BLOCK_END_PLANNED: HeatBlockEnd
HEAT_BLOCK_END_ROOM_BELOW_BAND: HeatBlockEnd
HEAT_BLOCK_END_HOT_WATER_LOW: HeatBlockEnd
HEAT_BLOCK_END_RELEASED: HeatBlockEnd
HEAT_BLOCK_END_RULE_SWITCHED: HeatBlockEnd
HEAT_BLOCK_END_INTERRUPTED: HeatBlockEnd
HEAT_BLOCK_END_UNSTATED: HeatBlockEnd
SHADOW_PRICE_BASIS_UNSPECIFIED: ShadowPriceBasis
SHADOW_PRICE_BASIS_SPOT: ShadowPriceBasis
SHADOW_PRICE_BASIS_PAYER: ShadowPriceBasis
ENERGY_PRICE_ADDER_SOURCE_UNSPECIFIED: EnergyPriceAdderSource
ENERGY_PRICE_ADDER_SOURCE_DEFAULT: EnergyPriceAdderSource
ENERGY_PRICE_ADDER_SOURCE_STATED: EnergyPriceAdderSource
HEAT_CURVE_LIMIT_REASON_UNSPECIFIED: HeatCurveLimitReason
HEAT_CURVE_LIMIT_REASON_HYDRAULIC_BALANCE: HeatCurveLimitReason
HEAT_CURVE_LIMIT_REASON_DEMAND: HeatCurveLimitReason
HEAT_CURVE_ZONE_KIND_UNSPECIFIED: HeatCurveZoneKind
HEAT_CURVE_ZONE_KIND_RADIATOR: HeatCurveZoneKind
HEAT_CURVE_ZONE_KIND_FLOOR_ZONE: HeatCurveZoneKind
HEAT_CURVE_ZONE_KIND_FLOOR_ZONES_TOGETHER: HeatCurveZoneKind
HEAT_CURVE_UPDATE_MODE_UNSPECIFIED: HeatCurveUpdateMode
HEAT_CURVE_UPDATE_MODE_ONGOING: HeatCurveUpdateMode
HEAT_CURVE_UPDATE_MODE_ONCE_PER_SEASON: HeatCurveUpdateMode
HEATING_SEASON_BASIS_UNSPECIFIED: HeatingSeasonBasis
HEATING_SEASON_BASIS_SPACE_HEATING: HeatingSeasonBasis
HEATING_SEASON_BASIS_OUTDOOR_BELOW_STOP: HeatingSeasonBasis
HEATING_SEASON_BASIS_JOINED: HeatingSeasonBasis
HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_UNSPECIFIED: HeatCurveHotWaterAddOnFinding
HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_JOINS_AT_START: HeatCurveHotWaterAddOnFinding
HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_STOP_ABOVE_COMPRESSOR: HeatCurveHotWaterAddOnFinding
HEAT_CURVE_AUTOMATIC_SAVINGS_UNSPECIFIED: HeatCurveAutomaticSavings
HEAT_CURVE_AUTOMATIC_SAVINGS_ON: HeatCurveAutomaticSavings
HEAT_CURVE_AUTOMATIC_SAVINGS_OFF: HeatCurveAutomaticSavings
HEAT_CURVE_POINT_CONFIDENCE_UNSPECIFIED: HeatCurvePointConfidence
HEAT_CURVE_POINT_CONFIDENCE_SEEN: HeatCurvePointConfidence
HEAT_CURVE_POINT_CONFIDENCE_ESTIMATED: HeatCurvePointConfidence
HEAT_CURVE_POINT_CONFIDENCE_FIRM: HeatCurvePointConfidence
HEAT_CURVE_NO_SUGGESTION_REASON_UNSPECIFIED: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_TOO_LITTLE_SEEN: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_COLD_END_UNKNOWN: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_ROOMS_SHORT: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_OWN_CURVE_CLOSE: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_SHIFT_UNKNOWN: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_CURVE_UNKNOWN: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_CURVE_CLOSE: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_OFFSET_AT_LIMIT: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_NOTHING_FIRM_YET: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_WAITING_FOR_SEASON_END: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_UPDATE_HELD: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_RAISE_NOT_FIRM_YET: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_LOWER_CURVE_WAS_TOO_LOW: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_ROOM_WITHOUT_SENSOR: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_SLOPE_TOO_FLAT: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_ROOM_NOT_HEARD: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_CAUSE_NOT_GIVEN: HeatCurveNoSuggestionReason
HEAT_CURVE_NO_SUGGESTION_REASON_SET_BACK_TOO_OFTEN: HeatCurveNoSuggestionReason
HEAT_CURVE_ROOMS_SHORT_CAUSE_UNSPECIFIED: HeatCurveRoomsShortCause
HEAT_CURVE_ROOMS_SHORT_CAUSE_HEAT_SOURCE_BELOW_CURVE: HeatCurveRoomsShortCause
HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_DID_NOT_HELP: HeatCurveRoomsShortCause
HEAT_CURVE_ROOMS_SHORT_CAUSE_MIXING_VALVE_BELOW_SUPPLY: HeatCurveRoomsShortCause
HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_NOT_POSSIBLE: HeatCurveRoomsShortCause
HEAT_CURVE_ROOMS_SHORT_CAUSE_EMITTERS_AT_HIGHEST: HeatCurveRoomsShortCause
HEAT_CURVE_ROOMS_SHORT_CAUSE_CURVE_NOT_READ: HeatCurveRoomsShortCause
HEAT_CURVE_ROOMS_SHORT_CAUSE_ONE_ROOM_SHORT: HeatCurveRoomsShortCause
HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_NOT_STATED: HeatCurveRoomsShortCause
HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_TO_STATE_AGAIN: HeatCurveRoomsShortCause
HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_EXCEEDED: HeatCurveRoomsShortCause
HEAT_CURVE_ROOMS_SHORT_CAUSE_HEAT_SOURCE_AT_HIGHEST: HeatCurveRoomsShortCause
HEAT_CURVE_ROOMS_SHORT_CAUSE_SOME_ROOMS_SHORT: HeatCurveRoomsShortCause
HEAT_CURVE_SUGGESTION_KIND_UNSPECIFIED: HeatCurveSuggestionKind
HEAT_CURVE_SUGGESTION_KIND_CURVE: HeatCurveSuggestionKind
HEAT_CURVE_SUGGESTION_KIND_SHIFT: HeatCurveSuggestionKind
HEAT_CURVE_HISTORY_OUTCOME_UNSPECIFIED: HeatCurveHistoryOutcome
HEAT_CURVE_HISTORY_OUTCOME_APPLIED: HeatCurveHistoryOutcome
HEAT_CURVE_HISTORY_OUTCOME_REVERTED: HeatCurveHistoryOutcome
HEAT_CURVE_HISTORY_OUTCOME_DECLINED: HeatCurveHistoryOutcome
HEAT_CURVE_HISTORY_OUTCOME_SUPERSEDED: HeatCurveHistoryOutcome
HEAT_CURVE_APPLY_MODE_UNSPECIFIED: HeatCurveApplyMode
HEAT_CURVE_APPLY_MODE_WRITTEN: HeatCurveApplyMode
HEAT_CURVE_APPLY_MODE_BY_HAND: HeatCurveApplyMode
HEAT_CURVE_APPLY_MODE_GATEWAY: HeatCurveApplyMode
HEAT_CURVE_VERIFICATION_UNSPECIFIED: HeatCurveVerification
HEAT_CURVE_VERIFICATION_PENDING: HeatCurveVerification
HEAT_CURVE_VERIFICATION_VERIFIED: HeatCurveVerification
HEAT_CURVE_VERIFICATION_MISMATCH: HeatCurveVerification
HEAT_CURVE_VERIFICATION_UNVERIFIABLE: HeatCurveVerification
HEAT_CURVE_VERIFIED_BY_UNSPECIFIED: HeatCurveVerifiedBy
HEAT_CURVE_VERIFIED_BY_READ_BACK: HeatCurveVerifiedBy
HEAT_CURVE_VERIFIED_BY_MEASURED_SUPPLY: HeatCurveVerifiedBy
HEAT_CURVE_VERIFIED_BY_CALCULATED_SUPPLY: HeatCurveVerifiedBy
HEAT_CURVE_MISMATCH_KIND_UNSPECIFIED: HeatCurveMismatchKind
HEAT_CURVE_MISMATCH_KIND_SHIFT_NOT_ZERO: HeatCurveMismatchKind
HEAT_CURVE_MISMATCH_KIND_OWN_CURVE_NOT_IN_FORCE: HeatCurveMismatchKind
HEAT_CURVE_MISMATCH_KIND_POINT: HeatCurveMismatchKind
HEAT_CURVE_MISMATCH_KIND_SHIFT: HeatCurveMismatchKind
HEAT_CURVE_MISMATCH_KIND_SUPPLY: HeatCurveMismatchKind
HEAT_CURVE_MISMATCH_KIND_BEND_NOT_NEUTRAL: HeatCurveMismatchKind
HEAT_CURVE_MISMATCH_KIND_NUMBERED_CURVE: HeatCurveMismatchKind
HEAT_CURVE_CONFIRM_BY_UNSPECIFIED: HeatCurveConfirmBy
HEAT_CURVE_CONFIRM_BY_READ_BACK: HeatCurveConfirmBy
HEAT_CURVE_CONFIRM_BY_SUPPLY: HeatCurveConfirmBy
HEAT_CURVE_CONFIRM_BY_NONE: HeatCurveConfirmBy
ELECTRICITY_RESOLUTION_UNSPECIFIED: ElectricityResolution
ELECTRICITY_RESOLUTION_RAW: ElectricityResolution
ELECTRICITY_RESOLUTION_QUARTER_HOUR: ElectricityResolution
ELECTRICITY_RESOLUTION_HOUR: ElectricityResolution
ELECTRICITY_RESOLUTION_DAY: ElectricityResolution
HEAT_SOURCE_HOLIDAY_ANSWER_UNSPECIFIED: HeatSourceHolidayAnswer
HEAT_SOURCE_HOLIDAY_ANSWER_YES: HeatSourceHolidayAnswer
HEAT_SOURCE_HOLIDAY_ANSWER_NO: HeatSourceHolidayAnswer
HOT_WATER_PLAN_OUTCOME_UNSPECIFIED: HotWaterPlanOutcome
HOT_WATER_PLAN_OUTCOME_PLANNED: HotWaterPlanOutcome
HOT_WATER_PLAN_OUTCOME_COMPRESSOR_FIRST: HotWaterPlanOutcome
HOT_WATER_PLAN_OUTCOME_NO_TANK_READING: HotWaterPlanOutcome
HOT_WATER_PLAN_OUTCOME_NO_PLAN: HotWaterPlanOutcome
HOT_WATER_PLAN_OUTCOME_NO_BLOCK_CAP: HotWaterPlanOutcome
HOT_WATER_BUSY_TIMES_WITHHELD_UNSPECIFIED: HotWaterBusyTimesWithheld
HOT_WATER_BUSY_TIMES_WITHHELD_LEARNING: HotWaterBusyTimesWithheld
HOT_WATER_BUSY_TIMES_WITHHELD_TOO_FEW_HOMES: HotWaterBusyTimesWithheld

class DeviceAttribute(_message.Message):
    __slots__ = ("device_id", "attribute")
    DEVICE_ID_FIELD_NUMBER: _ClassVar[int]
    ATTRIBUTE_FIELD_NUMBER: _ClassVar[int]
    device_id: _identity_pb2.DeviceId
    attribute: _acl_pb2.AttributeRef
    def __init__(self, device_id: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., attribute: _Optional[_Union[_acl_pb2.AttributeRef, _Mapping]] = ...) -> None: ...

class ContactBinding(_message.Message):
    __slots__ = ("output", "closed_value")
    OUTPUT_FIELD_NUMBER: _ClassVar[int]
    CLOSED_VALUE_FIELD_NUMBER: _ClassVar[int]
    output: DeviceAttribute
    closed_value: _cluster_state_pb2.AttributeValue
    def __init__(self, output: _Optional[_Union[DeviceAttribute, _Mapping]] = ..., closed_value: _Optional[_Union[_cluster_state_pb2.AttributeValue, _Mapping]] = ...) -> None: ...

class HeatingPlant(_message.Message):
    __slots__ = ("plant_id", "space_id", "name", "source", "readings_device_id", "heat_pump", "meter", "revision", "price_rules", "price_rules_revision")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    NAME_FIELD_NUMBER: _ClassVar[int]
    SOURCE_FIELD_NUMBER: _ClassVar[int]
    READINGS_DEVICE_ID_FIELD_NUMBER: _ClassVar[int]
    HEAT_PUMP_FIELD_NUMBER: _ClassVar[int]
    METER_FIELD_NUMBER: _ClassVar[int]
    REVISION_FIELD_NUMBER: _ClassVar[int]
    PRICE_RULES_FIELD_NUMBER: _ClassVar[int]
    PRICE_RULES_REVISION_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    space_id: _identity_pb2.SpaceId
    name: str
    source: HeatSourceKind
    readings_device_id: _identity_pb2.DeviceId
    heat_pump: HeatPumpControl
    meter: DeviceAttribute
    revision: int
    price_rules: _containers.RepeatedCompositeFieldContainer[PriceRuleChange]
    price_rules_revision: int
    def __init__(self, plant_id: _Optional[str] = ..., space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., name: _Optional[str] = ..., source: _Optional[_Union[HeatSourceKind, str]] = ..., readings_device_id: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., heat_pump: _Optional[_Union[HeatPumpControl, _Mapping]] = ..., meter: _Optional[_Union[DeviceAttribute, _Mapping]] = ..., revision: _Optional[int] = ..., price_rules: _Optional[_Iterable[_Union[PriceRuleChange, _Mapping]]] = ..., price_rules_revision: _Optional[int] = ...) -> None: ...

class HeatPumpControl(_message.Message):
    __slots__ = ("sg_ready_block", "sg_ready_boost", "add_on_heater_block", "hot_water_block", "curve_adjustment")
    SG_READY_BLOCK_FIELD_NUMBER: _ClassVar[int]
    SG_READY_BOOST_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_HEATER_BLOCK_FIELD_NUMBER: _ClassVar[int]
    HOT_WATER_BLOCK_FIELD_NUMBER: _ClassVar[int]
    CURVE_ADJUSTMENT_FIELD_NUMBER: _ClassVar[int]
    sg_ready_block: ContactBinding
    sg_ready_boost: ContactBinding
    add_on_heater_block: ContactBinding
    hot_water_block: ContactBinding
    curve_adjustment: ContactBinding
    def __init__(self, sg_ready_block: _Optional[_Union[ContactBinding, _Mapping]] = ..., sg_ready_boost: _Optional[_Union[ContactBinding, _Mapping]] = ..., add_on_heater_block: _Optional[_Union[ContactBinding, _Mapping]] = ..., hot_water_block: _Optional[_Union[ContactBinding, _Mapping]] = ..., curve_adjustment: _Optional[_Union[ContactBinding, _Mapping]] = ...) -> None: ...

class HeatingCircuit(_message.Message):
    __slots__ = ("circuit_id", "plant_id", "name", "radiator", "floor", "revision")
    CIRCUIT_ID_FIELD_NUMBER: _ClassVar[int]
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    NAME_FIELD_NUMBER: _ClassVar[int]
    RADIATOR_FIELD_NUMBER: _ClassVar[int]
    FLOOR_FIELD_NUMBER: _ClassVar[int]
    REVISION_FIELD_NUMBER: _ClassVar[int]
    circuit_id: str
    plant_id: str
    name: str
    radiator: RadiatorCircuit
    floor: FloorCircuit
    revision: int
    def __init__(self, circuit_id: _Optional[str] = ..., plant_id: _Optional[str] = ..., name: _Optional[str] = ..., radiator: _Optional[_Union[RadiatorCircuit, _Mapping]] = ..., floor: _Optional[_Union[FloorCircuit, _Mapping]] = ..., revision: _Optional[int] = ...) -> None: ...

class RadiatorCircuit(_message.Message):
    __slots__ = ("mixing", "supply_probe")
    MIXING_FIELD_NUMBER: _ClassVar[int]
    SUPPLY_PROBE_FIELD_NUMBER: _ClassVar[int]
    mixing: CircuitMixing
    supply_probe: DeviceAttribute
    def __init__(self, mixing: _Optional[_Union[CircuitMixing, str]] = ..., supply_probe: _Optional[_Union[DeviceAttribute, _Mapping]] = ...) -> None: ...

class FloorCircuit(_message.Message):
    __slots__ = ("mixing_valve", "mixing", "supply_cap_centidegrees", "supply_probe", "return_probe")
    MIXING_VALVE_FIELD_NUMBER: _ClassVar[int]
    MIXING_FIELD_NUMBER: _ClassVar[int]
    SUPPLY_CAP_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    SUPPLY_PROBE_FIELD_NUMBER: _ClassVar[int]
    RETURN_PROBE_FIELD_NUMBER: _ClassVar[int]
    mixing_valve: bool
    mixing: CircuitMixing
    supply_cap_centidegrees: int
    supply_probe: DeviceAttribute
    return_probe: DeviceAttribute
    def __init__(self, mixing_valve: _Optional[bool] = ..., mixing: _Optional[_Union[CircuitMixing, str]] = ..., supply_cap_centidegrees: _Optional[int] = ..., supply_probe: _Optional[_Union[DeviceAttribute, _Mapping]] = ..., return_probe: _Optional[_Union[DeviceAttribute, _Mapping]] = ...) -> None: ...

class FloorZone(_message.Message):
    __slots__ = ("zone_id", "circuit_id", "name", "output", "rooms", "control_room_id", "revision", "uncontrolled_since", "uncontrolled_by", "control_room_choices")
    ZONE_ID_FIELD_NUMBER: _ClassVar[int]
    CIRCUIT_ID_FIELD_NUMBER: _ClassVar[int]
    NAME_FIELD_NUMBER: _ClassVar[int]
    OUTPUT_FIELD_NUMBER: _ClassVar[int]
    ROOMS_FIELD_NUMBER: _ClassVar[int]
    CONTROL_ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    REVISION_FIELD_NUMBER: _ClassVar[int]
    UNCONTROLLED_SINCE_FIELD_NUMBER: _ClassVar[int]
    UNCONTROLLED_BY_FIELD_NUMBER: _ClassVar[int]
    CONTROL_ROOM_CHOICES_FIELD_NUMBER: _ClassVar[int]
    zone_id: str
    circuit_id: str
    name: str
    output: ContactBinding
    rooms: _containers.RepeatedCompositeFieldContainer[FloorZoneRoom]
    control_room_id: _identity_pb2.SpaceId
    revision: int
    uncontrolled_since: _timestamp_pb2.Timestamp
    uncontrolled_by: _identity_pb2.UserId
    control_room_choices: _containers.RepeatedCompositeFieldContainer[_identity_pb2.SpaceId]
    def __init__(self, zone_id: _Optional[str] = ..., circuit_id: _Optional[str] = ..., name: _Optional[str] = ..., output: _Optional[_Union[ContactBinding, _Mapping]] = ..., rooms: _Optional[_Iterable[_Union[FloorZoneRoom, _Mapping]]] = ..., control_room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., revision: _Optional[int] = ..., uncontrolled_since: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., uncontrolled_by: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ..., control_room_choices: _Optional[_Iterable[_Union[_identity_pb2.SpaceId, _Mapping]]] = ...) -> None: ...

class FloorZoneRoom(_message.Message):
    __slots__ = ("room_id", "area_share_permille")
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    AREA_SHARE_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    room_id: _identity_pb2.SpaceId
    area_share_permille: int
    def __init__(self, room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., area_share_permille: _Optional[int] = ...) -> None: ...

class ComfortLoad(_message.Message):
    __slots__ = ("comfort_load_id", "room_id", "name", "output", "windows", "revision", "windows_revision", "windows_withheld")
    COMFORT_LOAD_ID_FIELD_NUMBER: _ClassVar[int]
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    NAME_FIELD_NUMBER: _ClassVar[int]
    OUTPUT_FIELD_NUMBER: _ClassVar[int]
    WINDOWS_FIELD_NUMBER: _ClassVar[int]
    REVISION_FIELD_NUMBER: _ClassVar[int]
    WINDOWS_REVISION_FIELD_NUMBER: _ClassVar[int]
    WINDOWS_WITHHELD_FIELD_NUMBER: _ClassVar[int]
    comfort_load_id: str
    room_id: _identity_pb2.SpaceId
    name: str
    output: ContactBinding
    windows: _containers.RepeatedCompositeFieldContainer[ComfortWindow]
    revision: int
    windows_revision: int
    windows_withheld: bool
    def __init__(self, comfort_load_id: _Optional[str] = ..., room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., name: _Optional[str] = ..., output: _Optional[_Union[ContactBinding, _Mapping]] = ..., windows: _Optional[_Iterable[_Union[ComfortWindow, _Mapping]]] = ..., revision: _Optional[int] = ..., windows_revision: _Optional[int] = ..., windows_withheld: _Optional[bool] = ...) -> None: ...

class ComfortWindow(_message.Message):
    __slots__ = ("weekdays", "start_minute", "end_minute")
    WEEKDAYS_FIELD_NUMBER: _ClassVar[int]
    START_MINUTE_FIELD_NUMBER: _ClassVar[int]
    END_MINUTE_FIELD_NUMBER: _ClassVar[int]
    weekdays: int
    start_minute: int
    end_minute: int
    def __init__(self, weekdays: _Optional[int] = ..., start_minute: _Optional[int] = ..., end_minute: _Optional[int] = ...) -> None: ...

class ElectricityMeter(_message.Message):
    __slots__ = ("meter_id", "space_id", "device_id", "endpoint_id", "phase_endpoint_ids", "revision", "includes_homes")
    METER_ID_FIELD_NUMBER: _ClassVar[int]
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    DEVICE_ID_FIELD_NUMBER: _ClassVar[int]
    ENDPOINT_ID_FIELD_NUMBER: _ClassVar[int]
    PHASE_ENDPOINT_IDS_FIELD_NUMBER: _ClassVar[int]
    REVISION_FIELD_NUMBER: _ClassVar[int]
    INCLUDES_HOMES_FIELD_NUMBER: _ClassVar[int]
    meter_id: str
    space_id: _identity_pb2.SpaceId
    device_id: _identity_pb2.DeviceId
    endpoint_id: int
    phase_endpoint_ids: _containers.RepeatedScalarFieldContainer[int]
    revision: int
    includes_homes: bool
    def __init__(self, meter_id: _Optional[str] = ..., space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., device_id: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., endpoint_id: _Optional[int] = ..., phase_endpoint_ids: _Optional[_Iterable[int]] = ..., revision: _Optional[int] = ..., includes_homes: _Optional[bool] = ...) -> None: ...

class HeatingLayout(_message.Message):
    __slots__ = ("plants", "circuits", "floor_zones", "comfort_loads", "electricity_meters")
    PLANTS_FIELD_NUMBER: _ClassVar[int]
    CIRCUITS_FIELD_NUMBER: _ClassVar[int]
    FLOOR_ZONES_FIELD_NUMBER: _ClassVar[int]
    COMFORT_LOADS_FIELD_NUMBER: _ClassVar[int]
    ELECTRICITY_METERS_FIELD_NUMBER: _ClassVar[int]
    plants: _containers.RepeatedCompositeFieldContainer[HeatingPlant]
    circuits: _containers.RepeatedCompositeFieldContainer[HeatingCircuit]
    floor_zones: _containers.RepeatedCompositeFieldContainer[FloorZone]
    comfort_loads: _containers.RepeatedCompositeFieldContainer[ComfortLoad]
    electricity_meters: _containers.RepeatedCompositeFieldContainer[ElectricityMeter]
    def __init__(self, plants: _Optional[_Iterable[_Union[HeatingPlant, _Mapping]]] = ..., circuits: _Optional[_Iterable[_Union[HeatingCircuit, _Mapping]]] = ..., floor_zones: _Optional[_Iterable[_Union[FloorZone, _Mapping]]] = ..., comfort_loads: _Optional[_Iterable[_Union[ComfortLoad, _Mapping]]] = ..., electricity_meters: _Optional[_Iterable[_Union[ElectricityMeter, _Mapping]]] = ...) -> None: ...

class HeatingLayoutChanged(_message.Message):
    __slots__ = ("root_space_id", "layout")
    ROOT_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    LAYOUT_FIELD_NUMBER: _ClassVar[int]
    root_space_id: str
    layout: HeatingLayout
    def __init__(self, root_space_id: _Optional[str] = ..., layout: _Optional[_Union[HeatingLayout, _Mapping]] = ...) -> None: ...

class HeatingRecord(_message.Message):
    __slots__ = ("plant", "circuit", "floor_zone", "comfort_load", "electricity_meter")
    PLANT_FIELD_NUMBER: _ClassVar[int]
    CIRCUIT_FIELD_NUMBER: _ClassVar[int]
    FLOOR_ZONE_FIELD_NUMBER: _ClassVar[int]
    COMFORT_LOAD_FIELD_NUMBER: _ClassVar[int]
    ELECTRICITY_METER_FIELD_NUMBER: _ClassVar[int]
    plant: HeatingPlant
    circuit: HeatingCircuit
    floor_zone: FloorZone
    comfort_load: ComfortLoad
    electricity_meter: ElectricityMeter
    def __init__(self, plant: _Optional[_Union[HeatingPlant, _Mapping]] = ..., circuit: _Optional[_Union[HeatingCircuit, _Mapping]] = ..., floor_zone: _Optional[_Union[FloorZone, _Mapping]] = ..., comfort_load: _Optional[_Union[ComfortLoad, _Mapping]] = ..., electricity_meter: _Optional[_Union[ElectricityMeter, _Mapping]] = ...) -> None: ...

class PriceRuleChange(_message.Message):
    __slots__ = ("rule", "mode", "previous_mode", "at", "set_by_role", "set_by")
    RULE_FIELD_NUMBER: _ClassVar[int]
    MODE_FIELD_NUMBER: _ClassVar[int]
    PREVIOUS_MODE_FIELD_NUMBER: _ClassVar[int]
    AT_FIELD_NUMBER: _ClassVar[int]
    SET_BY_ROLE_FIELD_NUMBER: _ClassVar[int]
    SET_BY_FIELD_NUMBER: _ClassVar[int]
    rule: PriceRule
    mode: PriceRuleMode
    previous_mode: PriceRuleMode
    at: _timestamp_pb2.Timestamp
    set_by_role: _roles_pb2.Role
    set_by: _identity_pb2.UserId
    def __init__(self, rule: _Optional[_Union[PriceRule, str]] = ..., mode: _Optional[_Union[PriceRuleMode, str]] = ..., previous_mode: _Optional[_Union[PriceRuleMode, str]] = ..., at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., set_by_role: _Optional[_Union[_roles_pb2.Role, str]] = ..., set_by: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ...) -> None: ...

class HeatBlock(_message.Message):
    __slots__ = ("block_id", "rule", "mode", "reason", "started_at", "planned_end_at", "ended_at", "end", "add_on_heater")
    BLOCK_ID_FIELD_NUMBER: _ClassVar[int]
    RULE_FIELD_NUMBER: _ClassVar[int]
    MODE_FIELD_NUMBER: _ClassVar[int]
    REASON_FIELD_NUMBER: _ClassVar[int]
    STARTED_AT_FIELD_NUMBER: _ClassVar[int]
    PLANNED_END_AT_FIELD_NUMBER: _ClassVar[int]
    ENDED_AT_FIELD_NUMBER: _ClassVar[int]
    END_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_HEATER_FIELD_NUMBER: _ClassVar[int]
    block_id: str
    rule: PriceRule
    mode: PriceRuleMode
    reason: _climate_pb2.ClimateExplanationKind
    started_at: _timestamp_pb2.Timestamp
    planned_end_at: _timestamp_pb2.Timestamp
    ended_at: _timestamp_pb2.Timestamp
    end: HeatBlockEnd
    add_on_heater: bool
    def __init__(self, block_id: _Optional[str] = ..., rule: _Optional[_Union[PriceRule, str]] = ..., mode: _Optional[_Union[PriceRuleMode, str]] = ..., reason: _Optional[_Union[_climate_pb2.ClimateExplanationKind, str]] = ..., started_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., planned_end_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., ended_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., end: _Optional[_Union[HeatBlockEnd, str]] = ..., add_on_heater: _Optional[bool] = ...) -> None: ...

class HeatBlockRelease(_message.Message):
    __slots__ = ("at", "hold_until", "ended_block_ids", "set_by_role", "set_by", "rule")
    AT_FIELD_NUMBER: _ClassVar[int]
    HOLD_UNTIL_FIELD_NUMBER: _ClassVar[int]
    ENDED_BLOCK_IDS_FIELD_NUMBER: _ClassVar[int]
    SET_BY_ROLE_FIELD_NUMBER: _ClassVar[int]
    SET_BY_FIELD_NUMBER: _ClassVar[int]
    RULE_FIELD_NUMBER: _ClassVar[int]
    at: _timestamp_pb2.Timestamp
    hold_until: _timestamp_pb2.Timestamp
    ended_block_ids: _containers.RepeatedScalarFieldContainer[str]
    set_by_role: _roles_pb2.Role
    set_by: _identity_pb2.UserId
    rule: PriceRule
    def __init__(self, at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., hold_until: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., ended_block_ids: _Optional[_Iterable[str]] = ..., set_by_role: _Optional[_Union[_roles_pb2.Role, str]] = ..., set_by: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ..., rule: _Optional[_Union[PriceRule, str]] = ...) -> None: ...

class HeatBlockStatus(_message.Message):
    __slots__ = ("plant_id", "space_id", "plant_name", "current", "hold", "price_rules", "rule_holds", "output_holds")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    PLANT_NAME_FIELD_NUMBER: _ClassVar[int]
    CURRENT_FIELD_NUMBER: _ClassVar[int]
    HOLD_FIELD_NUMBER: _ClassVar[int]
    PRICE_RULES_FIELD_NUMBER: _ClassVar[int]
    RULE_HOLDS_FIELD_NUMBER: _ClassVar[int]
    OUTPUT_HOLDS_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    space_id: _identity_pb2.SpaceId
    plant_name: str
    current: _containers.RepeatedCompositeFieldContainer[HeatBlock]
    hold: HeatBlockRelease
    price_rules: _containers.RepeatedCompositeFieldContainer[PriceRuleChange]
    rule_holds: _containers.RepeatedCompositeFieldContainer[HeatBlockRelease]
    output_holds: _containers.RepeatedCompositeFieldContainer[RunningOutputHold]
    def __init__(self, plant_id: _Optional[str] = ..., space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., plant_name: _Optional[str] = ..., current: _Optional[_Iterable[_Union[HeatBlock, _Mapping]]] = ..., hold: _Optional[_Union[HeatBlockRelease, _Mapping]] = ..., price_rules: _Optional[_Iterable[_Union[PriceRuleChange, _Mapping]]] = ..., rule_holds: _Optional[_Iterable[_Union[HeatBlockRelease, _Mapping]]] = ..., output_holds: _Optional[_Iterable[_Union[RunningOutputHold, _Mapping]]] = ...) -> None: ...

class RunningOutputHold(_message.Message):
    __slots__ = ("test_id", "field", "started_at", "ends_at", "ended_at", "not_seen_at_rest")
    TEST_ID_FIELD_NUMBER: _ClassVar[int]
    FIELD_FIELD_NUMBER: _ClassVar[int]
    STARTED_AT_FIELD_NUMBER: _ClassVar[int]
    ENDS_AT_FIELD_NUMBER: _ClassVar[int]
    ENDED_AT_FIELD_NUMBER: _ClassVar[int]
    NOT_SEEN_AT_REST_FIELD_NUMBER: _ClassVar[int]
    test_id: str
    field: str
    started_at: _timestamp_pb2.Timestamp
    ends_at: _timestamp_pb2.Timestamp
    ended_at: _timestamp_pb2.Timestamp
    not_seen_at_rest: bool
    def __init__(self, test_id: _Optional[str] = ..., field: _Optional[str] = ..., started_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., ends_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., ended_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., not_seen_at_rest: _Optional[bool] = ...) -> None: ...

class HeatBlockStatuses(_message.Message):
    __slots__ = ("statuses",)
    STATUSES_FIELD_NUMBER: _ClassVar[int]
    statuses: _containers.RepeatedCompositeFieldContainer[HeatBlockStatus]
    def __init__(self, statuses: _Optional[_Iterable[_Union[HeatBlockStatus, _Mapping]]] = ...) -> None: ...

class HeatBlockHistory(_message.Message):
    __slots__ = ("plant_id", "kept_from", "blocks", "releases", "rule_changes")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    KEPT_FROM_FIELD_NUMBER: _ClassVar[int]
    BLOCKS_FIELD_NUMBER: _ClassVar[int]
    RELEASES_FIELD_NUMBER: _ClassVar[int]
    RULE_CHANGES_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    kept_from: _timestamp_pb2.Timestamp
    blocks: _containers.RepeatedCompositeFieldContainer[HeatBlock]
    releases: _containers.RepeatedCompositeFieldContainer[HeatBlockRelease]
    rule_changes: _containers.RepeatedCompositeFieldContainer[PriceRuleChange]
    def __init__(self, plant_id: _Optional[str] = ..., kept_from: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., blocks: _Optional[_Iterable[_Union[HeatBlock, _Mapping]]] = ..., releases: _Optional[_Iterable[_Union[HeatBlockRelease, _Mapping]]] = ..., rule_changes: _Optional[_Iterable[_Union[PriceRuleChange, _Mapping]]] = ...) -> None: ...

class ShadowDay(_message.Message):
    __slots__ = ("date", "net_saving_micro_eur", "recovery_cost_micro_eur", "blocked_quarters", "breach_quarters", "overheat_quarters", "no_price_quarters", "cautious_net_saving_micro_eur", "saving_share_permille", "cautious_saving_share_permille", "counts_only", "share_weight", "price_basis", "adder_source", "rate_published_on", "floor_control", "floor_control_as_run", "floor_control_measured", "hot_water_schedule")
    DATE_FIELD_NUMBER: _ClassVar[int]
    NET_SAVING_MICRO_EUR_FIELD_NUMBER: _ClassVar[int]
    RECOVERY_COST_MICRO_EUR_FIELD_NUMBER: _ClassVar[int]
    BLOCKED_QUARTERS_FIELD_NUMBER: _ClassVar[int]
    BREACH_QUARTERS_FIELD_NUMBER: _ClassVar[int]
    OVERHEAT_QUARTERS_FIELD_NUMBER: _ClassVar[int]
    NO_PRICE_QUARTERS_FIELD_NUMBER: _ClassVar[int]
    CAUTIOUS_NET_SAVING_MICRO_EUR_FIELD_NUMBER: _ClassVar[int]
    SAVING_SHARE_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    CAUTIOUS_SAVING_SHARE_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    COUNTS_ONLY_FIELD_NUMBER: _ClassVar[int]
    SHARE_WEIGHT_FIELD_NUMBER: _ClassVar[int]
    PRICE_BASIS_FIELD_NUMBER: _ClassVar[int]
    ADDER_SOURCE_FIELD_NUMBER: _ClassVar[int]
    RATE_PUBLISHED_ON_FIELD_NUMBER: _ClassVar[int]
    FLOOR_CONTROL_FIELD_NUMBER: _ClassVar[int]
    FLOOR_CONTROL_AS_RUN_FIELD_NUMBER: _ClassVar[int]
    FLOOR_CONTROL_MEASURED_FIELD_NUMBER: _ClassVar[int]
    HOT_WATER_SCHEDULE_FIELD_NUMBER: _ClassVar[int]
    date: str
    net_saving_micro_eur: int
    recovery_cost_micro_eur: int
    blocked_quarters: int
    breach_quarters: int
    overheat_quarters: int
    no_price_quarters: int
    cautious_net_saving_micro_eur: int
    saving_share_permille: int
    cautious_saving_share_permille: int
    counts_only: bool
    share_weight: int
    price_basis: ShadowPriceBasis
    adder_source: EnergyPriceAdderSource
    rate_published_on: str
    floor_control: FloorControlCounts
    floor_control_as_run: FloorControlCounts
    floor_control_measured: FloorControlCounts
    hot_water_schedule: HotWaterScheduleScore
    def __init__(self, date: _Optional[str] = ..., net_saving_micro_eur: _Optional[int] = ..., recovery_cost_micro_eur: _Optional[int] = ..., blocked_quarters: _Optional[int] = ..., breach_quarters: _Optional[int] = ..., overheat_quarters: _Optional[int] = ..., no_price_quarters: _Optional[int] = ..., cautious_net_saving_micro_eur: _Optional[int] = ..., saving_share_permille: _Optional[int] = ..., cautious_saving_share_permille: _Optional[int] = ..., counts_only: _Optional[bool] = ..., share_weight: _Optional[int] = ..., price_basis: _Optional[_Union[ShadowPriceBasis, str]] = ..., adder_source: _Optional[_Union[EnergyPriceAdderSource, str]] = ..., rate_published_on: _Optional[str] = ..., floor_control: _Optional[_Union[FloorControlCounts, _Mapping]] = ..., floor_control_as_run: _Optional[_Union[FloorControlCounts, _Mapping]] = ..., floor_control_measured: _Optional[_Union[FloorControlCounts, _Mapping]] = ..., hot_water_schedule: _Optional[_Union[HotWaterScheduleScore, _Mapping]] = ...) -> None: ...

class FloorControlCounts(_message.Message):
    __slots__ = ("room_quarters", "near_target_room_quarters", "above_target_room_quarters", "near_target_tolerance_centidegrees", "zone_starts")
    ROOM_QUARTERS_FIELD_NUMBER: _ClassVar[int]
    NEAR_TARGET_ROOM_QUARTERS_FIELD_NUMBER: _ClassVar[int]
    ABOVE_TARGET_ROOM_QUARTERS_FIELD_NUMBER: _ClassVar[int]
    NEAR_TARGET_TOLERANCE_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    ZONE_STARTS_FIELD_NUMBER: _ClassVar[int]
    room_quarters: int
    near_target_room_quarters: int
    above_target_room_quarters: int
    near_target_tolerance_centidegrees: int
    zone_starts: int
    def __init__(self, room_quarters: _Optional[int] = ..., near_target_room_quarters: _Optional[int] = ..., above_target_room_quarters: _Optional[int] = ..., near_target_tolerance_centidegrees: _Optional[int] = ..., zone_starts: _Optional[int] = ...) -> None: ...

class ShadowBandSeries(_message.Message):
    __slots__ = ("plant_id", "rule", "below_target_centidegrees", "above_target_centidegrees", "days")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    RULE_FIELD_NUMBER: _ClassVar[int]
    BELOW_TARGET_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    ABOVE_TARGET_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    DAYS_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    rule: PriceRule
    below_target_centidegrees: int
    above_target_centidegrees: int
    days: _containers.RepeatedCompositeFieldContainer[ShadowDay]
    def __init__(self, plant_id: _Optional[str] = ..., rule: _Optional[_Union[PriceRule, str]] = ..., below_target_centidegrees: _Optional[int] = ..., above_target_centidegrees: _Optional[int] = ..., days: _Optional[_Iterable[_Union[ShadowDay, _Mapping]]] = ...) -> None: ...

class ShadowSummary(_message.Message):
    __slots__ = ("home_id", "kept_from", "series", "exchange_rates", "price_terms")
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    KEPT_FROM_FIELD_NUMBER: _ClassVar[int]
    SERIES_FIELD_NUMBER: _ClassVar[int]
    EXCHANGE_RATES_FIELD_NUMBER: _ClassVar[int]
    PRICE_TERMS_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    kept_from: str
    series: _containers.RepeatedCompositeFieldContainer[ShadowBandSeries]
    exchange_rates: _containers.RepeatedCompositeFieldContainer[_planning_pb2.ExchangeRate]
    price_terms: _containers.RepeatedCompositeFieldContainer[EnergyPriceTerms]
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., kept_from: _Optional[str] = ..., series: _Optional[_Iterable[_Union[ShadowBandSeries, _Mapping]]] = ..., exchange_rates: _Optional[_Iterable[_Union[_planning_pb2.ExchangeRate, _Mapping]]] = ..., price_terms: _Optional[_Iterable[_Union[EnergyPriceTerms, _Mapping]]] = ...) -> None: ...

class EnergyPriceTerms(_message.Message):
    __slots__ = ("valid_from", "vat_permille", "currency", "energy_tax_micro_per_kwh", "adder_max_micro_per_kwh")
    VALID_FROM_FIELD_NUMBER: _ClassVar[int]
    VAT_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    CURRENCY_FIELD_NUMBER: _ClassVar[int]
    ENERGY_TAX_MICRO_PER_KWH_FIELD_NUMBER: _ClassVar[int]
    ADDER_MAX_MICRO_PER_KWH_FIELD_NUMBER: _ClassVar[int]
    valid_from: str
    vat_permille: int
    currency: str
    energy_tax_micro_per_kwh: int
    adder_max_micro_per_kwh: int
    def __init__(self, valid_from: _Optional[str] = ..., vat_permille: _Optional[int] = ..., currency: _Optional[str] = ..., energy_tax_micro_per_kwh: _Optional[int] = ..., adder_max_micro_per_kwh: _Optional[int] = ...) -> None: ...

class EnergyPricePayer(_message.Message):
    __slots__ = ("home_id", "plant_id")
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    plant_id: str
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., plant_id: _Optional[str] = ...) -> None: ...

class EnergyPriceAdder(_message.Message):
    __slots__ = ("payer", "terms", "micro_per_kwh", "source", "default_micro_per_kwh")
    PAYER_FIELD_NUMBER: _ClassVar[int]
    TERMS_FIELD_NUMBER: _ClassVar[int]
    MICRO_PER_KWH_FIELD_NUMBER: _ClassVar[int]
    SOURCE_FIELD_NUMBER: _ClassVar[int]
    DEFAULT_MICRO_PER_KWH_FIELD_NUMBER: _ClassVar[int]
    payer: EnergyPricePayer
    terms: EnergyPriceTerms
    micro_per_kwh: int
    source: EnergyPriceAdderSource
    default_micro_per_kwh: int
    def __init__(self, payer: _Optional[_Union[EnergyPricePayer, _Mapping]] = ..., terms: _Optional[_Union[EnergyPriceTerms, _Mapping]] = ..., micro_per_kwh: _Optional[int] = ..., source: _Optional[_Union[EnergyPriceAdderSource, str]] = ..., default_micro_per_kwh: _Optional[int] = ...) -> None: ...

class HeatCurveLimit(_message.Message):
    __slots__ = ("reason", "opening_permille", "has_headroom", "room_id", "floor_zone_id", "home_withheld", "zone_kind", "floor_zone_ids_together")
    REASON_FIELD_NUMBER: _ClassVar[int]
    OPENING_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    HAS_HEADROOM_FIELD_NUMBER: _ClassVar[int]
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    FLOOR_ZONE_ID_FIELD_NUMBER: _ClassVar[int]
    HOME_WITHHELD_FIELD_NUMBER: _ClassVar[int]
    ZONE_KIND_FIELD_NUMBER: _ClassVar[int]
    FLOOR_ZONE_IDS_TOGETHER_FIELD_NUMBER: _ClassVar[int]
    reason: HeatCurveLimitReason
    opening_permille: int
    has_headroom: bool
    room_id: _identity_pb2.SpaceId
    floor_zone_id: str
    home_withheld: bool
    zone_kind: HeatCurveZoneKind
    floor_zone_ids_together: _containers.RepeatedScalarFieldContainer[str]
    def __init__(self, reason: _Optional[_Union[HeatCurveLimitReason, str]] = ..., opening_permille: _Optional[int] = ..., has_headroom: _Optional[bool] = ..., room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., floor_zone_id: _Optional[str] = ..., home_withheld: _Optional[bool] = ..., zone_kind: _Optional[_Union[HeatCurveZoneKind, str]] = ..., floor_zone_ids_together: _Optional[_Iterable[str]] = ...) -> None: ...

class HeatCurveBand(_message.Message):
    __slots__ = ("outdoor_from_centidegrees", "outdoor_to_centidegrees", "quarters", "calculated_supply_centidegrees", "supply_centidegrees", "add_on_heat_wh", "add_on_running_permille", "limit", "judged_since", "judged_days", "add_on_change", "add_on_heat_wh_in_charges")
    OUTDOOR_FROM_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    OUTDOOR_TO_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    QUARTERS_FIELD_NUMBER: _ClassVar[int]
    CALCULATED_SUPPLY_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    SUPPLY_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_HEAT_WH_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_RUNNING_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    LIMIT_FIELD_NUMBER: _ClassVar[int]
    JUDGED_SINCE_FIELD_NUMBER: _ClassVar[int]
    JUDGED_DAYS_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_CHANGE_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_HEAT_WH_IN_CHARGES_FIELD_NUMBER: _ClassVar[int]
    outdoor_from_centidegrees: int
    outdoor_to_centidegrees: int
    quarters: int
    calculated_supply_centidegrees: int
    supply_centidegrees: int
    add_on_heat_wh: int
    add_on_running_permille: int
    limit: HeatCurveLimit
    judged_since: _timestamp_pb2.Timestamp
    judged_days: int
    add_on_change: HeatCurveAddOnChange
    add_on_heat_wh_in_charges: int
    def __init__(self, outdoor_from_centidegrees: _Optional[int] = ..., outdoor_to_centidegrees: _Optional[int] = ..., quarters: _Optional[int] = ..., calculated_supply_centidegrees: _Optional[int] = ..., supply_centidegrees: _Optional[int] = ..., add_on_heat_wh: _Optional[int] = ..., add_on_running_permille: _Optional[int] = ..., limit: _Optional[_Union[HeatCurveLimit, _Mapping]] = ..., judged_since: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., judged_days: _Optional[int] = ..., add_on_change: _Optional[_Union[HeatCurveAddOnChange, _Mapping]] = ..., add_on_heat_wh_in_charges: _Optional[int] = ...) -> None: ...

class HeatCurveAddOnChange(_message.Message):
    __slots__ = ("changed_at", "before", "after", "min_days")
    CHANGED_AT_FIELD_NUMBER: _ClassVar[int]
    BEFORE_FIELD_NUMBER: _ClassVar[int]
    AFTER_FIELD_NUMBER: _ClassVar[int]
    MIN_DAYS_FIELD_NUMBER: _ClassVar[int]
    changed_at: _timestamp_pb2.Timestamp
    before: HeatCurveAddOnSide
    after: HeatCurveAddOnSide
    min_days: int
    def __init__(self, changed_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., before: _Optional[_Union[HeatCurveAddOnSide, _Mapping]] = ..., after: _Optional[_Union[HeatCurveAddOnSide, _Mapping]] = ..., min_days: _Optional[int] = ...) -> None: ...

class HeatCurveAddOnSide(_message.Message):
    __slots__ = ("days", "add_on_running_permille", "add_on_wh_per_day")
    DAYS_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_RUNNING_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_WH_PER_DAY_FIELD_NUMBER: _ClassVar[int]
    days: int
    add_on_running_permille: int
    add_on_wh_per_day: int
    def __init__(self, days: _Optional[int] = ..., add_on_running_permille: _Optional[int] = ..., add_on_wh_per_day: _Optional[int] = ...) -> None: ...

class HeatCurveView(_message.Message):
    __slots__ = ("plant_id", "plant_name", "window_from", "window_to", "bands", "threshold_permille", "opening_percentile", "curve_settings", "curve_settings_changed_at", "figures_withheld", "optimised", "suggestion", "last_applied", "automatic_savings", "room_target_suggestions", "history", "no_suggestion_reason", "compressor_wear", "preview", "update_mode", "season", "next_proposal_at", "outdoor_reading", "hot_water_add_on", "rooms_short_cause", "rooms_short_since_date", "rooms_without_sensor", "rooms_not_heard", "exceeded_max_supply_centidegrees", "max_supply_to_state_again_centidegrees")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    PLANT_NAME_FIELD_NUMBER: _ClassVar[int]
    WINDOW_FROM_FIELD_NUMBER: _ClassVar[int]
    WINDOW_TO_FIELD_NUMBER: _ClassVar[int]
    BANDS_FIELD_NUMBER: _ClassVar[int]
    THRESHOLD_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    OPENING_PERCENTILE_FIELD_NUMBER: _ClassVar[int]
    CURVE_SETTINGS_FIELD_NUMBER: _ClassVar[int]
    CURVE_SETTINGS_CHANGED_AT_FIELD_NUMBER: _ClassVar[int]
    FIGURES_WITHHELD_FIELD_NUMBER: _ClassVar[int]
    OPTIMISED_FIELD_NUMBER: _ClassVar[int]
    SUGGESTION_FIELD_NUMBER: _ClassVar[int]
    LAST_APPLIED_FIELD_NUMBER: _ClassVar[int]
    AUTOMATIC_SAVINGS_FIELD_NUMBER: _ClassVar[int]
    ROOM_TARGET_SUGGESTIONS_FIELD_NUMBER: _ClassVar[int]
    HISTORY_FIELD_NUMBER: _ClassVar[int]
    NO_SUGGESTION_REASON_FIELD_NUMBER: _ClassVar[int]
    COMPRESSOR_WEAR_FIELD_NUMBER: _ClassVar[int]
    PREVIEW_FIELD_NUMBER: _ClassVar[int]
    UPDATE_MODE_FIELD_NUMBER: _ClassVar[int]
    SEASON_FIELD_NUMBER: _ClassVar[int]
    NEXT_PROPOSAL_AT_FIELD_NUMBER: _ClassVar[int]
    OUTDOOR_READING_FIELD_NUMBER: _ClassVar[int]
    HOT_WATER_ADD_ON_FIELD_NUMBER: _ClassVar[int]
    ROOMS_SHORT_CAUSE_FIELD_NUMBER: _ClassVar[int]
    ROOMS_SHORT_SINCE_DATE_FIELD_NUMBER: _ClassVar[int]
    ROOMS_WITHOUT_SENSOR_FIELD_NUMBER: _ClassVar[int]
    ROOMS_NOT_HEARD_FIELD_NUMBER: _ClassVar[int]
    EXCEEDED_MAX_SUPPLY_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    MAX_SUPPLY_TO_STATE_AGAIN_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    plant_name: str
    window_from: _timestamp_pb2.Timestamp
    window_to: _timestamp_pb2.Timestamp
    bands: _containers.RepeatedCompositeFieldContainer[HeatCurveBand]
    threshold_permille: int
    opening_percentile: int
    curve_settings: _device_pb2.HeatSourceReadings
    curve_settings_changed_at: _timestamp_pb2.Timestamp
    figures_withheld: bool
    optimised: HeatCurveOptimised
    suggestion: HeatCurveSuggestion
    last_applied: HeatCurveApplied
    automatic_savings: HeatCurveAutomaticSavings
    room_target_suggestions: _containers.RepeatedCompositeFieldContainer[HeatCurveRoomTargetSuggestion]
    history: _containers.RepeatedCompositeFieldContainer[HeatCurveHistoryEntry]
    no_suggestion_reason: HeatCurveNoSuggestionReason
    compressor_wear: CompressorWear
    preview: HeatCurvePreview
    update_mode: HeatCurveUpdateMode
    season: HeatingSeason
    next_proposal_at: _timestamp_pb2.Timestamp
    outdoor_reading: HeatCurveOutdoorReading
    hot_water_add_on: HeatCurveHotWaterAddOn
    rooms_short_cause: HeatCurveRoomsShortCause
    rooms_short_since_date: str
    rooms_without_sensor: _containers.RepeatedCompositeFieldContainer[_identity_pb2.SpaceId]
    rooms_not_heard: _containers.RepeatedCompositeFieldContainer[_identity_pb2.SpaceId]
    exceeded_max_supply_centidegrees: int
    max_supply_to_state_again_centidegrees: int
    def __init__(self, plant_id: _Optional[str] = ..., plant_name: _Optional[str] = ..., window_from: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., window_to: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., bands: _Optional[_Iterable[_Union[HeatCurveBand, _Mapping]]] = ..., threshold_permille: _Optional[int] = ..., opening_percentile: _Optional[int] = ..., curve_settings: _Optional[_Union[_device_pb2.HeatSourceReadings, _Mapping]] = ..., curve_settings_changed_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., figures_withheld: _Optional[bool] = ..., optimised: _Optional[_Union[HeatCurveOptimised, _Mapping]] = ..., suggestion: _Optional[_Union[HeatCurveSuggestion, _Mapping]] = ..., last_applied: _Optional[_Union[HeatCurveApplied, _Mapping]] = ..., automatic_savings: _Optional[_Union[HeatCurveAutomaticSavings, str]] = ..., room_target_suggestions: _Optional[_Iterable[_Union[HeatCurveRoomTargetSuggestion, _Mapping]]] = ..., history: _Optional[_Iterable[_Union[HeatCurveHistoryEntry, _Mapping]]] = ..., no_suggestion_reason: _Optional[_Union[HeatCurveNoSuggestionReason, str]] = ..., compressor_wear: _Optional[_Union[CompressorWear, _Mapping]] = ..., preview: _Optional[_Union[HeatCurvePreview, _Mapping]] = ..., update_mode: _Optional[_Union[HeatCurveUpdateMode, str]] = ..., season: _Optional[_Union[HeatingSeason, _Mapping]] = ..., next_proposal_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., outdoor_reading: _Optional[_Union[HeatCurveOutdoorReading, _Mapping]] = ..., hot_water_add_on: _Optional[_Union[HeatCurveHotWaterAddOn, _Mapping]] = ..., rooms_short_cause: _Optional[_Union[HeatCurveRoomsShortCause, str]] = ..., rooms_short_since_date: _Optional[str] = ..., rooms_without_sensor: _Optional[_Iterable[_Union[_identity_pb2.SpaceId, _Mapping]]] = ..., rooms_not_heard: _Optional[_Iterable[_Union[_identity_pb2.SpaceId, _Mapping]]] = ..., exceeded_max_supply_centidegrees: _Optional[int] = ..., max_supply_to_state_again_centidegrees: _Optional[int] = ...) -> None: ...

class CompressorWear(_message.Message):
    __slots__ = ("days", "lifetime_run_length_minutes", "short_cycling")
    DAYS_FIELD_NUMBER: _ClassVar[int]
    LIFETIME_RUN_LENGTH_MINUTES_FIELD_NUMBER: _ClassVar[int]
    SHORT_CYCLING_FIELD_NUMBER: _ClassVar[int]
    days: _containers.RepeatedCompositeFieldContainer[CompressorWearDay]
    lifetime_run_length_minutes: int
    short_cycling: bool
    def __init__(self, days: _Optional[_Iterable[_Union[CompressorWearDay, _Mapping]]] = ..., lifetime_run_length_minutes: _Optional[int] = ..., short_cycling: _Optional[bool] = ...) -> None: ...

class CompressorWearDay(_message.Message):
    __slots__ = ("date", "starts", "hours", "hot_water_hours", "space_heating_hours", "partial", "run_length_minutes")
    DATE_FIELD_NUMBER: _ClassVar[int]
    STARTS_FIELD_NUMBER: _ClassVar[int]
    HOURS_FIELD_NUMBER: _ClassVar[int]
    HOT_WATER_HOURS_FIELD_NUMBER: _ClassVar[int]
    SPACE_HEATING_HOURS_FIELD_NUMBER: _ClassVar[int]
    PARTIAL_FIELD_NUMBER: _ClassVar[int]
    RUN_LENGTH_MINUTES_FIELD_NUMBER: _ClassVar[int]
    date: str
    starts: int
    hours: int
    hot_water_hours: int
    space_heating_hours: int
    partial: bool
    run_length_minutes: int
    def __init__(self, date: _Optional[str] = ..., starts: _Optional[int] = ..., hours: _Optional[int] = ..., hot_water_hours: _Optional[int] = ..., space_heating_hours: _Optional[int] = ..., partial: _Optional[bool] = ..., run_length_minutes: _Optional[int] = ...) -> None: ...

class HeatCurveCompressorEffect(_message.Message):
    __slots__ = ("starts_per_day_tenths_before", "starts_per_day_tenths_after", "space_heating_run_length_minutes_before", "space_heating_run_length_minutes_after", "days_compared", "matched_on_heat_source_outdoor")
    STARTS_PER_DAY_TENTHS_BEFORE_FIELD_NUMBER: _ClassVar[int]
    STARTS_PER_DAY_TENTHS_AFTER_FIELD_NUMBER: _ClassVar[int]
    SPACE_HEATING_RUN_LENGTH_MINUTES_BEFORE_FIELD_NUMBER: _ClassVar[int]
    SPACE_HEATING_RUN_LENGTH_MINUTES_AFTER_FIELD_NUMBER: _ClassVar[int]
    DAYS_COMPARED_FIELD_NUMBER: _ClassVar[int]
    MATCHED_ON_HEAT_SOURCE_OUTDOOR_FIELD_NUMBER: _ClassVar[int]
    starts_per_day_tenths_before: int
    starts_per_day_tenths_after: int
    space_heating_run_length_minutes_before: int
    space_heating_run_length_minutes_after: int
    days_compared: int
    matched_on_heat_source_outdoor: bool
    def __init__(self, starts_per_day_tenths_before: _Optional[int] = ..., starts_per_day_tenths_after: _Optional[int] = ..., space_heating_run_length_minutes_before: _Optional[int] = ..., space_heating_run_length_minutes_after: _Optional[int] = ..., days_compared: _Optional[int] = ..., matched_on_heat_source_outdoor: _Optional[bool] = ...) -> None: ...

class HeatCurveViews(_message.Message):
    __slots__ = ("views",)
    VIEWS_FIELD_NUMBER: _ClassVar[int]
    views: _containers.RepeatedCompositeFieldContainer[HeatCurveView]
    def __init__(self, views: _Optional[_Iterable[_Union[HeatCurveView, _Mapping]]] = ...) -> None: ...

class HeatCurveOutdoorReading(_message.Message):
    __slots__ = ("lifted", "lifted_dates", "largest_lift_centidegrees", "quarters_left_out")
    LIFTED_FIELD_NUMBER: _ClassVar[int]
    LIFTED_DATES_FIELD_NUMBER: _ClassVar[int]
    LARGEST_LIFT_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    QUARTERS_LEFT_OUT_FIELD_NUMBER: _ClassVar[int]
    lifted: bool
    lifted_dates: _containers.RepeatedScalarFieldContainer[str]
    largest_lift_centidegrees: int
    quarters_left_out: int
    def __init__(self, lifted: _Optional[bool] = ..., lifted_dates: _Optional[_Iterable[str]] = ..., largest_lift_centidegrees: _Optional[int] = ..., quarters_left_out: _Optional[int] = ...) -> None: ...

class HeatCurveHotWaterAddOn(_message.Message):
    __slots__ = ("mode", "stop_centidegrees", "charges", "charges_with_add_on", "charges_add_on_from_start", "charges_stop_reached_alone", "compressor_reached_centidegrees", "compressor_reached_still_rising", "finding", "lower_mode", "lower_mode_stop_centidegrees", "counted_from", "finding_id", "kept", "charges_start_known")
    MODE_FIELD_NUMBER: _ClassVar[int]
    STOP_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    CHARGES_FIELD_NUMBER: _ClassVar[int]
    CHARGES_WITH_ADD_ON_FIELD_NUMBER: _ClassVar[int]
    CHARGES_ADD_ON_FROM_START_FIELD_NUMBER: _ClassVar[int]
    CHARGES_STOP_REACHED_ALONE_FIELD_NUMBER: _ClassVar[int]
    COMPRESSOR_REACHED_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    COMPRESSOR_REACHED_STILL_RISING_FIELD_NUMBER: _ClassVar[int]
    FINDING_FIELD_NUMBER: _ClassVar[int]
    LOWER_MODE_FIELD_NUMBER: _ClassVar[int]
    LOWER_MODE_STOP_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    COUNTED_FROM_FIELD_NUMBER: _ClassVar[int]
    FINDING_ID_FIELD_NUMBER: _ClassVar[int]
    KEPT_FIELD_NUMBER: _ClassVar[int]
    CHARGES_START_KNOWN_FIELD_NUMBER: _ClassVar[int]
    mode: _device_pb2.HotWaterComfortMode
    stop_centidegrees: int
    charges: int
    charges_with_add_on: int
    charges_add_on_from_start: int
    charges_stop_reached_alone: int
    compressor_reached_centidegrees: int
    compressor_reached_still_rising: bool
    finding: HeatCurveHotWaterAddOnFinding
    lower_mode: _device_pb2.HotWaterComfortMode
    lower_mode_stop_centidegrees: int
    counted_from: _timestamp_pb2.Timestamp
    finding_id: str
    kept: bool
    charges_start_known: int
    def __init__(self, mode: _Optional[_Union[_device_pb2.HotWaterComfortMode, str]] = ..., stop_centidegrees: _Optional[int] = ..., charges: _Optional[int] = ..., charges_with_add_on: _Optional[int] = ..., charges_add_on_from_start: _Optional[int] = ..., charges_stop_reached_alone: _Optional[int] = ..., compressor_reached_centidegrees: _Optional[int] = ..., compressor_reached_still_rising: _Optional[bool] = ..., finding: _Optional[_Union[HeatCurveHotWaterAddOnFinding, str]] = ..., lower_mode: _Optional[_Union[_device_pb2.HotWaterComfortMode, str]] = ..., lower_mode_stop_centidegrees: _Optional[int] = ..., counted_from: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., finding_id: _Optional[str] = ..., kept: _Optional[bool] = ..., charges_start_known: _Optional[int] = ...) -> None: ...

class HeatingSeason(_message.Message):
    __slots__ = ("in_season", "since", "basis")
    IN_SEASON_FIELD_NUMBER: _ClassVar[int]
    SINCE_FIELD_NUMBER: _ClassVar[int]
    BASIS_FIELD_NUMBER: _ClassVar[int]
    in_season: bool
    since: _timestamp_pb2.Timestamp
    basis: HeatingSeasonBasis
    def __init__(self, in_season: _Optional[bool] = ..., since: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., basis: _Optional[_Union[HeatingSeasonBasis, str]] = ...) -> None: ...

class HeatCurvePreview(_message.Message):
    __slots__ = ("preview_id", "settings", "writable", "saving_permille")
    PREVIEW_ID_FIELD_NUMBER: _ClassVar[int]
    SETTINGS_FIELD_NUMBER: _ClassVar[int]
    WRITABLE_FIELD_NUMBER: _ClassVar[int]
    SAVING_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    preview_id: str
    settings: _device_pb2.HeatSourceReadings
    writable: bool
    saving_permille: int
    def __init__(self, preview_id: _Optional[str] = ..., settings: _Optional[_Union[_device_pb2.HeatSourceReadings, _Mapping]] = ..., writable: _Optional[bool] = ..., saving_permille: _Optional[int] = ...) -> None: ...

class HeatCurvePoint(_message.Message):
    __slots__ = ("outdoor_centidegrees", "supply_centidegrees", "current_supply_centidegrees", "confidence", "days_judged")
    OUTDOOR_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    SUPPLY_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    CURRENT_SUPPLY_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    CONFIDENCE_FIELD_NUMBER: _ClassVar[int]
    DAYS_JUDGED_FIELD_NUMBER: _ClassVar[int]
    outdoor_centidegrees: int
    supply_centidegrees: int
    current_supply_centidegrees: int
    confidence: HeatCurvePointConfidence
    days_judged: int
    def __init__(self, outdoor_centidegrees: _Optional[int] = ..., supply_centidegrees: _Optional[int] = ..., current_supply_centidegrees: _Optional[int] = ..., confidence: _Optional[_Union[HeatCurvePointConfidence, str]] = ..., days_judged: _Optional[int] = ...) -> None: ...

class HeatCurveOptimised(_message.Message):
    __slots__ = ("points", "min_supply_centidegrees", "max_supply_centidegrees")
    POINTS_FIELD_NUMBER: _ClassVar[int]
    MIN_SUPPLY_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    MAX_SUPPLY_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    points: _containers.RepeatedCompositeFieldContainer[HeatCurvePoint]
    min_supply_centidegrees: int
    max_supply_centidegrees: int
    def __init__(self, points: _Optional[_Iterable[_Union[HeatCurvePoint, _Mapping]]] = ..., min_supply_centidegrees: _Optional[int] = ..., max_supply_centidegrees: _Optional[int] = ...) -> None: ...

class HeatCurveSuggestion(_message.Message):
    __slots__ = ("suggestion_id", "kind", "settings", "writable", "newly_confirmed_outdoor_centidegrees", "saving_kwh_per_year", "saving_micro_eur_per_year", "saving_permille", "suggested_at", "declined", "hand_over", "step_back", "season_end", "short_rooms_outdoor_centidegrees", "relies_on_max_supply_centidegrees")
    SUGGESTION_ID_FIELD_NUMBER: _ClassVar[int]
    KIND_FIELD_NUMBER: _ClassVar[int]
    SETTINGS_FIELD_NUMBER: _ClassVar[int]
    WRITABLE_FIELD_NUMBER: _ClassVar[int]
    NEWLY_CONFIRMED_OUTDOOR_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    SAVING_KWH_PER_YEAR_FIELD_NUMBER: _ClassVar[int]
    SAVING_MICRO_EUR_PER_YEAR_FIELD_NUMBER: _ClassVar[int]
    SAVING_PERMILLE_FIELD_NUMBER: _ClassVar[int]
    SUGGESTED_AT_FIELD_NUMBER: _ClassVar[int]
    DECLINED_FIELD_NUMBER: _ClassVar[int]
    HAND_OVER_FIELD_NUMBER: _ClassVar[int]
    STEP_BACK_FIELD_NUMBER: _ClassVar[int]
    SEASON_END_FIELD_NUMBER: _ClassVar[int]
    SHORT_ROOMS_OUTDOOR_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    RELIES_ON_MAX_SUPPLY_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    suggestion_id: str
    kind: HeatCurveSuggestionKind
    settings: _device_pb2.HeatSourceReadings
    writable: bool
    newly_confirmed_outdoor_centidegrees: _containers.RepeatedScalarFieldContainer[int]
    saving_kwh_per_year: int
    saving_micro_eur_per_year: int
    saving_permille: int
    suggested_at: _timestamp_pb2.Timestamp
    declined: bool
    hand_over: HeatCurveHandOver
    step_back: bool
    season_end: bool
    short_rooms_outdoor_centidegrees: _containers.RepeatedScalarFieldContainer[int]
    relies_on_max_supply_centidegrees: int
    def __init__(self, suggestion_id: _Optional[str] = ..., kind: _Optional[_Union[HeatCurveSuggestionKind, str]] = ..., settings: _Optional[_Union[_device_pb2.HeatSourceReadings, _Mapping]] = ..., writable: _Optional[bool] = ..., newly_confirmed_outdoor_centidegrees: _Optional[_Iterable[int]] = ..., saving_kwh_per_year: _Optional[int] = ..., saving_micro_eur_per_year: _Optional[int] = ..., saving_permille: _Optional[int] = ..., suggested_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., declined: _Optional[bool] = ..., hand_over: _Optional[_Union[HeatCurveHandOver, _Mapping]] = ..., step_back: _Optional[bool] = ..., season_end: _Optional[bool] = ..., short_rooms_outdoor_centidegrees: _Optional[_Iterable[int]] = ..., relies_on_max_supply_centidegrees: _Optional[int] = ...) -> None: ...

class HeatCurveHandOver(_message.Message):
    __slots__ = ("technician", "since", "done_at")
    TECHNICIAN_FIELD_NUMBER: _ClassVar[int]
    SINCE_FIELD_NUMBER: _ClassVar[int]
    DONE_AT_FIELD_NUMBER: _ClassVar[int]
    technician: _identity_pb2.UserId
    since: _timestamp_pb2.Timestamp
    done_at: _timestamp_pb2.Timestamp
    def __init__(self, technician: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ..., since: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., done_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class HeatCurveHistoryEntry(_message.Message):
    __slots__ = ("suggestion_id", "kind", "outcome", "at", "settings", "hand_over", "still_current", "compressor_effect", "from_preview")
    SUGGESTION_ID_FIELD_NUMBER: _ClassVar[int]
    KIND_FIELD_NUMBER: _ClassVar[int]
    OUTCOME_FIELD_NUMBER: _ClassVar[int]
    AT_FIELD_NUMBER: _ClassVar[int]
    SETTINGS_FIELD_NUMBER: _ClassVar[int]
    HAND_OVER_FIELD_NUMBER: _ClassVar[int]
    STILL_CURRENT_FIELD_NUMBER: _ClassVar[int]
    COMPRESSOR_EFFECT_FIELD_NUMBER: _ClassVar[int]
    FROM_PREVIEW_FIELD_NUMBER: _ClassVar[int]
    suggestion_id: str
    kind: HeatCurveSuggestionKind
    outcome: HeatCurveHistoryOutcome
    at: _timestamp_pb2.Timestamp
    settings: _device_pb2.HeatSourceReadings
    hand_over: HeatCurveHandOver
    still_current: bool
    compressor_effect: HeatCurveCompressorEffect
    from_preview: bool
    def __init__(self, suggestion_id: _Optional[str] = ..., kind: _Optional[_Union[HeatCurveSuggestionKind, str]] = ..., outcome: _Optional[_Union[HeatCurveHistoryOutcome, str]] = ..., at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., settings: _Optional[_Union[_device_pb2.HeatSourceReadings, _Mapping]] = ..., hand_over: _Optional[_Union[HeatCurveHandOver, _Mapping]] = ..., still_current: _Optional[bool] = ..., compressor_effect: _Optional[_Union[HeatCurveCompressorEffect, _Mapping]] = ..., from_preview: _Optional[bool] = ...) -> None: ...

class HeatCurveMismatch(_message.Message):
    __slots__ = ("kind", "outdoor_centidegrees", "expected_supply_centidegrees", "found_supply_centidegrees", "found_offset", "found_bend_offset_centidegrees", "found_curve")
    KIND_FIELD_NUMBER: _ClassVar[int]
    OUTDOOR_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    EXPECTED_SUPPLY_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    FOUND_SUPPLY_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    FOUND_OFFSET_FIELD_NUMBER: _ClassVar[int]
    FOUND_BEND_OFFSET_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    FOUND_CURVE_FIELD_NUMBER: _ClassVar[int]
    kind: HeatCurveMismatchKind
    outdoor_centidegrees: int
    expected_supply_centidegrees: int
    found_supply_centidegrees: int
    found_offset: int
    found_bend_offset_centidegrees: int
    found_curve: int
    def __init__(self, kind: _Optional[_Union[HeatCurveMismatchKind, str]] = ..., outdoor_centidegrees: _Optional[int] = ..., expected_supply_centidegrees: _Optional[int] = ..., found_supply_centidegrees: _Optional[int] = ..., found_offset: _Optional[int] = ..., found_bend_offset_centidegrees: _Optional[int] = ..., found_curve: _Optional[int] = ...) -> None: ...

class HeatCurveApplied(_message.Message):
    __slots__ = ("suggestion_id", "mode", "applied_at", "settings", "settings_before", "revert", "verification", "verified_by", "verified_at", "mismatches", "confirms_by")
    SUGGESTION_ID_FIELD_NUMBER: _ClassVar[int]
    MODE_FIELD_NUMBER: _ClassVar[int]
    APPLIED_AT_FIELD_NUMBER: _ClassVar[int]
    SETTINGS_FIELD_NUMBER: _ClassVar[int]
    SETTINGS_BEFORE_FIELD_NUMBER: _ClassVar[int]
    REVERT_FIELD_NUMBER: _ClassVar[int]
    VERIFICATION_FIELD_NUMBER: _ClassVar[int]
    VERIFIED_BY_FIELD_NUMBER: _ClassVar[int]
    VERIFIED_AT_FIELD_NUMBER: _ClassVar[int]
    MISMATCHES_FIELD_NUMBER: _ClassVar[int]
    CONFIRMS_BY_FIELD_NUMBER: _ClassVar[int]
    suggestion_id: str
    mode: HeatCurveApplyMode
    applied_at: _timestamp_pb2.Timestamp
    settings: _device_pb2.HeatSourceReadings
    settings_before: _device_pb2.HeatSourceReadings
    revert: bool
    verification: HeatCurveVerification
    verified_by: HeatCurveVerifiedBy
    verified_at: _timestamp_pb2.Timestamp
    mismatches: _containers.RepeatedCompositeFieldContainer[HeatCurveMismatch]
    confirms_by: HeatCurveConfirmBy
    def __init__(self, suggestion_id: _Optional[str] = ..., mode: _Optional[_Union[HeatCurveApplyMode, str]] = ..., applied_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., settings: _Optional[_Union[_device_pb2.HeatSourceReadings, _Mapping]] = ..., settings_before: _Optional[_Union[_device_pb2.HeatSourceReadings, _Mapping]] = ..., revert: _Optional[bool] = ..., verification: _Optional[_Union[HeatCurveVerification, str]] = ..., verified_by: _Optional[_Union[HeatCurveVerifiedBy, str]] = ..., verified_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., mismatches: _Optional[_Iterable[_Union[HeatCurveMismatch, _Mapping]]] = ..., confirms_by: _Optional[_Union[HeatCurveConfirmBy, str]] = ...) -> None: ...

class HeatCurveRoomTargetSuggestion(_message.Message):
    __slots__ = ("suggestion_id", "room_id", "target_centidegrees", "suggested_target_centidegrees", "curve_lowered_by_centidegrees", "band_outdoor_from_centidegrees", "suggested_at", "declined")
    SUGGESTION_ID_FIELD_NUMBER: _ClassVar[int]
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    TARGET_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    SUGGESTED_TARGET_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    CURVE_LOWERED_BY_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    BAND_OUTDOOR_FROM_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    SUGGESTED_AT_FIELD_NUMBER: _ClassVar[int]
    DECLINED_FIELD_NUMBER: _ClassVar[int]
    suggestion_id: str
    room_id: _identity_pb2.SpaceId
    target_centidegrees: int
    suggested_target_centidegrees: int
    curve_lowered_by_centidegrees: int
    band_outdoor_from_centidegrees: _containers.RepeatedScalarFieldContainer[int]
    suggested_at: _timestamp_pb2.Timestamp
    declined: bool
    def __init__(self, suggestion_id: _Optional[str] = ..., room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., target_centidegrees: _Optional[int] = ..., suggested_target_centidegrees: _Optional[int] = ..., curve_lowered_by_centidegrees: _Optional[int] = ..., band_outdoor_from_centidegrees: _Optional[_Iterable[int]] = ..., suggested_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., declined: _Optional[bool] = ...) -> None: ...

class ElectricityPhase(_message.Message):
    __slots__ = ("phase", "power_mw", "voltage_mean_mv", "voltage_min_mv", "voltage_max_mv", "current_mean_ma", "current_min_ma", "current_max_ma")
    PHASE_FIELD_NUMBER: _ClassVar[int]
    POWER_MW_FIELD_NUMBER: _ClassVar[int]
    VOLTAGE_MEAN_MV_FIELD_NUMBER: _ClassVar[int]
    VOLTAGE_MIN_MV_FIELD_NUMBER: _ClassVar[int]
    VOLTAGE_MAX_MV_FIELD_NUMBER: _ClassVar[int]
    CURRENT_MEAN_MA_FIELD_NUMBER: _ClassVar[int]
    CURRENT_MIN_MA_FIELD_NUMBER: _ClassVar[int]
    CURRENT_MAX_MA_FIELD_NUMBER: _ClassVar[int]
    phase: int
    power_mw: int
    voltage_mean_mv: int
    voltage_min_mv: int
    voltage_max_mv: int
    current_mean_ma: int
    current_min_ma: int
    current_max_ma: int
    def __init__(self, phase: _Optional[int] = ..., power_mw: _Optional[int] = ..., voltage_mean_mv: _Optional[int] = ..., voltage_min_mv: _Optional[int] = ..., voltage_max_mv: _Optional[int] = ..., current_mean_ma: _Optional[int] = ..., current_min_ma: _Optional[int] = ..., current_max_ma: _Optional[int] = ...) -> None: ...

class ElectricitySample(_message.Message):
    __slots__ = ("at", "imported_mwh", "exported_mwh", "counter_segment", "imported_energy_mwh", "exported_energy_mwh", "power_mw", "power_max_mw", "phases", "rise_from")
    AT_FIELD_NUMBER: _ClassVar[int]
    IMPORTED_MWH_FIELD_NUMBER: _ClassVar[int]
    EXPORTED_MWH_FIELD_NUMBER: _ClassVar[int]
    COUNTER_SEGMENT_FIELD_NUMBER: _ClassVar[int]
    IMPORTED_ENERGY_MWH_FIELD_NUMBER: _ClassVar[int]
    EXPORTED_ENERGY_MWH_FIELD_NUMBER: _ClassVar[int]
    POWER_MW_FIELD_NUMBER: _ClassVar[int]
    POWER_MAX_MW_FIELD_NUMBER: _ClassVar[int]
    PHASES_FIELD_NUMBER: _ClassVar[int]
    RISE_FROM_FIELD_NUMBER: _ClassVar[int]
    at: _timestamp_pb2.Timestamp
    imported_mwh: int
    exported_mwh: int
    counter_segment: int
    imported_energy_mwh: int
    exported_energy_mwh: int
    power_mw: int
    power_max_mw: int
    phases: _containers.RepeatedCompositeFieldContainer[ElectricityPhase]
    rise_from: _timestamp_pb2.Timestamp
    def __init__(self, at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., imported_mwh: _Optional[int] = ..., exported_mwh: _Optional[int] = ..., counter_segment: _Optional[int] = ..., imported_energy_mwh: _Optional[int] = ..., exported_energy_mwh: _Optional[int] = ..., power_mw: _Optional[int] = ..., power_max_mw: _Optional[int] = ..., phases: _Optional[_Iterable[_Union[ElectricityPhase, _Mapping]]] = ..., rise_from: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class SpaceElectricity(_message.Message):
    __slots__ = ("space_id", "kept_from", "samples", "resolution", "covered_from", "covered_to")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    KEPT_FROM_FIELD_NUMBER: _ClassVar[int]
    SAMPLES_FIELD_NUMBER: _ClassVar[int]
    RESOLUTION_FIELD_NUMBER: _ClassVar[int]
    COVERED_FROM_FIELD_NUMBER: _ClassVar[int]
    COVERED_TO_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    kept_from: _timestamp_pb2.Timestamp
    samples: _containers.RepeatedCompositeFieldContainer[ElectricitySample]
    resolution: ElectricityResolution
    covered_from: _timestamp_pb2.Timestamp
    covered_to: _timestamp_pb2.Timestamp
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., kept_from: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., samples: _Optional[_Iterable[_Union[ElectricitySample, _Mapping]]] = ..., resolution: _Optional[_Union[ElectricityResolution, str]] = ..., covered_from: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., covered_to: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class FloorBackupHold(_message.Message):
    __slots__ = ("zone_ids", "until")
    ZONE_IDS_FIELD_NUMBER: _ClassVar[int]
    UNTIL_FIELD_NUMBER: _ClassVar[int]
    zone_ids: _containers.RepeatedScalarFieldContainer[str]
    until: _timestamp_pb2.Timestamp
    def __init__(self, zone_ids: _Optional[_Iterable[str]] = ..., until: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class FloorBackupHolds(_message.Message):
    __slots__ = ("home_id", "holds")
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    HOLDS_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    holds: _containers.RepeatedCompositeFieldContainer[FloorBackupHold]
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., holds: _Optional[_Iterable[_Union[FloorBackupHold, _Mapping]]] = ...) -> None: ...

class HeatSourceHoliday(_message.Message):
    __slots__ = ("plant_id", "noticed_since", "answer", "ends_at", "answered_at", "starts_at")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    NOTICED_SINCE_FIELD_NUMBER: _ClassVar[int]
    ANSWER_FIELD_NUMBER: _ClassVar[int]
    ENDS_AT_FIELD_NUMBER: _ClassVar[int]
    ANSWERED_AT_FIELD_NUMBER: _ClassVar[int]
    STARTS_AT_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    noticed_since: _timestamp_pb2.Timestamp
    answer: HeatSourceHolidayAnswer
    ends_at: _timestamp_pb2.Timestamp
    answered_at: _timestamp_pb2.Timestamp
    starts_at: _timestamp_pb2.Timestamp
    def __init__(self, plant_id: _Optional[str] = ..., noticed_since: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., answer: _Optional[_Union[HeatSourceHolidayAnswer, str]] = ..., ends_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., answered_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., starts_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class HeatSourceHolidays(_message.Message):
    __slots__ = ("home_id", "holidays")
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    HOLIDAYS_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    holidays: _containers.RepeatedCompositeFieldContainer[HeatSourceHoliday]
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., holidays: _Optional[_Iterable[_Union[HeatSourceHoliday, _Mapping]]] = ...) -> None: ...

class HotWaterScheduleScore(_message.Message):
    __slots__ = ("plan", "add_on_hot_water_wh", "add_on_cost_micro_eur", "add_on_held_wh", "add_on_saving_micro_eur", "add_on_saving_low_micro_eur", "add_on_saving_high_micro_eur", "cop_centi", "cop_low_centi", "cop_high_centi", "window_saving_micro_eur", "windows_scored_at_spot", "windows_planned", "charges_as_run", "busy_times", "busy_misses", "floor_quarters", "add_on_hold_unguarded_quarters", "max_windows_per_day", "extra_charges_per_day", "floor_centidegrees", "floor_answered", "margin_centidegrees", "add_on_hold", "windows", "max_block_minutes", "min_block_minutes", "max_blocks_per_day", "charges_under_plan", "busy_misses_as_run", "floor_quarters_as_run")
    PLAN_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_HOT_WATER_WH_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_COST_MICRO_EUR_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_HELD_WH_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_SAVING_MICRO_EUR_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_SAVING_LOW_MICRO_EUR_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_SAVING_HIGH_MICRO_EUR_FIELD_NUMBER: _ClassVar[int]
    COP_CENTI_FIELD_NUMBER: _ClassVar[int]
    COP_LOW_CENTI_FIELD_NUMBER: _ClassVar[int]
    COP_HIGH_CENTI_FIELD_NUMBER: _ClassVar[int]
    WINDOW_SAVING_MICRO_EUR_FIELD_NUMBER: _ClassVar[int]
    WINDOWS_SCORED_AT_SPOT_FIELD_NUMBER: _ClassVar[int]
    WINDOWS_PLANNED_FIELD_NUMBER: _ClassVar[int]
    CHARGES_AS_RUN_FIELD_NUMBER: _ClassVar[int]
    BUSY_TIMES_FIELD_NUMBER: _ClassVar[int]
    BUSY_MISSES_FIELD_NUMBER: _ClassVar[int]
    FLOOR_QUARTERS_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_HOLD_UNGUARDED_QUARTERS_FIELD_NUMBER: _ClassVar[int]
    MAX_WINDOWS_PER_DAY_FIELD_NUMBER: _ClassVar[int]
    EXTRA_CHARGES_PER_DAY_FIELD_NUMBER: _ClassVar[int]
    FLOOR_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    FLOOR_ANSWERED_FIELD_NUMBER: _ClassVar[int]
    MARGIN_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    ADD_ON_HOLD_FIELD_NUMBER: _ClassVar[int]
    WINDOWS_FIELD_NUMBER: _ClassVar[int]
    MAX_BLOCK_MINUTES_FIELD_NUMBER: _ClassVar[int]
    MIN_BLOCK_MINUTES_FIELD_NUMBER: _ClassVar[int]
    MAX_BLOCKS_PER_DAY_FIELD_NUMBER: _ClassVar[int]
    CHARGES_UNDER_PLAN_FIELD_NUMBER: _ClassVar[int]
    BUSY_MISSES_AS_RUN_FIELD_NUMBER: _ClassVar[int]
    FLOOR_QUARTERS_AS_RUN_FIELD_NUMBER: _ClassVar[int]
    plan: HotWaterPlanOutcome
    add_on_hot_water_wh: int
    add_on_cost_micro_eur: int
    add_on_held_wh: int
    add_on_saving_micro_eur: int
    add_on_saving_low_micro_eur: int
    add_on_saving_high_micro_eur: int
    cop_centi: int
    cop_low_centi: int
    cop_high_centi: int
    window_saving_micro_eur: int
    windows_scored_at_spot: bool
    windows_planned: int
    charges_as_run: int
    busy_times: int
    busy_misses: int
    floor_quarters: int
    add_on_hold_unguarded_quarters: int
    max_windows_per_day: int
    extra_charges_per_day: int
    floor_centidegrees: int
    floor_answered: bool
    margin_centidegrees: int
    add_on_hold: bool
    windows: bool
    max_block_minutes: int
    min_block_minutes: int
    max_blocks_per_day: int
    charges_under_plan: int
    busy_misses_as_run: int
    floor_quarters_as_run: int
    def __init__(self, plan: _Optional[_Union[HotWaterPlanOutcome, str]] = ..., add_on_hot_water_wh: _Optional[int] = ..., add_on_cost_micro_eur: _Optional[int] = ..., add_on_held_wh: _Optional[int] = ..., add_on_saving_micro_eur: _Optional[int] = ..., add_on_saving_low_micro_eur: _Optional[int] = ..., add_on_saving_high_micro_eur: _Optional[int] = ..., cop_centi: _Optional[int] = ..., cop_low_centi: _Optional[int] = ..., cop_high_centi: _Optional[int] = ..., window_saving_micro_eur: _Optional[int] = ..., windows_scored_at_spot: _Optional[bool] = ..., windows_planned: _Optional[int] = ..., charges_as_run: _Optional[int] = ..., busy_times: _Optional[int] = ..., busy_misses: _Optional[int] = ..., floor_quarters: _Optional[int] = ..., add_on_hold_unguarded_quarters: _Optional[int] = ..., max_windows_per_day: _Optional[int] = ..., extra_charges_per_day: _Optional[int] = ..., floor_centidegrees: _Optional[int] = ..., floor_answered: _Optional[bool] = ..., margin_centidegrees: _Optional[int] = ..., add_on_hold: _Optional[bool] = ..., windows: _Optional[bool] = ..., max_block_minutes: _Optional[int] = ..., min_block_minutes: _Optional[int] = ..., max_blocks_per_day: _Optional[int] = ..., charges_under_plan: _Optional[int] = ..., busy_misses_as_run: _Optional[int] = ..., floor_quarters_as_run: _Optional[int] = ...) -> None: ...

class HotWaterBusyTimes(_message.Message):
    __slots__ = ("plant_id", "learnt", "set", "set_weekdays", "withheld", "learnt_days", "revision")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    LEARNT_FIELD_NUMBER: _ClassVar[int]
    SET_FIELD_NUMBER: _ClassVar[int]
    SET_WEEKDAYS_FIELD_NUMBER: _ClassVar[int]
    WITHHELD_FIELD_NUMBER: _ClassVar[int]
    LEARNT_DAYS_FIELD_NUMBER: _ClassVar[int]
    REVISION_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    learnt: _containers.RepeatedCompositeFieldContainer[ComfortWindow]
    set: _containers.RepeatedCompositeFieldContainer[ComfortWindow]
    set_weekdays: int
    withheld: HotWaterBusyTimesWithheld
    learnt_days: int
    revision: int
    def __init__(self, plant_id: _Optional[str] = ..., learnt: _Optional[_Iterable[_Union[ComfortWindow, _Mapping]]] = ..., set: _Optional[_Iterable[_Union[ComfortWindow, _Mapping]]] = ..., set_weekdays: _Optional[int] = ..., withheld: _Optional[_Union[HotWaterBusyTimesWithheld, str]] = ..., learnt_days: _Optional[int] = ..., revision: _Optional[int] = ...) -> None: ...
