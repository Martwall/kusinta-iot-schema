"""Contract tests for room climate: the room, not a link, is what a person controls.

These assert the decisions the shape encodes:

  * a room's target is optional — "nobody has set one" is not 0 °C
  * the target says who or what set it: a user in the app, or a device turned by hand
  * what the valves are held at is reported apart from the target, for modes
  * the sensors are an ordered list, and "leave them alone" differs from "none"
  * a mode sits on a space and is switched off with kind UNSPECIFIED
  * a holiday's warm-up lead is the gateway's, and absent when there is none
  * a room's history is fixed buckets whose readings are each optional
  * a room's history names its resolution and the range an answer covers
  * a room's outer limits carry, bound by bound, the role that set each and when; the
    household's inner limits travel apart from them, and "unset" is never 0 °C
"""

from google.protobuf import timestamp_pb2

from kusinta.iot.access.v1 import roles_pb2
from kusinta.iot.climate.v1 import climate_pb2
from kusinta.iot.identity.v1 import identity_pb2
from kusinta.iot.webrtc.v1 import envelope_pb2, management_pb2

_ROOM = identity_pb2.SpaceId(value="room-1")


def _round_trip(message):
    decoded = type(message)()
    decoded.ParseFromString(message.SerializeToString())
    return decoded


# --- a room's target ------------------------------------------------------------------


def test_an_unset_room_target_is_absent_not_zero():
    room = climate_pb2.RoomClimate(space_id=_ROOM)

    assert not _round_trip(room).HasField("target_centidegrees")


def test_a_room_target_travels_in_centidegrees():
    room = climate_pb2.RoomClimate(space_id=_ROOM, target_centidegrees=2150)

    assert _round_trip(room).target_centidegrees == 2150


def test_a_target_set_in_the_app_names_the_user():
    change = climate_pb2.TargetChange(user=identity_pb2.UserId(value="u-1"))

    assert _round_trip(change).WhichOneof("by") == "user"


def test_a_target_turned_by_hand_names_the_device():
    change = climate_pb2.TargetChange(device=identity_pb2.DeviceId(value="lora:vicki"))

    assert _round_trip(change).device.value == "lora:vicki"


def test_what_the_valves_are_held_at_is_reported_apart_from_the_target():
    """A mode sets the room back without changing what the room's own target is."""
    room = climate_pb2.RoomClimate(
        space_id=_ROOM, target_centidegrees=2200, effective_target_centidegrees=1700
    )

    decoded = _round_trip(room)
    assert (decoded.target_centidegrees, decoded.effective_target_centidegrees) == (2200, 1700)


def test_the_sensors_keep_their_order_of_preference():
    room = climate_pb2.RoomClimate(
        space_id=_ROOM,
        sensor_ids=[identity_pb2.DeviceId(value="b"), identity_pb2.DeviceId(value="a")],
    )

    assert [d.value for d in _round_trip(room).sensor_ids] == ["b", "a"]


def test_a_lost_sensor_is_a_condition_of_its_own():
    room = climate_pb2.RoomClimate(
        space_id=_ROOM, condition=climate_pb2.ROOM_CLIMATE_CONDITION_SENSOR_LOST
    )

    assert _round_trip(room).condition == climate_pb2.ROOM_CLIMATE_CONDITION_SENSOR_LOST


# --- configuring a room ---------------------------------------------------------------


def test_leaving_the_sensors_alone_differs_from_setting_none():
    untouched = management_pb2.ConfigureRoomClimate(room_id=_ROOM)
    cleared = management_pb2.ConfigureRoomClimate(
        room_id=_ROOM, sensors=management_pb2.RoomSensors()
    )

    assert (untouched.HasField("sensors"), cleared.HasField("sensors")) == (False, True)


def test_leaving_the_limits_alone_differs_from_setting_them():
    untouched = management_pb2.ConfigureRoomClimate(room_id=_ROOM)
    cleared = management_pb2.ConfigureRoomClimate(
        room_id=_ROOM, limits=management_pb2.RoomLimits()
    )

    assert (untouched.HasField("limits"), cleared.HasField("limits")) == (False, True)


def test_set_limits_without_a_minimum_remove_it():
    limits = management_pb2.RoomLimits(max_centidegrees=2400)

    assert not _round_trip(limits).HasField("min_centidegrees")


def test_a_room_target_request_without_a_value_clears_it_rather_than_setting_zero():
    request = management_pb2.SetRoomTarget(room_id=_ROOM)

    assert not _round_trip(request).HasField("target_centidegrees")


def test_an_unconfigured_room_takes_changes_at_its_devices():
    """The lock, not a permission, so proto3's default false is the intended default."""
    assert climate_pb2.RoomClimate(space_id=_ROOM).lock_device_controls is False


def test_a_room_says_which_space_s_mode_sets_it_back():
    room = climate_pb2.RoomClimate(
        space_id=_ROOM, mode_space_id=identity_pb2.SpaceId(value="apt-1")
    )

    assert _round_trip(room).mode_space_id.value == "apt-1"


def test_setting_a_room_target_is_a_management_request():
    request = management_pb2.ManagementRequest(
        set_room_target=management_pb2.SetRoomTarget(room_id=_ROOM, target_centidegrees=2100)
    )

    assert _round_trip(request).WhichOneof("request") == "set_room_target"


# --- modes ----------------------------------------------------------------------------


def test_a_holiday_carries_when_it_starts_and_ends():
    mode = climate_pb2.ClimateMode(
        space_id=identity_pb2.SpaceId(value="apt-1"),
        kind=climate_pb2.CLIMATE_MODE_KIND_HOLIDAY,
        setback_centidegrees=1700,
        starts_at=timestamp_pb2.Timestamp(seconds=1_800_000_000),
        ends_at=timestamp_pb2.Timestamp(seconds=1_800_600_000),
    )

    decoded = _round_trip(mode)
    assert (decoded.starts_at.seconds, decoded.ends_at.seconds) == (1_800_000_000, 1_800_600_000)


def test_a_mode_without_a_warm_up_lead_leaves_warm_from_absent():
    mode = climate_pb2.ClimateMode(kind=climate_pb2.CLIMATE_MODE_KIND_AWAY)

    assert not _round_trip(mode).HasField("warm_from")


def test_a_holiday_says_when_its_setback_ends_ahead_of_ends_at():
    mode = climate_pb2.ClimateMode(
        kind=climate_pb2.CLIMATE_MODE_KIND_HOLIDAY,
        ends_at=timestamp_pb2.Timestamp(seconds=1_800_600_000),
        warm_from=timestamp_pb2.Timestamp(seconds=1_800_589_200),
    )

    assert _round_trip(mode).warm_from.seconds == 1_800_589_200


def test_switching_a_mode_off_is_kind_unspecified():
    request = management_pb2.SetClimateMode(space_id=identity_pb2.SpaceId(value="apt-1"))

    assert _round_trip(request).kind == climate_pb2.CLIMATE_MODE_KIND_UNSPECIFIED


# --- the gateway's answers ------------------------------------------------------------


def test_a_listing_answers_with_rooms_and_modes():
    result = envelope_pb2.ManagementResult(
        in_reply_to="m-1",
        room_climates=climate_pb2.RoomClimateList(
            rooms=[climate_pb2.RoomClimate(space_id=_ROOM)],
            modes=[climate_pb2.ClimateMode(kind=climate_pb2.CLIMATE_MODE_KIND_AWAY)],
        ),
    )

    decoded = _round_trip(result)
    assert (len(decoded.room_climates.rooms), len(decoded.room_climates.modes)) == (1, 1)


def test_a_room_change_is_pushed_without_the_app_asking():
    message = envelope_pb2.GatewayMessage(
        room_climate_changed=envelope_pb2.RoomClimateChanged(
            room=climate_pb2.RoomClimate(space_id=_ROOM, target_centidegrees=2000)
        )
    )

    assert _round_trip(message).WhichOneof("payload") == "room_climate_changed"


def test_an_ended_mode_still_names_what_ended():
    changed = envelope_pb2.ClimateModeChanged(
        mode=climate_pb2.ClimateMode(kind=climate_pb2.CLIMATE_MODE_KIND_HOLIDAY), ended=True
    )

    decoded = _round_trip(changed)
    assert (decoded.ended, decoded.mode.kind) == (True, climate_pb2.CLIMATE_MODE_KIND_HOLIDAY)


# --- room history ---------------------------------------------------------------------


def test_asking_for_a_room_s_history_is_a_management_request():
    request = management_pb2.ManagementRequest(
        get_room_history=management_pb2.GetRoomHistory(
            room_id=_ROOM,
            from_time=timestamp_pb2.Timestamp(seconds=1_800_000_000),
            to_time=timestamp_pb2.Timestamp(seconds=1_800_086_400),
        )
    )

    decoded = _round_trip(request)
    assert (
        decoded.WhichOneof("request"),
        decoded.get_room_history.from_time.seconds,
        decoded.get_room_history.to_time.seconds,
    ) == ("get_room_history", 1_800_000_000, 1_800_086_400)


def test_a_history_bucket_without_readings_leaves_them_absent_not_zero():
    sample = climate_pb2.RoomHistorySample(at=timestamp_pb2.Timestamp(seconds=1_800_000_000))

    decoded = _round_trip(sample)
    assert [
        decoded.HasField("measured_centidegrees"),
        decoded.HasField("target_centidegrees"),
        decoded.HasField("effective_target_centidegrees"),
        decoded.HasField("valve_open_permille"),
        decoded.HasField("valve_open_seconds"),
        decoded.HasField("floor_heating_seconds"),
        decoded.HasField("floor_heating_known_seconds"),
    ] == [False, False, False, False, False, False, False]


def test_a_history_bucket_carries_its_readings():
    sample = climate_pb2.RoomHistorySample(
        at=timestamp_pb2.Timestamp(seconds=1_800_000_000),
        measured_centidegrees=2087,
        target_centidegrees=2100,
        effective_target_centidegrees=1700,
        valve_open_permille=420,
        valve_open_seconds=540,
        floor_heating_seconds=600,
        floor_heating_known_seconds=700,
    )

    decoded = _round_trip(sample)
    assert (
        decoded.measured_centidegrees,
        decoded.target_centidegrees,
        decoded.effective_target_centidegrees,
        decoded.valve_open_permille,
        decoded.valve_open_seconds,
        decoded.floor_heating_seconds,
        decoded.floor_heating_known_seconds,
    ) == (2087, 2100, 1700, 420, 540, 600, 700)


def test_a_history_answers_with_how_far_back_it_is_kept_and_its_samples():
    result = envelope_pb2.ManagementResult(
        in_reply_to="m-1",
        room_history=climate_pb2.RoomHistory(
            room_id=_ROOM,
            kept_from=timestamp_pb2.Timestamp(seconds=1_799_000_000),
            samples=[
                climate_pb2.RoomHistorySample(at=timestamp_pb2.Timestamp(seconds=1_800_000_000)),
                climate_pb2.RoomHistorySample(at=timestamp_pb2.Timestamp(seconds=1_800_000_900)),
            ],
        ),
    )

    decoded = _round_trip(result)
    assert (
        decoded.WhichOneof("result"),
        decoded.room_history.kept_from.seconds,
        [s.at.seconds for s in decoded.room_history.samples],
    ) == ("room_history", 1_799_000_000, [1_800_000_000, 1_800_000_900])


def test_a_history_request_names_the_resolution_it_wants():
    request = management_pb2.GetRoomHistory(
        room_id=_ROOM, resolution=climate_pb2.ROOM_HISTORY_RESOLUTION_HOUR
    )

    assert _round_trip(request).resolution == climate_pb2.ROOM_HISTORY_RESOLUTION_HOUR


def test_a_history_is_given_in_quarter_hours_or_hours():
    assert [v.name for v in climate_pb2.RoomHistoryResolution.DESCRIPTOR.values] == [
        "ROOM_HISTORY_RESOLUTION_UNSPECIFIED",
        "ROOM_HISTORY_RESOLUTION_QUARTER_HOUR",
        "ROOM_HISTORY_RESOLUTION_HOUR",
    ]


def test_a_history_says_the_resolution_its_samples_are_given_in():
    history = climate_pb2.RoomHistory(
        room_id=_ROOM, resolution=climate_pb2.ROOM_HISTORY_RESOLUTION_QUARTER_HOUR
    )

    assert _round_trip(history).resolution == climate_pb2.ROOM_HISTORY_RESOLUTION_QUARTER_HOUR


def test_a_history_carries_the_range_it_covers_apart_from_how_far_back_it_is_kept():
    history = climate_pb2.RoomHistory(
        room_id=_ROOM,
        kept_from=timestamp_pb2.Timestamp(seconds=1_780_000_000),
        covered_from=timestamp_pb2.Timestamp(seconds=1_797_321_600),
        covered_to=timestamp_pb2.Timestamp(seconds=1_800_000_000),
    )

    decoded = _round_trip(history)
    assert (
        decoded.kept_from.seconds,
        decoded.covered_from.seconds,
        decoded.covered_to.seconds,
    ) == (1_780_000_000, 1_797_321_600, 1_800_000_000)


# --- explanations: why a room is where it is -------------------------------------------


def test_a_room_has_no_explanations_by_default():
    room = climate_pb2.RoomClimate(space_id=_ROOM)

    assert len(_round_trip(room).explanations) == 0


def test_explanations_keep_their_order_most_significant_first():
    room = climate_pb2.RoomClimate(
        space_id=_ROOM,
        explanations=[
            climate_pb2.ClimateExplanation(kind=climate_pb2.CLIMATE_EXPLANATION_KIND_HOT_WATER_PRIORITY),
            climate_pb2.ClimateExplanation(kind=climate_pb2.CLIMATE_EXPLANATION_KIND_PRICE_HIGH),
        ],
    )

    assert [e.kind for e in _round_trip(room).explanations] == [
        climate_pb2.CLIMATE_EXPLANATION_KIND_HOT_WATER_PRIORITY,
        climate_pb2.CLIMATE_EXPLANATION_KIND_PRICE_HIGH,
    ]


def test_an_explanation_names_a_floor_zone_it_holds_back():
    explanation = climate_pb2.ClimateExplanation(
        kind=climate_pb2.CLIMATE_EXPLANATION_KIND_PRICE_HIGH,
        subject=climate_pb2.CLIMATE_EXPLANATION_SUBJECT_FLOOR_ZONE,
    )

    assert _round_trip(explanation).subject == climate_pb2.CLIMATE_EXPLANATION_SUBJECT_FLOOR_ZONE


def test_an_explanation_names_the_room_as_a_whole_explicitly():
    explanation = climate_pb2.ClimateExplanation(
        kind=climate_pb2.CLIMATE_EXPLANATION_KIND_PRICE_HIGH,
        subject=climate_pb2.CLIMATE_EXPLANATION_SUBJECT_ROOM,
    )

    assert _round_trip(explanation).subject == climate_pb2.CLIMATE_EXPLANATION_SUBJECT_ROOM


def test_an_explanation_carries_when_it_ends():
    explanation = climate_pb2.ClimateExplanation(
        kind=climate_pb2.CLIMATE_EXPLANATION_KIND_PRE_HEAT,
        ends_at=timestamp_pb2.Timestamp(seconds=1_800_000_000),
    )

    assert _round_trip(explanation).ends_at.seconds == 1_800_000_000


def test_a_room_says_it_is_not_planned_for():
    room = climate_pb2.RoomClimate(space_id=_ROOM, planning=climate_pb2.ROOM_PLANNING_NOT_PLANNED)

    assert _round_trip(room).planning == climate_pb2.ROOM_PLANNING_NOT_PLANNED


def test_a_room_comfort_band_is_absent_rather_than_zero():
    decoded = _round_trip(climate_pb2.RoomClimate(space_id=_ROOM))

    assert (
        decoded.HasField("comfort_band_low_centidegrees"),
        decoded.HasField("comfort_band_high_centidegrees"),
    ) == (False, False)


def test_a_persons_target_says_until_when_it_holds():
    room = climate_pb2.RoomClimate(
        space_id=_ROOM, target_held_until=timestamp_pb2.Timestamp(seconds=1_800_000_000)
    )

    assert _round_trip(room).target_held_until.seconds == 1_800_000_000


def test_a_target_without_a_hold_has_no_hold_time():
    room = climate_pb2.RoomClimate(space_id=_ROOM)

    assert not _round_trip(room).HasField("target_held_until")


# --- comfort limits -------------------------------------------------------------------

def test_an_outer_bound_nobody_set_is_absent_rather_than_zero():
    room = climate_pb2.RoomClimate(
        space_id=_ROOM, outer_limits=climate_pb2.OuterRoomLimits(min=climate_pb2.OuterLimit(centidegrees=1800))
    )

    assert _round_trip(room).outer_limits.HasField("max") is False


def test_an_outer_bound_carries_the_role_that_set_it_and_when():
    bound = climate_pb2.OuterLimit(
        centidegrees=1500,
        set_by_role=roles_pb2.ROLE_PROPERTY_OWNER,
        set_at=timestamp_pb2.Timestamp(seconds=1_790_000_000),
    )

    decoded = _round_trip(climate_pb2.OuterRoomLimits(away_min=bound)).away_min
    assert (decoded.centidegrees, decoded.set_by_role, decoded.set_at.seconds) == (
        1500,
        roles_pb2.ROLE_PROPERTY_OWNER,
        1_790_000_000,
    )


def test_outer_limits_record_the_threshold_a_minimum_was_accepted_below():
    limits = climate_pb2.OuterRoomLimits(
        min=climate_pb2.OuterLimit(centidegrees=1600), min_accepted_threshold_centidegrees=1800
    )

    assert _round_trip(limits).min_accepted_threshold_centidegrees == 1800


def test_outer_limits_leave_the_threshold_absent_while_no_acceptance_was_needed():
    limits = climate_pb2.OuterRoomLimits(min=climate_pb2.OuterLimit(centidegrees=1900))

    assert _round_trip(limits).HasField("min_accepted_threshold_centidegrees") is False


def test_a_room_carries_the_households_inner_limits_apart_from_the_outer_ones():
    room = climate_pb2.RoomClimate(
        space_id=_ROOM,
        outer_limits=climate_pb2.OuterRoomLimits(max=climate_pb2.OuterLimit(centidegrees=2400)),
        inner_limits=climate_pb2.InnerRoomLimits(max_centidegrees=2200),
    )

    decoded = _round_trip(room)
    assert (decoded.inner_limits.max_centidegrees, decoded.outer_limits.max.centidegrees) == (2200, 2400)


def test_a_room_says_which_outer_bound_clamps_it_and_where_it_would_be_held_without_it():
    room = climate_pb2.RoomClimate(
        space_id=_ROOM,
        outer_limit_clamp=climate_pb2.OuterLimitClamp(
            limit=climate_pb2.OUTER_LIMIT_KIND_AWAY_MIN, unclamped_centidegrees=1200
        ),
    )

    decoded = _round_trip(room).outer_limit_clamp
    assert (decoded.limit, decoded.unclamped_centidegrees) == (climate_pb2.OUTER_LIMIT_KIND_AWAY_MIN, 1200)


def test_a_room_says_how_many_of_its_heating_outputs_the_outer_limits_bind():
    room = climate_pb2.RoomClimate(space_id=_ROOM, outer_limits_coverage=climate_pb2.OUTER_LIMITS_COVERAGE_SOME)

    assert _round_trip(room).outer_limits_coverage == climate_pb2.OUTER_LIMITS_COVERAGE_SOME


def test_a_move_in_target_is_told_apart_from_a_target_a_person_set():
    change = climate_pb2.TargetChange(move_in=True)

    assert _round_trip(change).WhichOneof("by") == "move_in"


def test_a_configuration_that_does_not_name_the_away_minimum_leaves_it_alone():
    request = management_pb2.ConfigureRoomClimate(
        room_id=_ROOM, limits=management_pb2.RoomLimits(min_centidegrees=1800)
    )

    assert _round_trip(request).HasField("away_min") is False


def test_a_configuration_naming_the_away_minimum_without_a_value_removes_it():
    request = management_pb2.ConfigureRoomClimate(room_id=_ROOM, away_min=management_pb2.RoomLimitValue())

    decoded = _round_trip(request)
    assert (decoded.HasField("away_min"), decoded.away_min.HasField("centidegrees")) == (True, False)


def test_a_configuration_sets_the_move_in_target_alone():
    request = management_pb2.ConfigureRoomClimate(
        room_id=_ROOM, move_in_target=management_pb2.RoomLimitValue(centidegrees=2100)
    )

    decoded = _round_trip(request)
    assert (decoded.move_in_target.centidegrees, decoded.HasField("limits")) == (2100, False)


def test_a_configuration_carries_the_acceptance_of_a_minimum_below_the_threshold():
    request = management_pb2.ConfigureRoomClimate(
        room_id=_ROOM, limits=management_pb2.RoomLimits(min_centidegrees=1600), accept_below_threshold=True
    )

    assert _round_trip(request).accept_below_threshold is True


def test_a_rooms_inner_limits_are_set_as_a_management_request():
    request = management_pb2.ManagementRequest(
        set_inner_room_limits=management_pb2.SetInnerRoomLimits(
            room_id=_ROOM, limits=climate_pb2.InnerRoomLimits(min_centidegrees=1900, max_centidegrees=2300)
        )
    )

    decoded = _round_trip(request)
    assert (decoded.WhichOneof("request"), decoded.set_inner_room_limits.limits.max_centidegrees) == (
        "set_inner_room_limits",
        2300,
    )


def test_an_inner_bound_left_unset_is_removed_rather_than_zero():
    request = management_pb2.SetInnerRoomLimits(
        room_id=_ROOM, limits=climate_pb2.InnerRoomLimits(max_centidegrees=2300)
    )

    assert _round_trip(request).limits.HasField("min_centidegrees") is False


def test_outer_limits_kept_with_none_set_are_an_empty_message_rather_than_none():
    room = climate_pb2.RoomClimate(space_id=_ROOM, outer_limits=climate_pb2.OuterRoomLimits())

    assert _round_trip(room).HasField("outer_limits") is True


def test_outer_limits_are_unset_from_a_gateway_that_predates_them():
    assert _round_trip(climate_pb2.RoomClimate(space_id=_ROOM)).HasField("outer_limits") is False


def test_a_room_names_the_devices_whose_outputs_the_outer_limits_bind():
    room = climate_pb2.RoomClimate(
        space_id=_ROOM,
        outer_limits_coverage=climate_pb2.OUTER_LIMITS_COVERAGE_SOME,
        outer_bound_device_ids=[identity_pb2.DeviceId(value="lora:valve-1")],
    )

    assert [d.value for d in _round_trip(room).outer_bound_device_ids] == ["lora:valve-1"]
