"""Contract tests for the gateway's own settings.

  * GetGatewaySettings and SetMakerTextLanguage travel as management requests
  * the answer is GatewaySettings, as a management result
  * the language for makers' texts is a BCP 47 tag; empty means none is set
"""

from kusinta.iot.webrtc.v1 import envelope_pb2, management_pb2


def _round_trip(message):
    decoded = type(message)()
    decoded.ParseFromString(message.SerializeToString())
    return decoded


def test_reading_the_gateway_settings_is_a_management_request():
    request = management_pb2.ManagementRequest(
        get_gateway_settings=management_pb2.GetGatewaySettings()
    )

    assert _round_trip(request).WhichOneof("request") == "get_gateway_settings"


def test_setting_the_language_for_makers_texts_carries_the_tag():
    request = management_pb2.ManagementRequest(
        set_maker_text_language=management_pb2.SetMakerTextLanguage(
            language="sv-SE"
        )
    )

    assert _round_trip(request).set_maker_text_language.language == "sv-SE"


def test_setting_the_language_to_empty_clears_it():
    request = management_pb2.ManagementRequest(
        set_maker_text_language=management_pb2.SetMakerTextLanguage(language="")
    )

    decoded = _round_trip(request)

    assert decoded.WhichOneof("request") == "set_maker_text_language"
    assert decoded.set_maker_text_language.language == ""


def test_gateway_settings_state_no_language_by_default():
    assert management_pb2.GatewaySettings().maker_text_language == ""


def test_gateway_settings_are_answered_as_a_management_result():
    result = envelope_pb2.ManagementResult(
        in_reply_to="m-1",
        gateway_settings=management_pb2.GatewaySettings(
            maker_text_language="sv-SE"
        ),
    )

    decoded = _round_trip(result)

    assert decoded.WhichOneof("result") == "gateway_settings"
    assert decoded.gateway_settings.maker_text_language == "sv-SE"
