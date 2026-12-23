import datetime

from google.protobuf import timestamp_pb2 as _timestamp_pb2
from kusinta.iot.access.v1 import acl_pb2 as _acl_pb2
from kusinta.iot.accountlink.v1 import account_link_pb2 as _account_link_pb2
from kusinta.iot.climate.v1 import climate_pb2 as _climate_pb2
from kusinta.iot.commissioning.v1 import commissioning_pb2 as _commissioning_pb2
from kusinta.iot.common.v1 import pairing_pb2 as _pairing_pb2
from kusinta.iot.common.v1 import types_pb2 as _types_pb2
from kusinta.iot.device.v1 import device_event_pb2 as _device_event_pb2
from kusinta.iot.heating.v1 import heating_pb2 as _heating_pb2
from kusinta.iot.identity.v1 import identity_pb2 as _identity_pb2
from kusinta.iot.link.v1 import link_pb2 as _link_pb2
from kusinta.iot.space.v1 import space_pb2 as _space_pb2
from kusinta.iot.webrtc.v1 import command_pb2 as _command_pb2
from kusinta.iot.webrtc.v1 import device_state_pb2 as _device_state_pb2
from kusinta.iot.webrtc.v1 import household_pb2 as _household_pb2
from kusinta.iot.webrtc.v1 import invite_pb2 as _invite_pb2
from kusinta.iot.webrtc.v1 import management_pb2 as _management_pb2
from kusinta.iot.webrtc.v1 import members_pb2 as _members_pb2
from kusinta.iot.webrtc.v1 import permission_push_pb2 as _permission_push_pb2
from google.protobuf.internal import containers as _containers
from google.protobuf.internal import enum_type_wrapper as _enum_type_wrapper
from google.protobuf import descriptor as _descriptor
from google.protobuf import message as _message
from collections.abc import Iterable as _Iterable, Mapping as _Mapping
from typing import ClassVar as _ClassVar, Optional as _Optional, Union as _Union

DESCRIPTOR: _descriptor.FileDescriptor

class HandshakeRejectReason(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    HANDSHAKE_REJECT_REASON_UNSPECIFIED: _ClassVar[HandshakeRejectReason]
    HANDSHAKE_REJECT_REASON_INVALID_ENCODING: _ClassVar[HandshakeRejectReason]
    HANDSHAKE_REJECT_REASON_HANDSHAKE_REQUIRED: _ClassVar[HandshakeRejectReason]
    HANDSHAKE_REJECT_REASON_AUTHENTICATION_FAILED: _ClassVar[HandshakeRejectReason]

class GatewayErrorCode(int, metaclass=_enum_type_wrapper.EnumTypeWrapper):
    __slots__ = ()
    GATEWAY_ERROR_CODE_UNSPECIFIED: _ClassVar[GatewayErrorCode]
    GATEWAY_ERROR_CODE_NOT_ENTITLED: _ClassVar[GatewayErrorCode]
    GATEWAY_ERROR_CODE_INVALID_REQUEST: _ClassVar[GatewayErrorCode]
    GATEWAY_ERROR_CODE_UNAVAILABLE: _ClassVar[GatewayErrorCode]
    GATEWAY_ERROR_CODE_INTERNAL: _ClassVar[GatewayErrorCode]
    GATEWAY_ERROR_CODE_SESSION_LIMIT_REACHED: _ClassVar[GatewayErrorCode]
    GATEWAY_ERROR_CODE_FAILED_PRECONDITION: _ClassVar[GatewayErrorCode]
HANDSHAKE_REJECT_REASON_UNSPECIFIED: HandshakeRejectReason
HANDSHAKE_REJECT_REASON_INVALID_ENCODING: HandshakeRejectReason
HANDSHAKE_REJECT_REASON_HANDSHAKE_REQUIRED: HandshakeRejectReason
HANDSHAKE_REJECT_REASON_AUTHENTICATION_FAILED: HandshakeRejectReason
GATEWAY_ERROR_CODE_UNSPECIFIED: GatewayErrorCode
GATEWAY_ERROR_CODE_NOT_ENTITLED: GatewayErrorCode
GATEWAY_ERROR_CODE_INVALID_REQUEST: GatewayErrorCode
GATEWAY_ERROR_CODE_UNAVAILABLE: GatewayErrorCode
GATEWAY_ERROR_CODE_INTERNAL: GatewayErrorCode
GATEWAY_ERROR_CODE_SESSION_LIMIT_REACHED: GatewayErrorCode
GATEWAY_ERROR_CODE_FAILED_PRECONDITION: GatewayErrorCode

class Ping(_message.Message):
    __slots__ = ()
    def __init__(self) -> None: ...

class Pong(_message.Message):
    __slots__ = ()
    def __init__(self) -> None: ...

class HandshakeRejected(_message.Message):
    __slots__ = ("reason", "code")
    REASON_FIELD_NUMBER: _ClassVar[int]
    CODE_FIELD_NUMBER: _ClassVar[int]
    reason: str
    code: HandshakeRejectReason
    def __init__(self, reason: _Optional[str] = ..., code: _Optional[_Union[HandshakeRejectReason, str]] = ...) -> None: ...

class AppHandshake(_message.Message):
    __slots__ = ("jwt", "subscribe_device_ids")
    JWT_FIELD_NUMBER: _ClassVar[int]
    SUBSCRIBE_DEVICE_IDS_FIELD_NUMBER: _ClassVar[int]
    jwt: str
    subscribe_device_ids: _containers.RepeatedCompositeFieldContainer[_identity_pb2.DeviceId]
    def __init__(self, jwt: _Optional[str] = ..., subscribe_device_ids: _Optional[_Iterable[_Union[_identity_pb2.DeviceId, _Mapping]]] = ...) -> None: ...

class SubscribeDevices(_message.Message):
    __slots__ = ("device_ids",)
    DEVICE_IDS_FIELD_NUMBER: _ClassVar[int]
    device_ids: _containers.RepeatedCompositeFieldContainer[_identity_pb2.DeviceId]
    def __init__(self, device_ids: _Optional[_Iterable[_Union[_identity_pb2.DeviceId, _Mapping]]] = ...) -> None: ...

class UnsubscribeDevices(_message.Message):
    __slots__ = ("device_ids",)
    DEVICE_IDS_FIELD_NUMBER: _ClassVar[int]
    device_ids: _containers.RepeatedCompositeFieldContainer[_identity_pb2.DeviceId]
    def __init__(self, device_ids: _Optional[_Iterable[_Union[_identity_pb2.DeviceId, _Mapping]]] = ...) -> None: ...

class RefusedSubscription(_message.Message):
    __slots__ = ("device_id", "code", "message")
    DEVICE_ID_FIELD_NUMBER: _ClassVar[int]
    CODE_FIELD_NUMBER: _ClassVar[int]
    MESSAGE_FIELD_NUMBER: _ClassVar[int]
    device_id: _identity_pb2.DeviceId
    code: GatewayErrorCode
    message: str
    def __init__(self, device_id: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., code: _Optional[_Union[GatewayErrorCode, str]] = ..., message: _Optional[str] = ...) -> None: ...

class SubscriptionAck(_message.Message):
    __slots__ = ("in_reply_to", "subscribed", "refused")
    IN_REPLY_TO_FIELD_NUMBER: _ClassVar[int]
    SUBSCRIBED_FIELD_NUMBER: _ClassVar[int]
    REFUSED_FIELD_NUMBER: _ClassVar[int]
    in_reply_to: str
    subscribed: _containers.RepeatedCompositeFieldContainer[_identity_pb2.DeviceId]
    refused: _containers.RepeatedCompositeFieldContainer[RefusedSubscription]
    def __init__(self, in_reply_to: _Optional[str] = ..., subscribed: _Optional[_Iterable[_Union[_identity_pb2.DeviceId, _Mapping]]] = ..., refused: _Optional[_Iterable[_Union[RefusedSubscription, _Mapping]]] = ...) -> None: ...

class PropertyReadRequest(_message.Message):
    __slots__ = ("device_id", "target")
    DEVICE_ID_FIELD_NUMBER: _ClassVar[int]
    TARGET_FIELD_NUMBER: _ClassVar[int]
    device_id: _identity_pb2.DeviceId
    target: _acl_pb2.AttributeRef
    def __init__(self, device_id: _Optional[_Union[_identity_pb2.DeviceId, _Mapping]] = ..., target: _Optional[_Union[_acl_pb2.AttributeRef, _Mapping]] = ...) -> None: ...

class GatewayError(_message.Message):
    __slots__ = ("code", "message", "metadata")
    class MetadataEntry(_message.Message):
        __slots__ = ("key", "value")
        KEY_FIELD_NUMBER: _ClassVar[int]
        VALUE_FIELD_NUMBER: _ClassVar[int]
        key: str
        value: str
        def __init__(self, key: _Optional[str] = ..., value: _Optional[str] = ...) -> None: ...
    CODE_FIELD_NUMBER: _ClassVar[int]
    MESSAGE_FIELD_NUMBER: _ClassVar[int]
    METADATA_FIELD_NUMBER: _ClassVar[int]
    code: GatewayErrorCode
    message: str
    metadata: _containers.ScalarMap[str, str]
    def __init__(self, code: _Optional[_Union[GatewayErrorCode, str]] = ..., message: _Optional[str] = ..., metadata: _Optional[_Mapping[str, str]] = ...) -> None: ...

class ManagementResult(_message.Message):
    __slots__ = ("in_reply_to", "error", "space", "space_tree", "ack", "links", "room_climates", "room_history", "privacy_disclosure", "apartment_climate_summary", "issued_invite", "space_invites", "gateway_members", "promotion_requests", "heating_layout", "heating_record", "account_link_nonce", "account_links", "commissioning_profile", "commissioning_record", "home_setups", "commissioning_grant", "commissioning_grants", "household_handover", "household_handovers", "household_export", "plant_history", "building_planning", "day_ahead_prices", "space_address", "heat_block_status", "heat_block_statuses", "heat_block_history", "shadow_summary", "energy_price_adder", "heat_curve_views", "provisioned_devices", "building_room_limits", "room_reason_summary", "space_electricity", "gateway_settings", "floor_backup_holds", "heat_source_holidays", "hot_water_busy_times")
    IN_REPLY_TO_FIELD_NUMBER: _ClassVar[int]
    ERROR_FIELD_NUMBER: _ClassVar[int]
    SPACE_FIELD_NUMBER: _ClassVar[int]
    SPACE_TREE_FIELD_NUMBER: _ClassVar[int]
    ACK_FIELD_NUMBER: _ClassVar[int]
    LINKS_FIELD_NUMBER: _ClassVar[int]
    ROOM_CLIMATES_FIELD_NUMBER: _ClassVar[int]
    ROOM_HISTORY_FIELD_NUMBER: _ClassVar[int]
    PRIVACY_DISCLOSURE_FIELD_NUMBER: _ClassVar[int]
    APARTMENT_CLIMATE_SUMMARY_FIELD_NUMBER: _ClassVar[int]
    ISSUED_INVITE_FIELD_NUMBER: _ClassVar[int]
    SPACE_INVITES_FIELD_NUMBER: _ClassVar[int]
    GATEWAY_MEMBERS_FIELD_NUMBER: _ClassVar[int]
    PROMOTION_REQUESTS_FIELD_NUMBER: _ClassVar[int]
    HEATING_LAYOUT_FIELD_NUMBER: _ClassVar[int]
    HEATING_RECORD_FIELD_NUMBER: _ClassVar[int]
    ACCOUNT_LINK_NONCE_FIELD_NUMBER: _ClassVar[int]
    ACCOUNT_LINKS_FIELD_NUMBER: _ClassVar[int]
    COMMISSIONING_PROFILE_FIELD_NUMBER: _ClassVar[int]
    COMMISSIONING_RECORD_FIELD_NUMBER: _ClassVar[int]
    HOME_SETUPS_FIELD_NUMBER: _ClassVar[int]
    COMMISSIONING_GRANT_FIELD_NUMBER: _ClassVar[int]
    COMMISSIONING_GRANTS_FIELD_NUMBER: _ClassVar[int]
    HOUSEHOLD_HANDOVER_FIELD_NUMBER: _ClassVar[int]
    HOUSEHOLD_HANDOVERS_FIELD_NUMBER: _ClassVar[int]
    HOUSEHOLD_EXPORT_FIELD_NUMBER: _ClassVar[int]
    PLANT_HISTORY_FIELD_NUMBER: _ClassVar[int]
    BUILDING_PLANNING_FIELD_NUMBER: _ClassVar[int]
    DAY_AHEAD_PRICES_FIELD_NUMBER: _ClassVar[int]
    SPACE_ADDRESS_FIELD_NUMBER: _ClassVar[int]
    HEAT_BLOCK_STATUS_FIELD_NUMBER: _ClassVar[int]
    HEAT_BLOCK_STATUSES_FIELD_NUMBER: _ClassVar[int]
    HEAT_BLOCK_HISTORY_FIELD_NUMBER: _ClassVar[int]
    SHADOW_SUMMARY_FIELD_NUMBER: _ClassVar[int]
    ENERGY_PRICE_ADDER_FIELD_NUMBER: _ClassVar[int]
    HEAT_CURVE_VIEWS_FIELD_NUMBER: _ClassVar[int]
    PROVISIONED_DEVICES_FIELD_NUMBER: _ClassVar[int]
    BUILDING_ROOM_LIMITS_FIELD_NUMBER: _ClassVar[int]
    ROOM_REASON_SUMMARY_FIELD_NUMBER: _ClassVar[int]
    SPACE_ELECTRICITY_FIELD_NUMBER: _ClassVar[int]
    GATEWAY_SETTINGS_FIELD_NUMBER: _ClassVar[int]
    FLOOR_BACKUP_HOLDS_FIELD_NUMBER: _ClassVar[int]
    HEAT_SOURCE_HOLIDAYS_FIELD_NUMBER: _ClassVar[int]
    HOT_WATER_BUSY_TIMES_FIELD_NUMBER: _ClassVar[int]
    in_reply_to: str
    error: GatewayError
    space: _space_pb2.Space
    space_tree: _management_pb2.SpaceTree
    ack: _management_pb2.ManagementAck
    links: _link_pb2.DeviceLinkList
    room_climates: _climate_pb2.RoomClimateList
    room_history: _climate_pb2.RoomHistory
    privacy_disclosure: _management_pb2.PrivacyDisclosure
    apartment_climate_summary: _climate_pb2.ApartmentClimateSummary
    issued_invite: _invite_pb2.IssuedInvite
    space_invites: _invite_pb2.SpaceInvites
    gateway_members: _members_pb2.GatewayMembers
    promotion_requests: _members_pb2.PromotionRequests
    heating_layout: _heating_pb2.HeatingLayout
    heating_record: _heating_pb2.HeatingRecord
    account_link_nonce: _account_link_pb2.AccountLinkNonce
    account_links: _account_link_pb2.AccountLinks
    commissioning_profile: _commissioning_pb2.CommissioningProfile
    commissioning_record: _commissioning_pb2.CommissioningRecord
    home_setups: _commissioning_pb2.HomeSetups
    commissioning_grant: _commissioning_pb2.CommissioningGrant
    commissioning_grants: _commissioning_pb2.CommissioningGrants
    household_handover: _household_pb2.HouseholdHandover
    household_handovers: _household_pb2.HouseholdHandovers
    household_export: _household_pb2.HouseholdExport
    plant_history: _climate_pb2.PlantHistory
    building_planning: _management_pb2.BuildingPlanning
    day_ahead_prices: _management_pb2.DayAheadPrices
    space_address: _management_pb2.SpaceAddress
    heat_block_status: _heating_pb2.HeatBlockStatus
    heat_block_statuses: _heating_pb2.HeatBlockStatuses
    heat_block_history: _heating_pb2.HeatBlockHistory
    shadow_summary: _heating_pb2.ShadowSummary
    energy_price_adder: _heating_pb2.EnergyPriceAdder
    heat_curve_views: _heating_pb2.HeatCurveViews
    provisioned_devices: _management_pb2.ProvisionedDevices
    building_room_limits: _management_pb2.BuildingRoomLimits
    room_reason_summary: _climate_pb2.RoomReasonSummary
    space_electricity: _heating_pb2.SpaceElectricity
    gateway_settings: _management_pb2.GatewaySettings
    floor_backup_holds: _heating_pb2.FloorBackupHolds
    heat_source_holidays: _heating_pb2.HeatSourceHolidays
    hot_water_busy_times: _heating_pb2.HotWaterBusyTimes
    def __init__(self, in_reply_to: _Optional[str] = ..., error: _Optional[_Union[GatewayError, _Mapping]] = ..., space: _Optional[_Union[_space_pb2.Space, _Mapping]] = ..., space_tree: _Optional[_Union[_management_pb2.SpaceTree, _Mapping]] = ..., ack: _Optional[_Union[_management_pb2.ManagementAck, _Mapping]] = ..., links: _Optional[_Union[_link_pb2.DeviceLinkList, _Mapping]] = ..., room_climates: _Optional[_Union[_climate_pb2.RoomClimateList, _Mapping]] = ..., room_history: _Optional[_Union[_climate_pb2.RoomHistory, _Mapping]] = ..., privacy_disclosure: _Optional[_Union[_management_pb2.PrivacyDisclosure, _Mapping]] = ..., apartment_climate_summary: _Optional[_Union[_climate_pb2.ApartmentClimateSummary, _Mapping]] = ..., issued_invite: _Optional[_Union[_invite_pb2.IssuedInvite, _Mapping]] = ..., space_invites: _Optional[_Union[_invite_pb2.SpaceInvites, _Mapping]] = ..., gateway_members: _Optional[_Union[_members_pb2.GatewayMembers, _Mapping]] = ..., promotion_requests: _Optional[_Union[_members_pb2.PromotionRequests, _Mapping]] = ..., heating_layout: _Optional[_Union[_heating_pb2.HeatingLayout, _Mapping]] = ..., heating_record: _Optional[_Union[_heating_pb2.HeatingRecord, _Mapping]] = ..., account_link_nonce: _Optional[_Union[_account_link_pb2.AccountLinkNonce, _Mapping]] = ..., account_links: _Optional[_Union[_account_link_pb2.AccountLinks, _Mapping]] = ..., commissioning_profile: _Optional[_Union[_commissioning_pb2.CommissioningProfile, _Mapping]] = ..., commissioning_record: _Optional[_Union[_commissioning_pb2.CommissioningRecord, _Mapping]] = ..., home_setups: _Optional[_Union[_commissioning_pb2.HomeSetups, _Mapping]] = ..., commissioning_grant: _Optional[_Union[_commissioning_pb2.CommissioningGrant, _Mapping]] = ..., commissioning_grants: _Optional[_Union[_commissioning_pb2.CommissioningGrants, _Mapping]] = ..., household_handover: _Optional[_Union[_household_pb2.HouseholdHandover, _Mapping]] = ..., household_handovers: _Optional[_Union[_household_pb2.HouseholdHandovers, _Mapping]] = ..., household_export: _Optional[_Union[_household_pb2.HouseholdExport, _Mapping]] = ..., plant_history: _Optional[_Union[_climate_pb2.PlantHistory, _Mapping]] = ..., building_planning: _Optional[_Union[_management_pb2.BuildingPlanning, _Mapping]] = ..., day_ahead_prices: _Optional[_Union[_management_pb2.DayAheadPrices, _Mapping]] = ..., space_address: _Optional[_Union[_management_pb2.SpaceAddress, _Mapping]] = ..., heat_block_status: _Optional[_Union[_heating_pb2.HeatBlockStatus, _Mapping]] = ..., heat_block_statuses: _Optional[_Union[_heating_pb2.HeatBlockStatuses, _Mapping]] = ..., heat_block_history: _Optional[_Union[_heating_pb2.HeatBlockHistory, _Mapping]] = ..., shadow_summary: _Optional[_Union[_heating_pb2.ShadowSummary, _Mapping]] = ..., energy_price_adder: _Optional[_Union[_heating_pb2.EnergyPriceAdder, _Mapping]] = ..., heat_curve_views: _Optional[_Union[_heating_pb2.HeatCurveViews, _Mapping]] = ..., provisioned_devices: _Optional[_Union[_management_pb2.ProvisionedDevices, _Mapping]] = ..., building_room_limits: _Optional[_Union[_management_pb2.BuildingRoomLimits, _Mapping]] = ..., room_reason_summary: _Optional[_Union[_climate_pb2.RoomReasonSummary, _Mapping]] = ..., space_electricity: _Optional[_Union[_heating_pb2.SpaceElectricity, _Mapping]] = ..., gateway_settings: _Optional[_Union[_management_pb2.GatewaySettings, _Mapping]] = ..., floor_backup_holds: _Optional[_Union[_heating_pb2.FloorBackupHolds, _Mapping]] = ..., heat_source_holidays: _Optional[_Union[_heating_pb2.HeatSourceHolidays, _Mapping]] = ..., hot_water_busy_times: _Optional[_Union[_heating_pb2.HotWaterBusyTimes, _Mapping]] = ...) -> None: ...

class StartPairing(_message.Message):
    __slots__ = ("connector_id", "window", "initial_space_id", "ownership")
    CONNECTOR_ID_FIELD_NUMBER: _ClassVar[int]
    WINDOW_FIELD_NUMBER: _ClassVar[int]
    INITIAL_SPACE_ID_FIELD_NUMBER: _ClassVar[int]
    OWNERSHIP_FIELD_NUMBER: _ClassVar[int]
    connector_id: _identity_pb2.ConnectorId
    window: _pairing_pb2.PairingWindow
    initial_space_id: _identity_pb2.SpaceId
    ownership: _types_pb2.DeviceOwnershipType
    def __init__(self, connector_id: _Optional[_Union[_identity_pb2.ConnectorId, _Mapping]] = ..., window: _Optional[_Union[_pairing_pb2.PairingWindow, _Mapping]] = ..., initial_space_id: _Optional[_Union[_identity_pb2.SpaceId, _Mapping]] = ..., ownership: _Optional[_Union[_types_pb2.DeviceOwnershipType, str]] = ...) -> None: ...

class PairingStarted(_message.Message):
    __slots__ = ("in_reply_to", "expires_at", "error")
    IN_REPLY_TO_FIELD_NUMBER: _ClassVar[int]
    EXPIRES_AT_FIELD_NUMBER: _ClassVar[int]
    ERROR_FIELD_NUMBER: _ClassVar[int]
    in_reply_to: str
    expires_at: _timestamp_pb2.Timestamp
    error: _pairing_pb2.PairingErrorDetail
    def __init__(self, in_reply_to: _Optional[str] = ..., expires_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., error: _Optional[_Union[_pairing_pb2.PairingErrorDetail, _Mapping]] = ...) -> None: ...

class PairingFinished(_message.Message):
    __slots__ = ("in_reply_to", "device_ids", "error")
    IN_REPLY_TO_FIELD_NUMBER: _ClassVar[int]
    DEVICE_IDS_FIELD_NUMBER: _ClassVar[int]
    ERROR_FIELD_NUMBER: _ClassVar[int]
    in_reply_to: str
    device_ids: _containers.RepeatedCompositeFieldContainer[_identity_pb2.DeviceId]
    error: _pairing_pb2.PairingErrorDetail
    def __init__(self, in_reply_to: _Optional[str] = ..., device_ids: _Optional[_Iterable[_Union[_identity_pb2.DeviceId, _Mapping]]] = ..., error: _Optional[_Union[_pairing_pb2.PairingErrorDetail, _Mapping]] = ...) -> None: ...

class LinkChanged(_message.Message):
    __slots__ = ("link", "removed")
    LINK_FIELD_NUMBER: _ClassVar[int]
    REMOVED_FIELD_NUMBER: _ClassVar[int]
    link: _link_pb2.DeviceLink
    removed: bool
    def __init__(self, link: _Optional[_Union[_link_pb2.DeviceLink, _Mapping]] = ..., removed: _Optional[bool] = ...) -> None: ...

class ConnectorDescriptor(_message.Message):
    __slots__ = ("connector_id", "display_name", "supported_device_type_ids", "supports_pairing", "supports_provisioning", "brokers_links", "kind", "description", "backend_health", "supports_backend_reinitialize", "provisioning_models")
    CONNECTOR_ID_FIELD_NUMBER: _ClassVar[int]
    DISPLAY_NAME_FIELD_NUMBER: _ClassVar[int]
    SUPPORTED_DEVICE_TYPE_IDS_FIELD_NUMBER: _ClassVar[int]
    SUPPORTS_PAIRING_FIELD_NUMBER: _ClassVar[int]
    SUPPORTS_PROVISIONING_FIELD_NUMBER: _ClassVar[int]
    BROKERS_LINKS_FIELD_NUMBER: _ClassVar[int]
    KIND_FIELD_NUMBER: _ClassVar[int]
    DESCRIPTION_FIELD_NUMBER: _ClassVar[int]
    BACKEND_HEALTH_FIELD_NUMBER: _ClassVar[int]
    SUPPORTS_BACKEND_REINITIALIZE_FIELD_NUMBER: _ClassVar[int]
    PROVISIONING_MODELS_FIELD_NUMBER: _ClassVar[int]
    connector_id: _identity_pb2.ConnectorId
    display_name: str
    supported_device_type_ids: _containers.RepeatedScalarFieldContainer[int]
    supports_pairing: bool
    supports_provisioning: bool
    brokers_links: bool
    kind: _types_pb2.ConnectorKind
    description: str
    backend_health: _types_pb2.BackendHealth
    supports_backend_reinitialize: bool
    provisioning_models: _containers.RepeatedCompositeFieldContainer[_types_pb2.ProvisioningModel]
    def __init__(self, connector_id: _Optional[_Union[_identity_pb2.ConnectorId, _Mapping]] = ..., display_name: _Optional[str] = ..., supported_device_type_ids: _Optional[_Iterable[int]] = ..., supports_pairing: _Optional[bool] = ..., supports_provisioning: _Optional[bool] = ..., brokers_links: _Optional[bool] = ..., kind: _Optional[_Union[_types_pb2.ConnectorKind, str]] = ..., description: _Optional[str] = ..., backend_health: _Optional[_Union[_types_pb2.BackendHealth, _Mapping]] = ..., supports_backend_reinitialize: _Optional[bool] = ..., provisioning_models: _Optional[_Iterable[_Union[_types_pb2.ProvisioningModel, _Mapping]]] = ...) -> None: ...

class ConnectorsAnnounced(_message.Message):
    __slots__ = ("connectors",)
    CONNECTORS_FIELD_NUMBER: _ClassVar[int]
    connectors: _containers.RepeatedCompositeFieldContainer[ConnectorDescriptor]
    def __init__(self, connectors: _Optional[_Iterable[_Union[ConnectorDescriptor, _Mapping]]] = ...) -> None: ...

class RoomClimateChanged(_message.Message):
    __slots__ = ("room",)
    ROOM_FIELD_NUMBER: _ClassVar[int]
    room: _climate_pb2.RoomClimate
    def __init__(self, room: _Optional[_Union[_climate_pb2.RoomClimate, _Mapping]] = ...) -> None: ...

class ClimateModeChanged(_message.Message):
    __slots__ = ("mode", "ended")
    MODE_FIELD_NUMBER: _ClassVar[int]
    ENDED_FIELD_NUMBER: _ClassVar[int]
    mode: _climate_pb2.ClimateMode
    ended: bool
    def __init__(self, mode: _Optional[_Union[_climate_pb2.ClimateMode, _Mapping]] = ..., ended: _Optional[bool] = ...) -> None: ...

class GatewayMessage(_message.Message):
    __slots__ = ("message_id", "sent_at", "state_snapshot", "property_report", "permission_update", "command_result", "pong", "handshake_rejected", "error", "subscription_ack", "device_added", "device_removed", "management_result", "device_events", "pairing_started", "pairing_finished", "link_changed", "connectors_announced", "room_climate_changed", "climate_mode_changed", "service_status_changed", "space_invites", "promotion_requests", "commissioning_test", "commissioning_grants", "household_handover", "climate_history_cleared", "heat_block_status", "heating_layout_changed")
    MESSAGE_ID_FIELD_NUMBER: _ClassVar[int]
    SENT_AT_FIELD_NUMBER: _ClassVar[int]
    STATE_SNAPSHOT_FIELD_NUMBER: _ClassVar[int]
    PROPERTY_REPORT_FIELD_NUMBER: _ClassVar[int]
    PERMISSION_UPDATE_FIELD_NUMBER: _ClassVar[int]
    COMMAND_RESULT_FIELD_NUMBER: _ClassVar[int]
    PONG_FIELD_NUMBER: _ClassVar[int]
    HANDSHAKE_REJECTED_FIELD_NUMBER: _ClassVar[int]
    ERROR_FIELD_NUMBER: _ClassVar[int]
    SUBSCRIPTION_ACK_FIELD_NUMBER: _ClassVar[int]
    DEVICE_ADDED_FIELD_NUMBER: _ClassVar[int]
    DEVICE_REMOVED_FIELD_NUMBER: _ClassVar[int]
    MANAGEMENT_RESULT_FIELD_NUMBER: _ClassVar[int]
    DEVICE_EVENTS_FIELD_NUMBER: _ClassVar[int]
    PAIRING_STARTED_FIELD_NUMBER: _ClassVar[int]
    PAIRING_FINISHED_FIELD_NUMBER: _ClassVar[int]
    LINK_CHANGED_FIELD_NUMBER: _ClassVar[int]
    CONNECTORS_ANNOUNCED_FIELD_NUMBER: _ClassVar[int]
    ROOM_CLIMATE_CHANGED_FIELD_NUMBER: _ClassVar[int]
    CLIMATE_MODE_CHANGED_FIELD_NUMBER: _ClassVar[int]
    SERVICE_STATUS_CHANGED_FIELD_NUMBER: _ClassVar[int]
    SPACE_INVITES_FIELD_NUMBER: _ClassVar[int]
    PROMOTION_REQUESTS_FIELD_NUMBER: _ClassVar[int]
    COMMISSIONING_TEST_FIELD_NUMBER: _ClassVar[int]
    COMMISSIONING_GRANTS_FIELD_NUMBER: _ClassVar[int]
    HOUSEHOLD_HANDOVER_FIELD_NUMBER: _ClassVar[int]
    CLIMATE_HISTORY_CLEARED_FIELD_NUMBER: _ClassVar[int]
    HEAT_BLOCK_STATUS_FIELD_NUMBER: _ClassVar[int]
    HEATING_LAYOUT_CHANGED_FIELD_NUMBER: _ClassVar[int]
    message_id: str
    sent_at: _timestamp_pb2.Timestamp
    state_snapshot: _device_state_pb2.DeviceStateSnapshot
    property_report: _device_state_pb2.PropertyReport
    permission_update: _permission_push_pb2.LivePermissionUpdate
    command_result: _command_pb2.CommandResult
    pong: Pong
    handshake_rejected: HandshakeRejected
    error: GatewayError
    subscription_ack: SubscriptionAck
    device_added: _device_state_pb2.DeviceAdded
    device_removed: _device_state_pb2.DeviceRemoved
    management_result: ManagementResult
    device_events: _device_event_pb2.DeviceEventBatch
    pairing_started: PairingStarted
    pairing_finished: PairingFinished
    link_changed: LinkChanged
    connectors_announced: ConnectorsAnnounced
    room_climate_changed: RoomClimateChanged
    climate_mode_changed: ClimateModeChanged
    service_status_changed: _device_state_pb2.ServiceStatusChanged
    space_invites: _invite_pb2.SpaceInvites
    promotion_requests: _members_pb2.PromotionRequests
    commissioning_test: _commissioning_pb2.CommissioningTest
    commissioning_grants: _commissioning_pb2.CommissioningGrants
    household_handover: _household_pb2.HouseholdHandover
    climate_history_cleared: _household_pb2.ClimateHistoryCleared
    heat_block_status: _heating_pb2.HeatBlockStatus
    heating_layout_changed: _heating_pb2.HeatingLayoutChanged
    def __init__(self, message_id: _Optional[str] = ..., sent_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., state_snapshot: _Optional[_Union[_device_state_pb2.DeviceStateSnapshot, _Mapping]] = ..., property_report: _Optional[_Union[_device_state_pb2.PropertyReport, _Mapping]] = ..., permission_update: _Optional[_Union[_permission_push_pb2.LivePermissionUpdate, _Mapping]] = ..., command_result: _Optional[_Union[_command_pb2.CommandResult, _Mapping]] = ..., pong: _Optional[_Union[Pong, _Mapping]] = ..., handshake_rejected: _Optional[_Union[HandshakeRejected, _Mapping]] = ..., error: _Optional[_Union[GatewayError, _Mapping]] = ..., subscription_ack: _Optional[_Union[SubscriptionAck, _Mapping]] = ..., device_added: _Optional[_Union[_device_state_pb2.DeviceAdded, _Mapping]] = ..., device_removed: _Optional[_Union[_device_state_pb2.DeviceRemoved, _Mapping]] = ..., management_result: _Optional[_Union[ManagementResult, _Mapping]] = ..., device_events: _Optional[_Union[_device_event_pb2.DeviceEventBatch, _Mapping]] = ..., pairing_started: _Optional[_Union[PairingStarted, _Mapping]] = ..., pairing_finished: _Optional[_Union[PairingFinished, _Mapping]] = ..., link_changed: _Optional[_Union[LinkChanged, _Mapping]] = ..., connectors_announced: _Optional[_Union[ConnectorsAnnounced, _Mapping]] = ..., room_climate_changed: _Optional[_Union[RoomClimateChanged, _Mapping]] = ..., climate_mode_changed: _Optional[_Union[ClimateModeChanged, _Mapping]] = ..., service_status_changed: _Optional[_Union[_device_state_pb2.ServiceStatusChanged, _Mapping]] = ..., space_invites: _Optional[_Union[_invite_pb2.SpaceInvites, _Mapping]] = ..., promotion_requests: _Optional[_Union[_members_pb2.PromotionRequests, _Mapping]] = ..., commissioning_test: _Optional[_Union[_commissioning_pb2.CommissioningTest, _Mapping]] = ..., commissioning_grants: _Optional[_Union[_commissioning_pb2.CommissioningGrants, _Mapping]] = ..., household_handover: _Optional[_Union[_household_pb2.HouseholdHandover, _Mapping]] = ..., climate_history_cleared: _Optional[_Union[_household_pb2.ClimateHistoryCleared, _Mapping]] = ..., heat_block_status: _Optional[_Union[_heating_pb2.HeatBlockStatus, _Mapping]] = ..., heating_layout_changed: _Optional[_Union[_heating_pb2.HeatingLayoutChanged, _Mapping]] = ...) -> None: ...

class AppMessage(_message.Message):
    __slots__ = ("message_id", "sent_at", "handshake", "command", "read_request", "ping", "subscribe", "unsubscribe", "management", "attribute_write", "start_pairing")
    MESSAGE_ID_FIELD_NUMBER: _ClassVar[int]
    SENT_AT_FIELD_NUMBER: _ClassVar[int]
    HANDSHAKE_FIELD_NUMBER: _ClassVar[int]
    COMMAND_FIELD_NUMBER: _ClassVar[int]
    READ_REQUEST_FIELD_NUMBER: _ClassVar[int]
    PING_FIELD_NUMBER: _ClassVar[int]
    SUBSCRIBE_FIELD_NUMBER: _ClassVar[int]
    UNSUBSCRIBE_FIELD_NUMBER: _ClassVar[int]
    MANAGEMENT_FIELD_NUMBER: _ClassVar[int]
    ATTRIBUTE_WRITE_FIELD_NUMBER: _ClassVar[int]
    START_PAIRING_FIELD_NUMBER: _ClassVar[int]
    message_id: str
    sent_at: _timestamp_pb2.Timestamp
    handshake: AppHandshake
    command: _command_pb2.DeviceCommand
    read_request: PropertyReadRequest
    ping: Ping
    subscribe: SubscribeDevices
    unsubscribe: UnsubscribeDevices
    management: _management_pb2.ManagementRequest
    attribute_write: _command_pb2.AttributeWriteRequest
    start_pairing: StartPairing
    def __init__(self, message_id: _Optional[str] = ..., sent_at: _Optional[_Union[datetime.datetime, _timestamp_pb2.Timestamp, _Mapping]] = ..., handshake: _Optional[_Union[AppHandshake, _Mapping]] = ..., command: _Optional[_Union[_command_pb2.DeviceCommand, _Mapping]] = ..., read_request: _Optional[_Union[PropertyReadRequest, _Mapping]] = ..., ping: _Optional[_Union[Ping, _Mapping]] = ..., subscribe: _Optional[_Union[SubscribeDevices, _Mapping]] = ..., unsubscribe: _Optional[_Union[UnsubscribeDevices, _Mapping]] = ..., management: _Optional[_Union[_management_pb2.ManagementRequest, _Mapping]] = ..., attribute_write: _Optional[_Union[_command_pb2.AttributeWriteRequest, _Mapping]] = ..., start_pairing: _Optional[_Union[StartPairing, _Mapping]] = ...) -> None: ...
