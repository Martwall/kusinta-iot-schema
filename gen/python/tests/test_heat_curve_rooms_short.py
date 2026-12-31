"""Contract tests for what the heat curve says of rooms that are short of heat, or not seen.

These assert the decisions the shape encodes:

  * a suggestion names the points raised because rooms were short there, by their outdoor
    temperature; empty for every other suggestion
  * where rooms are short and no raise is suggested, the view says why, each cause with a number
    of its own and an unknown one unspecified, and since which local date
  * the reasons nothing is suggested tell a lower curve that was too low, a slope too flat, a room
    with no sensor and a room no longer heard apart, and the rooms of the last two are named
"""

from kusinta.iot.heating.v1 import heating_pb2
from kusinta.iot.identity.v1 import identity_pb2


def _round_trip(message):
    decoded = type(message)()
    decoded.ParseFromString(message.SerializeToString())
    return decoded


def test_a_suggestion_names_the_points_raised_for_short_rooms_below_zero_too():
    suggestion = heating_pb2.HeatCurveSuggestion(
        suggestion_id="s-1", short_rooms_outdoor_centidegrees=[-1000, -500, 0]
    )

    assert list(_round_trip(suggestion).short_rooms_outdoor_centidegrees) == [-1000, -500, 0]


def test_the_causes_keep_their_numbers():
    assert (
        heating_pb2.HEAT_CURVE_ROOMS_SHORT_CAUSE_UNSPECIFIED,
        heating_pb2.HEAT_CURVE_ROOMS_SHORT_CAUSE_HEAT_SOURCE_BELOW_CURVE,
        heating_pb2.HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_DID_NOT_HELP,
        heating_pb2.HEAT_CURVE_ROOMS_SHORT_CAUSE_MIXING_VALVE_BELOW_SUPPLY,
        heating_pb2.HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_NOT_POSSIBLE,
    ) == (0, 1, 2, 3, 4)


def test_a_view_says_why_no_raise_is_suggested_and_since_when():
    view = heating_pb2.HeatCurveView(
        plant_id="plant-1",
        no_suggestion_reason=heating_pb2.HEAT_CURVE_NO_SUGGESTION_REASON_ROOMS_SHORT,
        rooms_short_cause=heating_pb2.HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_DID_NOT_HELP,
        rooms_short_since_date="2026-01-31",
    )

    assert _round_trip(view) == view


def test_the_reasons_keep_their_numbers():
    assert (
        heating_pb2.HEAT_CURVE_NO_SUGGESTION_REASON_LOWER_CURVE_WAS_TOO_LOW,
        heating_pb2.HEAT_CURVE_NO_SUGGESTION_REASON_ROOM_WITHOUT_SENSOR,
        heating_pb2.HEAT_CURVE_NO_SUGGESTION_REASON_SLOPE_TOO_FLAT,
        heating_pb2.HEAT_CURVE_NO_SUGGESTION_REASON_ROOM_NOT_HEARD,
    ) == (13, 14, 15, 16)


def test_a_view_names_rooms_without_a_sensor_apart_from_rooms_not_heard():
    view = heating_pb2.HeatCurveView(
        plant_id="plant-1",
        rooms_without_sensor=[identity_pb2.SpaceId(value="room-1")],
        rooms_not_heard=[identity_pb2.SpaceId(value="room-2")],
    )

    decoded = _round_trip(view)

    assert ([r.value for r in decoded.rooms_without_sensor], [r.value for r in decoded.rooms_not_heard]) == (
        ["room-1"],
        ["room-2"],
    )
