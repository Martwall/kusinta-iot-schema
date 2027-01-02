"""The exact fields of the messages that carry something of a home to someone who does not
live in it, or off the gateway, and of some that are kept to its residents.

Most are narrowed views: something of the home is deliberately not in them. `buf breaking`
passes a new field, and a test that looks for one forbidden name passes it under any other.
So a new field fails here until it is added to the table, which is the moment to decide
whether everyone who receives the message may have it. A message one of them holds is
listed too, save a device's readings.
"""

import pytest

from kusinta.iot.access.v1 import acl_pb2
from kusinta.iot.accountlink.v1 import account_link_pb2
from kusinta.iot.climate.v1 import climate_pb2
from kusinta.iot.commissioning.v1 import commissioning_pb2
from kusinta.iot.common.v1 import pairing_pb2
from kusinta.iot.common.v1 import types_pb2
from kusinta.iot.connector.v1 import connector_pb2
from kusinta.iot.device.v1 import cluster_state_pb2
from kusinta.iot.device.v1 import descriptor_pb2
from kusinta.iot.device.v1 import device_pb2
from kusinta.iot.device.v1 import properties_pb2
from kusinta.iot.heating.v1 import heating_pb2
from kusinta.iot.identity.v1 import identity_pb2
from kusinta.iot.link.v1 import link_pb2
from kusinta.iot.planning.v1 import planning_pb2
from kusinta.iot.planning.v1 import planning_service_pb2
from kusinta.iot.registration.v1 import registration_pb2
from kusinta.iot.reporting.v1 import reporting_pb2
from kusinta.iot.signaling.v1 import signaling_pb2
from kusinta.iot.space.v1 import space_pb2
from kusinta.iot.vendor.homematic.v1 import homematic_pb2
from kusinta.iot.vendor.lorawan.v1 import lorawan_pb2
from kusinta.iot.webrtc.v1 import command_pb2
from kusinta.iot.webrtc.v1 import device_state_pb2
from kusinta.iot.webrtc.v1 import envelope_pb2
from kusinta.iot.webrtc.v1 import household_pb2
from kusinta.iot.webrtc.v1 import invite_pb2
from kusinta.iot.webrtc.v1 import management_pb2
from kusinta.iot.webrtc.v1 import members_pb2
from kusinta.iot.webrtc.v1 import permission_push_pb2

FIELDS = {
    # Reported to the api-server: no more of a home than a service role on the gateway learns.
    reporting_pb2.Problem: (
        "kind subject space_id opened_at battery_percent device_count backend_failure attention"
    ),
    reporting_pb2.ProblemSubject: "device_id connector_id room_id gateway",
    reporting_pb2.ProblemTransition: "problem_id seq open cleared",
    reporting_pb2.ProblemCleared: "cleared_at reason",
    reporting_pb2.SnapshotPart: "snapshot_id part last",
    reporting_pb2.Notice: "notice_id kind recipients owner_organisation",
    reporting_pb2.ReportProblemsRequest: "stream_id previous_stream_ids seq transitions snapshot",
    reporting_pb2.ReportServiceReachRequest: (
        "stream_id previous_stream_ids seq reach removed_user_ids snapshot"
    ),
    reporting_pb2.ServiceReach: "user_id spaces",
    reporting_pb2.ReachedSpace: "space_id since",
    reporting_pb2.ReportServedSpacesRequest: (
        "stream_id previous_stream_ids seq spaces removed_space_ids snapshot"
    ),
    reporting_pb2.ServedSpace: "space_id space_type name parent_space_id floor time_zone",
    reporting_pb2.ReportMembersRequest: (
        "stream_id previous_stream_ids seq members removed_user_ids snapshot"
    ),
    reporting_pb2.GatewayMember: "user_id roles administrator_since",
    reporting_pb2.ReportInviteRoutesRequest: (
        "stream_id previous_stream_ids seq secret_hashes removed_secret_hashes snapshot"
    ),
    reporting_pb2.ReportSoftwareRequest: "release build schema_version reported_at",
    reporting_pb2.SendNoticesRequest: "notices",

    # The rest of what the gateway sends the api-server: signaling, planning, registration and
    # account linking.
    signaling_pb2.GatewayConnectRequest: (
        "target_user_id session_id answer ice_candidate heartbeat redeem_invite_result "
        "vouched_administrators_applied transfer_outcome_applied wiped account_link_result "
        "refresh_token revoke_token erase_person_applied"
    ),
    signaling_pb2.RedeemInviteResult: "request_id outcome",
    signaling_pb2.VouchedAdministratorsApplied: "version",
    signaling_pb2.TransferOutcomeApplied: "transfer_id",
    signaling_pb2.GatewayWiped: "ownership_epoch scope left_behind",
    signaling_pb2.ErasePersonApplied: "erasure_id records_unnamed records_deleted",
    signaling_pb2.HeartBeat: "",
    planning_service_pb2.GetPlanningInputsRequest: (
        "bidding_zone forecast_cell prices_from forecast_issued_after"
    ),
    planning_pb2.ForecastCell: "latitude_centidegrees longitude_centidegrees",
    registration_pb2.RegistrationRequest: "registration_token external_ip csr_pem",
    registration_pb2.CertRenewalRequest: "csr_pem",
    account_link_pb2.RefreshToken: "request_id service refresh_token",
    account_link_pb2.RevokeToken: "request_id service refresh_token",
    account_link_pb2.AccountLinkResult: "request_id outcome",
    account_link_pb2.AccountLinkNonceClaims: "iss aud sub iat exp jti svc",

    # Sent to a connector, which talks to a device's maker.
    connector_pb2.CredentialsUpdate: (
        "account_link_id service access_token expires_at maker_text_language"
    ),
    connector_pb2.CredentialsSnapshot: "links",
    connector_pb2.CredentialsRevoked: "account_link_id",
    connector_pb2.RegisterDevice: "request_id lorawan",
    connector_pb2.UnregisterDevice: "request_id lorawan_dev_eui",
    connector_pb2.SessionResponse: (
        "message_id sent_at handshake_ack subscribe unsubscribe error execute_command "
        "execute_attribute_write enter_pairing_mode create_link remove_link list_links "
        "reinitialize_backend credentials_update credentials_revoked credentials_snapshot "
        "register_device unregister_device"
    ),

    # Given to a session about a home it does not live in, or about a building or a plant that
    # homes are behind.
    device_state_pb2.DeviceStateSnapshot: (
        "devices permissions snapshotted_at service_statuses session_roles"
    ),
    device_state_pb2.DeviceAdded: "device",
    device_state_pb2.DeviceRemoved: "device_id reason",
    device_state_pb2.ServiceStatus: (
        "device_id as_of reachable unreachable_since battery_percent battery_low "
        "battery_replacement_needed radio_quality faults attention fault_text"
    ),
    device_state_pb2.ServiceStatusChanged: "statuses",
    device_state_pb2.FaultText: "header description",
    device_pb2.Device: (
        "descriptor endpoints min_write_interval_seconds max_write_delay_seconds last_seen "
        "last_updated"
    ),
    descriptor_pb2.DeviceDescriptor: (
        "device_id vendor_name product_name serial_number node_label vendor_id product_id "
        "hardware_version_string software_version_string connector_id space_id ownership "
        "lifecycle owner_user_id asset_owner claimed_at bridged_by link_capabilities homematic"
    ),
    acl_pb2.DeviceAcl: (
        "device_id user_id role allowed_actions allowed_attribute_refs property_constraints "
        "allowed_command_refs allowed_event_refs relation"
    ),
    permission_push_pb2.LivePermissionUpdate: (
        "new_permissions added_devices removed_devices change_reason reset_spaces session_roles"
    ),
    space_pb2.Space: (
        "space_id space_type name description floor parent_space_id sub_space_ids device_ids "
        "resident_user_id tenant_id gateway_id time_zone members members_withheld room_type "
        "home_name climate_history_cleared_at"
    ),
    space_pb2.SpaceMember: "user_id relation name since",
    management_pb2.SpaceTree: "spaces",
    management_pb2.PrivacyDisclosure: (
        "space_id service_parties climate_summary_period owner_organisation_name names_withheld "
        "staff_appointments commissioning_grants building_electricity"
    ),
    management_pb2.ServiceParty: "role signals names",
    management_pb2.ProvisionedDevices: "devices",
    management_pb2.ProvisionedDevice: (
        "connector_id model_id initial_space_id ownership provisioned_at lorawan_dev_eui"
    ),
    management_pb2.SpaceAddress: "space_id address",
    management_pb2.PostalAddress: "street postal_code town country",
    management_pb2.BuildingPlanning: (
        "space_id bidding_zone forecast_cell inputs_off prices_through forecast_issued_at stale"
    ),
    management_pb2.BuildingRoomLimits: "space_id homes common_areas rooms_applied",
    members_pb2.GatewayMembers: "members owner_organisation",
    members_pb2.MemberDetail: (
        "user_id name roles memberships access_until registering_admin email vouched_admin"
    ),
    members_pb2.MemberSpace: "space_id relation since",
    members_pb2.OwnerOrganisation: "name organisation_number",
    members_pb2.PromotionRequests: "requests",
    members_pb2.PromotionRequest: (
        "request_id user_id role requested_by requested_by_name requested_at expires_at home_id"
    ),
    invite_pb2.SpaceInvites: "space_id invites join_requests",
    invite_pb2.Invite: (
        "invite_id space_id relation created_by created_at token_expires_at code_expires_at email "
        "email_sent_at access_until admission"
    ),
    invite_pb2.JoinRequest: (
        "request_id space_id relation user_id display_name invited_by requested_at expires_at "
        "email access_until"
    ),
    invite_pb2.IssuedInvite: "invite token code",
    household_pb2.HouseholdHandovers: "handovers",
    household_pb2.HouseholdHandover: (
        "handover_id home_id state started_by started_by_name started_by_staff started_at "
        "staff_confirmable_from ended_at vacated recipient_in_household recipient_household_admin "
        "may_end_on_move_in ended_by_move_in"
    ),
    envelope_pb2.ConnectorsAnnounced: "connectors",
    envelope_pb2.ConnectorDescriptor: (
        "connector_id display_name supported_device_type_ids supports_pairing "
        "supports_provisioning brokers_links kind description backend_health "
        "supports_backend_reinitialize provisioning_models"
    ),
    envelope_pb2.RoomClimateChanged: "room",
    envelope_pb2.ClimateModeChanged: "mode ended",
    envelope_pb2.LinkChanged: "link removed",
    types_pb2.BackendHealth: "state reason",
    climate_pb2.RoomClimate: (
        "space_id target_centidegrees target_change effective_target_centidegrees overrides_mode "
        "mode_space_id min_centidegrees max_centidegrees sensor_ids sensors_configured "
        "measured_centidegrees measured_by condition lock_device_controls state_withheld "
        "explanations target_held_until planning comfort_band_low_centidegrees "
        "comfort_band_high_centidegrees outer_limits inner_limits outer_limit_clamp "
        "outer_limits_coverage outer_bound_device_ids comfort_preference home_comfort_preference "
        "home_bounds setback_floor warm_up_lead_minutes held_by_shared_floor_zone "
        "resident_sensors_configured"
    ),
    climate_pb2.RoomClimateList: "rooms modes",
    climate_pb2.ApartmentClimateSummary: "apartment_id period weighting kept_from periods",
    climate_pb2.ClimatePeriodMean: (
        "starts_at ends_at measured_centidegrees target_centidegrees measured_coverage_permille "
        "target_coverage_permille rooms_measured rooms"
    ),
    climate_pb2.PlantHistory: "plant_id kept_from samples resolution covered_from covered_to",
    climate_pb2.PlantHistorySample: (
        "at outdoor_centidegrees supply_centidegrees return_centidegrees "
        "calculated_supply_centidegrees hot_water_top_centidegrees outdoor_min_centidegrees "
        "outdoor_max_centidegrees degree_minutes add_on_heat_watts space_heating_permille "
        "hot_water_permille producing_nothing_permille compressor_running_permille "
        "compressor_blocked_permille alarms_begun meter_imported_mwh last_alarm_code"
    ),
    climate_pb2.RoomHistory: "room_id kept_from samples resolution covered_from covered_to",
    climate_pb2.RoomHistorySample: (
        "at measured_centidegrees target_centidegrees effective_target_centidegrees "
        "valve_open_permille valve_open_seconds floor_heating_seconds valve_probe_centidegrees "
        "dominant_floor_zone_reason dominant_room_reason reasons floor_heating_known_seconds"
    ),
    link_pb2.DeviceLink: (
        "link_id sender receiver function mode state created_at state_detail settings "
        "details_withheld"
    ),
    link_pb2.DeviceLinkList: "links",
    commissioning_pb2.CommissioningProfile: (
        "space_id facts tests features template needs_withheld model_fits "
        "price_rule_readiness_withheld fit_questions open_plan_advice"
    ),
    commissioning_pb2.OpenPlanAdvice: "advice_id room_ids zone_ids deferred hand_over",
    commissioning_pb2.OpenPlanAdviceHandOver: "technician since",
    commissioning_pb2.HomeSetups: "homes",
    commissioning_pb2.HomeSetup: "home_id set_up missing rooms_with_questions fit_question_open",
    commissioning_pb2.CommissioningGrants: "space_id grants",
    commissioning_pb2.CommissioningGrant: (
        "grant_id space_id installer installer_name state requested_at expires_at starts_at "
        "ends_at granted_by granted_at"
    ),
    heating_pb2.SpaceElectricity: "space_id kept_from samples resolution covered_from covered_to",
    heating_pb2.ElectricitySample: (
        "at imported_mwh exported_mwh counter_segment imported_energy_mwh exported_energy_mwh "
        "power_mw power_max_mw phases rise_from"
    ),
    heating_pb2.HeatingLayout: "plants circuits floor_zones comfort_loads electricity_meters",
    heating_pb2.FloorZone: (
        "zone_id circuit_id name output rooms control_room_id revision uncontrolled_since "
        "uncontrolled_by control_room_choices"
    ),
    heating_pb2.HeatBlock: (
        "block_id rule mode reason started_at planned_end_at ended_at end add_on_heater"
    ),
    heating_pb2.HeatBlockStatus: (
        "plant_id space_id plant_name current hold price_rules rule_holds output_holds"
    ),
    heating_pb2.RunningOutputHold: "test_id field started_at ends_at ended_at not_seen_at_rest",
    heating_pb2.HeatBlockStatuses: "statuses",
    heating_pb2.HeatBlockHistory: "plant_id kept_from blocks releases rule_changes",
    heating_pb2.HeatCurveViews: "views",
    heating_pb2.HeatCurveView: (
        "plant_id plant_name window_from window_to bands threshold_permille opening_percentile "
        "curve_settings curve_settings_changed_at figures_withheld optimised suggestion "
        "last_applied automatic_savings room_target_suggestions history no_suggestion_reason "
        "compressor_wear preview update_mode season next_proposal_at outdoor_reading "
        "hot_water_add_on rooms_short_cause rooms_short_since_date rooms_without_sensor "
        "rooms_not_heard exceeded_max_supply_centidegrees max_supply_to_state_again_centidegrees"
    ),
    heating_pb2.HeatCurveLimit: (
        "reason opening_permille has_headroom room_id floor_zone_id home_withheld zone_kind "
        "floor_zone_ids_together"
    ),
    heating_pb2.HotWaterBusyTimes: "plant_id learnt set set_weekdays withheld learnt_days revision",
    heating_pb2.FloorBackupHolds: "home_id holds",
    heating_pb2.FloorBackupHold: "zone_ids until",
    heating_pb2.HeatingLayoutChanged: "root_space_id layout",

    # Given to a home's residents, and to whoever has just moved out of it, never to a service
    # role: a field added here is not yet one for staff.
    management_pb2.BuildingElectricityDisclosure: (
        "common_area includes_homes finest_resolution live_given"
    ),
    household_pb2.StaffAppointment: "appointee appointed_by appointed_by_name at kind",
    commissioning_pb2.CommissioningGrantRecord: "installer_name granted_at starts_at ended_at",
    account_link_pb2.AccountLink: "service status linked_since device_ids",

    # What the messages above hold.
    acl_pb2.AttributeRef: "attribute_name cluster_id attribute_id endpoint_id vendor_extension",
    acl_pb2.CommandRef: "cluster_id matter_command_id endpoint_id",
    acl_pb2.EffectivePermissions: "user_id gateway_id device_acls valid_at",
    acl_pb2.EventRef: "cluster_id event_id endpoint_id",
    acl_pb2.PropertyConstraint: "attribute int_max int_min uint_max uint_min",
    climate_pb2.BuildingLimits: "min max min_accepted_threshold_centidegrees",
    climate_pb2.ClimateExplanation: "kind subject ends_at started_at share_permille",
    climate_pb2.ClimateMode: (
        "space_id kind setback_centidegrees starts_at ends_at set_by warm_from"
    ),
    climate_pb2.ComfortPreference: "preset below_target_centidegrees above_target_centidegrees",
    climate_pb2.InnerRoomLimits: "min_centidegrees max_centidegrees",
    climate_pb2.OuterLimit: "centidegrees set_by_role set_at",
    climate_pb2.OuterLimitClamp: "limit unclamped_centidegrees",
    climate_pb2.OuterRoomLimits: (
        "min max away_min move_in_target min_accepted_threshold_centidegrees"
    ),
    climate_pb2.ReasonTally: "kind count seconds continued",
    climate_pb2.SetbackFloor: "centidegrees kind exhaust_air_limit_centidegrees",
    climate_pb2.TargetChange: "at user device move_in",
    commissioning_pb2.BindingRef: "record_id field",
    commissioning_pb2.CommissioningFact: (
        "fact_id space_id record_id key value unknown answerer necessity feature provenance "
        "revision deviates_from topic"
    ),
    commissioning_pb2.CommissioningTest: (
        "test_id kind binding device_id state failure started_at ends_at finished_at provenance "
        "superseded conclude_by evidence output output_hold"
    ),
    commissioning_pb2.FeatureBlock: "reason device_id binding",
    commissioning_pb2.FeatureStatus: "feature state needs blocks price_rule_readiness",
    commissioning_pb2.FitQuestion: "room_id fact_key open_to_candidates",
    commissioning_pb2.HouseTemplate: "template_id building_id name version facts provenance",
    commissioning_pb2.LiveHold: "reason metadata",
    commissioning_pb2.ModelFit: "room_id floor_zone_id band gap",
    commissioning_pb2.Need: "fact_key test space_id answerer binding fact_topic",
    commissioning_pb2.OutputHold: (
        "minutes end end_room_id seen_at_rest_at not_seen_at_rest rests_until recorded_until "
        "known_held_until"
    ),
    commissioning_pb2.PriceRuleReadiness: (
        "plant_id rule ready gates rooms_left_out days_without_prices window_days ready_since "
        "wider_comfort peak_charge_included comfort_cost_seen_on own_band_room_ids live_holds "
        "earliest_ready_on rooms_without_model"
    ),
    commissioning_pb2.Provenance: "party evidence at by",
    commissioning_pb2.ReadinessGate: "kind met have need",
    commissioning_pb2.TemplateFact: "key subject_label value",
    commissioning_pb2.TemplateRef: "template_id version",
    commissioning_pb2.TestEvidence: "reading value observed_at",
    types_pb2.AssetOwner: "owner_organisation household_home_id",
    pairing_pb2.PairingWindow: "duration_seconds device_hint max_devices",
    types_pb2.ProvisioningModel: "model_id display_name",
    connector_pb2.CreateLink: "link_id sender receiver function",
    connector_pb2.EnterPairingMode: "request_id window",
    connector_pb2.GatewayError: "code message request_id",
    connector_pb2.HandshakeAck: (
        "accepted reason gateway_id supports_backend_health sends_credentials"
    ),
    connector_pb2.ListLinks: "device_id",
    connector_pb2.ReinitializeBackend: "request_id",
    connector_pb2.RemoveLink: "link_id sender receiver function",
    connector_pb2.SubscribeDevice: "device_id",
    connector_pb2.UnsubscribeDevice: "device_id",
    cluster_state_pb2.AttributeBehaviour: "sticky leased power_on_value read_latency reports_back",
    cluster_state_pb2.AttributeState: "attribute_id value",
    cluster_state_pb2.AttributeValue: (
        "bool_value int_value uint_value double_value string_value bytes_value list_value "
        "struct_value null_value"
    ),
    cluster_state_pb2.AttributeValueList: "values",
    cluster_state_pb2.AttributeValueStruct: "fields",
    cluster_state_pb2.ClusterState: (
        "cluster_id cluster_revision feature_map attributes accepted_command_ids attribute_ids "
        "attribute_steps attribute_behaviours"
    ),
    device_pb2.DeviceAttention: "attention_reason",
    device_pb2.Endpoint: (
        "endpoint_id matter_device_type_id thermostat temperature_sensor humidity_sensor "
        "occupancy_sensor contact_sensor window_covering door_lock on_off_light dimmable_light "
        "color_temp_light energy_sensor pressure_sensor power_source hm_thermostat hm_maintenance "
        "radio_link heat_source attention clusters vendor_attribute_names "
        "vendor_attribute_behaviours"
    ),
    device_pb2.HeatSourceReadings: (
        "outdoor_centidegrees supply_centidegrees return_centidegrees hot_water_top_centidegrees "
        "hot_water_charging_centidegrees calculated_supply_centidegrees producing "
        "compressor_state compressor_phase compressor_starts compressor_operating_hours "
        "compressor_hot_water_operating_hours degree_minutes alarm_active alarm_code alarm_header "
        "alarm_description compressor_module_alarm_code add_on_heat_watts add_on_heat_state "
        "add_on_heat_medium_centidegrees external_adjustment_active operating_mode "
        "heating_stop_outdoor_centidegrees add_on_stop_outdoor_centidegrees outdoor_filter_hours "
        "add_on_max_watts own_curve_in_force heating_curve heating_curve_offset "
        "min_supply_centidegrees own_curve_supply_plus_30_centidegrees "
        "own_curve_supply_plus_20_centidegrees own_curve_supply_plus_10_centidegrees "
        "own_curve_supply_0_centidegrees own_curve_supply_minus_10_centidegrees "
        "own_curve_supply_minus_20_centidegrees own_curve_supply_minus_30_centidegrees "
        "curve_point_outdoor_centidegrees curve_point_offset_centidegrees "
        "periodic_increase_enabled periodic_increase_interval_days "
        "periodic_increase_stop_centidegrees hot_water_comfort_mode "
        "hot_water_economy_start_centidegrees hot_water_economy_stop_centidegrees "
        "hot_water_normal_start_centidegrees hot_water_normal_stop_centidegrees "
        "hot_water_luxury_start_centidegrees hot_water_luxury_stop_centidegrees"
    ),
    cluster_state_pb2.LeasedWrite: (
        "min_lease_seconds max_lease_seconds renewal_restarts_lease lapse_value"
    ),
    cluster_state_pb2.NullValue: "",
    device_pb2.RadioLink: "quality rssi_dbm snr_db",
    cluster_state_pb2.StickyWrite: "",
    heating_pb2.ComfortLoad: (
        "comfort_load_id room_id name output windows revision windows_revision windows_withheld"
    ),
    heating_pb2.ComfortWindow: "weekdays start_minute end_minute",
    heating_pb2.CompressorWear: "days lifetime_run_length_minutes short_cycling",
    heating_pb2.CompressorWearDay: (
        "date starts hours hot_water_hours space_heating_hours partial run_length_minutes"
    ),
    heating_pb2.ContactBinding: "output closed_value",
    heating_pb2.DeviceAttribute: "device_id attribute",
    heating_pb2.ElectricityMeter: (
        "meter_id space_id device_id endpoint_id phase_endpoint_ids revision includes_homes"
    ),
    heating_pb2.ElectricityPhase: (
        "phase power_mw voltage_mean_mv voltage_min_mv voltage_max_mv current_mean_ma "
        "current_min_ma current_max_ma"
    ),
    heating_pb2.FloorCircuit: (
        "mixing_valve mixing supply_cap_centidegrees supply_probe return_probe"
    ),
    heating_pb2.FloorZoneRoom: "room_id area_share_permille",
    heating_pb2.HeatBlockRelease: "at hold_until ended_block_ids set_by_role set_by rule",
    heating_pb2.HeatCurveAddOnChange: "changed_at before after min_days",
    heating_pb2.HeatCurveAddOnSide: "days add_on_running_permille add_on_wh_per_day",
    heating_pb2.HeatCurveApplied: (
        "suggestion_id mode applied_at settings settings_before revert verification verified_by "
        "verified_at mismatches confirms_by"
    ),
    heating_pb2.HeatCurveBand: (
        "outdoor_from_centidegrees outdoor_to_centidegrees quarters "
        "calculated_supply_centidegrees supply_centidegrees add_on_heat_wh "
        "add_on_running_permille limit judged_since judged_days add_on_change "
        "add_on_heat_wh_in_charges"
    ),
    heating_pb2.HeatCurveCompressorEffect: (
        "starts_per_day_tenths_before starts_per_day_tenths_after "
        "space_heating_run_length_minutes_before space_heating_run_length_minutes_after "
        "days_compared matched_on_heat_source_outdoor"
    ),
    heating_pb2.HeatCurveHandOver: "technician since done_at",
    heating_pb2.HeatCurveHistoryEntry: (
        "suggestion_id kind outcome at settings hand_over still_current compressor_effect "
        "from_preview"
    ),
    heating_pb2.HeatCurveHotWaterAddOn: (
        "mode stop_centidegrees charges charges_with_add_on charges_add_on_from_start "
        "charges_stop_reached_alone compressor_reached_centidegrees "
        "compressor_reached_still_rising finding lower_mode lower_mode_stop_centidegrees "
        "counted_from finding_id kept charges_start_known"
    ),
    heating_pb2.HeatCurveMismatch: (
        "kind outdoor_centidegrees expected_supply_centidegrees found_supply_centidegrees "
        "found_offset found_bend_offset_centidegrees found_curve"
    ),
    heating_pb2.HeatCurveOptimised: "points min_supply_centidegrees max_supply_centidegrees",
    heating_pb2.HeatCurveOutdoorReading: (
        "lifted lifted_dates largest_lift_centidegrees quarters_left_out"
    ),
    heating_pb2.HeatCurvePoint: (
        "outdoor_centidegrees supply_centidegrees current_supply_centidegrees confidence "
        "days_judged"
    ),
    heating_pb2.HeatCurvePreview: "preview_id settings writable saving_permille",
    heating_pb2.HeatCurveRoomTargetSuggestion: (
        "suggestion_id room_id target_centidegrees suggested_target_centidegrees "
        "curve_lowered_by_centidegrees band_outdoor_from_centidegrees suggested_at declined"
    ),
    heating_pb2.HeatCurveSuggestion: (
        "suggestion_id kind settings writable newly_confirmed_outdoor_centidegrees "
        "saving_kwh_per_year saving_micro_eur_per_year saving_permille suggested_at declined "
        "hand_over step_back season_end short_rooms_outdoor_centidegrees "
        "relies_on_max_supply_centidegrees"
    ),
    heating_pb2.HeatPumpControl: (
        "sg_ready_block sg_ready_boost add_on_heater_block hot_water_block curve_adjustment"
    ),
    heating_pb2.HeatingCircuit: "circuit_id plant_id name radiator floor revision",
    heating_pb2.HeatingPlant: (
        "plant_id space_id name source readings_device_id heat_pump meter revision price_rules "
        "price_rules_revision"
    ),
    heating_pb2.HeatingSeason: "in_season since basis",
    heating_pb2.PriceRuleChange: "rule mode previous_mode at set_by_role set_by",
    heating_pb2.RadiatorCircuit: "mixing supply_probe",
    identity_pb2.ConnectorId: "value",
    identity_pb2.DeviceId: "value",
    identity_pb2.GatewayId: "value",
    identity_pb2.SpaceId: "value",
    identity_pb2.TenantId: "value",
    identity_pb2.UserId: "value",
    link_pb2.ClimateLeadSettings: "target_setpoint",
    link_pb2.LinkCapability: "function direction supported_modes attribute label",
    link_pb2.LinkSettings: "climate_lead",
    signaling_pb2.IceCandidate: "candidate sdp_mid sdp_mline_index",
    signaling_pb2.PairingsLeftBehind: "kind display_name",
    signaling_pb2.SdpAnswer: "sdp",
    homematic_pb2.HomematicDeviceIdentity: "address type",
    lorawan_pb2.LorawanProvisioning: "dev_eui app_key join_eui model_id",
    command_pb2.AttributeWriteRequest: "request_id device_id target value lease_seconds",
    command_pb2.DeviceCommand: (
        "request_id device_id command_name cluster_id matter_command_id endpoint_id "
        "thermostat_setpoint level_control on_off window_covering_lift door_lock raw_tlv "
        "lease_seconds"
    ),
    command_pb2.DoorLockParams: "pin_code",
    command_pb2.LevelControlParams: "level transition_time",
    command_pb2.OnOffParams: "",
    permission_push_pb2.SessionRoles: "roles",
    command_pb2.ThermostatSetpointParams: "mode amount",
    command_pb2.WindowCoveringLiftParams: "lift_percent100ths",
}


# A device's readings, not held here: a session given the device as its description only
# gets none of them. Who else gets a reading, a building meter's live ones included, is
# decided where it is declared.
_READINGS = {
    *properties_pb2.DESCRIPTOR.message_types_by_name.values(),
    homematic_pb2.HmThermostatProps.DESCRIPTOR,
    homematic_pb2.HmMaintenanceProps.DESCRIPTOR,
}


def _held_by(descriptor):
    """The messages a field of [descriptor] holds, a map's by its values."""
    for field in descriptor.fields:
        held = field.message_type
        if held is None or held.file.package == "google.protobuf":
            continue
        yield from _held_by(held) if held.GetOptions().map_entry else [held]


@pytest.mark.parametrize(
    "message", FIELDS, ids=lambda message: message.DESCRIPTOR.full_name
)
def test_a_message_holds_exactly_the_fields_listed(message):
    assert {field.name for field in message.DESCRIPTOR.fields} == set(FIELDS[message].split())


def test_every_message_a_listed_one_holds_is_listed():
    listed = {message.DESCRIPTOR for message in FIELDS}
    held = {held for descriptor in listed for held in _held_by(descriptor)}

    assert sorted(d.full_name for d in held - listed - _READINGS) == []
