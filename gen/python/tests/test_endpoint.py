"""Contract tests for the Matter endpoint model.

A physical device presents several Matter endpoints, each with its own device type.
These assert the three things that buys, none of which the single-properties model
could express:

  * two different device types on one device (wall thermostat: Thermostat + Humidity)
  * several endpoints of the SAME device type, told apart (4-channel actuator)
  * typed Matter properties and a vendor extension on one endpoint at once
"""

from google.protobuf import descriptor_pb2 as google_descriptor_pb2

from kusinta.iot.device.v1 import (
    cluster_state_pb2,
    device_event_pb2,
    descriptor_pb2,
    device_pb2,
    matter_options_pb2,
    properties_pb2,
    property_update_pb2,
)
from kusinta.iot.identity.v1 import identity_pb2
from kusinta.iot.vendor.homematic.v1 import homematic_pb2
from kusinta.iot.vendor.v1 import vendor_options_pb2


# --- the oneof is gone -------------------------------------------------------------


def test_device_no_longer_carries_the_typed_properties_fields():
    names = {f.name for f in device_pb2.Device.DESCRIPTOR.fields}
    assert "thermostat" not in names
    assert "homematic" not in names
    assert "endpoints" in names


# --- several device types on one device ---------------------------------------------


def test_device_carries_two_endpoints_of_different_device_types():
    device = device_pb2.Device(
        endpoints=[
            device_pb2.Endpoint(
                endpoint_id=1,
                matter_device_type_id=0x0301,
                thermostat=properties_pb2.ThermostatProperties(local_temperature=2150),
            ),
            device_pb2.Endpoint(
                endpoint_id=2,
                matter_device_type_id=0x0307,
                humidity_sensor=properties_pb2.HumiditySensorProperties(
                    measured_value=4500
                ),
            ),
        ]
    )
    decoded = device_pb2.Device()
    decoded.ParseFromString(device.SerializeToString())
    assert [e.matter_device_type_id for e in decoded.endpoints] == [0x0301, 0x0307]
    assert decoded.endpoints[0].thermostat.local_temperature == 2150
    assert decoded.endpoints[1].humidity_sensor.measured_value == 4500


def test_four_endpoints_of_the_same_device_type_stay_distinguishable():
    device = device_pb2.Device(
        endpoints=[
            device_pb2.Endpoint(
                endpoint_id=n,
                matter_device_type_id=0x0100,
                on_off_light=properties_pb2.OnOffLightProperties(on_off=(n % 2 == 1)),
            )
            for n in (1, 2, 3, 4)
        ]
    )
    decoded = device_pb2.Device()
    decoded.ParseFromString(device.SerializeToString())
    assert [e.endpoint_id for e in decoded.endpoints] == [1, 2, 3, 4]
    assert [e.on_off_light.on_off for e in decoded.endpoints] == [True, False, True, False]


# --- power source is an ordinary device type on its own endpoint --------------------


def test_power_source_is_its_own_endpoint():
    device = device_pb2.Device(
        endpoints=[
            device_pb2.Endpoint(
                endpoint_id=1,
                matter_device_type_id=0x0301,
                thermostat=properties_pb2.ThermostatProperties(local_temperature=2150),
            ),
            device_pb2.Endpoint(
                endpoint_id=2,
                matter_device_type_id=0x0011,
                power_source=properties_pb2.PowerSourceProperties(
                    bat_percent_remaining=150,
                    bat_charge_level=1,
                    bat_replacement_needed=False,
                ),
            ),
        ]
    )
    decoded = device_pb2.Device()
    decoded.ParseFromString(device.SerializeToString())
    assert decoded.endpoints[1].power_source.bat_percent_remaining == 150
    assert decoded.endpoints[1].power_source.bat_charge_level == 1


def test_power_source_declares_the_matter_device_type():
    declared = properties_pb2.PowerSourceProperties.DESCRIPTOR.GetOptions().Extensions[
        matter_options_pb2.matter_device_type
    ]
    assert 0x0011 in declared


def test_power_source_fields_carry_the_power_source_cluster():
    for field in properties_pb2.PowerSourceProperties.DESCRIPTOR.fields:
        assert (
            field.GetOptions().Extensions[matter_options_pb2.matter_cluster_id] == 0x002F
        )


# --- vendor extension sits BESIDE the properties, not instead of them ---------------


def test_endpoint_carries_matter_properties_and_a_vendor_extension_at_once():
    endpoint = device_pb2.Endpoint(
        endpoint_id=1,
        matter_device_type_id=0x0301,
        thermostat=properties_pb2.ThermostatProperties(local_temperature=2150),
        hm_thermostat=homematic_pb2.HmThermostatProps(valve_state=3),
    )
    decoded = device_pb2.Endpoint()
    decoded.ParseFromString(endpoint.SerializeToString())
    assert decoded.thermostat.local_temperature == 2150
    assert decoded.hm_thermostat.valve_state == 3


def test_properties_and_vendor_are_separate_oneofs():
    assert "matter_properties" in device_pb2.Endpoint.DESCRIPTOR.oneofs_by_name
    assert "vendor_properties" in device_pb2.Endpoint.DESCRIPTOR.oneofs_by_name
    properties_fields = {
        f.name for f in device_pb2.Endpoint.DESCRIPTOR.oneofs_by_name["matter_properties"].fields
    }
    vendor_fields = {
        f.name for f in device_pb2.Endpoint.DESCRIPTOR.oneofs_by_name["vendor_properties"].fields
    }
    assert properties_fields.isdisjoint(vendor_fields)
    assert "hm_thermostat" in vendor_fields


# --- PropertyUpdate addresses an endpoint -------------------------------------------


def test_property_update_carries_an_endpoint_id():
    update = property_update_pb2.PropertyUpdate(
        device_id=identity_pb2.DeviceId(value="therm-1"),
        endpoint_id=2,
        attribute_name="MeasuredValue",
        uint_value=4500,
        cluster_id=0x0405,
    )
    decoded = property_update_pb2.PropertyUpdate()
    decoded.ParseFromString(update.SerializeToString())
    assert decoded.endpoint_id == 2


def test_property_update_endpoint_id_absent_is_a_miss_not_a_zero():
    update = property_update_pb2.PropertyUpdate(attribute_name="MeasuredValue")
    assert not update.HasField("endpoint_id")


def test_property_update_endpoint_zero_is_still_expressible_as_present():
    update = property_update_pb2.PropertyUpdate(endpoint_id=0)
    assert update.HasField("endpoint_id")


# --- vendor addressing: the second resolution branch --------------------------------


# Every message the vendor branch can select: the vendor_properties cases, plus the
# radio link and the heat source readings, which sit outside that oneof so they can ride
# beside any of them.
VENDOR_EXTENSIONS = [
    field.message_type
    for field in device_pb2.Endpoint.DESCRIPTOR.oneofs_by_name["vendor_properties"].fields
] + [
    device_pb2.Endpoint.DESCRIPTOR.fields_by_name[name].message_type
    for name in ("radio_link", "heat_source", "attention")
]


def vendor_fields_of(message_descriptor):
    """Every field the vendor branch can reach. Flat: a vendor message carried in
    Endpoint.vendor holds its parameters directly, the same shape the Matter branch
    matches against."""
    return message_descriptor.fields


def test_every_vendor_extension_declares_a_resolution_key():
    unannotated = [
        m.full_name
        for m in VENDOR_EXTENSIONS
        if not m.GetOptions().Extensions[vendor_options_pb2.vendor_extension]
    ]
    assert unannotated == []


def test_no_two_vendor_extensions_share_a_resolution_key():
    keys = [
        m.GetOptions().Extensions[vendor_options_pb2.vendor_extension]
        for m in VENDOR_EXTENSIONS
    ]
    assert len(keys) == len(set(keys))


def test_homematic_declares_its_documented_key():
    assert (
        homematic_pb2.HmThermostatProps.DESCRIPTOR.GetOptions().Extensions[
            vendor_options_pb2.vendor_extension
        ]
        == "homematic.thermostat"
    )


def test_vendor_identity_lives_on_the_descriptor_not_the_endpoint():
    """Address and model describe the physical device, so they must not be duplicated
    onto every endpoint."""
    descriptor = descriptor_pb2.DeviceDescriptor(
        homematic=homematic_pb2.HomematicDeviceIdentity(
            address="MEQ1234567", type="HmIP-eTRV-C"
        )
    )
    decoded = descriptor_pb2.DeviceDescriptor()
    decoded.ParseFromString(descriptor.SerializeToString())
    assert decoded.homematic.address == "MEQ1234567"
    assert "homematic" not in {f.name for f in device_pb2.Endpoint.DESCRIPTOR.fields}


def test_every_vendor_parameter_field_declares_a_vendor_attribute():
    """Vendor messages carry only readings now — identity moved to the descriptor — so
    every field must be addressable."""
    unannotated = [
        f.full_name
        for m in VENDOR_EXTENSIONS
        for f in vendor_fields_of(m)
        if not f.GetOptions().Extensions[vendor_options_pb2.vendor_attribute]
    ]
    assert unannotated == []
    annotated = {
        field.GetOptions().Extensions[vendor_options_pb2.vendor_attribute]
        for m in VENDOR_EXTENSIONS
        for field in vendor_fields_of(m)
    }
    assert "VALVE_STATE" in annotated
    assert "BOOST_MODE" in annotated


def test_vendor_attribute_names_are_unique_within_each_extension():
    """The vendor branch searches the whole extension including nested props, so a
    repeated name would make step 3 ambiguous."""
    for m in VENDOR_EXTENSIONS:
        names = [
            field.GetOptions().Extensions[vendor_options_pb2.vendor_attribute]
            for field in vendor_fields_of(m)
        ]
        named = [n for n in names if n]
        assert len(named) == len(set(named)), m.full_name


def test_property_update_carries_a_vendor_extension_selector():
    update = property_update_pb2.PropertyUpdate(
        device_id=identity_pb2.DeviceId(value="valve-1"),
        endpoint_id=1,
        vendor_extension="homematic.thermostat",
        attribute_name="VALVE_STATE",
        float_value=0.42,
    )
    decoded = property_update_pb2.PropertyUpdate()
    decoded.ParseFromString(update.SerializeToString())
    assert decoded.vendor_extension == "homematic.thermostat"
    assert decoded.attribute_name == "VALVE_STATE"


def test_vendor_update_needs_no_cluster_id():
    update = property_update_pb2.PropertyUpdate(
        endpoint_id=1, vendor_extension="homematic.thermostat", attribute_name="VALVE_STATE"
    )
    assert not update.HasField("cluster_id")


def test_matter_update_has_no_vendor_extension_set():
    update = property_update_pb2.PropertyUpdate(
        endpoint_id=1, attribute_name="LocalTemperature", cluster_id=0x0201
    )
    assert not update.HasField("vendor_extension")


# --- the two oneofs are named in parallel and stay independent ----------------------


def test_endpoint_oneofs_are_named_for_their_annotation_namespaces():
    names = set(device_pb2.Endpoint.DESCRIPTOR.oneofs_by_name)
    assert "matter_properties" in names
    assert "vendor_properties" in names


# --- the generic cluster carrier ----------------------------------------------------


def test_unmodelled_cluster_reports_through_the_generic_carrier():
    """The point of the hybrid model: an endpoint whose attribute the schema does not
    model is no longer silent."""
    endpoint = device_pb2.Endpoint(
        endpoint_id=1,
        matter_device_type_id=0x0301,
        thermostat=properties_pb2.ThermostatProperties(local_temperature=2150),
        clusters=[
            cluster_state_pb2.ClusterState(
                cluster_id=0x0204,  # Thermostat User Interface Configuration — not modelled
                attributes=[
                    cluster_state_pb2.AttributeState(
                        attribute_id=0x0000,
                        value=cluster_state_pb2.AttributeValue(uint_value=1),
                    )
                ],
            )
        ],
    )
    decoded = device_pb2.Endpoint()
    decoded.ParseFromString(endpoint.SerializeToString())
    assert decoded.thermostat.local_temperature == 2150
    assert decoded.clusters[0].cluster_id == 0x0204
    assert decoded.clusters[0].attributes[0].value.uint_value == 1


def test_cluster_metadata_rides_alongside_a_modelled_cluster():
    """Cluster entries exist for modelled clusters too — revision and feature map have
    nowhere else to live — but carry no attribute values."""
    endpoint = device_pb2.Endpoint(
        endpoint_id=1,
        matter_device_type_id=0x0301,
        thermostat=properties_pb2.ThermostatProperties(local_temperature=2150),
        clusters=[
            cluster_state_pb2.ClusterState(
                cluster_id=0x0201, cluster_revision=6, feature_map=0b0011
            )
        ],
    )
    decoded = device_pb2.Endpoint()
    decoded.ParseFromString(endpoint.SerializeToString())
    assert decoded.clusters[0].feature_map == 0b0011
    assert list(decoded.clusters[0].attributes) == []


def test_accepted_commands_are_reportable():
    state = cluster_state_pb2.ClusterState(
        cluster_id=0x0201, accepted_command_ids=[0x00, 0x01]
    )
    decoded = cluster_state_pb2.ClusterState()
    decoded.ParseFromString(state.SerializeToString())
    assert list(decoded.accepted_command_ids) == [0x00, 0x01]


# --- AttributeValue carries every Matter shape --------------------------------------


def test_attribute_value_carries_a_list():
    value = cluster_state_pb2.AttributeValue(
        list_value=cluster_state_pb2.AttributeValueList(
            values=[
                cluster_state_pb2.AttributeValue(uint_value=6),
                cluster_state_pb2.AttributeValue(uint_value=8),
            ]
        )
    )
    decoded = cluster_state_pb2.AttributeValue()
    decoded.ParseFromString(value.SerializeToString())
    assert [v.uint_value for v in decoded.list_value.values] == [6, 8]


def test_attribute_value_carries_a_struct_keyed_by_context_tag():
    value = cluster_state_pb2.AttributeValue(
        struct_value=cluster_state_pb2.AttributeValueStruct(
            fields={
                0: cluster_state_pb2.AttributeValue(uint_value=0x0301),
                1: cluster_state_pb2.AttributeValue(uint_value=2),
            }
        )
    )
    decoded = cluster_state_pb2.AttributeValue()
    decoded.ParseFromString(value.SerializeToString())
    assert decoded.struct_value.fields[0].uint_value == 0x0301


def test_matter_null_is_distinct_from_an_absent_value():
    """Matter types many attributes nullable: null is a reported value meaning 'not
    currently known', which is not the same as never having reported."""
    null = cluster_state_pb2.AttributeValue(null_value=cluster_state_pb2.NullValue())
    absent = cluster_state_pb2.AttributeValue()
    assert null.WhichOneof("value") == "null_value"
    assert absent.WhichOneof("value") is None
    assert null.SerializeToString() != absent.SerializeToString()


def test_attribute_value_nests_a_list_of_structs():
    """DeviceTypeList is exactly this shape."""
    value = cluster_state_pb2.AttributeValue(
        list_value=cluster_state_pb2.AttributeValueList(
            values=[
                cluster_state_pb2.AttributeValue(
                    struct_value=cluster_state_pb2.AttributeValueStruct(
                        fields={0: cluster_state_pb2.AttributeValue(uint_value=0x0301)}
                    )
                )
            ]
        )
    )
    decoded = cluster_state_pb2.AttributeValue()
    decoded.ParseFromString(value.SerializeToString())
    assert decoded.list_value.values[0].struct_value.fields[0].uint_value == 0x0301


# --- PropertyUpdate addresses numerically -------------------------------------------


def test_matter_update_addresses_by_cluster_and_attribute_id():
    update = property_update_pb2.PropertyUpdate(
        device_id=identity_pb2.DeviceId(value="therm-1"),
        endpoint_id=1,
        cluster_id=0x0201,
        attribute_id=0x0012,
        int_value=2150,
    )
    decoded = property_update_pb2.PropertyUpdate()
    decoded.ParseFromString(update.SerializeToString())
    assert decoded.cluster_id == 0x0201
    assert decoded.attribute_id == 0x0012


def test_attribute_name_is_optional_on_the_matter_branch():
    update = property_update_pb2.PropertyUpdate(
        endpoint_id=1, cluster_id=0x0201, attribute_id=0x0012
    )
    assert not update.HasField("attribute_name")


def test_vendor_update_carries_no_attribute_id():
    update = property_update_pb2.PropertyUpdate(
        endpoint_id=1, vendor_extension="homematic.thermostat", attribute_name="VALVE_STATE"
    )
    assert not update.HasField("attribute_id")
    assert not update.HasField("cluster_id")


# --- bridged devices ----------------------------------------------------------------


def test_a_bridged_device_names_its_bridge():
    descriptor = descriptor_pb2.DeviceDescriptor(
        device_id=identity_pb2.DeviceId(value="bridge-1:ep3"),
        bridged_by=identity_pb2.DeviceId(value="bridge-1"),
    )
    decoded = descriptor_pb2.DeviceDescriptor()
    decoded.ParseFromString(descriptor.SerializeToString())
    assert decoded.bridged_by.value == "bridge-1"


def test_a_directly_reached_device_has_no_bridge():
    descriptor = descriptor_pb2.DeviceDescriptor(
        device_id=identity_pb2.DeviceId(value="valve-1")
    )
    assert not descriptor.HasField("bridged_by")


# --- events: what happened, not what is --------------------------------------------


def test_device_event_carries_a_monotonic_number_and_a_payload():
    event = device_event_pb2.DeviceEvent(
        device_id=identity_pb2.DeviceId(value="lock-1"),
        endpoint_id=1,
        cluster_id=0x0101,
        event_id=0x0002,
        event_number=41,
        priority=device_event_pb2.EVENT_PRIORITY_CRITICAL,
        data=cluster_state_pb2.AttributeValue(
            struct_value=cluster_state_pb2.AttributeValueStruct(
                fields={0: cluster_state_pb2.AttributeValue(uint_value=2)}
            )
        ),
    )
    decoded = device_event_pb2.DeviceEvent()
    decoded.ParseFromString(event.SerializeToString())
    assert decoded.event_number == 41
    assert decoded.priority == device_event_pb2.EVENT_PRIORITY_CRITICAL
    assert decoded.data.struct_value.fields[0].uint_value == 2


def test_event_numbers_expose_a_gap():
    """The guarantee a PropertyUpdate stream cannot give: a consumer can tell it missed
    something rather than silently carrying on."""
    batch = device_event_pb2.DeviceEventBatch(
        events=[
            device_event_pb2.DeviceEvent(event_number=41),
            device_event_pb2.DeviceEvent(event_number=44),
        ]
    )
    decoded = device_event_pb2.DeviceEventBatch()
    decoded.ParseFromString(batch.SerializeToString())
    numbers = [e.event_number for e in decoded.events]
    assert numbers == [41, 44]


def test_event_priority_defaults_to_unspecified():
    assert (
        device_event_pb2.DeviceEvent().priority
        == device_event_pb2.EVENT_PRIORITY_UNSPECIFIED
    )


def test_an_event_endpoint_is_explicit_not_zero_defaulted():
    assert not device_event_pb2.DeviceEvent().HasField("endpoint_id")


# --- the maintenance channel every HomeMatic device carries -------------------------


def test_maintenance_extension_declares_its_documented_key():
    assert (
        homematic_pb2.HmMaintenanceProps.DESCRIPTOR.GetOptions().Extensions[
            vendor_options_pb2.vendor_extension
        ]
        == "homematic.maintenance"
    )


def test_duty_cycle_is_carried_and_names_its_ccu_parameter():
    """A spent radio budget is indistinguishable from a device with nothing to say —
    reachable, no error, and silently dropping what it was asked to do. Anything writing
    on a schedule has to be able to see it, so it rides the maintenance extension like
    the other channel-0 readings."""
    field = homematic_pb2.HmMaintenanceProps.DESCRIPTOR.fields_by_name["duty_cycle"]
    assert (
        field.GetOptions().Extensions[vendor_options_pb2.vendor_attribute] == "DUTY_CYCLE"
    )


def test_duty_cycle_is_read_and_report_only():
    """The device tells you its budget is spent; nothing can set it."""
    field = homematic_pb2.HmMaintenanceProps.DESCRIPTOR.fields_by_name["duty_cycle"]
    capabilities = field.GetOptions().Extensions[
        vendor_options_pb2.vendor_attribute_capabilities
    ]
    read, write, report = 1, 2, 4
    assert capabilities & read
    assert capabilities & report
    assert not capabilities & write


def test_unset_duty_cycle_is_not_a_claim_that_the_budget_is_fine():
    """False and absent are different answers, and only the first is the device's."""
    assert homematic_pb2.HmMaintenanceProps().HasField("duty_cycle") is False
    reported = homematic_pb2.HmMaintenanceProps(duty_cycle=False)
    decoded = homematic_pb2.HmMaintenanceProps()
    decoded.ParseFromString(reported.SerializeToString())
    assert decoded.HasField("duty_cycle") is True
    assert decoded.duty_cycle is False


def test_maintenance_readings_ride_on_the_power_source_endpoint():
    """Channel 0 is not a Matter endpoint, so its readings land on the synthesized Power
    Source endpoint beside the battery attributes derived from them."""
    endpoint = device_pb2.Endpoint(
        endpoint_id=0xF000,
        matter_device_type_id=0x0011,
        power_source=properties_pb2.PowerSourceProperties(bat_voltage=2600),
        hm_maintenance=homematic_pb2.HmMaintenanceProps(rssi_device=-72, unreach=False),
    )
    decoded = device_pb2.Endpoint()
    decoded.ParseFromString(endpoint.SerializeToString())
    assert decoded.power_source.bat_voltage == 2600
    assert decoded.hm_maintenance.rssi_device == -72


def test_rssi_carries_a_negative_reading():
    """dBm is negative in practice. A uint32 would have wrapped it to ~4.29 billion."""
    decoded = homematic_pb2.HmMaintenanceProps()
    decoded.ParseFromString(
        homematic_pb2.HmMaintenanceProps(rssi_device=-128, rssi_peer=-128).SerializeToString()
    )
    assert decoded.rssi_device == -128
    assert decoded.rssi_peer == -128


def test_maintenance_is_a_second_vendor_case_not_a_replacement():
    vendor_fields = {
        f.name for f in device_pb2.Endpoint.DESCRIPTOR.oneofs_by_name["vendor_properties"].fields
    }
    assert vendor_fields == {"hm_thermostat", "hm_maintenance"}


# --- the radio link every radio connector reports -----------------------------------


def _radio_attribute(field_name):
    field = device_pb2.RadioLink.DESCRIPTOR.fields_by_name[field_name]
    return field.GetOptions().Extensions[vendor_options_pb2.vendor_attribute]


def test_radio_link_declares_its_documented_key():
    assert (
        device_pb2.RadioLink.DESCRIPTOR.GetOptions().Extensions[
            vendor_options_pb2.vendor_extension
        ]
        == "kusinta.radio"
    )


def test_radio_link_fields_carry_the_published_attribute_names():
    assert [
        _radio_attribute("quality"),
        _radio_attribute("rssi_dbm"),
        _radio_attribute("snr_db"),
    ] == ["quality", "rssi_dbm", "snr_db"]


def test_radio_link_is_read_and_report_only():
    """A link's quality is measured, never set."""
    capabilities = {
        f.GetOptions().Extensions[vendor_options_pb2.vendor_attribute_capabilities]
        for f in device_pb2.RadioLink.DESCRIPTOR.fields
    }
    assert capabilities == {5}


# --- what a device needs to work, as any connector reports it -----------------------


def test_device_attention_declares_its_documented_key():
    assert (
        device_pb2.DeviceAttention.DESCRIPTOR.GetOptions().Extensions[
            vendor_options_pb2.vendor_extension
        ]
        == "kusinta.attention"
    )


def test_device_attention_reason_carries_the_published_attribute_name():
    field = device_pb2.DeviceAttention.DESCRIPTOR.fields_by_name["attention_reason"]
    assert (
        field.GetOptions().Extensions[vendor_options_pb2.vendor_attribute]
        == "attention_reason"
    )


def test_device_attention_is_read_and_report_only():
    """What a device needs is reported by its connector, never set."""
    capabilities = {
        f.GetOptions().Extensions[vendor_options_pb2.vendor_attribute_capabilities]
        for f in device_pb2.DeviceAttention.DESCRIPTOR.fields
    }
    assert capabilities == {5}


def test_a_valve_not_calibrated_keeps_its_wire_number():
    assert device_pb2.ATTENTION_REASON_VALVE_NOT_CALIBRATED == 1


def test_a_failed_temperature_sensor_keeps_its_wire_number():
    assert device_pb2.ATTENTION_REASON_TEMPERATURE_SENSOR_FAILED == 2


def test_device_attention_rides_beside_a_vendor_extension_on_one_endpoint():
    endpoint = device_pb2.Endpoint(
        hm_maintenance=homematic_pb2.HmMaintenanceProps(),
        attention=device_pb2.DeviceAttention(
            attention_reason=device_pb2.ATTENTION_REASON_VALVE_NOT_CALIBRATED
        ),
    )

    assert (endpoint.HasField("hm_maintenance"), endpoint.attention.attention_reason) == (
        True,
        device_pb2.ATTENTION_REASON_VALVE_NOT_CALIBRATED,
    )


def test_radio_link_rides_beside_the_maintenance_extension_on_one_endpoint():
    """The Power Source endpoint already holds hm_maintenance in vendor_properties; the
    radio link sits outside that oneof so setting one never clears the other."""
    endpoint = device_pb2.Endpoint(
        endpoint_id=0xF000,
        matter_device_type_id=0x0011,
        hm_maintenance=homematic_pb2.HmMaintenanceProps(unreach=False),
        radio_link=device_pb2.RadioLink(quality=device_pb2.RADIO_QUALITY_FAIR),
    )
    decoded = device_pb2.Endpoint()
    decoded.ParseFromString(endpoint.SerializeToString())
    assert (decoded.WhichOneof("vendor_properties"), decoded.radio_link.quality) == (
        "hm_maintenance",
        device_pb2.RADIO_QUALITY_FAIR,
    )


def test_radio_quality_numbers_are_the_wire_contract():
    """quality travels in a PropertyUpdate as its number, so the numbers must not move."""
    assert (
        device_pb2.RADIO_QUALITY_UNSPECIFIED,
        device_pb2.RADIO_QUALITY_GOOD,
        device_pb2.RADIO_QUALITY_FAIR,
        device_pb2.RADIO_QUALITY_POOR,
    ) == (0, 1, 2, 3)


def test_an_unreported_radio_link_has_no_quality_and_no_readings():
    decoded = device_pb2.RadioLink()
    decoded.ParseFromString(device_pb2.RadioLink().SerializeToString())
    assert (
        decoded.HasField("quality"),
        decoded.HasField("rssi_dbm"),
        decoded.HasField("snr_db"),
    ) == (False, False, False)


def test_radio_link_attribute_names_are_disjoint_from_every_vendor_case():
    """vendor_attribute_names is one flat list per endpoint, and radio_link rides beside a
    vendor_properties case, so a shared name would make the list ambiguous."""
    radio = {
        f.GetOptions().Extensions[vendor_options_pb2.vendor_attribute]
        for f in device_pb2.RadioLink.DESCRIPTOR.fields
    }
    vendor = {
        f.GetOptions().Extensions[vendor_options_pb2.vendor_attribute]
        for case in device_pb2.Endpoint.DESCRIPTOR.oneofs_by_name["vendor_properties"].fields
        for f in case.message_type.fields
    }
    assert radio & vendor == set()


def test_radio_link_carries_a_negative_rssi_and_snr():
    link = device_pb2.RadioLink(
        quality=device_pb2.RADIO_QUALITY_POOR, rssi_dbm=-117, snr_db=-7.5
    )
    decoded = device_pb2.RadioLink()
    decoded.ParseFromString(link.SerializeToString())
    assert (decoded.rssi_dbm, decoded.snr_db) == (-117, -7.5)


def test_radio_quality_update_carries_the_enum_number_as_uint_value():
    update = property_update_pb2.PropertyUpdate(
        endpoint_id=1,
        vendor_extension="kusinta.radio",
        attribute_name="quality",
        uint_value=device_pb2.RADIO_QUALITY_GOOD,
    )
    decoded = property_update_pb2.PropertyUpdate()
    decoded.ParseFromString(update.SerializeToString())
    assert (decoded.WhichOneof("value"), decoded.uint_value) == (
        "uint_value",
        device_pb2.RADIO_QUALITY_GOOD,
    )


# --- valve position is a Matter attribute, not a vendor parameter -------------------


def test_level_is_no_longer_a_vendor_parameter():
    """It resolves as Thermostat/PIHeatingDemand now. A field still annotated LEVEL would
    give the same reading two homes."""
    annotated = {
        field.GetOptions().Extensions[vendor_options_pb2.vendor_attribute]
        for m in VENDOR_EXTENSIONS
        for field in vendor_fields_of(m)
    }
    assert "LEVEL" not in annotated


def test_the_vacated_level_field_number_is_reserved():
    """Field 6 carried a float 0.0-1.0; PIHeatingDemand is a uint32 0-100. Reusing the
    number would decode a stale valve position as a plausible wrong percentage."""
    proto = google_descriptor_pb2.DescriptorProto()
    homematic_pb2.HmThermostatProps.DESCRIPTOR.CopyToProto(proto)
    assert (6, 7) in {(r.start, r.end) for r in proto.reserved_range}


def test_the_vacated_level_field_name_is_reserved():
    proto = google_descriptor_pb2.DescriptorProto()
    homematic_pb2.HmThermostatProps.DESCRIPTOR.CopyToProto(proto)
    assert "level" in list(proto.reserved_name)


# --- which attributes this device actually implements --------------------------------


def test_cluster_state_lists_the_attributes_implemented_here():
    """Matter's AttributeList (0xFFFB). In the list with no value = implemented, not yet
    reported; absent from the list = the device does not have it."""
    state = cluster_state_pb2.ClusterState(
        cluster_id=0x0201, attribute_ids=[0x0000, 0x0012, 0x0008]
    )
    decoded = cluster_state_pb2.ClusterState()
    decoded.ParseFromString(state.SerializeToString())
    assert list(decoded.attribute_ids) == [0x0000, 0x0012, 0x0008]


def test_a_thermostat_without_a_valve_omits_heating_demand_from_its_attribute_list():
    """The wall thermostat drives no valve, so PIHeatingDemand is not merely unreported."""
    state = cluster_state_pb2.ClusterState(cluster_id=0x0201, attribute_ids=[0x0000, 0x0012])
    assert 0x0008 not in state.attribute_ids


def test_an_unstated_attribute_list_is_empty_not_a_claim_of_nothing():
    assert list(cluster_state_pb2.ClusterState(cluster_id=0x0201).attribute_ids) == []


# --- how finely a writable attribute can be set ---------------------------------------


def test_cluster_state_states_the_step_a_setpoint_takes():
    """Matter defines no setpoint granularity. A valve that holds tenths states 10 on
    OccupiedHeatingSetpoint, in the attribute's own unit (centidegrees)."""
    state = cluster_state_pb2.ClusterState(cluster_id=0x0201, attribute_steps={0x0012: 10})
    decoded = cluster_state_pb2.ClusterState()
    decoded.ParseFromString(state.SerializeToString())
    assert dict(decoded.attribute_steps) == {0x0012: 10}


def test_an_unstated_step_is_absent_not_a_step_of_zero():
    assert 0x0012 not in cluster_state_pb2.ClusterState(cluster_id=0x0201).attribute_steps


# --- what a write leaves behind, and how late a reading arrives ------------------------


def _round_trip(message):
    decoded = type(message)()
    decoded.ParseFromString(message.SerializeToString())
    return decoded


def test_attribute_behaviour_is_not_stated_by_default():
    assert len(cluster_state_pb2.ClusterState(cluster_id=0x0006).attribute_behaviours) == 0


def test_a_sticky_attribute_says_so():
    state = cluster_state_pb2.ClusterState(cluster_id=0x0201)
    state.attribute_behaviours[0x0012].sticky.SetInParent()

    assert _round_trip(state).attribute_behaviours[0x0012].WhichOneof("write") == "sticky"


def test_a_leased_attribute_states_its_bounds():
    state = cluster_state_pb2.ClusterState(cluster_id=0x0006)
    state.attribute_behaviours[0x0000].leased.CopyFrom(
        cluster_state_pb2.LeasedWrite(min_lease_seconds=60, max_lease_seconds=7200)
    )

    leased = _round_trip(state).attribute_behaviours[0x0000].leased
    assert (leased.min_lease_seconds, leased.max_lease_seconds) == (60, 7200)


def test_a_leased_attribute_states_whether_renewal_restarts_the_lease():
    leased = cluster_state_pb2.LeasedWrite(renewal_restarts_lease=True)

    assert _round_trip(leased).renewal_restarts_lease


def test_renewal_is_unstated_rather_than_false_when_the_producer_does_not_know():
    assert not _round_trip(cluster_state_pb2.LeasedWrite()).HasField("renewal_restarts_lease")


def test_a_leased_attribute_states_the_value_it_lapses_to():
    leased = cluster_state_pb2.LeasedWrite(lapse_value=cluster_state_pb2.AttributeValue(bool_value=True))

    assert _round_trip(leased).lapse_value.bool_value


def test_lease_bounds_are_absent_rather_than_zero_when_not_stated():
    leased = _round_trip(cluster_state_pb2.LeasedWrite())

    assert (leased.HasField("min_lease_seconds"), leased.HasField("max_lease_seconds")) == (False, False)


def test_an_attribute_states_its_power_on_value():
    behaviour = cluster_state_pb2.AttributeBehaviour(
        power_on_value=cluster_state_pb2.AttributeValue(int_value=2000)
    )

    assert _round_trip(behaviour).HasField("power_on_value")


def test_a_delayed_reading_is_stated_per_attribute():
    state = cluster_state_pb2.ClusterState(cluster_id=0x0201)
    state.attribute_behaviours[0x0000].read_latency = cluster_state_pb2.READ_LATENCY_DELAYED

    assert _round_trip(state).attribute_behaviours[0x0000].read_latency == cluster_state_pb2.READ_LATENCY_DELAYED


def test_a_vendor_parameter_states_its_behaviour_by_name():
    endpoint = device_pb2.Endpoint(endpoint_id=1)
    endpoint.vendor_attribute_behaviours["BOOST_MODE"].leased.CopyFrom(
        cluster_state_pb2.LeasedWrite(min_lease_seconds=300, max_lease_seconds=1800)
    )

    assert _round_trip(endpoint).vendor_attribute_behaviours["BOOST_MODE"].WhichOneof("write") == "leased"


def test_a_device_states_the_fewest_seconds_between_two_writes():
    device = device_pb2.Device(min_write_interval_seconds=120)

    assert _round_trip(device).min_write_interval_seconds == 120


def test_a_device_write_interval_is_absent_rather_than_zero():
    assert not device_pb2.Device().HasField("min_write_interval_seconds")


def test_a_device_states_how_long_a_write_can_take_to_arrive():
    device = device_pb2.Device(max_write_delay_seconds=600)

    assert _round_trip(device).max_write_delay_seconds == 600


def test_a_device_write_delay_is_absent_rather_than_zero():
    assert not device_pb2.Device().HasField("max_write_delay_seconds")


def test_endpoint_lists_the_vendor_parameters_this_device_implements():
    """The vendor mirror of AttributeList: vendor parameters have no cluster and so no
    ClusterState to carry it. Spelled as (vendor_attribute) is, byte for byte."""
    endpoint = device_pb2.Endpoint(
        endpoint_id=0xF000,
        matter_device_type_id=0x0011,
        hm_maintenance=homematic_pb2.HmMaintenanceProps(),
        vendor_attribute_names=["ERROR_CODE", "SABOTAGE", "RSSI_DEVICE"],
    )
    decoded = device_pb2.Endpoint()
    decoded.ParseFromString(endpoint.SerializeToString())
    assert list(decoded.vendor_attribute_names) == ["ERROR_CODE", "SABOTAGE", "RSSI_DEVICE"]


def test_a_device_that_cannot_detect_tamper_omits_sabotage_from_its_parameter_list():
    endpoint = device_pb2.Endpoint(
        endpoint_id=0xF000, vendor_attribute_names=["ERROR_CODE", "RSSI_DEVICE"]
    )
    assert "SABOTAGE" not in endpoint.vendor_attribute_names


# --- the heat source readings any heat source's connector reports --------------------


def _heat_source_attribute(field_name):
    field = device_pb2.HeatSourceReadings.DESCRIPTOR.fields_by_name[field_name]
    return field.GetOptions().Extensions[vendor_options_pb2.vendor_attribute]


def test_heat_source_readings_declare_their_documented_key():
    assert (
        device_pb2.HeatSourceReadings.DESCRIPTOR.GetOptions().Extensions[
            vendor_options_pb2.vendor_extension
        ]
        == "kusinta.heat_source"
    )


def test_heat_source_fields_carry_the_published_attribute_names():
    assert [
        _heat_source_attribute("outdoor_centidegrees"),
        _heat_source_attribute("supply_centidegrees"),
        _heat_source_attribute("return_centidegrees"),
        _heat_source_attribute("hot_water_top_centidegrees"),
        _heat_source_attribute("hot_water_charging_centidegrees"),
        _heat_source_attribute("calculated_supply_centidegrees"),
        _heat_source_attribute("producing"),
        _heat_source_attribute("compressor_state"),
        _heat_source_attribute("degree_minutes"),
        _heat_source_attribute("alarm_active"),
        _heat_source_attribute("alarm_code"),
        _heat_source_attribute("alarm_header"),
        _heat_source_attribute("alarm_description"),
    ] == [
        "outdoor_centidegrees",
        "supply_centidegrees",
        "return_centidegrees",
        "hot_water_top_centidegrees",
        "hot_water_charging_centidegrees",
        "calculated_supply_centidegrees",
        "producing",
        "compressor_state",
        "degree_minutes",
        "alarm_active",
        "alarm_code",
        "alarm_header",
        "alarm_description",
    ]


def test_hot_water_comfort_mode_fields_carry_the_published_attribute_names():
    assert [
        _heat_source_attribute("hot_water_comfort_mode"),
        _heat_source_attribute("hot_water_economy_start_centidegrees"),
        _heat_source_attribute("hot_water_economy_stop_centidegrees"),
        _heat_source_attribute("hot_water_normal_start_centidegrees"),
        _heat_source_attribute("hot_water_normal_stop_centidegrees"),
        _heat_source_attribute("hot_water_luxury_start_centidegrees"),
        _heat_source_attribute("hot_water_luxury_stop_centidegrees"),
    ] == [
        "hot_water_comfort_mode",
        "hot_water_economy_start_centidegrees",
        "hot_water_economy_stop_centidegrees",
        "hot_water_normal_start_centidegrees",
        "hot_water_normal_stop_centidegrees",
        "hot_water_luxury_start_centidegrees",
        "hot_water_luxury_stop_centidegrees",
    ]


def test_hot_water_comfort_mode_travels_as_a_number_with_presence():
    """uint32 like every enum-valued reading, so an unreported mode is an absent field."""
    field = device_pb2.HeatSourceReadings.DESCRIPTOR.fields_by_name["hot_water_comfort_mode"]
    assert (field.type, field.has_presence) == (
        google_descriptor_pb2.FieldDescriptorProto.TYPE_UINT32,
        True,
    )


def test_hot_water_comfort_mode_numbers_are_the_wire_contract():
    assert (
        device_pb2.HOT_WATER_COMFORT_MODE_UNSPECIFIED,
        device_pb2.HOT_WATER_COMFORT_MODE_ECONOMY,
        device_pb2.HOT_WATER_COMFORT_MODE_NORMAL,
        device_pb2.HOT_WATER_COMFORT_MODE_LUXURY,
        device_pb2.HOT_WATER_COMFORT_MODE_OTHER,
    ) == (0, 1, 2, 3, 4)


def test_heat_source_readings_are_read_and_report_only():
    """A heat source is steered through its plant's control inputs, never by writing these."""
    capabilities = {
        f.GetOptions().Extensions[vendor_options_pb2.vendor_attribute_capabilities]
        for f in device_pb2.HeatSourceReadings.DESCRIPTOR.fields
    }
    assert capabilities == {5}


def test_heat_source_temperatures_are_signed_centidegrees():
    """Carried as int_value, as every temperature in this schema is: sint32 centidegrees."""
    types = {
        f.type
        for f in device_pb2.HeatSourceReadings.DESCRIPTOR.fields
        if f.name.endswith("_centidegrees")
    }
    assert types == {google_descriptor_pb2.FieldDescriptorProto.TYPE_SINT32}


def test_heat_source_enum_readings_travel_as_numbers_with_presence():
    """producing and compressor_state are uint32, as RadioLink.quality is, so an unreported
    state is an absent field rather than UNSPECIFIED."""
    fields = device_pb2.HeatSourceReadings.DESCRIPTOR.fields_by_name
    assert (fields["producing"].type, fields["compressor_state"].type) == (
        google_descriptor_pb2.FieldDescriptorProto.TYPE_UINT32,
        google_descriptor_pb2.FieldDescriptorProto.TYPE_UINT32,
    )


def test_heat_source_production_numbers_are_the_wire_contract():
    assert (
        device_pb2.HEAT_SOURCE_PRODUCTION_UNSPECIFIED,
        device_pb2.HEAT_SOURCE_PRODUCTION_OFF,
        device_pb2.HEAT_SOURCE_PRODUCTION_SPACE_HEATING,
        device_pb2.HEAT_SOURCE_PRODUCTION_HOT_WATER,
        device_pb2.HEAT_SOURCE_PRODUCTION_POOL,
        device_pb2.HEAT_SOURCE_PRODUCTION_COOLING,
        device_pb2.HEAT_SOURCE_PRODUCTION_OTHER,
    ) == (0, 1, 2, 3, 4, 5, 6)


def test_compressor_state_numbers_are_the_wire_contract():
    assert (
        device_pb2.COMPRESSOR_STATE_UNSPECIFIED,
        device_pb2.COMPRESSOR_STATE_STOPPED,
        device_pb2.COMPRESSOR_STATE_STARTING,
        device_pb2.COMPRESSOR_STATE_RUNNING,
        device_pb2.COMPRESSOR_STATE_STOPPING,
    ) == (0, 1, 2, 3, 4)


def test_an_unreported_run_state_is_absent_not_off_or_stopped():
    decoded = device_pb2.HeatSourceReadings()
    decoded.ParseFromString(device_pb2.HeatSourceReadings().SerializeToString())
    assert (
        decoded.HasField("producing"),
        decoded.HasField("compressor_state"),
        decoded.HasField("degree_minutes"),
        decoded.HasField("alarm_active"),
    ) == (False, False, False, False)


def test_no_alarm_is_a_reading_distinct_from_an_unreported_one():
    decoded = device_pb2.HeatSourceReadings()
    decoded.ParseFromString(
        device_pb2.HeatSourceReadings(alarm_active=False).SerializeToString()
    )
    assert (decoded.HasField("alarm_active"), decoded.HasField("alarm_code")) == (True, False)


def test_an_alarm_carries_the_makers_number_beside_it():
    decoded = device_pb2.HeatSourceReadings()
    decoded.ParseFromString(
        device_pb2.HeatSourceReadings(alarm_active=True, alarm_code=183).SerializeToString()
    )
    assert (decoded.alarm_active, decoded.alarm_code) == (True, 183)


def test_a_heat_deficit_survives_the_wire_as_negative_degree_minutes():
    decoded = device_pb2.HeatSourceReadings()
    decoded.ParseFromString(
        device_pb2.HeatSourceReadings(degree_minutes=-420).SerializeToString()
    )
    assert decoded.degree_minutes == -420


def test_what_the_heat_source_produces_travels_as_its_number_in_uint_value():
    update = property_update_pb2.PropertyUpdate(
        endpoint_id=1,
        vendor_extension="kusinta.heat_source",
        attribute_name="producing",
        uint_value=device_pb2.HEAT_SOURCE_PRODUCTION_HOT_WATER,
    )
    decoded = property_update_pb2.PropertyUpdate()
    decoded.ParseFromString(update.SerializeToString())
    assert (decoded.WhichOneof("value"), decoded.uint_value) == ("uint_value", 3)


def test_an_outdoor_reading_of_zero_degrees_is_a_reading_not_an_absence():
    decoded = device_pb2.HeatSourceReadings()
    decoded.ParseFromString(
        device_pb2.HeatSourceReadings(outdoor_centidegrees=0).SerializeToString()
    )
    assert (decoded.HasField("outdoor_centidegrees"), decoded.HasField("supply_centidegrees")) == (
        True,
        False,
    )


def test_a_frosty_outdoor_reading_survives_the_wire():
    decoded = device_pb2.HeatSourceReadings()
    decoded.ParseFromString(
        device_pb2.HeatSourceReadings(outdoor_centidegrees=-1850).SerializeToString()
    )
    assert decoded.outdoor_centidegrees == -1850


def test_heat_source_readings_ride_beside_the_radio_link_on_one_endpoint():
    """Both sit outside vendor_properties, so setting one never clears the other."""
    endpoint = device_pb2.Endpoint(
        endpoint_id=1,
        matter_device_type_id=0x0309,
        radio_link=device_pb2.RadioLink(quality=device_pb2.RADIO_QUALITY_GOOD),
        heat_source=device_pb2.HeatSourceReadings(supply_centidegrees=3550),
    )
    decoded = device_pb2.Endpoint()
    decoded.ParseFromString(endpoint.SerializeToString())
    assert (decoded.radio_link.quality, decoded.heat_source.supply_centidegrees) == (
        device_pb2.RADIO_QUALITY_GOOD,
        3550,
    )


def test_heat_source_attribute_names_are_disjoint_from_every_other_vendor_message():
    """vendor_attribute_names is one flat list per endpoint, and heat_source rides beside a
    vendor_properties case and the radio link, so a shared name would make it ambiguous."""
    heat_source = {
        f.GetOptions().Extensions[vendor_options_pb2.vendor_attribute]
        for f in device_pb2.HeatSourceReadings.DESCRIPTOR.fields
    }
    others = {
        f.GetOptions().Extensions[vendor_options_pb2.vendor_attribute]
        for m in VENDOR_EXTENSIONS
        if m.full_name != device_pb2.HeatSourceReadings.DESCRIPTOR.full_name
        for f in m.fields
    }
    assert heat_source & others == set()


def test_a_heat_source_reading_travels_as_a_vendor_update_with_an_int_value():
    update = property_update_pb2.PropertyUpdate(
        endpoint_id=1,
        vendor_extension="kusinta.heat_source",
        attribute_name="return_centidegrees",
        int_value=2810,
    )
    decoded = property_update_pb2.PropertyUpdate()
    decoded.ParseFromString(update.SerializeToString())
    assert (decoded.vendor_extension, decoded.WhichOneof("value"), decoded.int_value) == (
        "kusinta.heat_source",
        "int_value",
        2810,
    )


# --- the heat source's own settings (beta.77) ------------------------------------------


def test_heat_source_settings_carry_the_published_attribute_names():
    names = [
        "operating_mode",
        "heating_stop_outdoor_centidegrees",
        "add_on_stop_outdoor_centidegrees",
        "outdoor_filter_hours",
        "add_on_max_watts",
        "heating_curve",
        "heating_curve_offset",
        "min_supply_centidegrees",
        "own_curve_in_force",
        "own_curve_supply_plus_30_centidegrees",
        "own_curve_supply_plus_20_centidegrees",
        "own_curve_supply_plus_10_centidegrees",
        "own_curve_supply_0_centidegrees",
        "own_curve_supply_minus_10_centidegrees",
        "own_curve_supply_minus_20_centidegrees",
        "own_curve_supply_minus_30_centidegrees",
        "curve_point_outdoor_centidegrees",
        "curve_point_offset_centidegrees",
        "external_adjustment_active",
    ]
    assert [_heat_source_attribute(name) for name in names] == names


def test_heat_source_operating_mode_numbers_are_the_wire_contract():
    assert (
        device_pb2.HEAT_SOURCE_OPERATING_MODE_UNSPECIFIED,
        device_pb2.HEAT_SOURCE_OPERATING_MODE_AUTOMATIC,
        device_pb2.HEAT_SOURCE_OPERATING_MODE_MANUAL,
        device_pb2.HEAT_SOURCE_OPERATING_MODE_ADD_ON_ONLY,
        device_pb2.HEAT_SOURCE_OPERATING_MODE_OTHER,
    ) == (0, 1, 2, 3, 4)


def test_heat_source_operating_mode_travels_as_a_number_with_presence():
    field = device_pb2.HeatSourceReadings.DESCRIPTOR.fields_by_name["operating_mode"]
    assert field.type == google_descriptor_pb2.FieldDescriptorProto.TYPE_UINT32


def test_heat_source_curve_offset_is_signed():
    """Steps below zero lower the curve; its name skips the _centidegrees check."""
    field = device_pb2.HeatSourceReadings.DESCRIPTOR.fields_by_name["heating_curve_offset"]
    assert field.type == google_descriptor_pb2.FieldDescriptorProto.TYPE_SINT32


def test_an_unreported_own_curve_is_absent_not_a_numbered_curve():
    decoded = device_pb2.HeatSourceReadings()
    decoded.ParseFromString(device_pb2.HeatSourceReadings().SerializeToString())
    assert decoded.HasField("own_curve_in_force") is False


def test_a_numbered_curve_in_force_is_a_reading_distinct_from_an_unreported_one():
    decoded = device_pb2.HeatSourceReadings()
    decoded.ParseFromString(
        device_pb2.HeatSourceReadings(own_curve_in_force=False).SerializeToString()
    )
    assert decoded.HasField("own_curve_in_force") is True
