"""Contract tests for decision reasons: why a room's heating was where it was.

These assert the decisions the shape encodes:

  * the floor-zone control kinds and WINDOW_OPEN are appended, never renumbered
  * an explanation says when its cause began, and a time share says its share
  * a quarter hour carries its dominant floor-zone and room kinds
  * an hour, and a room's day, week or month, carries reason tallies with continued runs
  * a room's reason summary is its own read, answered as its own result
  * the apartment summary, given to parties outside the home, carries no reasons
  * an applied heat curve says how it will be confirmed
"""

from google.protobuf.timestamp_pb2 import Timestamp

from kusinta.iot.climate.v1 import climate_pb2
from kusinta.iot.heating.v1 import heating_pb2
from kusinta.iot.identity.v1 import identity_pb2
from kusinta.iot.webrtc.v1 import envelope_pb2, management_pb2


def _round_trip(message):
    decoded = type(message)()
    decoded.ParseFromString(message.SerializeToString())
    return decoded


def test_the_new_kinds_are_appended_after_the_existing_ones():
    assert [
        climate_pb2.CLIMATE_EXPLANATION_KIND_OUTSIDE_WINDOW,
        climate_pb2.CLIMATE_EXPLANATION_KIND_HEATING_BELOW_TARGET,
        climate_pb2.CLIMATE_EXPLANATION_KIND_WINDOW_OPEN,
    ] == [10, 11, 19]


def test_an_explanation_without_a_share_reads_zero():
    decoded = _round_trip(
        climate_pb2.ClimateExplanation(kind=climate_pb2.CLIMATE_EXPLANATION_KIND_WINDOW_OPEN)
    )

    assert decoded.share_permille == 0


def test_a_time_share_carries_its_share_and_when_it_began():
    explanation = climate_pb2.ClimateExplanation(
        kind=climate_pb2.CLIMATE_EXPLANATION_KIND_TIME_SHARE,
        subject=climate_pb2.CLIMATE_EXPLANATION_SUBJECT_FLOOR_ZONE,
        started_at=Timestamp(seconds=1_700_000_000),
        share_permille=350,
    )

    decoded = _round_trip(explanation)

    assert (decoded.share_permille, decoded.started_at.seconds) == (350, 1_700_000_000)


def test_a_quarter_hour_without_reasons_reads_unspecified():
    decoded = _round_trip(climate_pb2.RoomHistorySample(measured_centidegrees=2100))

    assert (decoded.dominant_floor_zone_reason, decoded.dominant_room_reason) == (
        climate_pb2.CLIMATE_EXPLANATION_KIND_UNSPECIFIED,
        climate_pb2.CLIMATE_EXPLANATION_KIND_UNSPECIFIED,
    )


def test_a_quarter_hour_carries_its_dominant_kinds():
    sample = climate_pb2.RoomHistorySample(
        dominant_floor_zone_reason=climate_pb2.CLIMATE_EXPLANATION_KIND_HEATING_BELOW_TARGET,
        dominant_room_reason=climate_pb2.CLIMATE_EXPLANATION_KIND_WINDOW_OPEN,
    )

    decoded = _round_trip(sample)

    assert (decoded.dominant_floor_zone_reason, decoded.dominant_room_reason) == (
        climate_pb2.CLIMATE_EXPLANATION_KIND_HEATING_BELOW_TARGET,
        climate_pb2.CLIMATE_EXPLANATION_KIND_WINDOW_OPEN,
    )


def test_an_hour_tallies_a_run_continued_from_the_hour_before():
    sample = climate_pb2.RoomHistorySample(
        reasons=[
            climate_pb2.ReasonTally(
                kind=climate_pb2.CLIMATE_EXPLANATION_KIND_WINDOW_OPEN,
                count=2,
                seconds=840,
                continued=1,
            )
        ]
    )

    decoded = _round_trip(sample)

    assert decoded.reasons[0] == climate_pb2.ReasonTally(
        kind=climate_pb2.CLIMATE_EXPLANATION_KIND_WINDOW_OPEN, count=2, seconds=840, continued=1
    )


def test_the_apartment_summary_carries_no_reasons():
    assert "reasons" not in climate_pb2.ClimatePeriodMean.DESCRIPTOR.fields_by_name


def test_a_room_reason_summary_is_asked_for_by_room_and_period():
    request = management_pb2.ManagementRequest(
        get_room_reason_summary=management_pb2.GetRoomReasonSummary(
            room_id=identity_pb2.SpaceId(value="room-1"),
            period=climate_pb2.CLIMATE_SUMMARY_PERIOD_WEEK,
        )
    )

    decoded = _round_trip(request)

    assert decoded.get_room_reason_summary.period == climate_pb2.CLIMATE_SUMMARY_PERIOD_WEEK


def test_a_period_running_now_is_counted_short_of_its_end():
    summary = climate_pb2.RoomReasonSummary(
        room_id=identity_pb2.SpaceId(value="room-1"),
        period=climate_pb2.CLIMATE_SUMMARY_PERIOD_DAY,
        periods=[
            climate_pb2.RoomReasonPeriod(
                starts_at=Timestamp(seconds=1_000_000),
                ends_at=Timestamp(seconds=1_086_400),
                counted_to=Timestamp(seconds=1_043_200),
            )
        ],
    )

    decoded = _round_trip(envelope_pb2.ManagementResult(room_reason_summary=summary))

    assert decoded.room_reason_summary.periods[0].counted_to.seconds == 1_043_200


def test_an_applied_curve_says_how_it_will_be_confirmed():
    decoded = _round_trip(
        heating_pb2.HeatCurveApplied(confirms_by=heating_pb2.HEAT_CURVE_CONFIRM_BY_NONE)
    )

    assert decoded.confirms_by == heating_pb2.HEAT_CURVE_CONFIRM_BY_NONE
