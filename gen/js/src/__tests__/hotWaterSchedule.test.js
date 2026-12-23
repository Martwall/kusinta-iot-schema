// @ts-check
import { describe, it, expect } from 'vitest'
import { create, toBinary, fromBinary } from '@bufbuild/protobuf'
import { ManagementRequestSchema } from '../kusinta/iot/webrtc/v1/management_pb.js'
import { ManagementResultSchema } from '../kusinta/iot/webrtc/v1/envelope_pb.js'
import {
  HeatBlockReleaseSchema,
  HeatBlockSchema,
  HeatBlockStatusSchema,
  HotWaterBusyTimesSchema,
  HotWaterBusyTimesWithheld,
  HotWaterPlanOutcome,
  PriceRule,
  ShadowDaySchema,
} from '../kusinta/iot/heating/v1/heating_pb.js'

/** ComfortWindow.weekdays: bit 0 Monday through bit 6 Sunday. */
const MONDAY = 1
const SATURDAY = 1 << 5
const EVERY_DAY = 0x7f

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

  it("states the block limits a shadow day's holds ran within", () => {
    const day = create(ShadowDaySchema, {
      hotWaterSchedule: { maxBlockMinutes: 120, minBlockMinutes: 20, maxBlocksPerDay: 3 },
    })
    const decoded = fromBinary(ShadowDaySchema, toBinary(ShadowDaySchema, day))
    expect(decoded.hotWaterSchedule?.maxBlocksPerDay).toBe(3)
  })

  it("keeps the heat source's own shortfall apart from the schedule's cost", () => {
    const day = create(ShadowDaySchema, {
      hotWaterSchedule: {
        busyMisses: 0,
        busyMissesAsRun: 2,
        floorQuartersAsRun: 3,
        chargesUnderPlan: 4,
      },
    })
    const decoded = fromBinary(ShadowDaySchema, toBinary(ShadowDaySchema, day))
    expect([
      decoded.hotWaterSchedule?.busyMisses,
      decoded.hotWaterSchedule?.busyMissesAsRun,
      decoded.hotWaterSchedule?.floorQuartersAsRun,
      decoded.hotWaterSchedule?.chargesUnderPlan,
    ]).toEqual([0, 2, 3, 4])
  })

  it('leaves a day of another rule without a hot-water schedule', () => {
    const decoded = fromBinary(
      ShadowDaySchema,
      toBinary(ShadowDaySchema, create(ShadowDaySchema, { date: '2027-01-10' })),
    )
    expect(decoded.hotWaterSchedule).toBeUndefined()
  })

  it('records which rule a release held off alone', () => {
    const release = create(HeatBlockReleaseSchema, { rule: PriceRule.HOT_WATER })
    const decoded = fromBinary(HeatBlockReleaseSchema, toBinary(HeatBlockReleaseSchema, release))
    expect(decoded.rule).toBe(PriceRule.HOT_WATER)
  })

  it('keeps a hold of one rule beside a hold of every rule', () => {
    const status = create(HeatBlockStatusSchema, {
      hold: {},
      ruleHolds: [{ rule: PriceRule.HOT_WATER }],
    })
    const decoded = fromBinary(HeatBlockStatusSchema, toBinary(HeatBlockStatusSchema, status))
    expect([decoded.hold !== undefined, decoded.ruleHolds[0]?.rule]).toEqual([
      true,
      PriceRule.HOT_WATER,
    ])
  })

  it('tells the add-on held through a charge from the hot water held', () => {
    const block = create(HeatBlockSchema, { rule: PriceRule.HOT_WATER, addOnHeater: true })
    const decoded = fromBinary(HeatBlockSchema, toBinary(HeatBlockSchema, block))
    expect(decoded.addOnHeater).toBe(true)
  })

  it('asks for hot water now as a release of the hot-water rule alone', () => {
    const decoded = roundTrip({
      case: 'releaseHeatBlock',
      value: { plantId: 'plant-1', holdOffMinutes: 120, rule: PriceRule.HOT_WATER },
    })
    expect(decoded.case === 'releaseHeatBlock' && decoded.value.rule).toBe(PriceRule.HOT_WATER)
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

  it('sets Saturday to none by naming it with no busy time', () => {
    const decoded = roundTrip({
      case: 'setHotWaterBusyTimes',
      value: { plantId: 'plant-1', weekdays: SATURDAY, busyTimes: [] },
    })
    expect(
      decoded.case === 'setHotWaterBusyTimes' && [decoded.value.weekdays, decoded.value.busyTimes],
    ).toEqual([SATURDAY, []])
  })

  it('takes weekdays back to what is learnt', () => {
    const decoded = roundTrip({
      case: 'setHotWaterBusyTimes',
      value: { plantId: 'plant-1', learntWeekdays: EVERY_DAY },
    })
    expect(decoded.case === 'setHotWaterBusyTimes' && decoded.value.learntWeekdays).toBe(
      EVERY_DAY,
    )
  })

  it('tells a set from an unset revision', () => {
    const decoded = roundTrip({
      case: 'setHotWaterBusyTimes',
      value: { plantId: 'plant-1', revision: 0n },
    })
    expect(decoded.case === 'setHotWaterBusyTimes' && decoded.value.revision).toBe(0n)
  })

  it('clears a plant\'s busy times with ClearHotWaterBusyTimes', () => {
    const decoded = roundTrip({
      case: 'clearHotWaterBusyTimes',
      value: { plantId: 'plant-1' },
    })
    expect(decoded.case === 'clearHotWaterBusyTimes' && decoded.value.plantId).toBe('plant-1')
  })

  it('answers with the busy times, withheld for too few homes', () => {
    const result = create(ManagementResultSchema, {
      result: {
        case: 'hotWaterBusyTimes',
        value: create(HotWaterBusyTimesSchema, {
          plantId: 'plant-1',
          withheld: HotWaterBusyTimesWithheld.TOO_FEW_HOMES,
        }),
      },
    })
    const decoded = fromBinary(ManagementResultSchema, toBinary(ManagementResultSchema, result))
    expect(
      decoded.result.case === 'hotWaterBusyTimes' && decoded.result.value.withheld,
    ).toBe(HotWaterBusyTimesWithheld.TOO_FEW_HOMES)
  })

  it('keeps a set busy time as a comfort window of its weekday', () => {
    const times = create(HotWaterBusyTimesSchema, {
      set: [{ weekdays: MONDAY, startMinute: 390, endMinute: 435 }],
      setWeekdays: MONDAY,
    })
    const decoded = fromBinary(HotWaterBusyTimesSchema, toBinary(HotWaterBusyTimesSchema, times))
    expect(decoded.set[0]).toMatchObject({ weekdays: MONDAY, startMinute: 390, endMinute: 435 })
  })
})
