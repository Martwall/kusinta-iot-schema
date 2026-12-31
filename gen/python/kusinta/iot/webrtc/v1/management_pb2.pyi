import datetime

from google.protobuf import timestamp_pb2 as _timestamp_pb2
from kusinta.iot.access.v1 import acl_pb2 as _acl_pb2
from kusinta.iot.access.v1 import roles_pb2 as _roles_pb2
from kusinta.iot.accountlink.v1 import account_link_pb2 as _account_link_pb2
from kusinta.iot.climate.v1 import climate_pb2 as _climate_pb2
from kusinta.iot.commissioning.v1 import commissioning_pb2 as _commissioning_pb2
from kusinta.iot.common.v1 import types_pb2 as _types_pb2
from kusinta.iot.heating.v1 import heating_pb2 as _heating_pb2
from kusinta.iot.identity.v1 import identity_pb2 as _identity_pb2
from kusinta.iot.link.v1 import link_pb2 as _link_pb2
from kusinta.iot.planning.v1 import planning_pb2 as _planning_pb2
from kusinta.iot.space.v1 import space_pb2 as _space_pb2
from kusinta.iot.vendor.lorawan.v1 import lorawan_pb2 as _lorawan_pb2
from kusinta.iot.webrtc.v1 import household_pb2 as _household_pb2
from kusinta.iot.webrtc.v1 import invite_pb2 as _invite_pb2
from kusinta.iot.webrtc.v1 import members_pb2 as _members_pb2
from google.protobuf.internal import containers as _containers
from google.protobuf.internal import enum_type_wrapper as _enum_type_wrapper
from google.protobuf import descriptor as _descriptor
from google.protobuf import message as _message
from collections.abc import Iterable as _Iterable, Mapping as _Mapping
from typing import ClassVar as _ClassVar, Optional as _Optional, Union as _Union

DESCRIPTOR: _descriptor.FileDescriptor

class BuildingRoomKind(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    BUILDING_ROOM_KIND_UNSPECIFIED: _ClassVar[BuildingRoomKind]
    BUILDING_ROOM_KIND_HOMES: _ClassVar[BuildingRoomKind]
    BUILDING_ROOM_KIND_COMMON_AREAS: _ClassVar[BuildingRoomKind]
BUILDING_ROOM_KIND_UNSPECIFIED: BuildingRoomKind
BUILDING_ROOM_KIND_HOMES: BuildingRoomKind
BUILDING_ROOM_KIND_COMMON_AREAS: BuildingRoomKind

class CreateSpace(_message.Message):
    __slots__ = ("space_type", "name", "description", "floor", "parent_space_id", "time_zone", "room_type")
    SPACE_TYPE_FIELD_NUMBER: _ClassVar[int]
    NAME_FIELD_NUMBER: _ClassVar[int]
    DESCRIPTION_FIELD_NUMBER: _ClassVar[int]
    FLOOR_FIELD_NUMBER: _ClassVar[int]
    PARENT_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    TIME_ZONE_FIELD_NUMBER: _ClassVar[int]
    ROOM_TYPE_FIELD_NUMBER: _ClassVar[int]
    space_type: _types_pb2.SpaceType
    name: str
    description: str
    floor: int
    parent_space_id: _identity_pb2.SpaceId
    time_zone: str
    room_type: _space_pb2.RoomType
    def __init__(self, space_type: _Optional[_Union[_types_pb2.SpaceType, str]] = ..., name: _Optional[str] = ..., description: _Optional[str] = ..., floor: _Optional[int] = ..., parent_space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., time_zone: _Optional[str] = ..., room_type: _Optional[_Union[_space_pb2.RoomType, str]] = ...) -> None: ...

class UpdateSpace(_message.Message):
    __slots__ = ("space_id", "space_type", "name", "description", "floor", "parent_space_id", "detach", "time_zone", "room_type")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    SPACE_TYPE_FIELD_NUMBER: _ClassVar[int]
    NAME_FIELD_NUMBER: _ClassVar[int]
    DESCRIPTION_FIELD_NUMBER: _ClassVar[int]
    FLOOR_FIELD_NUMBER: _ClassVar[int]
    PARENT_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    DETACH_FIELD_NUMBER: _ClassVar[int]
    TIME_ZONE_FIELD_NUMBER: _ClassVar[int]
    ROOM_TYPE_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    space_type: _types_pb2.SpaceType
    name: str
    description: str
    floor: int
    parent_space_id: _identity_pb2.SpaceId
    detach: bool
    time_zone: str
    room_type: _space_pb2.RoomType
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., space_type: _Optional[_Union[_types_pb2.SpaceType, str]] = ..., name: _Optional[str] = ..., description: _Optional[str] = ..., floor: _Optional[int] = ..., parent_space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., detach: _Optional[bool] = ..., time_zone: _Optional[str] = ..., room_type: _Optional[_Union[_space_pb2.RoomType, str]] = ...) -> None: ...

class DeleteSpace(_message.Message):
    __slots__ = ("space_id", "cascade")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    CASCADE_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    cascade: bool
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., cascade: _Optional[bool] = ...) -> None: ...

class AssignUserToSpace(_message.Message):
    __slots__ = ("space_id", "user_id", "relation")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    USER_ID_FIELD_NUMBER: _ClassVar[int]
    RELATION_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    user_id: _identity_pb2.UserId
    relation: _roles_pb2.MembershipRelation
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., user_id: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ..., relation: _Optional[_Union[_roles_pb2.MembershipRelation, str]] = ...) -> None: ...

class RemoveUserFromSpace(_message.Message):
    __slots__ = ("space_id", "user_id")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    USER_ID_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    user_id: _identity_pb2.UserId
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., user_id: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ...) -> None: ...

class PlaceDeviceInSpace(_message.Message):
    __slots__ = ("device_id", "space_id")
    DEVICE_ID_FIELD_NUMBER: _ClassVar[int]
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    device_id: _identity_pb2.DeviceId
    space_id: _identity_pb2.SpaceId
    def __init__(self, device_id: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class RemoveDeviceFromSpace(_message.Message):
    __slots__ = ("device_id", "space_id")
    DEVICE_ID_FIELD_NUMBER: _ClassVar[int]
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    device_id: _identity_pb2.DeviceId
    space_id: _identity_pb2.SpaceId
    def __init__(self, device_id: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class ClaimDevice(_message.Message):
    __slots__ = ("device_id", "ownership", "initial_space_id", "possession_proof")
    DEVICE_ID_FIELD_NUMBER: _ClassVar[int]
    OWNERSHIP_FIELD_NUMBER: _ClassVar[int]
    INITIAL_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    POSSESSION_PROOF_FIELD_NUMBER: _ClassVar[int]
    device_id: _identity_pb2.DeviceId
    ownership: _types_pb2.DeviceOwnershipType
    initial_space_id: _identity_pb2.SpaceId
    possession_proof: str
    def __init__(self, device_id: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., ownership: _Optional[_Union[_types_pb2.DeviceOwnershipType, str]] = ..., initial_space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., possession_proof: _Optional[str] = ...) -> None: ...

class ReleaseDevice(_message.Message):
    __slots__ = ("device_id",)
    DEVICE_ID_FIELD_NUMBER: _ClassVar[int]
    device_id: _identity_pb2.DeviceId
    def __init__(self, device_id: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ...) -> None: ...

class ProvisionDevice(_message.Message):
    __slots__ = ("connector_id", "lorawan", "initial_space_id", "ownership", "replace")
    CONNECTOR_ID_FIELD_NUMBER: _ClassVar[int]
    LORAWAN_FIELD_NUMBER: _ClassVar[int]
    INITIAL_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    OWNERSHIP_FIELD_NUMBER: _ClassVar[int]
    REPLACE_FIELD_NUMBER: _ClassVar[int]
    connector_id: _identity_pb2.ConnectorId
    lorawan: _lorawan_pb2.LorawanProvisioning
    initial_space_id: _identity_pb2.SpaceId
    ownership: _types_pb2.DeviceOwnershipType
    replace: bool
    def __init__(self, connector_id: _Optional[_Union[_identity_pb2.ConnectorId, _Mapping]] = ..., lorawan: _Optional[_Union[_lorawan_pb2.LorawanProvisioning, _Mapping]] = ..., initial_space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., ownership: _Optional[_Union[_types_pb2.DeviceOwnershipType, str]] = ..., replace: _Optional[bool] = ...) -> None: ...

class DeprovisionDevice(_message.Message):
    __slots__ = ("connector_id", "lorawan_dev_eui")
    CONNECTOR_ID_FIELD_NUMBER: _ClassVar[int]
    LORAWAN_DEV_EUI_FIELD_NUMBER: _ClassVar[int]
    connector_id: _identity_pb2.ConnectorId
    lorawan_dev_eui: str
    def __init__(self, connector_id: _Optional[_Union[_identity_pb2.ConnectorId, _Mapping]] = ..., lorawan_dev_eui: _Optional[str] = ...) -> None: ...

class ListProvisionedDevices(_message.Message):
    __slots__ = ()
    def __init__(self) -> None: ...

class ProvisionedDevice(_message.Message):
    __slots__ = ("connector_id", "model_id", "initial_space_id", "ownership", "provisioned_at", "lorawan_dev_eui")
    CONNECTOR_ID_FIELD_NUMBER: _ClassVar[int]
    MODEL_ID_FIELD_NUMBER: _ClassVar[int]
    INITIAL_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    OWNERSHIP_FIELD_NUMBER: _ClassVar[int]
    PROVISIONED_AT_FIELD_NUMBER: _ClassVar[int]
    LORAWAN_DEV_EUI_FIELD_NUMBER: _ClassVar[int]
    connector_id: _identity_pb2.ConnectorId
    model_id: str
    initial_space_id: _identity_pb2.SpaceId
    ownership: _types_pb2.DeviceOwnershipType
    provisioned_at: _timestamp_pb2.Timestamp
    lorawan_dev_eui: str
    def __init__(self, connector_id: _Optional[_Union[_identity_pb2.ConnectorId, _Mapping]] = ..., model_id: _Optional[str] = ..., initial_space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., ownership: _Optional[_Union[_types_pb2.DeviceOwnershipType, str]] = ..., provisioned_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., lorawan_dev_eui: _Optional[str] = ...) -> None: ...

class ProvisionedDevices(_message.Message):
    __slots__ = ("devices",)
    DEVICES_FIELD_NUMBER: _ClassVar[int]
    devices: _containers.RepeatedCompositeFieldContainer[ProvisionedDevice]
    def __init__(self, devices: _Optional[_Iterable[_Union[ProvisionedDevice, _Mapping]]] = ...) -> None: ...

class ListSpaces(_message.Message):
    __slots__ = ("root_space_id",)
    ROOT_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    root_space_id: _identity_pb2.SpaceId
    def __init__(self, root_space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class SpaceTree(_message.Message):
    __slots__ = ("spaces",)
    SPACES_FIELD_NUMBER: _ClassVar[int]
    spaces: _containers.RepeatedCompositeFieldContainer[_space_pb2.Space]
    def __init__(self, spaces: _Optional[_Iterable[_Union[_space_pb2.Space, _Mapping]]] = ...) -> None: ...

class ManagementAck(_message.Message):
    __slots__ = ()
    def __init__(self) -> None: ...

class CreateDeviceLink(_message.Message):
    __slots__ = ("sender", "receiver", "function", "mode", "settings")
    SENDER_FIELD_NUMBER: _ClassVar[int]
    RECEIVER_FIELD_NUMBER: _ClassVar[int]
    FUNCTION_FIELD_NUMBER: _ClassVar[int]
    MODE_FIELD_NUMBER: _ClassVar[int]
    SETTINGS_FIELD_NUMBER: _ClassVar[int]
    sender: _identity_pb2.DeviceId
    receiver: _identity_pb2.DeviceId
    function: _link_pb2.LinkFunction
    mode: _link_pb2.LinkMode
    settings: _link_pb2.LinkSettings
    def __init__(self, sender: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., receiver: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., function: _Optional[_Union[_link_pb2.LinkFunction, str]] = ..., mode: _Optional[_Union[_link_pb2.LinkMode, str]] = ..., settings: _Optional[_Union[_link_pb2.LinkSettings, _Mapping]] = ...) -> None: ...

class RemoveDeviceLink(_message.Message):
    __slots__ = ("link_id",)
    LINK_ID_FIELD_NUMBER: _ClassVar[int]
    link_id: str
    def __init__(self, link_id: _Optional[str] = ...) -> None: ...

class UpdateDeviceLink(_message.Message):
    __slots__ = ("link_id", "settings")
    LINK_ID_FIELD_NUMBER: _ClassVar[int]
    SETTINGS_FIELD_NUMBER: _ClassVar[int]
    link_id: str
    settings: _link_pb2.LinkSettings
    def __init__(self, link_id: _Optional[str] = ..., settings: _Optional[_Union[_link_pb2.LinkSettings, _Mapping]] = ...) -> None: ...

class ListDeviceLinks(_message.Message):
    __slots__ = ("device_id",)
    DEVICE_ID_FIELD_NUMBER: _ClassVar[int]
    device_id: _identity_pb2.DeviceId
    def __init__(self, device_id: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ...) -> None: ...

class SetRoomTarget(_message.Message):
    __slots__ = ("room_id", "target_centidegrees")
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    TARGET_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    room_id: _identity_pb2.SpaceId
    target_centidegrees: int
    def __init__(self, room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., target_centidegrees: _Optional[int] = ...) -> None: ...

class RoomSensors(_message.Message):
    __slots__ = ("sensor_ids",)
    SENSOR_IDS_FIELD_NUMBER: _ClassVar[int]
    sensor_ids: _containers.RepeatedCompositeFieldContainer[_identity_pb2.DeviceId]
    def __init__(self, sensor_ids: _Optional[_Iterable[_Union[_identity_pb2.DeviceId, _Mapping]]] = ...) -> None: ...

class RoomLimits(_message.Message):
    __slots__ = ("min_centidegrees", "max_centidegrees")
    MIN_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    MAX_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    min_centidegrees: int
    max_centidegrees: int
    def __init__(self, min_centidegrees: _Optional[int] = ..., max_centidegrees: _Optional[int] = ...) -> None: ...

class RoomLimitValue(_message.Message):
    __slots__ = ("centidegrees",)
    CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    centidegrees: int
    def __init__(self, centidegrees: _Optional[int] = ...) -> None: ...

class ConfigureRoomClimate(_message.Message):
    __slots__ = ("room_id", "limits", "sensors", "lock_device_controls", "away_min", "move_in_target", "accept_below_threshold")
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    LIMITS_FIELD_NUMBER: _ClassVar[int]
    SENSORS_FIELD_NUMBER: _ClassVar[int]
    LOCK_DEVICE_CONTROLS_FIELD_NUMBER: _ClassVar[int]
    AWAY_MIN_FIELD_NUMBER: _ClassVar[int]
    MOVE_IN_TARGET_FIELD_NUMBER: _ClassVar[int]
    ACCEPT_BELOW_THRESHOLD_FIELD_NUMBER: _ClassVar[int]
    room_id: _identity_pb2.SpaceId
    limits: RoomLimits
    sensors: RoomSensors
    lock_device_controls: bool
    away_min: RoomLimitValue
    move_in_target: RoomLimitValue
    accept_below_threshold: bool
    def __init__(self, room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., limits: _Optional[_Union[RoomLimits, _Mapping]] = ..., sensors: _Optional[_Union[RoomSensors, _Mapping]] = ..., lock_device_controls: _Optional[bool] = ..., away_min: _Optional[_Union[RoomLimitValue, _Mapping]] = ..., move_in_target: _Optional[_Union[RoomLimitValue, _Mapping]] = ..., accept_below_threshold: _Optional[bool] = ...) -> None: ...

class SetInnerRoomLimits(_message.Message):
    __slots__ = ("room_id", "limits")
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    LIMITS_FIELD_NUMBER: _ClassVar[int]
    room_id: _identity_pb2.SpaceId
    limits: _climate_pb2.InnerRoomLimits
    def __init__(self, room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., limits: _Optional[_Union[_climate_pb2.InnerRoomLimits, _Mapping]] = ...) -> None: ...

class SetResidentSensors(_message.Message):
    __slots__ = ("room_id", "sensors")
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    SENSORS_FIELD_NUMBER: _ClassVar[int]
    room_id: _identity_pb2.SpaceId
    sensors: RoomSensors
    def __init__(self, room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., sensors: _Optional[_Union[RoomSensors, _Mapping]] = ...) -> None: ...

class SetComfortPreference(_message.Message):
    __slots__ = ("space_id", "preference")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    PREFERENCE_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    preference: _climate_pb2.ComfortPreference
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., preference: _Optional[_Union[_climate_pb2.ComfortPreference, _Mapping]] = ...) -> None: ...

class SetClimateMode(_message.Message):
    __slots__ = ("space_id", "kind", "setback_centidegrees", "starts_at", "ends_at")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    KIND_FIELD_NUMBER: _ClassVar[int]
    SETBACK_CENTIDEGREES_FIELD_NUMBER: _ClassVar[int]
    STARTS_AT_FIELD_NUMBER: _ClassVar[int]
    ENDS_AT_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    kind: _climate_pb2.ClimateModeKind
    setback_centidegrees: int
    starts_at: _timestamp_pb2.Timestamp
    ends_at: _timestamp_pb2.Timestamp
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., kind: _Optional[_Union[_climate_pb2.ClimateModeKind, str]] = ..., setback_centidegrees: _Optional[int] = ..., starts_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., ends_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class ListRoomClimates(_message.Message):
    __slots__ = ("root_space_id",)
    ROOT_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    root_space_id: _identity_pb2.SpaceId
    def __init__(self, root_space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class GetRoomHistory(_message.Message):
    __slots__ = ("room_id", "from_time", "to_time", "resolution")
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    FROM_TIME_FIELD_NUMBER: _ClassVar[int]
    TO_TIME_FIELD_NUMBER: _ClassVar[int]
    RESOLUTION_FIELD_NUMBER: _ClassVar[int]
    room_id: _identity_pb2.SpaceId
    from_time: _timestamp_pb2.Timestamp
    to_time: _timestamp_pb2.Timestamp
    resolution: _climate_pb2.RoomHistoryResolution
    def __init__(self, room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., from_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., to_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., resolution: _Optional[_Union[_climate_pb2.RoomHistoryResolution, str]] = ...) -> None: ...

class GetRoomReasonSummary(_message.Message):
    __slots__ = ("room_id", "period", "from_time", "to_time")
    ROOM_ID_FIELD_NUMBER: _ClassVar[int]
    PERIOD_FIELD_NUMBER: _ClassVar[int]
    FROM_TIME_FIELD_NUMBER: _ClassVar[int]
    TO_TIME_FIELD_NUMBER: _ClassVar[int]
    room_id: _identity_pb2.SpaceId
    period: _climate_pb2.ClimateSummaryPeriod
    from_time: _timestamp_pb2.Timestamp
    to_time: _timestamp_pb2.Timestamp
    def __init__(self, room_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., period: _Optional[_Union[_climate_pb2.ClimateSummaryPeriod, str]] = ..., from_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., to_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class GetPlantHistory(_message.Message):
    __slots__ = ("plant_id", "from_time", "to_time", "resolution")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    FROM_TIME_FIELD_NUMBER: _ClassVar[int]
    TO_TIME_FIELD_NUMBER: _ClassVar[int]
    RESOLUTION_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    from_time: _timestamp_pb2.Timestamp
    to_time: _timestamp_pb2.Timestamp
    resolution: _climate_pb2.RoomHistoryResolution
    def __init__(self, plant_id: _Optional[str] = ..., from_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., to_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., resolution: _Optional[_Union[_climate_pb2.RoomHistoryResolution, str]] = ...) -> None: ...

class GetBuildingPlanning(_message.Message):
    __slots__ = ("space_id",)
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class PutBuildingPlanning(_message.Message):
    __slots__ = ("space_id", "bidding_zone", "forecast_cell", "inputs_off")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    BIDDING_ZONE_FIELD_NUMBER: _ClassVar[int]
    FORECAST_CELL_FIELD_NUMBER: _ClassVar[int]
    INPUTS_OFF_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    bidding_zone: str
    forecast_cell: _planning_pb2.ForecastCell
    inputs_off: bool
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., bidding_zone: _Optional[str] = ..., forecast_cell: _Optional[_Union[_planning_pb2.ForecastCell, _Mapping]] = ..., inputs_off: _Optional[bool] = ...) -> None: ...

class BuildingPlanning(_message.Message):
    __slots__ = ("space_id", "bidding_zone", "forecast_cell", "inputs_off", "prices_through", "forecast_issued_at", "stale")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    BIDDING_ZONE_FIELD_NUMBER: _ClassVar[int]
    FORECAST_CELL_FIELD_NUMBER: _ClassVar[int]
    INPUTS_OFF_FIELD_NUMBER: _ClassVar[int]
    PRICES_THROUGH_FIELD_NUMBER: _ClassVar[int]
    FORECAST_ISSUED_AT_FIELD_NUMBER: _ClassVar[int]
    STALE_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    bidding_zone: str
    forecast_cell: _planning_pb2.ForecastCell
    inputs_off: bool
    prices_through: _timestamp_pb2.Timestamp
    forecast_issued_at: _timestamp_pb2.Timestamp
    stale: bool
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., bidding_zone: _Optional[str] = ..., forecast_cell: _Optional[_Union[_planning_pb2.ForecastCell, _Mapping]] = ..., inputs_off: _Optional[bool] = ..., prices_through: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., forecast_issued_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., stale: _Optional[bool] = ...) -> None: ...

class GetBuildingRoomLimits(_message.Message):
    __slots__ = ("space_id",)
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class SetBuildingRoomLimits(_message.Message):
    __slots__ = ("space_id", "kind", "limits", "accept_below_threshold", "apply_to_rooms")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    KIND_FIELD_NUMBER: _ClassVar[int]
    LIMITS_FIELD_NUMBER: _ClassVar[int]
    ACCEPT_BELOW_THRESHOLD_FIELD_NUMBER: _ClassVar[int]
    APPLY_TO_ROOMS_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    kind: BuildingRoomKind
    limits: RoomLimits
    accept_below_threshold: bool
    apply_to_rooms: bool
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., kind: _Optional[_Union[BuildingRoomKind, str]] = ..., limits: _Optional[_Union[RoomLimits, _Mapping]] = ..., accept_below_threshold: _Optional[bool] = ..., apply_to_rooms: _Optional[bool] = ...) -> None: ...

class BuildingRoomLimits(_message.Message):
    __slots__ = ("space_id", "homes", "common_areas", "rooms_applied")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    HOMES_FIELD_NUMBER: _ClassVar[int]
    COMMON_AREAS_FIELD_NUMBER: _ClassVar[int]
    ROOMS_APPLIED_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    homes: _climate_pb2.BuildingLimits
    common_areas: _climate_pb2.BuildingLimits
    rooms_applied: int
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., homes: _Optional[_Union[_climate_pb2.BuildingLimits, _Mapping]] = ..., common_areas: _Optional[_Union[_climate_pb2.BuildingLimits, _Mapping]] = ..., rooms_applied: _Optional[int] = ...) -> None: ...

class GetDayAheadPrices(_message.Message):
    __slots__ = ("space_id", "from_time", "to_time")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    FROM_TIME_FIELD_NUMBER: _ClassVar[int]
    TO_TIME_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    from_time: _timestamp_pb2.Timestamp
    to_time: _timestamp_pb2.Timestamp
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., from_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., to_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class DayAheadPrices(_message.Message):
    __slots__ = ("bidding_zone", "prices", "exchange_rates")
    BIDDING_ZONE_FIELD_NUMBER: _ClassVar[int]
    PRICES_FIELD_NUMBER: _ClassVar[int]
    EXCHANGE_RATES_FIELD_NUMBER: _ClassVar[int]
    bidding_zone: str
    prices: _containers.RepeatedCompositeFieldContainer[_planning_pb2.PriceInterval]
    exchange_rates: _containers.RepeatedCompositeFieldContainer[_planning_pb2.ExchangeRate]
    def __init__(self, bidding_zone: _Optional[str] = ..., prices: _Optional[_Iterable[_Union[_planning_pb2.PriceInterval, _Mapping]]] = ..., exchange_rates: _Optional[_Iterable[_Union[_planning_pb2.ExchangeRate, _Mapping]]] = ...) -> None: ...

class GetSpaceAddress(_message.Message):
    __slots__ = ("space_id",)
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class PutSpaceAddress(_message.Message):
    __slots__ = ("space_id", "address")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    ADDRESS_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    address: PostalAddress
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., address: _Optional[_Union[PostalAddress, _Mapping]] = ...) -> None: ...

class PostalAddress(_message.Message):
    __slots__ = ("street", "postal_code", "town", "country")
    STREET_FIELD_NUMBER: _ClassVar[int]
    POSTAL_CODE_FIELD_NUMBER: _ClassVar[int]
    TOWN_FIELD_NUMBER: _ClassVar[int]
    COUNTRY_FIELD_NUMBER: _ClassVar[int]
    street: str
    postal_code: str
    town: str
    country: str
    def __init__(self, street: _Optional[str] = ..., postal_code: _Optional[str] = ..., town: _Optional[str] = ..., country: _Optional[str] = ...) -> None: ...

class SpaceAddress(_message.Message):
    __slots__ = ("space_id", "address")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    ADDRESS_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    address: PostalAddress
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., address: _Optional[_Union[PostalAddress, _Mapping]] = ...) -> None: ...

class PrivacyDisclosure(_message.Message):
    __slots__ = ("space_id", "service_parties", "climate_summary_period", "owner_organisation_name", "names_withheld", "staff_appointments", "commissioning_grants", "building_electricity")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    SERVICE_PARTIES_FIELD_NUMBER: _ClassVar[int]
    CLIMATE_SUMMARY_PERIOD_FIELD_NUMBER: _ClassVar[int]
    OWNER_ORGANISATION_NAME_FIELD_NUMBER: _ClassVar[int]
    NAMES_WITHHELD_FIELD_NUMBER: _ClassVar[int]
    STAFF_APPOINTMENTS_FIELD_NUMBER: _ClassVar[int]
    COMMISSIONING_GRANTS_FIELD_NUMBER: _ClassVar[int]
    BUILDING_ELECTRICITY_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    service_parties: _containers.RepeatedCompositeFieldContainer[ServiceParty]
    climate_summary_period: _climate_pb2.ClimateSummaryPeriod
    owner_organisation_name: str
    names_withheld: bool
    staff_appointments: _containers.RepeatedCompositeFieldContainer[_household_pb2.StaffAppointment]
    commissioning_grants: _containers.RepeatedCompositeFieldContainer[_commissioning_pb2.CommissioningGrantRecord]
    building_electricity: _containers.RepeatedCompositeFieldContainer[BuildingElectricityDisclosure]
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., service_parties: _Optional[_Iterable[_Union[ServiceParty, _Mapping]]] = ..., climate_summary_period: _Optional[_Union[_climate_pb2.ClimateSummaryPeriod, str]] = ..., owner_organisation_name: _Optional[str] = ..., names_withheld: _Optional[bool] = ..., staff_appointments: _Optional[_Iterable[_Union[_household_pb2.StaffAppointment, _Mapping]]] = ..., commissioning_grants: _Optional[_Iterable[_Union[_commissioning_pb2.CommissioningGrantRecord, _Mapping]]] = ..., building_electricity: _Optional[_Iterable[_Union[BuildingElectricityDisclosure, _Mapping]]] = ...) -> None: ...

class BuildingElectricityDisclosure(_message.Message):
    __slots__ = ("common_area", "includes_homes", "finest_resolution", "live_given")
    COMMON_AREA_FIELD_NUMBER: _ClassVar[int]
    INCLUDES_HOMES_FIELD_NUMBER: _ClassVar[int]
    FINEST_RESOLUTION_FIELD_NUMBER: _ClassVar[int]
    LIVE_GIVEN_FIELD_NUMBER: _ClassVar[int]
    common_area: bool
    includes_homes: bool
    finest_resolution: _heating_pb2.ElectricityResolution
    live_given: bool
    def __init__(self, common_area: _Optional[bool] = ..., includes_homes: _Optional[bool] = ..., finest_resolution: _Optional[_Union[_heating_pb2.ElectricityResolution, str]] = ..., live_given: _Optional[bool] = ...) -> None: ...

class ServiceParty(_message.Message):
    __slots__ = ("role", "signals", "names")
    ROLE_FIELD_NUMBER: _ClassVar[int]
    SIGNALS_FIELD_NUMBER: _ClassVar[int]
    NAMES_FIELD_NUMBER: _ClassVar[int]
    role: _roles_pb2.Role
    signals: _containers.RepeatedScalarFieldContainer[_acl_pb2.ServiceSignal]
    names: _containers.RepeatedScalarFieldContainer[str]
    def __init__(self, role: _Optional[_Union[_roles_pb2.Role, str]] = ..., signals: _Optional[_Iterable[_Union[_acl_pb2.ServiceSignal, str]]] = ..., names: _Optional[_Iterable[str]] = ...) -> None: ...

class GetPrivacyDisclosure(_message.Message):
    __slots__ = ("space_id",)
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class GetApartmentClimateSummary(_message.Message):
    __slots__ = ("apartment_id", "period", "from_time", "to_time")
    APARTMENT_ID_FIELD_NUMBER: _ClassVar[int]
    PERIOD_FIELD_NUMBER: _ClassVar[int]
    FROM_TIME_FIELD_NUMBER: _ClassVar[int]
    TO_TIME_FIELD_NUMBER: _ClassVar[int]
    apartment_id: _identity_pb2.SpaceId
    period: _climate_pb2.ClimateSummaryPeriod
    from_time: _timestamp_pb2.Timestamp
    to_time: _timestamp_pb2.Timestamp
    def __init__(self, apartment_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., period: _Optional[_Union[_climate_pb2.ClimateSummaryPeriod, str]] = ..., from_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., to_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class ReconnectConnector(_message.Message):
    __slots__ = ("connector_id",)
    CONNECTOR_ID_FIELD_NUMBER: _ClassVar[int]
    connector_id: _identity_pb2.ConnectorId
    def __init__(self, connector_id: _Optional[_Union[_identity_pb2.ConnectorId, _Mapping]] = ...) -> None: ...

class ListHeating(_message.Message):
    __slots__ = ("root_space_id",)
    ROOT_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    root_space_id: _identity_pb2.SpaceId
    def __init__(self, root_space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class PutHeatingPlant(_message.Message):
    __slots__ = ("plant",)
    PLANT_FIELD_NUMBER: _ClassVar[int]
    plant: _heating_pb2.HeatingPlant
    def __init__(self, plant: _Optional[_Union[_heating_pb2.HeatingPlant, _Mapping]] = ...) -> None: ...

class PutHeatingCircuit(_message.Message):
    __slots__ = ("circuit",)
    CIRCUIT_FIELD_NUMBER: _ClassVar[int]
    circuit: _heating_pb2.HeatingCircuit
    def __init__(self, circuit: _Optional[_Union[_heating_pb2.HeatingCircuit, _Mapping]] = ...) -> None: ...

class PutFloorZone(_message.Message):
    __slots__ = ("zone",)
    ZONE_FIELD_NUMBER: _ClassVar[int]
    zone: _heating_pb2.FloorZone
    def __init__(self, zone: _Optional[_Union[_heating_pb2.FloorZone, _Mapping]] = ...) -> None: ...

class PutComfortLoad(_message.Message):
    __slots__ = ("comfort_load",)
    COMFORT_LOAD_FIELD_NUMBER: _ClassVar[int]
    comfort_load: _heating_pb2.ComfortLoad
    def __init__(self, comfort_load: _Optional[_Union[_heating_pb2.ComfortLoad, _Mapping]] = ...) -> None: ...

class PutElectricityMeter(_message.Message):
    __slots__ = ("meter",)
    METER_FIELD_NUMBER: _ClassVar[int]
    meter: _heating_pb2.ElectricityMeter
    def __init__(self, meter: _Optional[_Union[_heating_pb2.ElectricityMeter, _Mapping]] = ...) -> None: ...

class GetSpaceElectricity(_message.Message):
    __slots__ = ("space_id", "from_time", "to_time", "resolution")
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    FROM_TIME_FIELD_NUMBER: _ClassVar[int]
    TO_TIME_FIELD_NUMBER: _ClassVar[int]
    RESOLUTION_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    from_time: _timestamp_pb2.Timestamp
    to_time: _timestamp_pb2.Timestamp
    resolution: _heating_pb2.ElectricityResolution
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., from_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., to_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., resolution: _Optional[_Union[_heating_pb2.ElectricityResolution, str]] = ...) -> None: ...

class RemoveHeatingRecord(_message.Message):
    __slots__ = ("id", "revision")
    ID_FIELD_NUMBER: _ClassVar[int]
    REVISION_FIELD_NUMBER: _ClassVar[int]
    id: str
    revision: int
    def __init__(self, id: _Optional[str] = ..., revision: _Optional[int] = ...) -> None: ...

class SetComfortWindows(_message.Message):
    __slots__ = ("comfort_load_id", "windows", "windows_revision")
    COMFORT_LOAD_ID_FIELD_NUMBER: _ClassVar[int]
    WINDOWS_FIELD_NUMBER: _ClassVar[int]
    WINDOWS_REVISION_FIELD_NUMBER: _ClassVar[int]
    comfort_load_id: str
    windows: _containers.RepeatedCompositeFieldContainer[_heating_pb2.ComfortWindow]
    windows_revision: int
    def __init__(self, comfort_load_id: _Optional[str] = ..., windows: _Optional[_Iterable[_Union[_heating_pb2.ComfortWindow, _Mapping]]] = ..., windows_revision: _Optional[int] = ...) -> None: ...

class SetPriceRuleMode(_message.Message):
    __slots__ = ("plant_id", "rule", "mode", "price_rules_revision")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    RULE_FIELD_NUMBER: _ClassVar[int]
    MODE_FIELD_NUMBER: _ClassVar[int]
    PRICE_RULES_REVISION_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    rule: _heating_pb2.PriceRule
    mode: _heating_pb2.PriceRuleMode
    price_rules_revision: int
    def __init__(self, plant_id: _Optional[str] = ..., rule: _Optional[_Union[_heating_pb2.PriceRule, str]] = ..., mode: _Optional[_Union[_heating_pb2.PriceRuleMode, str]] = ..., price_rules_revision: _Optional[int] = ...) -> None: ...

class ReleaseHeatBlock(_message.Message):
    __slots__ = ("plant_id", "hold_off_minutes", "rule")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    HOLD_OFF_MINUTES_FIELD_NUMBER: _ClassVar[int]
    RULE_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    hold_off_minutes: int
    rule: _heating_pb2.PriceRule
    def __init__(self, plant_id: _Optional[str] = ..., hold_off_minutes: _Optional[int] = ..., rule: _Optional[_Union[_heating_pb2.PriceRule, str]] = ...) -> None: ...

class ListHeatBlockStatus(_message.Message):
    __slots__ = ("root_space_id",)
    ROOT_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    root_space_id: _identity_pb2.SpaceId
    def __init__(self, root_space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class GetHeatBlockHistory(_message.Message):
    __slots__ = ("plant_id", "from_time", "to_time")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    FROM_TIME_FIELD_NUMBER: _ClassVar[int]
    TO_TIME_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    from_time: _timestamp_pb2.Timestamp
    to_time: _timestamp_pb2.Timestamp
    def __init__(self, plant_id: _Optional[str] = ..., from_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., to_time: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class GetShadowSummary(_message.Message):
    __slots__ = ("home_id", "rule", "from_date", "to_date")
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    RULE_FIELD_NUMBER: _ClassVar[int]
    FROM_DATE_FIELD_NUMBER: _ClassVar[int]
    TO_DATE_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    rule: _heating_pb2.PriceRule
    from_date: str
    to_date: str
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., rule: _Optional[_Union[_heating_pb2.PriceRule, str]] = ..., from_date: _Optional[str] = ..., to_date: _Optional[str] = ...) -> None: ...

class GetEnergyPriceAdder(_message.Message):
    __slots__ = ("payer",)
    PAYER_FIELD_NUMBER: _ClassVar[int]
    payer: _heating_pb2.EnergyPricePayer
    def __init__(self, payer: _Optional[_Union[_heating_pb2.EnergyPricePayer, _Mapping]] = ...) -> None: ...

class SetEnergyPriceAdder(_message.Message):
    __slots__ = ("payer", "micro_per_kwh", "currency")
    PAYER_FIELD_NUMBER: _ClassVar[int]
    MICRO_PER_KWH_FIELD_NUMBER: _ClassVar[int]
    CURRENCY_FIELD_NUMBER: _ClassVar[int]
    payer: _heating_pb2.EnergyPricePayer
    micro_per_kwh: int
    currency: str
    def __init__(self, payer: _Optional[_Union[_heating_pb2.EnergyPricePayer, _Mapping]] = ..., micro_per_kwh: _Optional[int] = ..., currency: _Optional[str] = ...) -> None: ...

class GetHeatCurveView(_message.Message):
    __slots__ = ("plant_id", "home_id")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    home_id: _identity_pb2.SpaceId
    def __init__(self, plant_id: _Optional[str] = ..., home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class ApplyHeatCurve(_message.Message):
    __slots__ = ("plant_id", "suggestion_id", "mode", "revert")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    SUGGESTION_ID_FIELD_NUMBER: _ClassVar[int]
    MODE_FIELD_NUMBER: _ClassVar[int]
    REVERT_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    suggestion_id: str
    mode: _heating_pb2.HeatCurveApplyMode
    revert: bool
    def __init__(self, plant_id: _Optional[str] = ..., suggestion_id: _Optional[str] = ..., mode: _Optional[_Union[_heating_pb2.HeatCurveApplyMode, str]] = ..., revert: _Optional[bool] = ...) -> None: ...

class DeclineHeatCurve(_message.Message):
    __slots__ = ("plant_id", "suggestion_id", "withdraw")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    SUGGESTION_ID_FIELD_NUMBER: _ClassVar[int]
    WITHDRAW_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    suggestion_id: str
    withdraw: bool
    def __init__(self, plant_id: _Optional[str] = ..., suggestion_id: _Optional[str] = ..., withdraw: _Optional[bool] = ...) -> None: ...

class KeepHotWaterAddOnFinding(_message.Message):
    __slots__ = ("plant_id", "finding_id", "withdraw")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    FINDING_ID_FIELD_NUMBER: _ClassVar[int]
    WITHDRAW_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    finding_id: str
    withdraw: bool
    def __init__(self, plant_id: _Optional[str] = ..., finding_id: _Optional[str] = ..., withdraw: _Optional[bool] = ...) -> None: ...

class SetHeatCurveAutomaticSavings(_message.Message):
    __slots__ = ("plant_id", "automatic_savings")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    AUTOMATIC_SAVINGS_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    automatic_savings: _heating_pb2.HeatCurveAutomaticSavings
    def __init__(self, plant_id: _Optional[str] = ..., automatic_savings: _Optional[_Union[_heating_pb2.HeatCurveAutomaticSavings, str]] = ...) -> None: ...

class SetHeatCurveUpdateMode(_message.Message):
    __slots__ = ("plant_id", "update_mode")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    UPDATE_MODE_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    update_mode: _heating_pb2.HeatCurveUpdateMode
    def __init__(self, plant_id: _Optional[str] = ..., update_mode: _Optional[_Union[_heating_pb2.HeatCurveUpdateMode, str]] = ...) -> None: ...

class HandHeatCurveSuggestion(_message.Message):
    __slots__ = ("plant_id", "suggestion_id", "technician", "withdraw")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    SUGGESTION_ID_FIELD_NUMBER: _ClassVar[int]
    TECHNICIAN_FIELD_NUMBER: _ClassVar[int]
    WITHDRAW_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    suggestion_id: str
    technician: _identity_pb2.UserId
    withdraw: bool
    def __init__(self, plant_id: _Optional[str] = ..., suggestion_id: _Optional[str] = ..., technician: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ..., withdraw: _Optional[bool] = ...) -> None: ...

class RequestAccountLinkNonce(_message.Message):
    __slots__ = ("home_id", "service")
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    SERVICE_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    service: _account_link_pb2.LinkedService
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., service: _Optional[_Union[_account_link_pb2.LinkedService, str]] = ...) -> None: ...

class ListAccountLinks(_message.Message):
    __slots__ = ("home_id",)
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class UnlinkAccount(_message.Message):
    __slots__ = ("home_id", "service")
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    SERVICE_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    service: _account_link_pb2.LinkedService
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., service: _Optional[_Union[_account_link_pb2.LinkedService, str]] = ...) -> None: ...

class ListCommissioning(_message.Message):
    __slots__ = ("space_id",)
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class PutCommissioningFact(_message.Message):
    __slots__ = ("fact",)
    FACT_FIELD_NUMBER: _ClassVar[int]
    fact: _commissioning_pb2.CommissioningFact
    def __init__(self, fact: _Optional[_Union[_commissioning_pb2.CommissioningFact, _Mapping]] = ...) -> None: ...

class RemoveCommissioningFact(_message.Message):
    __slots__ = ("fact_id", "revision")
    FACT_ID_FIELD_NUMBER: _ClassVar[int]
    REVISION_FIELD_NUMBER: _ClassVar[int]
    fact_id: str
    revision: int
    def __init__(self, fact_id: _Optional[str] = ..., revision: _Optional[int] = ...) -> None: ...

class PutHouseTemplate(_message.Message):
    __slots__ = ("template",)
    TEMPLATE_FIELD_NUMBER: _ClassVar[int]
    template: _commissioning_pb2.HouseTemplate
    def __init__(self, template: _Optional[_Union[_commissioning_pb2.HouseTemplate, _Mapping]] = ...) -> None: ...

class SetHomeTemplate(_message.Message):
    __slots__ = ("home_id", "template_id")
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    TEMPLATE_ID_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    template_id: str
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., template_id: _Optional[str] = ...) -> None: ...

class RunCommissioningTest(_message.Message):
    __slots__ = ("kind", "binding", "hold_minutes")
    KIND_FIELD_NUMBER: _ClassVar[int]
    BINDING_FIELD_NUMBER: _ClassVar[int]
    HOLD_MINUTES_FIELD_NUMBER: _ClassVar[int]
    kind: _commissioning_pb2.TestKind
    binding: _commissioning_pb2.BindingRef
    hold_minutes: int
    def __init__(self, kind: _Optional[_Union[_commissioning_pb2.TestKind, str]] = ..., binding: _Optional[_Union[_commissioning_pb2.BindingRef, _Mapping]] = ..., hold_minutes: _Optional[int] = ...) -> None: ...

class ConcludeCommissioningTest(_message.Message):
    __slots__ = ("test_id", "verdict")
    TEST_ID_FIELD_NUMBER: _ClassVar[int]
    VERDICT_FIELD_NUMBER: _ClassVar[int]
    test_id: str
    verdict: _commissioning_pb2.TestState
    def __init__(self, test_id: _Optional[str] = ..., verdict: _Optional[_Union[_commissioning_pb2.TestState, str]] = ...) -> None: ...

class ListHomeSetups(_message.Message):
    __slots__ = ("root_space_id",)
    ROOT_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    root_space_id: _identity_pb2.SpaceId
    def __init__(self, root_space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class RequestCommissioningGrant(_message.Message):
    __slots__ = ("space_id",)
    SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    space_id: _identity_pb2.SpaceId
    def __init__(self, space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class AnswerCommissioningGrant(_message.Message):
    __slots__ = ("grant_id", "accept", "starts_at", "ends_at")
    GRANT_ID_FIELD_NUMBER: _ClassVar[int]
    ACCEPT_FIELD_NUMBER: _ClassVar[int]
    STARTS_AT_FIELD_NUMBER: _ClassVar[int]
    ENDS_AT_FIELD_NUMBER: _ClassVar[int]
    grant_id: str
    accept: bool
    starts_at: _timestamp_pb2.Timestamp
    ends_at: _timestamp_pb2.Timestamp
    def __init__(self, grant_id: _Optional[str] = ..., accept: _Optional[bool] = ..., starts_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., ends_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class EndCommissioningGrant(_message.Message):
    __slots__ = ("grant_id",)
    GRANT_ID_FIELD_NUMBER: _ClassVar[int]
    grant_id: str
    def __init__(self, grant_id: _Optional[str] = ...) -> None: ...

class ListCommissioningGrants(_message.Message):
    __slots__ = ("root_space_id",)
    ROOT_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    root_space_id: _identity_pb2.SpaceId
    def __init__(self, root_space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class SetAssetOwner(_message.Message):
    __slots__ = ("device_id", "asset_owner")
    DEVICE_ID_FIELD_NUMBER: _ClassVar[int]
    ASSET_OWNER_FIELD_NUMBER: _ClassVar[int]
    device_id: _identity_pb2.DeviceId
    asset_owner: _types_pb2.AssetOwner
    def __init__(self, device_id: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., asset_owner: _Optional[_Union[_types_pb2.AssetOwner, _Mapping]] = ...) -> None: ...

class GetGatewaySettings(_message.Message):
    __slots__ = ()
    def __init__(self) -> None: ...

class SetMakerTextLanguage(_message.Message):
    __slots__ = ("language",)
    LANGUAGE_FIELD_NUMBER: _ClassVar[int]
    language: str
    def __init__(self, language: _Optional[str] = ...) -> None: ...

class GatewaySettings(_message.Message):
    __slots__ = ("maker_text_language",)
    MAKER_TEXT_LANGUAGE_FIELD_NUMBER: _ClassVar[int]
    maker_text_language: str
    def __init__(self, maker_text_language: _Optional[str] = ...) -> None: ...

class GetFloorBackupHolds(_message.Message):
    __slots__ = ("home_id",)
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class ResetFloorBackupHold(_message.Message):
    __slots__ = ("home_id", "zone_id")
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    ZONE_ID_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    zone_id: str
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., zone_id: _Optional[str] = ...) -> None: ...

class DeferOpenPlanAdvice(_message.Message):
    __slots__ = ("home_id", "advice_id", "withdraw")
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    ADVICE_ID_FIELD_NUMBER: _ClassVar[int]
    WITHDRAW_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    advice_id: str
    withdraw: bool
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., advice_id: _Optional[str] = ..., withdraw: _Optional[bool] = ...) -> None: ...

class HandOpenPlanAdvice(_message.Message):
    __slots__ = ("home_id", "advice_id", "technician", "withdraw")
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    ADVICE_ID_FIELD_NUMBER: _ClassVar[int]
    TECHNICIAN_FIELD_NUMBER: _ClassVar[int]
    WITHDRAW_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    advice_id: str
    technician: _identity_pb2.UserId
    withdraw: bool
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., advice_id: _Optional[str] = ..., technician: _Optional[_Union[_identity_pb2.UserId, _Mapping]] = ..., withdraw: _Optional[bool] = ...) -> None: ...

class GetHeatSourceHolidays(_message.Message):
    __slots__ = ("home_id",)
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ...) -> None: ...

class AnswerHeatSourceHoliday(_message.Message):
    __slots__ = ("home_id", "plant_id", "answer", "ends_at", "withdraw", "starts_at")
    HOME_ID_FIELD_NUMBER: _ClassVar[int]
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    ANSWER_FIELD_NUMBER: _ClassVar[int]
    ENDS_AT_FIELD_NUMBER: _ClassVar[int]
    WITHDRAW_FIELD_NUMBER: _ClassVar[int]
    STARTS_AT_FIELD_NUMBER: _ClassVar[int]
    home_id: _identity_pb2.SpaceId
    plant_id: str
    answer: _heating_pb2.HeatSourceHolidayAnswer
    ends_at: _timestamp_pb2.Timestamp
    withdraw: bool
    starts_at: _timestamp_pb2.Timestamp
    def __init__(self, home_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., plant_id: _Optional[str] = ..., answer: _Optional[_Union[_heating_pb2.HeatSourceHolidayAnswer, str]] = ..., ends_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., withdraw: _Optional[bool] = ..., starts_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ...) -> None: ...

class GetHotWaterBusyTimes(_message.Message):
    __slots__ = ("plant_id",)
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    def __init__(self, plant_id: _Optional[str] = ...) -> None: ...

class SetHotWaterBusyTimes(_message.Message):
    __slots__ = ("plant_id", "weekdays", "learnt_weekdays", "busy_times", "revision")
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    WEEKDAYS_FIELD_NUMBER: _ClassVar[int]
    LEARNT_WEEKDAYS_FIELD_NUMBER: _ClassVar[int]
    BUSY_TIMES_FIELD_NUMBER: _ClassVar[int]
    REVISION_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    weekdays: int
    learnt_weekdays: int
    busy_times: _containers.RepeatedCompositeFieldContainer[_heating_pb2.ComfortWindow]
    revision: int
    def __init__(self, plant_id: _Optional[str] = ..., weekdays: _Optional[int] = ..., learnt_weekdays: _Optional[int] = ..., busy_times: _Optional[_Iterable[_Union[_heating_pb2.ComfortWindow, _Mapping]]] = ..., revision: _Optional[int] = ...) -> None: ...

class ClearHotWaterBusyTimes(_message.Message):
    __slots__ = ("plant_id",)
    PLANT_ID_FIELD_NUMBER: _ClassVar[int]
    plant_id: str
    def __init__(self, plant_id: _Optional[str] = ...) -> None: ...

class ManagementRequest(_message.Message):
    __slots__ = ("create_space", "update_space", "delete_space", "assign_user_to_space", "remove_user_from_space", "place_device_in_space", "remove_device_from_space", "claim_device", "release_device", "list_spaces", "create_device_link", "remove_device_link", "list_device_links", "update_device_link", "provision_device", "set_room_target", "configure_room_climate", "set_climate_mode", "list_room_climates", "get_room_history", "get_privacy_disclosure", "get_apartment_climate_summary", "reconnect_connector", "create_invite", "resend_invite", "revoke_invite", "mark_invite_email_sent", "list_space_invites", "approve_join_request", "deny_join_request", "list_gateway_members", "set_member_role", "remove_from_gateway", "set_access_until", "set_owner_organisation", "request_promotion", "answer_promotion", "list_promotion_requests", "list_heating", "put_heating_plant", "put_heating_circuit", "put_floor_zone", "put_comfort_load", "remove_heating_record", "set_comfort_windows", "request_account_link_nonce", "list_account_links", "unlink_account", "list_commissioning", "put_commissioning_fact", "remove_commissioning_fact", "put_house_template", "set_home_template", "run_commissioning_test", "conclude_commissioning_test", "list_home_setups", "request_commissioning_grant", "answer_commissioning_grant", "end_commissioning_grant", "list_commissioning_grants", "set_asset_owner", "demote_household_admin", "start_household_handover", "confirm_household_handover", "cancel_household_handover", "list_household_handovers", "export_household_data", "set_home_name", "clear_climate_history", "set_inner_room_limits", "get_plant_history", "get_building_planning", "put_building_planning", "get_day_ahead_prices", "get_space_address", "put_space_address", "set_comfort_preference", "set_price_rule_mode", "release_heat_block", "list_heat_block_status", "get_heat_block_history", "get_shadow_summary", "get_energy_price_adder", "set_energy_price_adder", "get_heat_curve_view", "deprovision_device", "list_provisioned_devices", "apply_heat_curve", "decline_heat_curve", "set_heat_curve_automatic_savings", "hand_heat_curve_suggestion", "set_heat_curve_update_mode", "get_building_room_limits", "set_building_room_limits", "get_room_reason_summary", "put_electricity_meter", "get_space_electricity", "get_gateway_settings", "set_maker_text_language", "get_floor_backup_holds", "reset_floor_backup_hold", "defer_open_plan_advice", "hand_open_plan_advice", "keep_hot_water_add_on_finding", "get_heat_source_holidays", "answer_heat_source_holiday", "get_hot_water_busy_times", "set_hot_water_busy_times", "clear_hot_water_busy_times", "set_resident_sensors")
    CREATE_SPACE_FIELD_NUMBER: _ClassVar[int]
    UPDATE_SPACE_FIELD_NUMBER: _ClassVar[int]
    DELETE_SPACE_FIELD_NUMBER: _ClassVar[int]
    ASSIGN_USER_TO_SPACE_FIELD_NUMBER: _ClassVar[int]
    REMOVE_USER_FROM_SPACE_FIELD_NUMBER: _ClassVar[int]
    PLACE_DEVICE_IN_SPACE_FIELD_NUMBER: _ClassVar[int]
    REMOVE_DEVICE_FROM_SPACE_FIELD_NUMBER: _ClassVar[int]
    CLAIM_DEVICE_FIELD_NUMBER: _ClassVar[int]
    RELEASE_DEVICE_FIELD_NUMBER: _ClassVar[int]
    LIST_SPACES_FIELD_NUMBER: _ClassVar[int]
    CREATE_DEVICE_LINK_FIELD_NUMBER: _ClassVar[int]
    REMOVE_DEVICE_LINK_FIELD_NUMBER: _ClassVar[int]
    LIST_DEVICE_LINKS_FIELD_NUMBER: _ClassVar[int]
    UPDATE_DEVICE_LINK_FIELD_NUMBER: _ClassVar[int]
    PROVISION_DEVICE_FIELD_NUMBER: _ClassVar[int]
    SET_ROOM_TARGET_FIELD_NUMBER: _ClassVar[int]
    CONFIGURE_ROOM_CLIMATE_FIELD_NUMBER: _ClassVar[int]
    SET_CLIMATE_MODE_FIELD_NUMBER: _ClassVar[int]
    LIST_ROOM_CLIMATES_FIELD_NUMBER: _ClassVar[int]
    GET_ROOM_HISTORY_FIELD_NUMBER: _ClassVar[int]
    GET_PRIVACY_DISCLOSURE_FIELD_NUMBER: _ClassVar[int]
    GET_APARTMENT_CLIMATE_SUMMARY_FIELD_NUMBER: _ClassVar[int]
    RECONNECT_CONNECTOR_FIELD_NUMBER: _ClassVar[int]
    CREATE_INVITE_FIELD_NUMBER: _ClassVar[int]
    RESEND_INVITE_FIELD_NUMBER: _ClassVar[int]
    REVOKE_INVITE_FIELD_NUMBER: _ClassVar[int]
    MARK_INVITE_EMAIL_SENT_FIELD_NUMBER: _ClassVar[int]
    LIST_SPACE_INVITES_FIELD_NUMBER: _ClassVar[int]
    APPROVE_JOIN_REQUEST_FIELD_NUMBER: _ClassVar[int]
    DENY_JOIN_REQUEST_FIELD_NUMBER: _ClassVar[int]
    LIST_GATEWAY_MEMBERS_FIELD_NUMBER: _ClassVar[int]
    SET_MEMBER_ROLE_FIELD_NUMBER: _ClassVar[int]
    REMOVE_FROM_GATEWAY_FIELD_NUMBER: _ClassVar[int]
    SET_ACCESS_UNTIL_FIELD_NUMBER: _ClassVar[int]
    SET_OWNER_ORGANISATION_FIELD_NUMBER: _ClassVar[int]
    REQUEST_PROMOTION_FIELD_NUMBER: _ClassVar[int]
    ANSWER_PROMOTION_FIELD_NUMBER: _ClassVar[int]
    LIST_PROMOTION_REQUESTS_FIELD_NUMBER: _ClassVar[int]
    LIST_HEATING_FIELD_NUMBER: _ClassVar[int]
    PUT_HEATING_PLANT_FIELD_NUMBER: _ClassVar[int]
    PUT_HEATING_CIRCUIT_FIELD_NUMBER: _ClassVar[int]
    PUT_FLOOR_ZONE_FIELD_NUMBER: _ClassVar[int]
    PUT_COMFORT_LOAD_FIELD_NUMBER: _ClassVar[int]
    REMOVE_HEATING_RECORD_FIELD_NUMBER: _ClassVar[int]
    SET_COMFORT_WINDOWS_FIELD_NUMBER: _ClassVar[int]
    REQUEST_ACCOUNT_LINK_NONCE_FIELD_NUMBER: _ClassVar[int]
    LIST_ACCOUNT_LINKS_FIELD_NUMBER: _ClassVar[int]
    UNLINK_ACCOUNT_FIELD_NUMBER: _ClassVar[int]
    LIST_COMMISSIONING_FIELD_NUMBER: _ClassVar[int]
    PUT_COMMISSIONING_FACT_FIELD_NUMBER: _ClassVar[int]
    REMOVE_COMMISSIONING_FACT_FIELD_NUMBER: _ClassVar[int]
    PUT_HOUSE_TEMPLATE_FIELD_NUMBER: _ClassVar[int]
    SET_HOME_TEMPLATE_FIELD_NUMBER: _ClassVar[int]
    RUN_COMMISSIONING_TEST_FIELD_NUMBER: _ClassVar[int]
    CONCLUDE_COMMISSIONING_TEST_FIELD_NUMBER: _ClassVar[int]
    LIST_HOME_SETUPS_FIELD_NUMBER: _ClassVar[int]
    REQUEST_COMMISSIONING_GRANT_FIELD_NUMBER: _ClassVar[int]
    ANSWER_COMMISSIONING_GRANT_FIELD_NUMBER: _ClassVar[int]
    END_COMMISSIONING_GRANT_FIELD_NUMBER: _ClassVar[int]
    LIST_COMMISSIONING_GRANTS_FIELD_NUMBER: _ClassVar[int]
    SET_ASSET_OWNER_FIELD_NUMBER: _ClassVar[int]
    DEMOTE_HOUSEHOLD_ADMIN_FIELD_NUMBER: _ClassVar[int]
    START_HOUSEHOLD_HANDOVER_FIELD_NUMBER: _ClassVar[int]
    CONFIRM_HOUSEHOLD_HANDOVER_FIELD_NUMBER: _ClassVar[int]
    CANCEL_HOUSEHOLD_HANDOVER_FIELD_NUMBER: _ClassVar[int]
    LIST_HOUSEHOLD_HANDOVERS_FIELD_NUMBER: _ClassVar[int]
    EXPORT_HOUSEHOLD_DATA_FIELD_NUMBER: _ClassVar[int]
    SET_HOME_NAME_FIELD_NUMBER: _ClassVar[int]
    CLEAR_CLIMATE_HISTORY_FIELD_NUMBER: _ClassVar[int]
    SET_INNER_ROOM_LIMITS_FIELD_NUMBER: _ClassVar[int]
    GET_PLANT_HISTORY_FIELD_NUMBER: _ClassVar[int]
    GET_BUILDING_PLANNING_FIELD_NUMBER: _ClassVar[int]
    PUT_BUILDING_PLANNING_FIELD_NUMBER: _ClassVar[int]
    GET_DAY_AHEAD_PRICES_FIELD_NUMBER: _ClassVar[int]
    GET_SPACE_ADDRESS_FIELD_NUMBER: _ClassVar[int]
    PUT_SPACE_ADDRESS_FIELD_NUMBER: _ClassVar[int]
    SET_COMFORT_PREFERENCE_FIELD_NUMBER: _ClassVar[int]
    SET_PRICE_RULE_MODE_FIELD_NUMBER: _ClassVar[int]
    RELEASE_HEAT_BLOCK_FIELD_NUMBER: _ClassVar[int]
    LIST_HEAT_BLOCK_STATUS_FIELD_NUMBER: _ClassVar[int]
    GET_HEAT_BLOCK_HISTORY_FIELD_NUMBER: _ClassVar[int]
    GET_SHADOW_SUMMARY_FIELD_NUMBER: _ClassVar[int]
    GET_ENERGY_PRICE_ADDER_FIELD_NUMBER: _ClassVar[int]
    SET_ENERGY_PRICE_ADDER_FIELD_NUMBER: _ClassVar[int]
    GET_HEAT_CURVE_VIEW_FIELD_NUMBER: _ClassVar[int]
    DEPROVISION_DEVICE_FIELD_NUMBER: _ClassVar[int]
    LIST_PROVISIONED_DEVICES_FIELD_NUMBER: _ClassVar[int]
    APPLY_HEAT_CURVE_FIELD_NUMBER: _ClassVar[int]
    DECLINE_HEAT_CURVE_FIELD_NUMBER: _ClassVar[int]
    SET_HEAT_CURVE_AUTOMATIC_SAVINGS_FIELD_NUMBER: _ClassVar[int]
    HAND_HEAT_CURVE_SUGGESTION_FIELD_NUMBER: _ClassVar[int]
    SET_HEAT_CURVE_UPDATE_MODE_FIELD_NUMBER: _ClassVar[int]
    GET_BUILDING_ROOM_LIMITS_FIELD_NUMBER: _ClassVar[int]
    SET_BUILDING_ROOM_LIMITS_FIELD_NUMBER: _ClassVar[int]
    GET_ROOM_REASON_SUMMARY_FIELD_NUMBER: _ClassVar[int]
    PUT_ELECTRICITY_METER_FIELD_NUMBER: _ClassVar[int]
    GET_SPACE_ELECTRICITY_FIELD_NUMBER: _ClassVar[int]
    GET_GATEWAY_SETTINGS_FIELD_NUMBER: _ClassVar[int]
    SET_MAKER_TEXT_LANGUAGE_FIELD_NUMBER: _ClassVar[int]
    GET_FLOOR_BACKUP_HOLDS_FIELD_NUMBER: _ClassVar[int]
    RESET_FLOOR_BACKUP_HOLD_FIELD_NUMBER: _ClassVar[int]
    DEFER_OPEN_PLAN_ADVICE_FIELD_NUMBER: _ClassVar[int]
    HAND_OPEN_PLAN_ADVICE_FIELD_NUMBER: _ClassVar[int]
    KEEP_HOT_WATER_ADD_ON_FINDING_FIELD_NUMBER: _ClassVar[int]
    GET_HEAT_SOURCE_HOLIDAYS_FIELD_NUMBER: _ClassVar[int]
    ANSWER_HEAT_SOURCE_HOLIDAY_FIELD_NUMBER: _ClassVar[int]
    GET_HOT_WATER_BUSY_TIMES_FIELD_NUMBER: _ClassVar[int]
    SET_HOT_WATER_BUSY_TIMES_FIELD_NUMBER: _ClassVar[int]
    CLEAR_HOT_WATER_BUSY_TIMES_FIELD_NUMBER: _ClassVar[int]
    SET_RESIDENT_SENSORS_FIELD_NUMBER: _ClassVar[int]
    create_space: CreateSpace
    update_space: UpdateSpace
    delete_space: DeleteSpace
    assign_user_to_space: AssignUserToSpace
    remove_user_from_space: RemoveUserFromSpace
    place_device_in_space: PlaceDeviceInSpace
    remove_device_from_space: RemoveDeviceFromSpace
    claim_device: ClaimDevice
    release_device: ReleaseDevice
    list_spaces: ListSpaces
    create_device_link: CreateDeviceLink
    remove_device_link: RemoveDeviceLink
    list_device_links: ListDeviceLinks
    update_device_link: UpdateDeviceLink
    provision_device: ProvisionDevice
    set_room_target: SetRoomTarget
    configure_room_climate: ConfigureRoomClimate
    set_climate_mode: SetClimateMode
    list_room_climates: ListRoomClimates
    get_room_history: GetRoomHistory
    get_privacy_disclosure: GetPrivacyDisclosure
    get_apartment_climate_summary: GetApartmentClimateSummary
    reconnect_connector: ReconnectConnector
    create_invite: _invite_pb2.CreateInvite
    resend_invite: _invite_pb2.ResendInvite
    revoke_invite: _invite_pb2.RevokeInvite
    mark_invite_email_sent: _invite_pb2.MarkInviteEmailSent
    list_space_invites: _invite_pb2.ListSpaceInvites
    approve_join_request: _invite_pb2.ApproveJoinRequest
    deny_join_request: _invite_pb2.DenyJoinRequest
    list_gateway_members: _members_pb2.ListGatewayMembers
    set_member_role: _members_pb2.SetMemberRole
    remove_from_gateway: _members_pb2.RemoveFromGateway
    set_access_until: _members_pb2.SetAccessUntil
    set_owner_organisation: _members_pb2.SetOwnerOrganisation
    request_promotion: _members_pb2.RequestPromotion
    answer_promotion: _members_pb2.AnswerPromotion
    list_promotion_requests: _members_pb2.ListPromotionRequests
    list_heating: ListHeating
    put_heating_plant: PutHeatingPlant
    put_heating_circuit: PutHeatingCircuit
    put_floor_zone: PutFloorZone
    put_comfort_load: PutComfortLoad
    remove_heating_record: RemoveHeatingRecord
    set_comfort_windows: SetComfortWindows
    request_account_link_nonce: RequestAccountLinkNonce
    list_account_links: ListAccountLinks
    unlink_account: UnlinkAccount
    list_commissioning: ListCommissioning
    put_commissioning_fact: PutCommissioningFact
    remove_commissioning_fact: RemoveCommissioningFact
    put_house_template: PutHouseTemplate
    set_home_template: SetHomeTemplate
    run_commissioning_test: RunCommissioningTest
    conclude_commissioning_test: ConcludeCommissioningTest
    list_home_setups: ListHomeSetups
    request_commissioning_grant: RequestCommissioningGrant
    answer_commissioning_grant: AnswerCommissioningGrant
    end_commissioning_grant: EndCommissioningGrant
    list_commissioning_grants: ListCommissioningGrants
    set_asset_owner: SetAssetOwner
    demote_household_admin: _household_pb2.DemoteHouseholdAdmin
    start_household_handover: _household_pb2.StartHouseholdHandover
    confirm_household_handover: _household_pb2.ConfirmHouseholdHandover
    cancel_household_handover: _household_pb2.CancelHouseholdHandover
    list_household_handovers: _household_pb2.ListHouseholdHandovers
    export_household_data: _household_pb2.ExportHouseholdData
    set_home_name: _household_pb2.SetHomeName
    clear_climate_history: _household_pb2.ClearClimateHistory
    set_inner_room_limits: SetInnerRoomLimits
    get_plant_history: GetPlantHistory
    get_building_planning: GetBuildingPlanning
    put_building_planning: PutBuildingPlanning
    get_day_ahead_prices: GetDayAheadPrices
    get_space_address: GetSpaceAddress
    put_space_address: PutSpaceAddress
    set_comfort_preference: SetComfortPreference
    set_price_rule_mode: SetPriceRuleMode
    release_heat_block: ReleaseHeatBlock
    list_heat_block_status: ListHeatBlockStatus
    get_heat_block_history: GetHeatBlockHistory
    get_shadow_summary: GetShadowSummary
    get_energy_price_adder: GetEnergyPriceAdder
    set_energy_price_adder: SetEnergyPriceAdder
    get_heat_curve_view: GetHeatCurveView
    deprovision_device: DeprovisionDevice
    list_provisioned_devices: ListProvisionedDevices
    apply_heat_curve: ApplyHeatCurve
    decline_heat_curve: DeclineHeatCurve
    set_heat_curve_automatic_savings: SetHeatCurveAutomaticSavings
    hand_heat_curve_suggestion: HandHeatCurveSuggestion
    set_heat_curve_update_mode: SetHeatCurveUpdateMode
    get_building_room_limits: GetBuildingRoomLimits
    set_building_room_limits: SetBuildingRoomLimits
    get_room_reason_summary: GetRoomReasonSummary
    put_electricity_meter: PutElectricityMeter
    get_space_electricity: GetSpaceElectricity
    get_gateway_settings: GetGatewaySettings
    set_maker_text_language: SetMakerTextLanguage
    get_floor_backup_holds: GetFloorBackupHolds
    reset_floor_backup_hold: ResetFloorBackupHold
    defer_open_plan_advice: DeferOpenPlanAdvice
    hand_open_plan_advice: HandOpenPlanAdvice
    keep_hot_water_add_on_finding: KeepHotWaterAddOnFinding
    get_heat_source_holidays: GetHeatSourceHolidays
    answer_heat_source_holiday: AnswerHeatSourceHoliday
    get_hot_water_busy_times: GetHotWaterBusyTimes
    set_hot_water_busy_times: SetHotWaterBusyTimes
    clear_hot_water_busy_times: ClearHotWaterBusyTimes
    set_resident_sensors: SetResidentSensors
    def __init__(self, create_space: _Optional[_Union[CreateSpace, _Mapping]] = ..., update_space: _Optional[_Union[UpdateSpace, _Mapping]] = ..., delete_space: _Optional[_Union[DeleteSpace, _Mapping]] = ..., assign_user_to_space: _Optional[_Union[AssignUserToSpace, _Mapping]] = ..., remove_user_from_space: _Optional[_Union[RemoveUserFromSpace, _Mapping]] = ..., place_device_in_space: _Optional[_Union[PlaceDeviceInSpace, _Mapping]] = ..., remove_device_from_space: _Optional[_Union[RemoveDeviceFromSpace, _Mapping]] = ..., claim_device: _Optional[_Union[ClaimDevice, _Mapping]] = ..., release_device: _Optional[_Union[ReleaseDevice, _Mapping]] = ..., list_spaces: _Optional[_Union[ListSpaces, _Mapping]] = ..., create_device_link: _Optional[_Union[CreateDeviceLink, _Mapping]] = ..., remove_device_link: _Optional[_Union[RemoveDeviceLink, _Mapping]] = ..., list_device_links: _Optional[_Union[ListDeviceLinks, _Mapping]] = ..., update_device_link: _Optional[_Union[UpdateDeviceLink, _Mapping]] = ..., provision_device: _Optional[_Union[ProvisionDevice, _Mapping]] = ..., set_room_target: _Optional[_Union[SetRoomTarget, _Mapping]] = ..., configure_room_climate: _Optional[_Union[ConfigureRoomClimate, _Mapping]] = ..., set_climate_mode: _Optional[_Union[SetClimateMode, _Mapping]] = ..., list_room_climates: _Optional[_Union[ListRoomClimates, _Mapping]] = ..., get_room_history: _Optional[_Union[GetRoomHistory, _Mapping]] = ..., get_privacy_disclosure: _Optional[_Union[GetPrivacyDisclosure, _Mapping]] = ..., get_apartment_climate_summary: _Optional[_Union[GetApartmentClimateSummary, _Mapping]] = ..., reconnect_connector: _Optional[_Union[ReconnectConnector, _Mapping]] = ..., create_invite: _Optional[_Union[_invite_pb2.CreateInvite, _Mapping]] = ..., resend_invite: _Optional[_Union[_invite_pb2.ResendInvite, _Mapping]] = ..., revoke_invite: _Optional[_Union[_invite_pb2.RevokeInvite, _Mapping]] = ..., mark_invite_email_sent: _Optional[_Union[_invite_pb2.MarkInviteEmailSent, _Mapping]] = ..., list_space_invites: _Optional[_Union[_invite_pb2.ListSpaceInvites, _Mapping]] = ..., approve_join_request: _Optional[_Union[_invite_pb2.ApproveJoinRequest, _Mapping]] = ..., deny_join_request: _Optional[_Union[_invite_pb2.DenyJoinRequest, _Mapping]] = ..., list_gateway_members: _Optional[_Union[_members_pb2.ListGatewayMembers, _Mapping]] = ..., set_member_role: _Optional[_Union[_members_pb2.SetMemberRole, _Mapping]] = ..., remove_from_gateway: _Optional[_Union[_members_pb2.RemoveFromGateway, _Mapping]] = ..., set_access_until: _Optional[_Union[_members_pb2.SetAccessUntil, _Mapping]] = ..., set_owner_organisation: _Optional[_Union[_members_pb2.SetOwnerOrganisation, _Mapping]] = ..., request_promotion: _Optional[_Union[_members_pb2.RequestPromotion, _Mapping]] = ..., answer_promotion: _Optional[_Union[_members_pb2.AnswerPromotion, _Mapping]] = ..., list_promotion_requests: _Optional[_Union[_members_pb2.ListPromotionRequests, _Mapping]] = ..., list_heating: _Optional[_Union[ListHeating, _Mapping]] = ..., put_heating_plant: _Optional[_Union[PutHeatingPlant, _Mapping]] = ..., put_heating_circuit: _Optional[_Union[PutHeatingCircuit, _Mapping]] = ..., put_floor_zone: _Optional[_Union[PutFloorZone, _Mapping]] = ..., put_comfort_load: _Optional[_Union[PutComfortLoad, _Mapping]] = ..., remove_heating_record: _Optional[_Union[RemoveHeatingRecord, _Mapping]] = ..., set_comfort_windows: _Optional[_Union[SetComfortWindows, _Mapping]] = ..., request_account_link_nonce: _Optional[_Union[RequestAccountLinkNonce, _Mapping]] = ..., list_account_links: _Optional[_Union[ListAccountLinks, _Mapping]] = ..., unlink_account: _Optional[_Union[UnlinkAccount, _Mapping]] = ..., list_commissioning: _Optional[_Union[ListCommissioning, _Mapping]] = ..., put_commissioning_fact: _Optional[_Union[PutCommissioningFact, _Mapping]] = ..., remove_commissioning_fact: _Optional[_Union[RemoveCommissioningFact, _Mapping]] = ..., put_house_template: _Optional[_Union[PutHouseTemplate, _Mapping]] = ..., set_home_template: _Optional[_Union[SetHomeTemplate, _Mapping]] = ..., run_commissioning_test: _Optional[_Union[RunCommissioningTest, _Mapping]] = ..., conclude_commissioning_test: _Optional[_Union[ConcludeCommissioningTest, _Mapping]] = ..., list_home_setups: _Optional[_Union[ListHomeSetups, _Mapping]] = ..., request_commissioning_grant: _Optional[_Union[RequestCommissioningGrant, _Mapping]] = ..., answer_commissioning_grant: _Optional[_Union[AnswerCommissioningGrant, _Mapping]] = ..., end_commissioning_grant: _Optional[_Union[EndCommissioningGrant, _Mapping]] = ..., list_commissioning_grants: _Optional[_Union[ListCommissioningGrants, _Mapping]] = ..., set_asset_owner: _Optional[_Union[SetAssetOwner, _Mapping]] = ..., demote_household_admin: _Optional[_Union[_household_pb2.DemoteHouseholdAdmin, _Mapping]] = ..., start_household_handover: _Optional[_Union[_household_pb2.StartHouseholdHandover, _Mapping]] = ..., confirm_household_handover: _Optional[_Union[_household_pb2.ConfirmHouseholdHandover, _Mapping]] = ..., cancel_household_handover: _Optional[_Union[_household_pb2.CancelHouseholdHandover, _Mapping]] = ..., list_household_handovers: _Optional[_Union[_household_pb2.ListHouseholdHandovers, _Mapping]] = ..., export_household_data: _Optional[_Union[_household_pb2.ExportHouseholdData, _Mapping]] = ..., set_home_name: _Optional[_Union[_household_pb2.SetHomeName, _Mapping]] = ..., clear_climate_history: _Optional[_Union[_household_pb2.ClearClimateHistory, _Mapping]] = ..., set_inner_room_limits: _Optional[_Union[SetInnerRoomLimits, _Mapping]] = ..., get_plant_history: _Optional[_Union[GetPlantHistory, _Mapping]] = ..., get_building_planning: _Optional[_Union[GetBuildingPlanning, _Mapping]] = ..., put_building_planning: _Optional[_Union[PutBuildingPlanning, _Mapping]] = ..., get_day_ahead_prices: _Optional[_Union[GetDayAheadPrices, _Mapping]] = ..., get_space_address: _Optional[_Union[GetSpaceAddress, _Mapping]] = ..., put_space_address: _Optional[_Union[PutSpaceAddress, _Mapping]] = ..., set_comfort_preference: _Optional[_Union[SetComfortPreference, _Mapping]] = ..., set_price_rule_mode: _Optional[_Union[SetPriceRuleMode, _Mapping]] = ..., release_heat_block: _Optional[_Union[ReleaseHeatBlock, _Mapping]] = ..., list_heat_block_status: _Optional[_Union[ListHeatBlockStatus, _Mapping]] = ..., get_heat_block_history: _Optional[_Union[GetHeatBlockHistory, _Mapping]] = ..., get_shadow_summary: _Optional[_Union[GetShadowSummary, _Mapping]] = ..., get_energy_price_adder: _Optional[_Union[GetEnergyPriceAdder, _Mapping]] = ..., set_energy_price_adder: _Optional[_Union[SetEnergyPriceAdder, _Mapping]] = ..., get_heat_curve_view: _Optional[_Union[GetHeatCurveView, _Mapping]] = ..., deprovision_device: _Optional[_Union[DeprovisionDevice, _Mapping]] = ..., list_provisioned_devices: _Optional[_Union[ListProvisionedDevices, _Mapping]] = ..., apply_heat_curve: _Optional[_Union[ApplyHeatCurve, _Mapping]] = ..., decline_heat_curve: _Optional[_Union[DeclineHeatCurve, _Mapping]] = ..., set_heat_curve_automatic_savings: _Optional[_Union[SetHeatCurveAutomaticSavings, _Mapping]] = ..., hand_heat_curve_suggestion: _Optional[_Union[HandHeatCurveSuggestion, _Mapping]] = ..., set_heat_curve_update_mode: _Optional[_Union[SetHeatCurveUpdateMode, _Mapping]] = ..., get_building_room_limits: _Optional[_Union[GetBuildingRoomLimits, _Mapping]] = ..., set_building_room_limits: _Optional[_Union[SetBuildingRoomLimits, _Mapping]] = ..., get_room_reason_summary: _Optional[_Union[GetRoomReasonSummary, _Mapping]] = ..., put_electricity_meter: _Optional[_Union[PutElectricityMeter, _Mapping]] = ..., get_space_electricity: _Optional[_Union[GetSpaceElectricity, _Mapping]] = ..., get_gateway_settings: _Optional[_Union[GetGatewaySettings, _Mapping]] = ..., set_maker_text_language: _Optional[_Union[SetMakerTextLanguage, _Mapping]] = ..., get_floor_backup_holds: _Optional[_Union[GetFloorBackupHolds, _Mapping]] = ..., reset_floor_backup_hold: _Optional[_Union[ResetFloorBackupHold, _Mapping]] = ..., defer_open_plan_advice: _Optional[_Union[DeferOpenPlanAdvice, _Mapping]] = ..., hand_open_plan_advice: _Optional[_Union[HandOpenPlanAdvice, _Mapping]] = ..., keep_hot_water_add_on_finding: _Optional[_Union[KeepHotWaterAddOnFinding, _Mapping]] = ..., get_heat_source_holidays: _Optional[_Union[GetHeatSourceHolidays, _Mapping]] = ..., answer_heat_source_holiday: _Optional[_Union[AnswerHeatSourceHoliday, _Mapping]] = ..., get_hot_water_busy_times: _Optional[_Union[GetHotWaterBusyTimes, _Mapping]] = ..., set_hot_water_busy_times: _Optional[_Union[SetHotWaterBusyTimes, _Mapping]] = ..., clear_hot_water_busy_times: _Optional[_Union[ClearHotWaterBusyTimes, _Mapping]] = ..., set_resident_sensors: _Optional[_Union[SetResidentSensors, _Mapping]] = ...) -> None: ...
