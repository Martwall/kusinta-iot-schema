"""Contract tests for the add-on heat in a heat source's hot-water charges.

These assert the decisions the shape encodes:

  * a view may carry no judgement, as where nothing can be judged or figures are withheld
  * a judgement names the comfort mode in force and its stop, the charges counted, those the
    add-on drew in and those it drew in from their start, what the compressor reached, and from
    when it counted
  * the finding is one of a closed list, its numbers fixed: none, the add-on joining at the start,
    the stop above what the compressor reaches
  * charges where the compressor reached the stop by itself are counted, as evidence against the
    stop finding
  * what the compressor reached may be absent, or taken while still rising; a lower mode with its
    stop may be absent
  * the finding carries no reading of a quarter hour, no charge's time and no person
  * keeping the heat source as it is is one request, and so is bringing the finding back
"""

from kusinta.iot.device.v1 import device_pb2
from kusinta.iot.heating.v1 import heating_pb2
from kusinta.iot.webrtc.v1 import management_pb2


def _round_trip(message):
    decoded = type(message)()
    decoded.ParseFromString(message.SerializeToString())
    return decoded


def test_a_view_without_a_hot_water_add_on_finding_has_none():
    decoded = _round_trip(heating_pb2.HeatCurveView(plant_id="plant-1"))

    assert not decoded.HasField("hot_water_add_on")


def test_a_finding_names_the_mode_in_force_and_its_stop():
    finding = heating_pb2.HeatCurveHotWaterAddOn(
        mode=device_pb2.HOT_WATER_COMFORT_MODE_NORMAL, stop_centidegrees=5200
    )

    decoded = _round_trip(finding)

    assert (decoded.mode, decoded.stop_centidegrees) == (
        device_pb2.HOT_WATER_COMFORT_MODE_NORMAL,
        5200,
    )


def test_a_finding_counts_the_charges_and_those_the_add_on_drew_in():
    finding = heating_pb2.HeatCurveHotWaterAddOn(
        charges=12, charges_with_add_on=9, charges_add_on_from_start=7
    )

    decoded = _round_trip(finding)

    assert (
        decoded.charges,
        decoded.charges_with_add_on,
        decoded.charges_add_on_from_start,
    ) == (12, 9, 7)


def test_the_findings_keep_their_numbers():
    assert (
        heating_pb2.HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_UNSPECIFIED,
        heating_pb2.HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_JOINS_AT_START,
        heating_pb2.HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_STOP_ABOVE_COMPRESSOR,
    ) == (0, 1, 2)


def test_a_finding_says_what_the_charges_say():
    finding = heating_pb2.HeatCurveHotWaterAddOn(
        finding=heating_pb2.HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_JOINS_AT_START
    )

    assert (
        _round_trip(finding).finding
        == heating_pb2.HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_JOINS_AT_START
    )


def test_a_compressor_level_may_be_taken_while_still_rising():
    finding = heating_pb2.HeatCurveHotWaterAddOn(
        compressor_reached_centidegrees=4600, compressor_reached_still_rising=True
    )

    decoded = _round_trip(finding)

    assert (
        decoded.compressor_reached_centidegrees,
        decoded.compressor_reached_still_rising,
    ) == (4600, True)


def test_a_finding_counts_the_charges_the_compressor_brought_to_the_stop_alone():
    finding = heating_pb2.HeatCurveHotWaterAddOn(charges_stop_reached_alone=3)

    assert _round_trip(finding).charges_stop_reached_alone == 3


def test_a_finding_counts_the_charges_whose_start_can_be_told():
    finding = heating_pb2.HeatCurveHotWaterAddOn(
        charges=12, charges_start_known=8, charges_add_on_from_start=5
    )

    assert (
        _round_trip(finding).charges_start_known,
        _round_trip(finding).charges_add_on_from_start,
    ) == (8, 5)


def test_a_finding_without_a_compressor_level_has_none():
    decoded = _round_trip(heating_pb2.HeatCurveHotWaterAddOn(charges=8))

    assert not decoded.HasField("compressor_reached_centidegrees")


def test_a_finding_gives_what_the_compressor_reached():
    finding = heating_pb2.HeatCurveHotWaterAddOn(compressor_reached_centidegrees=4850)

    assert _round_trip(finding).compressor_reached_centidegrees == 4850


def test_a_finding_without_a_lower_mode_has_no_lower_stop():
    decoded = _round_trip(
        heating_pb2.HeatCurveHotWaterAddOn(
            finding=heating_pb2.HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_JOINS_AT_START
        )
    )

    assert (decoded.lower_mode, decoded.HasField("lower_mode_stop_centidegrees")) == (
        device_pb2.HOT_WATER_COMFORT_MODE_UNSPECIFIED,
        False,
    )


def test_a_finding_names_a_lower_mode_and_its_stop():
    finding = heating_pb2.HeatCurveHotWaterAddOn(
        lower_mode=device_pb2.HOT_WATER_COMFORT_MODE_ECONOMY, lower_mode_stop_centidegrees=4800
    )

    decoded = _round_trip(finding)

    assert (decoded.lower_mode, decoded.lower_mode_stop_centidegrees) == (
        device_pb2.HOT_WATER_COMFORT_MODE_ECONOMY,
        4800,
    )


def test_a_kept_finding_says_so_with_its_id():
    finding = heating_pb2.HeatCurveHotWaterAddOn(finding_id="finding-1", kept=True)

    decoded = _round_trip(finding)

    assert (decoded.finding_id, decoded.kept) == ("finding-1", True)


def test_a_finding_carries_no_quarter_hour_no_charge_time_and_no_person():
    assert set(heating_pb2.HeatCurveHotWaterAddOn.DESCRIPTOR.fields_by_name) == {
        "mode",
        "stop_centidegrees",
        "charges",
        "charges_with_add_on",
        "charges_add_on_from_start",
        "charges_stop_reached_alone",
        "compressor_reached_centidegrees",
        "compressor_reached_still_rising",
        "finding",
        "lower_mode",
        "lower_mode_stop_centidegrees",
        "counted_from",
        "finding_id",
        "kept",
        "charges_start_known",
    }


def test_the_heat_source_is_kept_and_the_finding_brought_back_by_one_request():
    request = management_pb2.ManagementRequest(
        keep_hot_water_add_on_finding=management_pb2.KeepHotWaterAddOnFinding(
            plant_id="plant-1", finding_id="finding-1", withdraw=True
        )
    )

    decoded = _round_trip(request).keep_hot_water_add_on_finding

    assert (decoded.plant_id, decoded.finding_id, decoded.withdraw) == (
        "plant-1",
        "finding-1",
        True,
    )
