// @ts-check
import { describe, it, expect } from 'vitest'
import { create, toBinary, fromBinary } from '@bufbuild/protobuf'
import {
  ManagementRequestSchema,
  GatewaySettingsSchema,
} from '../kusinta/iot/webrtc/v1/management_pb.js'
import { ManagementResultSchema } from '../kusinta/iot/webrtc/v1/envelope_pb.js'

describe('gateway settings', () => {
  it('reads them with GetGatewaySettings', () => {
    const request = create(ManagementRequestSchema, {
      request: { case: 'getGatewaySettings', value: {} },
    })
    const decoded = fromBinary(
      ManagementRequestSchema,
      toBinary(ManagementRequestSchema, request),
    )
    expect(decoded.request.case).toBe('getGatewaySettings')
  })

  it('sets the language for makers\' texts as a BCP 47 tag', () => {
    const request = create(ManagementRequestSchema, {
      request: { case: 'setMakerTextLanguage', value: { language: 'sv-SE' } },
    })
    const decoded = fromBinary(
      ManagementRequestSchema,
      toBinary(ManagementRequestSchema, request),
    )
    expect(decoded.request.case).toBe('setMakerTextLanguage')
    expect(
      decoded.request.case === 'setMakerTextLanguage' &&
        decoded.request.value.language,
    ).toBe('sv-SE')
  })

  it('states no language by default', () => {
    expect(create(GatewaySettingsSchema).makerTextLanguage).toBe('')
  })

  it('answers them as a management result', () => {
    const result = create(ManagementResultSchema, {
      inReplyTo: 'm-1',
      result: {
        case: 'gatewaySettings',
        value: { makerTextLanguage: 'sv-SE' },
      },
    })
    const decoded = fromBinary(
      ManagementResultSchema,
      toBinary(ManagementResultSchema, result),
    )
    expect(decoded.result.case).toBe('gatewaySettings')
    expect(
      decoded.result.case === 'gatewaySettings' &&
        decoded.result.value.makerTextLanguage,
    ).toBe('sv-SE')
  })
})
