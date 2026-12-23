// @ts-check
import { describe, it, expect } from 'vitest'
import { create, toBinary, fromBinary } from '@bufbuild/protobuf'
import { ManagementRequestSchema } from '../kusinta/iot/webrtc/v1/management_pb.js'
import { ManagementResultSchema } from '../kusinta/iot/webrtc/v1/envelope_pb.js'
import {
  HeatBlockReleaseSchema,
  HotWaterBusyTimeSource,
  HotWaterBusyTimesSchema,
  HotWaterBusyTimesWithheld,
  HotWaterPlanOutcome,
  ShadowDaySchema,
} from '../kusinta/iot/heating/v1/heating_pb.js'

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

describe('hot-water schedule', () => {
  it('keeps a shadow day\'s add-on saving range through the wire', () => {
    const day = create(ShadowDaySchema, {
      date: '2027-01-10',
      hotWaterSchedule: {
        plan: HotWaterPlanOutcome.PLANNED,
        addOnSavingLowMicroEur: -1_000n,
        addOnSavingHighMicroEur: 250_000n,
      },
    })
    const decoded = fromBinary(ShadowDaySchema, toBinary(ShadowDaySchema, day))
    expect([
      decoded.hotWaterSchedule?.addOnSavingLowMicroEur,
      decoded.hotWaterSchedule?.addOnSavingHighMicroEur,
    ]).toEqual([-1_000n, 250_000n])
  })

  it('states the limits a shadow day was planned with', () => {
    const day = create(ShadowDaySchema, {
      hotWaterSchedule: { maxWindowsPerDay: 3, extraChargesPerDay: 0 },
    })
    const decoded = fromBinary(ShadowDaySchema, toBinary(ShadowDaySchema, day))
    expect(decoded.hotWaterSchedule?.maxWindowsPerDay).toBe(3)
  })

  it('leaves a day of another rule without a hot-water schedule', () => {
    const decoded = fromBinary(
      ShadowDaySchema,
      toBinary(ShadowDaySchema, create(ShadowDaySchema, { date: '2027-01-10' })),
    )
    expect(decoded.hotWaterSchedule).toBeUndefined()
  })

  it('tells a release made as hot water now', () => {
    const release = create(HeatBlockReleaseSchema, { hotWaterNow: true })
    const decoded = fromBinary(HeatBlockReleaseSchema, toBinary(HeatBlockReleaseSchema, release))
    expect(decoded.hotWaterNow).toBe(true)
  })

  it('asks for hot water now for a number of minutes', () => {
    const decoded = roundTrip({
      case: 'hotWaterNow',
      value: { plantId: 'plant-1', minutes: 120 },
    })
    expect(decoded.case === 'hotWaterNow' && decoded.value.minutes).toBe(120)
  })
})

describe('hot-water busy times', () => {
  it('reads a plant\'s busy times with GetHotWaterBusyTimes', () => {
    const decoded = roundTrip({
      case: 'getHotWaterBusyTimes',
      value: { plantId: 'plant-1' },
    })
    expect(decoded.case === 'getHotWaterBusyTimes' && decoded.value.plantId).toBe('plant-1')
  })

  it('sets a weekday to none by naming it with no busy time', () => {
    const decoded = roundTrip({
      case: 'setHotWaterBusyTimes',
      value: { plantId: 'plant-1', weekdays: [6], busyTimes: [] },
    })
    expect(
      decoded.case === 'setHotWaterBusyTimes' && [decoded.value.weekdays, decoded.value.busyTimes],
    ).toEqual([[6], []])
  })

  it('tells a set from an unset revision', () => {
    const decoded = roundTrip({
      case: 'setHotWaterBusyTimes',
      value: { plantId: 'plant-1', revision: 0n },
    })
    expect(decoded.case === 'setHotWaterBusyTimes' && decoded.value.revision).toBe(0n)
  })

  it('clears what is learnt with ResetHotWaterBusyTimes', () => {
    const decoded = roundTrip({
      case: 'resetHotWaterBusyTimes',
      value: { plantId: 'plant-1', clear: true },
    })
    expect(decoded.case === 'resetHotWaterBusyTimes' && decoded.value.clear).toBe(true)
  })

  it('answers with the busy times, withheld for too few homes', () => {
    const result = create(ManagementResultSchema, {
      result: {
        case: 'hotWaterBusyTimes',
        value: create(HotWaterBusyTimesSchema, {
          plantId: 'plant-1',
          aggregate: true,
          withheld: HotWaterBusyTimesWithheld.TOO_FEW_HOMES,
        }),
      },
    })
    const decoded = fromBinary(ManagementResultSchema, toBinary(ManagementResultSchema, result))
    expect(
      decoded.result.case === 'hotWaterBusyTimes' && decoded.result.value.withheld,
    ).toBe(HotWaterBusyTimesWithheld.TOO_FEW_HOMES)
  })

  it('keeps a busy time\'s weekday, start, duration and source', () => {
    const times = create(HotWaterBusyTimesSchema, {
      busyTimes: [
        { weekday: 1, startMinute: 390, durationMinutes: 45, source: HotWaterBusyTimeSource.SET },
      ],
    })
    const decoded = fromBinary(HotWaterBusyTimesSchema, toBinary(HotWaterBusyTimesSchema, times))
    expect(decoded.busyTimes[0]).toMatchObject({
      weekday: 1,
      startMinute: 390,
      durationMinutes: 45,
      source: HotWaterBusyTimeSource.SET,
    })
  })
})
