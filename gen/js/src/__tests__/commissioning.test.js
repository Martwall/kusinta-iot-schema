// @ts-check
import { describe, it, expect } from 'vitest'
import { create, toBinary, fromBinary } from '@bufbuild/protobuf'
import {
  CommissioningFactSchema,
  CommissioningTestSchema,
  CommissioningProfileSchema,
  FeatureStatusSchema,
  ModelFitBand,
  HomeSetupSchema,
  SetupMissing,
  ModelFitGap,
  HouseTemplateSchema,
  Party,
  Evidence,
  Necessity,
  Feature,
  FeatureState,
  BlockReason,
  TestKind,
  TestState,
  TestFailure,
  OutputHoldEnd,
} from '../kusinta/iot/commissioning/v1/commissioning_pb.js'
import { AttributeValueSchema } from '../kusinta/iot/device/v1/cluster_state_pb.js'
import { ManagementRequestSchema } from '../kusinta/iot/webrtc/v1/management_pb.js'
import { GatewayMessageSchema, ManagementResultSchema } from '../kusinta/iot/webrtc/v1/envelope_pb.js'

/**
 * @template T
 * @param {import('@bufbuild/protobuf').GenMessage<T>} schema
 * @param {import('@bufbuild/protobuf').MessageInitShape<import('@bufbuild/protobuf').GenMessage<T>>} init
 * @returns {T}
 */
const onTheWire = (schema, init) => fromBinary(schema, toBinary(schema, create(schema, init)))

describe('commissioning fact', () => {
  it('records who answered it, how and when', () => {
    const decoded = onTheWire(CommissioningFactSchema, {
      spaceId: { value: 'home-15' },
      recordId: 'circuit-1',
      key: 'floor.pump_tolerates_all_zones_off',
      answer: { case: 'value', value: { value: { case: 'boolValue', value: true } } },
      provenance: {
        party: Party.INSTALLER,
        evidence: Evidence.MEASURED,
        at: { seconds: 1_790_000_000n },
        by: { value: 'user-installer' },
      },
    })
    expect(decoded.provenance).toMatchObject({
      party: Party.INSTALLER,
      evidence: Evidence.MEASURED,
      at: { seconds: 1_790_000_000n },
      by: { value: 'user-installer' },
    })
  })

  it('takes "don’t know" as an answer in place of a value', () => {
    const decoded = onTheWire(CommissioningFactSchema, {
      key: 'floor.actuator_travel_seconds',
      answer: { case: 'unknown', value: true },
    })
    expect(decoded.answer).toEqual({ case: 'unknown', value: true })
  })

  it('takes a value in place of "don’t know"', () => {
    const fact = create(CommissioningFactSchema, { answer: { case: 'unknown', value: true } })
    fact.answer = { case: 'value', value: create(AttributeValueSchema, { value: { case: 'uintValue', value: 210n } }) }
    expect(onTheWire(CommissioningFactSchema, fact).answer.case).toBe('value')
  })

  it('says who should answer it and how much it is needed', () => {
    const decoded = onTheWire(CommissioningFactSchema, {
      answerer: Party.INSTALLER,
      necessity: Necessity.FOR_FEATURE,
      feature: Feature.FLOOR_ZONES,
    })
    expect([decoded.answerer, decoded.necessity, decoded.feature]).toEqual([
      Party.INSTALLER,
      Necessity.FOR_FEATURE,
      Feature.FLOOR_ZONES,
    ])
  })

  it('names the template and the version it deviates from', () => {
    const decoded = onTheWire(CommissioningFactSchema, { deviatesFrom: { templateId: 'tpl-a', version: 3 } })
    expect(decoded.deviatesFrom).toMatchObject({ templateId: 'tpl-a', version: 3 })
  })

  it('is no deviation when it names no template', () => {
    expect(create(CommissioningFactSchema, {}).deviatesFrom).toBeUndefined()
  })
})

describe('household question', () => {
  it('keeps an empty list as an answer, not as no answer', () => {
    const emptyList = { value: { case: 'listValue', value: { values: [] } } }
    const decoded = onTheWire(CommissioningFactSchema, {
      key: 'room.heating',
      answer: { case: 'value', value: emptyList },
    })
    expect(decoded.answer).toMatchObject({ case: 'value', value: emptyList })
  })
})

describe('house template', () => {
  it('is versioned and holds facts by their label on the drawing', () => {
    const decoded = onTheWire(HouseTemplateSchema, {
      buildingId: { value: 'building-1' },
      name: 'Radhus typ A',
      version: 2,
      facts: [{ key: 'floor.actuator_travel_seconds', subjectLabel: 'SL 2', value: { value: { case: 'uintValue', value: 210n } } }],
    })
    expect(decoded).toMatchObject({ version: 2, facts: [{ subjectLabel: 'SL 2' }] })
  })

  it('records once who put a version', () => {
    const decoded = onTheWire(HouseTemplateSchema, {
      version: 2,
      provenance: { party: Party.OWNER_ORGANISATION, evidence: Evidence.DRAWING },
    })
    expect(decoded.provenance).toMatchObject({ party: Party.OWNER_ORGANISATION, evidence: Evidence.DRAWING })
  })
})

describe('feature status', () => {
  it('names what a feature needs and who can answer it', () => {
    const decoded = onTheWire(FeatureStatusSchema, {
      feature: Feature.FLOOR_ZONES,
      state: FeatureState.NEEDS,
      needs: [
        { what: { case: 'factKey', value: 'floor.max_zones_switching_on' }, binding: { recordId: 'circuit-1' }, answerer: Party.INSTALLER },
        { what: { case: 'test', value: TestKind.OUTPUT_LEASE }, binding: { recordId: 'zone-2', field: 'output' }, answerer: Party.INSTALLER },
      ],
    })
    expect(decoded.needs).toMatchObject([
      { what: { case: 'factKey', value: 'floor.max_zones_switching_on' }, answerer: Party.INSTALLER },
      { what: { case: 'test', value: TestKind.OUTPUT_LEASE }, binding: { recordId: 'zone-2', field: 'output' } },
    ])
  })

  it('says why a feature is blocked for safety, and on what', () => {
    const decoded = onTheWire(FeatureStatusSchema, {
      state: FeatureState.BLOCKED_FOR_SAFETY,
      blocks: [{ reason: BlockReason.TEST_FAILED, binding: { recordId: 'zone-2', field: 'output' }, deviceId: { value: 'relay-1' } }],
    })
    expect(decoded.blocks).toMatchObject([{ reason: BlockReason.TEST_FAILED, binding: { recordId: 'zone-2' } }])
  })

  it('names the binding a test is needed on, where a record has several', () => {
    const decoded = onTheWire(FeatureStatusSchema, {
      needs: [{ what: { case: 'test', value: TestKind.OUTPUT_LEASE }, binding: { recordId: 'plant-1', field: 'sg_ready_boost' } }],
      blocks: [{ reason: BlockReason.TEST_FAILED, binding: { recordId: 'plant-1', field: 'sg_ready_block' } }],
    })
    expect([decoded.needs[0]?.binding?.field, decoded.blocks[0]?.binding?.field]).toEqual(['sg_ready_boost', 'sg_ready_block'])
  })

  it('says a feature stopped because a bound device lies across a home’s boundary', () => {
    const decoded = onTheWire(FeatureStatusSchema, {
      state: FeatureState.BLOCKED_FOR_SAFETY,
      blocks: [{ reason: BlockReason.DEVICE_ACROSS_HOME, binding: { recordId: 'circuit-1', field: 'return_probe' } }],
    })
    expect(decoded.blocks).toMatchObject([{ reason: BlockReason.DEVICE_ACROSS_HOME }])
  })

  it('says a floor zone rests because its control room holds no sensor', () => {
    const decoded = onTheWire(FeatureStatusSchema, {
      state: FeatureState.BLOCKED_FOR_SAFETY,
      blocks: [{ reason: BlockReason.CONTROL_ROOM_NO_SENSOR, binding: { recordId: 'zone-2', field: '' } }],
    })
    expect(decoded.blocks).toMatchObject([{ reason: BlockReason.CONTROL_ROOM_NO_SENSOR }])
  })

  it('says when its to-dos are withheld rather than none', () => {
    const decoded = onTheWire(CommissioningProfileSchema, { needsWithheld: true })
    expect(decoded.needsWithheld).toBe(true)
  })
})

describe('model fit', () => {
  it("gives a room's model a band, never its parameters", () => {
    const decoded = onTheWire(CommissioningProfileSchema, {
      modelFits: [{ subject: { case: 'roomId', value: { value: 'room-1' } }, band: ModelFitBand.GOOD }],
    })
    expect(decoded.modelFits).toMatchObject([{ subject: { case: 'roomId', value: { value: 'room-1' } }, band: ModelFitBand.GOOD }])
  })

  it('says why there is not enough data yet', () => {
    const decoded = onTheWire(CommissioningProfileSchema, {
      modelFits: [
        {
          subject: { case: 'roomId', value: { value: 'room-1' } },
          band: ModelFitBand.NOT_ENOUGH_DATA,
          gap: ModelFitGap.NO_PLANT,
        },
      ],
    })
    expect(decoded.modelFits).toMatchObject([{ band: ModelFitBand.NOT_ENOUGH_DATA, gap: ModelFitGap.NO_PLANT }])
  })

  it('says a fitted model is waiting for scored nights', () => {
    const decoded = onTheWire(CommissioningProfileSchema, {
      modelFits: [
        {
          subject: { case: 'roomId', value: { value: 'room-1' } },
          band: ModelFitBand.NOT_ENOUGH_DATA,
          gap: ModelFitGap.TOO_FEW_NIGHTS,
        },
      ],
    })
    expect(decoded.modelFits).toMatchObject([{ gap: ModelFitGap.TOO_FEW_NIGHTS }])
  })

  it('says the heating setup changed since the last fit', () => {
    const decoded = onTheWire(CommissioningProfileSchema, {
      modelFits: [
        {
          subject: { case: 'roomId', value: { value: 'room-1' } },
          band: ModelFitBand.NOT_ENOUGH_DATA,
          gap: ModelFitGap.SETUP_CHANGED,
        },
      ],
    })
    expect(decoded.modelFits).toMatchObject([{ gap: ModelFitGap.SETUP_CHANGED }])
  })

  it("says a floor zone's return is shared with other zones", () => {
    const decoded = onTheWire(CommissioningProfileSchema, {
      modelFits: [
        {
          subject: { case: 'floorZoneId', value: 'zone-1' },
          band: ModelFitBand.NOT_ENOUGH_DATA,
          gap: ModelFitGap.RETURNS_SHARED,
        },
      ],
    })
    expect(decoded.modelFits).toMatchObject([{ gap: ModelFitGap.RETURNS_SHARED }])
  })

  it("gives a floor zone's model a band of its own", () => {
    const decoded = onTheWire(CommissioningProfileSchema, {
      modelFits: [
        {
          subject: { case: 'floorZoneId', value: 'zone-1' },
          band: ModelFitBand.NOT_ENOUGH_DATA,
          gap: ModelFitGap.NO_RETURNS,
        },
      ],
    })
    expect(decoded.modelFits).toMatchObject([{ subject: { case: 'floorZoneId', value: 'zone-1' }, gap: ModelFitGap.NO_RETURNS }])
  })
})

describe('commissioning test', () => {
  it('names the binding it drives and when it ends at the latest', () => {
    const decoded = onTheWire(CommissioningTestSchema, {
      testId: 't-1',
      kind: TestKind.OUTPUT_LEASE,
      binding: { recordId: 'zone-2', field: 'output' },
      deviceId: { value: 'relay-1' },
      state: TestState.RUNNING,
      endsAt: { seconds: 1_790_000_600n },
    })
    expect(decoded).toMatchObject({ binding: { recordId: 'zone-2', field: 'output' }, endsAt: { seconds: 1_790_000_600n } })
  })

  it('says how it failed', () => {
    const decoded = onTheWire(CommissioningTestSchema, { state: TestState.FAILED, failure: TestFailure.DID_NOT_RETURN_TO_REST })
    expect(decoded.failure).toBe(TestFailure.DID_NOT_RETURN_TO_REST)
  })

  it('marks a pass that no longer holds', () => {
    expect(onTheWire(CommissioningTestSchema, { state: TestState.PASSED, superseded: true }).superseded).toBe(true)
  })

  it('says why an output hold ended and until when its input rests', () => {
    const decoded = onTheWire(CommissioningTestSchema, {
      kind: TestKind.OUTPUT_HOLD,
      state: TestState.ABORTED,
      outputHold: { minutes: 60, end: OutputHoldEnd.TANK_LOW, restsUntil: { seconds: 1_790_003_600n } },
    })
    expect(decoded.outputHold).toMatchObject({ minutes: 60, end: OutputHoldEnd.TANK_LOW, restsUntil: { seconds: 1_790_003_600n } })
  })

  it('tells an output hold not yet seen at rest from one that was', () => {
    const decoded = onTheWire(CommissioningTestSchema, { outputHold: { end: OutputHoldEnd.COMPLETED, notSeenAtRest: true } })
    expect([decoded.outputHold?.seenAtRestAt, decoded.outputHold?.notSeenAtRest]).toEqual([undefined, true])
  })
})

describe('commissioning requests', () => {
  it('puts one fact', () => {
    const decoded = onTheWire(ManagementRequestSchema, {
      request: { case: 'putCommissioningFact', value: { fact: { key: 'plant.max_block_minutes', revision: 2n } } },
    })
    expect(decoded.request).toMatchObject({ case: 'putCommissioningFact', value: { fact: { revision: 2n } } })
  })

  it('runs a test on one binding of a record', () => {
    const decoded = onTheWire(ManagementRequestSchema, {
      request: {
        case: 'runCommissioningTest',
        value: { kind: TestKind.OUTPUT_LEASE, binding: { recordId: 'plant-1', field: 'sg_ready_block' } },
      },
    })
    expect(decoded.request).toMatchObject({ case: 'runCommissioningTest', value: { binding: { field: 'sg_ready_block' } } })
  })

  it('holds one output for the minutes asked for', () => {
    const decoded = onTheWire(ManagementRequestSchema, {
      request: {
        case: 'runCommissioningTest',
        value: { kind: TestKind.OUTPUT_HOLD, binding: { recordId: 'plant-1', field: 'hot_water_block' }, holdMinutes: 45 },
      },
    })
    expect(decoded.request).toMatchObject({ value: { kind: TestKind.OUTPUT_HOLD, holdMinutes: 45 } })
  })

  it('concludes an observed test with the installer’s verdict', () => {
    const decoded = onTheWire(ManagementRequestSchema, {
      request: { case: 'concludeCommissioningTest', value: { testId: 't-3', verdict: TestState.PASSED } },
    })
    expect(decoded.request).toMatchObject({ case: 'concludeCommissioningTest', value: { verdict: TestState.PASSED } })
  })

  it('lists which homes are set up', () => {
    const decoded = onTheWire(ManagementResultSchema, {
      inReplyTo: 'm-1',
      result: { case: 'homeSetups', value: { homes: [{ homeId: { value: 'home-15' }, setUp: true }] } },
    })
    expect(decoded.result).toMatchObject({ case: 'homeSetups', value: { homes: [{ setUp: true }] } })
  })

  it('answers a listing with the profile and the template the home follows', () => {
    const decoded = onTheWire(ManagementResultSchema, {
      result: { case: 'commissioningProfile', value: { spaceId: { value: 'home-15' }, template: { templateId: 'tpl-a' } } },
    })
    expect(decoded.result).toMatchObject({ case: 'commissioningProfile', value: { template: { templateId: 'tpl-a' } } })
  })

  it('answers a put with the record as stored', () => {
    const decoded = onTheWire(ManagementResultSchema, {
      result: { case: 'commissioningRecord', value: { record: { case: 'test', value: { testId: 't-1' } } } },
    })
    expect(decoded.result).toMatchObject({ case: 'commissioningRecord', value: { record: { case: 'test' } } })
  })

  it('pushes a test’s change of state', () => {
    const decoded = onTheWire(GatewayMessageSchema, {
      payload: { case: 'commissioningTest', value: { testId: 't-1', state: TestState.PASSED } },
    })
    expect(decoded.payload).toMatchObject({ case: 'commissioningTest', value: { state: TestState.PASSED } })
  })
})

describe('home setup', () => {
  it('says the kinds of step left while a home is not set up, never how many', () => {
    const decoded = onTheWire(HomeSetupSchema, {
      homeId: { value: 'home-1' },
      setUp: false,
      missing: [SetupMissing.ROOM_QUESTIONS, SetupMissing.OUTPUT_TEST],
    })
    expect(decoded.missing).toEqual([SetupMissing.ROOM_QUESTIONS, SetupMissing.OUTPUT_TEST])
  })

  // A list one kind long per room would say how many rooms are left.
  it('carries each kind once, in the enum order, however many rooms it stands for', () => {
    const decoded = onTheWire(HomeSetupSchema, {
      homeId: { value: 'home-1' },
      missing: [SetupMissing.ROOM_QUESTIONS, SetupMissing.OUTPUT_TEST],
    })
    expect(decoded.missing).toEqual([...new Set(decoded.missing)].sort((a, b) => a - b))
  })

  it('says nothing left once set up', () => {
    const decoded = onTheWire(HomeSetupSchema, { homeId: { value: 'home-1' }, setUp: true })
    expect(decoded.missing).toEqual([])
  })
})
