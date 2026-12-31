"""Contract tests for a home's commissioning profile: facts, templates, feature states and tests.

These assert the decisions the shape encodes:

  * a fact records who answered it, how and when, and "don't know" is an answer
  * an empty list is an answer, not the absence of one
  * a deviation names the template and version it departs from
  * a feature works, needs a fact or a test from a named party, or is blocked for safety
  * a commissioning test drives one binding of one heating record, and its pass can lapse
"""

from google.protobuf import descriptor_pb2

from kusinta.iot.commissioning.v1 import commissioning_pb2
from kusinta.iot.device.v1 import cluster_state_pb2
from kusinta.iot.identity.v1 import identity_pb2
from kusinta.iot.webrtc.v1 import envelope_pb2, management_pb2

c = commissioning_pb2


def _round_trip(message):
    decoded = type(message)()
    decoded.ParseFromString(message.SerializeToString())
    return decoded


def _reserved_numbers(message_descriptor) -> list[tuple[int, int]]:
    """Reserved ranges, which the Python descriptor exposes only via CopyToProto."""
    proto = descriptor_pb2.DescriptorProto()
    message_descriptor.CopyToProto(proto)
    return [(r.start, r.end) for r in proto.reserved_range]


def test_numbers_once_given_another_meaning_are_held():
    """A peer built from an earlier draft must never have its fields read as new ones."""
    assert {
        "CommissioningFact": _reserved_numbers(c.CommissioningFact.DESCRIPTOR),
        "TemplateFact": _reserved_numbers(c.TemplateFact.DESCRIPTOR),
        "Need": _reserved_numbers(c.Need.DESCRIPTOR),
        "FeatureBlock": _reserved_numbers(c.FeatureBlock.DESCRIPTOR),
        "CommissioningTest": _reserved_numbers(c.CommissioningTest.DESCRIPTOR),
        "CommissioningProfile": _reserved_numbers(c.CommissioningProfile.DESCRIPTOR),
        "RunCommissioningTest": _reserved_numbers(management_pb2.RunCommissioningTest.DESCRIPTOR),
    } == {
        "CommissioningFact": [(11, 13), (14, 15)],
        "TemplateFact": [(4, 5)],
        "Need": [(4, 5), (6, 7)],
        "FeatureBlock": [(2, 3), (4, 5)],
        "CommissioningTest": [(3, 5)],
        "CommissioningProfile": [(5, 6)],
        "RunCommissioningTest": [(2, 4)],
    }


def test_a_fact_records_who_answered_it_and_how():
    fact = c.CommissioningFact(
        key="floor.pump_tolerates_all_zones_off",
        value=cluster_state_pb2.AttributeValue(bool_value=True),
        provenance=c.Provenance(
            party=c.PARTY_INSTALLER, evidence=c.EVIDENCE_MEASURED, by=identity_pb2.UserId(value="u-1")
        ),
    )

    provenance = _round_trip(fact).provenance
    assert (provenance.party, provenance.evidence, provenance.by.value) == (
        c.PARTY_INSTALLER,
        c.EVIDENCE_MEASURED,
        "u-1",
    )


def test_dont_know_is_an_answer_in_place_of_a_value():
    decoded = _round_trip(c.CommissioningFact(key="floor.actuator_travel_seconds", unknown=True))

    assert decoded.WhichOneof("answer") == "unknown"


def test_a_value_replaces_dont_know():
    fact = c.CommissioningFact(unknown=True)
    fact.value.CopyFrom(cluster_state_pb2.AttributeValue(uint_value=210))

    assert _round_trip(fact).WhichOneof("answer") == "value"


def test_an_empty_list_is_an_answer_not_no_answer():
    empty_list = cluster_state_pb2.AttributeValue(list_value=cluster_state_pb2.AttributeValueList())
    fact = c.CommissioningFact(key="room.heating", value=empty_list)

    decoded = _round_trip(fact)

    assert (decoded.WhichOneof("answer"), decoded.value.WhichOneof("value")) == ("value", "list_value")


def test_a_template_version_says_who_put_it():
    template = c.HouseTemplate(provenance=c.Provenance(party=c.PARTY_OWNER_ORGANISATION, evidence=c.EVIDENCE_DRAWING))

    assert _round_trip(template).provenance.evidence == c.EVIDENCE_DRAWING


def test_a_fact_is_no_deviation_until_it_names_a_template():
    assert not _round_trip(c.CommissioningFact()).HasField("deviates_from")


def test_a_deviation_names_its_template_and_version():
    decoded = _round_trip(c.CommissioningFact(deviates_from=c.TemplateRef(template_id="tpl-a", version=3)))

    assert (decoded.deviates_from.template_id, decoded.deviates_from.version) == ("tpl-a", 3)


def test_a_block_names_the_binding_on_a_record_with_several():
    status = c.FeatureStatus(
        blocks=[c.FeatureBlock(binding=c.BindingRef(record_id="plant-1", field="sg_ready_block"))]
    )

    assert _round_trip(status).blocks[0].binding.field == "sg_ready_block"


def test_a_need_names_a_test_and_who_can_run_it():
    status = c.FeatureStatus(
        feature=c.FEATURE_FLOOR_ZONES,
        state=c.FEATURE_STATE_NEEDS,
        needs=[
            c.Need(
                test=c.TEST_KIND_OUTPUT_LEASE,
                binding=c.BindingRef(record_id="zone-2", field="output"),
                answerer=c.PARTY_INSTALLER,
            )
        ],
    )

    need = _round_trip(status).needs[0]
    assert (need.WhichOneof("what"), need.test, need.answerer) == ("test", c.TEST_KIND_OUTPUT_LEASE, c.PARTY_INSTALLER)


def test_a_block_says_why_and_on_what():
    status = c.FeatureStatus(
        state=c.FEATURE_STATE_BLOCKED_FOR_SAFETY,
        blocks=[c.FeatureBlock(reason=c.BLOCK_REASON_OUTPUT_NOT_LEASED, binding=c.BindingRef(record_id="plant-1"))],
    )

    block = _round_trip(status).blocks[0]
    assert (block.reason, block.binding.record_id) == (c.BLOCK_REASON_OUTPUT_NOT_LEASED, "plant-1")


def test_a_template_is_versioned():
    template = c.HouseTemplate(version=4, facts=[c.TemplateFact(key="floor.actuator_travel_seconds", subject_label="SL 2")])

    decoded = _round_trip(template)
    assert (decoded.version, decoded.facts[0].subject_label) == (4, "SL 2")


def test_a_failed_test_says_how():
    test = c.CommissioningTest(state=c.TEST_STATE_FAILED, failure=c.TEST_FAILURE_POWER_ON_NOT_AT_REST)

    assert _round_trip(test).failure == c.TEST_FAILURE_POWER_ON_NOT_AT_REST


def test_a_test_is_run_on_one_binding():
    request = management_pb2.ManagementRequest(
        run_commissioning_test=management_pb2.RunCommissioningTest(
            kind=c.TEST_KIND_OUTPUT_LEASE, binding=c.BindingRef(record_id="plant-1", field="add_on_heater_block")
        )
    )

    binding = _round_trip(request).run_commissioning_test.binding
    assert (binding.record_id, binding.field) == ("plant-1", "add_on_heater_block")


def test_a_home_follows_a_template():
    request = management_pb2.ManagementRequest(
        set_home_template=management_pb2.SetHomeTemplate(home_id=identity_pb2.SpaceId(value="home-15"), template_id="tpl-a")
    )

    assert _round_trip(request).set_home_template.template_id == "tpl-a"


def test_a_test_changing_state_is_pushed():
    message = envelope_pb2.GatewayMessage(commissioning_test=c.CommissioningTest(test_id="t-1", state=c.TEST_STATE_PASSED))

    assert _round_trip(message).WhichOneof("payload") == "commissioning_test"


def test_the_owner_organisation_is_told_only_whether_a_home_is_set_up():
    result = envelope_pb2.ManagementResult(
        home_setups=c.HomeSetups(homes=[c.HomeSetup(home_id=identity_pb2.SpaceId(value="home-15"), set_up=False)])
    )

    assert _round_trip(result).home_setups.homes[0].set_up is False


def test_a_fact_says_what_it_is_about_for_a_client_without_its_key():
    decoded = _round_trip(c.CommissioningFact(key="floor.supply_cap", topic=c.FACT_TOPIC_FLOOR_HEATING))

    assert decoded.topic == c.FACT_TOPIC_FLOOR_HEATING


def test_a_need_for_a_fact_says_what_it_is_about():
    need = c.Need(fact_key="plant.max_block_minutes", fact_topic=c.FACT_TOPIC_HEAT_SOURCE)

    assert _round_trip(need).fact_topic == c.FACT_TOPIC_HEAT_SOURCE


def test_a_block_names_a_lease_floor_longer_than_the_longest_block():
    block = c.FeatureBlock(reason=c.BLOCK_REASON_LEASE_TOO_LONG, binding=c.BindingRef(record_id="plant-1", field="sg_ready_block"))

    assert _round_trip(block).reason == c.BLOCK_REASON_LEASE_TOO_LONG


def test_a_block_names_a_bound_device_across_a_homes_boundary():
    block = c.FeatureBlock(reason=c.BLOCK_REASON_DEVICE_ACROSS_HOME, binding=c.BindingRef(record_id="circuit-1", field="return_probe"))

    assert _round_trip(block).reason == c.BLOCK_REASON_DEVICE_ACROSS_HOME


def test_a_ready_rule_names_what_holds_it_from_live_as_the_refusal_does():
    readiness = c.PriceRuleReadiness(
        plant_id="plant-1",
        ready=True,
        live_holds=[
            c.LiveHold(
                reason="rule_own_price_function",
                metadata={"key": "plant.own_price_function", "state": "on"},
            )
        ],
    )

    assert _round_trip(readiness) == readiness


def test_a_rule_with_nothing_holding_it_names_no_hold():
    assert list(_round_trip(c.PriceRuleReadiness(plant_id="plant-1", ready=True)).live_holds) == []


def test_a_rule_not_yet_ready_says_the_first_day_it_could_be():
    readiness = c.PriceRuleReadiness(plant_id="plant-1", ready=False, earliest_ready_on="2026-12-02")

    assert _round_trip(readiness).earliest_ready_on == "2026-12-02"


def test_a_rule_the_gateway_cannot_drive_names_it_as_a_live_hold_and_no_earliest_day():
    readiness = c.PriceRuleReadiness(
        plant_id="plant-1",
        ready=False,
        live_holds=[c.LiveHold(reason="rule_not_drivable")],
    )

    held = _round_trip(readiness)
    assert [hold.reason for hold in held.live_holds] == ["rule_not_drivable"]
    assert held.earliest_ready_on == ""


def test_rooms_without_a_model_are_counted_apart_from_rooms_left_out():
    readiness = c.PriceRuleReadiness(plant_id="plant-1", rooms_left_out=0, rooms_without_model=2)

    counted = _round_trip(readiness)
    assert (counted.rooms_left_out, counted.rooms_without_model) == (0, 2)


def test_a_room_question_names_the_room_and_the_key_to_ask_next():
    profile = c.CommissioningProfile(
        fit_questions=[c.FitQuestion(room_id=identity_pb2.SpaceId(value="room-1"), fact_key="room.ventilation")]
    )

    question = _round_trip(profile).fit_questions[0]
    assert (question.room_id.value, question.fact_key) == ("room-1", "room.ventilation")


def test_an_open_plan_question_names_the_rooms_it_asks_about():
    profile = c.CommissioningProfile(
        fit_questions=[
            c.FitQuestion(
                room_id=identity_pb2.SpaceId(value="kitchen"),
                fact_key="room.open_to",
                open_to_candidates=[identity_pb2.SpaceId(value="living-room")],
            )
        ]
    )

    question = _round_trip(profile).fit_questions[0]
    assert [room.value for room in question.open_to_candidates] == ["living-room"]


def test_an_open_plan_advice_round_trips_its_rooms_zones_and_hand_over():
    advice = c.OpenPlanAdvice(
        advice_id="advice-1",
        room_ids=[identity_pb2.SpaceId(value="kitchen"), identity_pb2.SpaceId(value="living-room")],
        zone_ids=["zone-kitchen", "zone-living-room"],
        deferred=True,
        hand_over=c.OpenPlanAdviceHandOver(technician=identity_pb2.UserId(value="tech-1")),
    )

    decoded = _round_trip(c.CommissioningProfile(open_plan_advice=[advice])).open_plan_advice[0]
    assert (decoded.advice_id, list(decoded.zone_ids), decoded.deferred, decoded.hand_over.technician.value) == (
        "advice-1",
        ["zone-kitchen", "zone-living-room"],
        True,
        "tech-1",
    )


def test_an_open_plan_advice_carries_no_reading_nor_how_closely_rooms_followed():
    assert set(c.OpenPlanAdvice.DESCRIPTOR.fields_by_name) == {
        "advice_id",
        "room_ids",
        "zone_ids",
        "deferred",
        "hand_over",
    }


def test_a_home_setup_carries_no_open_plan_advice():
    assert not any("advice" in name for name in c.HomeSetup.DESCRIPTOR.fields_by_name)


def test_an_open_plan_advice_is_put_aside_and_brought_back_by_one_request():
    request = management_pb2.ManagementRequest(
        defer_open_plan_advice=management_pb2.DeferOpenPlanAdvice(
            home_id=identity_pb2.SpaceId(value="home-1"), advice_id="advice-1", withdraw=True
        )
    )

    assert _round_trip(request).defer_open_plan_advice.withdraw is True


def test_an_open_plan_advice_is_handed_over_and_withdrawn_by_one_request():
    request = management_pb2.ManagementRequest(
        hand_open_plan_advice=management_pb2.HandOpenPlanAdvice(
            home_id=identity_pb2.SpaceId(value="home-1"),
            advice_id="advice-1",
            technician=identity_pb2.UserId(value="tech-1"),
        )
    )

    assert _round_trip(request).hand_open_plan_advice.technician.value == "tech-1"


def test_a_home_setup_round_trips_whether_a_fit_question_is_open():
    result = envelope_pb2.ManagementResult(
        home_setups=c.HomeSetups(
            homes=[c.HomeSetup(home_id=identity_pb2.SpaceId(value="home-15"), set_up=True, fit_question_open=True)]
        )
    )

    assert _round_trip(result).home_setups.homes[0].fit_question_open is True


def test_whether_a_fit_question_is_open_is_a_bare_yes_or_no():
    flag = c.HomeSetup.DESCRIPTOR.fields_by_name["fit_question_open"]

    assert flag.type == flag.TYPE_BOOL


def test_a_home_setup_names_no_room_of_a_fit_question():
    assert "room_id" not in c.HomeSetup.DESCRIPTOR.fields_by_name


def test_a_home_setup_names_no_key_of_a_fit_question():
    assert "fact_key" not in c.HomeSetup.DESCRIPTOR.fields_by_name


def test_the_output_hold_is_the_fourth_kind_of_test():
    assert c.TEST_KIND_OUTPUT_HOLD == 4


def test_the_ends_of_an_output_hold_keep_their_numbers_and_none_is_an_away():
    # Named one by one: a new end is told to an installer in a home only where it says nothing
    # of the household (OUTPUT HOLDS), so adding one changes this test and that text.
    assert dict(c.OutputHoldEnd.items()) == {
        "OUTPUT_HOLD_END_UNSPECIFIED": 0,
        "OUTPUT_HOLD_END_COMPLETED": 1,
        "OUTPUT_HOLD_END_STOPPED": 2,
        "OUTPUT_HOLD_END_ALARM": 3,
        "OUTPUT_HOLD_END_TANK_LOW": 4,
        "OUTPUT_HOLD_END_ROOM_COLD": 5,
        "OUTPUT_HOLD_END_COMPRESSOR": 6,
        "OUTPUT_HOLD_END_PERIODIC_INCREASE": 7,
        "OUTPUT_HOLD_END_READING_MISSING": 8,
        "OUTPUT_HOLD_END_OUTPUT": 9,
        "OUTPUT_HOLD_END_GRANT_ENDED": 10,
        "OUTPUT_HOLD_END_GATEWAY_RESTARTED": 11,
        "OUTPUT_HOLD_END_UNSTATED": 12,
    }
