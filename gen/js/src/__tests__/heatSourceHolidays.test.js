// @ts-check
import { describe, it, expect } from 'vitest'
import { create, toBinary, fromBinary } from '@bufbuild/protobuf'
import { timestampFromMs, timestampMs } from '@bufbuild/protobuf/wkt'
import { ManagementRequestSchema } from '../kusinta/iot/webrtc/v1/management_pb.js'
import { ManagementResultSchema } from '../kusinta/iot/webrtc/v1/envelope_pb.js'
import {
  HeatSourceHolidayAnswer,
  HeatSourceHolidayAnswerSchema,
  HeatSourceHolidaySchema,
} from '../kusinta/iot/heating/v1/heating_pb.js'

const ENDS_AT = 1_800_000_000_000
const STARTS_AT = 1_799_000_000_000

/**
 * A request through the wire and back.
 *
 * @param {import('@bufbuild/protobuf').MessageInitShape<typeof ManagementRequestSchema>['request']} request
 */
const roundTrip = (request) =>
  fromBinary(
    ManagementRequestSchema,
    toBinary(ManagementRequestSchema, create(ManagementRequestSchema, { request })),
  ).request

describe('heat source holidays', () => {
  it('reads a home\'s holidays with GetHeatSourceHolidays', () => {
    const decoded = roundTrip({
      case: 'getHeatSourceHolidays',
      value: { homeId: { value: 'home-1' } },
    })
    expect(
      decoded.case === 'getHeatSourceHolidays' && decoded.value.homeId?.value,
    ).toBe('home-1')
  })

  it('answers YES with when the holiday ends', () => {
    const decoded = roundTrip({
      case: 'answerHeatSourceHoliday',
      value: {
        homeId: { value: 'home-1' },
        plantId: 'plant-1',
        answer: HeatSourceHolidayAnswer.YES,
        endsAt: timestampFromMs(ENDS_AT),
      },
    })
    expect(
      decoded.case === 'answerHeatSourceHoliday' &&
        decoded.value.endsAt &&
        timestampMs(decoded.value.endsAt),
    ).toBe(ENDS_AT)
  })

  it('answers YES with when the holiday started', () => {
    const decoded = roundTrip({
      case: 'answerHeatSourceHoliday',
      value: {
        homeId: { value: 'home-1' },
        plantId: 'plant-1',
        answer: HeatSourceHolidayAnswer.YES,
        startsAt: timestampFromMs(STARTS_AT),
        endsAt: timestampFromMs(ENDS_AT),
      },
    })
    expect(
      decoded.case === 'answerHeatSourceHoliday' &&
        decoded.value.startsAt &&
        timestampMs(decoded.value.startsAt),
    ).toBe(STARTS_AT)
  })

  it('withdraws an answer with the same request', () => {
    const decoded = roundTrip({
      case: 'answerHeatSourceHoliday',
      value: { homeId: { value: 'home-1' }, plantId: 'plant-1', withdraw: true },
    })
    expect(
      decoded.case === 'answerHeatSourceHoliday' && decoded.value.withdraw,
    ).toBe(true)
  })

  it('gives a holiday noticed and not answered as the question to ask', () => {
    const result = create(ManagementResultSchema, {
      inReplyTo: 'm-1',
      result: {
        case: 'heatSourceHolidays',
        value: {
          homeId: { value: 'home-1' },
          holidays: [
            { plantId: 'plant-1', noticedSince: timestampFromMs(ENDS_AT) },
          ],
        },
      },
    })
    const decoded = fromBinary(
      ManagementResultSchema,
      toBinary(ManagementResultSchema, result),
    )
    const holiday =
      decoded.result.case === 'heatSourceHolidays'
        ? decoded.result.value.holidays[0]
        : undefined
    expect([
      holiday?.noticedSince && timestampMs(holiday.noticedSince),
      holiday?.answer,
      holiday?.endsAt,
    ]).toEqual([ENDS_AT, HeatSourceHolidayAnswer.UNSPECIFIED, undefined])
  })

  it('names no person, no reading and not how it was noticed', () => {
    expect(HeatSourceHolidaySchema.fields.map((f) => f.name)).toEqual([
      'plant_id',
      'noticed_since',
      'answer',
      'ends_at',
      'answered_at',
      'starts_at',
    ])
  })

  it('keeps the answers\' numbers', () => {
    expect(
      HeatSourceHolidayAnswerSchema.values.map((v) => [v.localName, v.number]),
    ).toEqual([
      ['UNSPECIFIED', 0],
      ['YES', 1],
      ['NO', 2],
    ])
  })
})
