"""Contract tests for what the heat curve says of rooms that are short of heat, or not seen.

These assert the decisions the shape encodes:

  * a suggestion names the points raised because rooms were short there, by their outdoor
    temperature; empty for every other suggestion
  * where rooms are short and no raise is suggested, the view says why, each cause with a number
    of its own and an unknown one unspecified, and since which local date
  * that the heat source aims for more than the highest supply stated is told by the figure being
    set, whether or not any room is short
  * the reasons nothing is suggested tell a lower curve that was too low, a slope too flat, a room
    with no sensor, a room not heard and a cause this caller is not given apart, and the rooms of
    the third and the fourth are named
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


def _numbers(enum, prefix):
    return {value.name.removeprefix(prefix): value.number for value in enum.values}


def test_the_causes_are_these_with_these_numbers():
    causes = heating_pb2.HeatCurveRoomsShortCause.DESCRIPTOR

    assert _numbers(causes, "HEAT_CURVE_ROOMS_SHORT_CAUSE_") == {
        "UNSPECIFIED": 0,
        "HEAT_SOURCE_BELOW_CURVE": 1,
        "RAISE_DID_NOT_HELP": 2,
        "MIXING_VALVE_BELOW_SUPPLY": 3,
        "RAISE_NOT_POSSIBLE": 4,
        "EMITTERS_AT_HIGHEST": 5,
        "CURVE_NOT_READ": 6,
        "ONE_ROOM_SHORT": 7,
        "HIGHEST_SUPPLY_NOT_STATED": 8,
        "HIGHEST_SUPPLY_TO_STATE_AGAIN": 9,
        "HIGHEST_SUPPLY_EXCEEDED": 10,
        "HEAT_SOURCE_AT_HIGHEST": 11,
        "SOME_ROOMS_SHORT": 12,
    }


def test_a_raise_that_relies_on_no_stated_supply_says_so():
    suggestion = heating_pb2.HeatCurveSuggestion(suggestion_id="raise-1")

    assert not _round_trip(suggestion).HasField("relies_on_max_supply_centidegrees")


def test_a_view_says_why_no_raise_is_suggested_and_since_when():
    view = heating_pb2.HeatCurveView(
        plant_id="plant-1",
        no_suggestion_reason=heating_pb2.HEAT_CURVE_NO_SUGGESTION_REASON_ROOMS_SHORT,
        rooms_short_cause=heating_pb2.HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_DID_NOT_HELP,
        rooms_short_since_date="2026-01-31",
    )

    assert _round_trip(view) == view


def test_a_view_with_no_room_short_says_that_the_highest_supply_stated_is_exceeded():
    view = heating_pb2.HeatCurveView(plant_id="plant-1", exceeded_max_supply_centidegrees=4500)

    assert _round_trip(view).exceeded_max_supply_centidegrees == 4500


def test_a_view_without_the_figure_does_not_say_that_the_highest_supply_is_exceeded():
    view = heating_pb2.HeatCurveView(plant_id="plant-1", max_supply_to_state_again_centidegrees=4500)

    assert not _round_trip(view).HasField("exceeded_max_supply_centidegrees")


def test_the_reasons_are_these_with_these_numbers():
    reasons = heating_pb2.HeatCurveNoSuggestionReason.DESCRIPTOR

    assert _numbers(reasons, "HEAT_CURVE_NO_SUGGESTION_REASON_") == {
        "UNSPECIFIED": 0,
        "TOO_LITTLE_SEEN": 1,
        "COLD_END_UNKNOWN": 2,
        "ROOMS_SHORT": 3,
        "OWN_CURVE_CLOSE": 4,
        "SHIFT_UNKNOWN": 5,
        "CURVE_UNKNOWN": 6,
        "CURVE_CLOSE": 7,
        "OFFSET_AT_LIMIT": 8,
        "NOTHING_FIRM_YET": 9,
        "WAITING_FOR_SEASON_END": 10,
        "UPDATE_HELD": 11,
        "RAISE_NOT_FIRM_YET": 12,
        "LOWER_CURVE_WAS_TOO_LOW": 13,
        "ROOM_WITHOUT_SENSOR": 14,
        "SLOPE_TOO_FLAT": 15,
        "ROOM_NOT_HEARD": 16,
        "CAUSE_NOT_GIVEN": 17,
        "SET_BACK_TOO_OFTEN": 18,
    }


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
