import { describe, it, expect } from 'vitest'
import { create, toBinary, fromBinary } from '@bufbuild/protobuf'
import { timestampFromMs } from '@bufbuild/protobuf/wkt'
import {
  ClimateExplanationSchema,
  ClimateExplanationKind,
  ClimateExplanationSubject,
  ClimatePeriodMeanSchema,
  ClimateSummaryPeriod,
  RoomHistorySampleSchema,
  RoomReasonPeriodSchema,
} from '../kusinta/iot/climate/v1/climate_pb.js'
import { HeatCurveAppliedSchema, HeatCurveConfirmBy } from '../kusinta/iot/heating/v1/heating_pb.js'
import { ManagementRequestSchema } from '../kusinta/iot/webrtc/v1/management_pb.js'
import { ManagementResultSchema } from '../kusinta/iot/webrtc/v1/envelope_pb.js'

/**
 * Round-trips a message through the wire so assertions read decoded bytes rather
 * than the literal they were built from.
 * @template T
 * @param {import('@bufbuild/protobuf').GenMessage<T>} schema
 * @param {import('@bufbuild/protobuf').MessageInitShape<import('@bufbuild/protobuf').GenMessage<T>>} init
 * @returns {T}
 */
const onTheWire = (schema, init) => fromBinary(schema, toBinary(schema, create(schema, init)))

describe('decision reasons', () => {
  it('appends the new kinds after the existing ones', () => {
    expect([
      ClimateExplanationKind.OUTSIDE_WINDOW,
      ClimateExplanationKind.HEATING_BELOW_TARGET,
      ClimateExplanationKind.WINDOW_OPEN,
    ]).toEqual([10, 11, 19])
  })

  it('carries a time share with its share and when it began', () => {
    const decoded = onTheWire(ClimateExplanationSchema, {
      kind: ClimateExplanationKind.TIME_SHARE,
      subject: ClimateExplanationSubject.FLOOR_ZONE,
      startedAt: timestampFromMs(1_700_000_000_000),
      sharePermille: 350,
    })

    expect([decoded.sharePermille, decoded.startedAt?.seconds]).toEqual([350, 1_700_000_000n])
  })

  it('reads a quarter hour without reasons as unspecified', () => {
    const decoded = onTheWire(RoomHistorySampleSchema, { measuredCentidegrees: 2100 })

    expect([decoded.dominantFloorZoneReason, decoded.dominantRoomReason]).toEqual([
      ClimateExplanationKind.UNSPECIFIED,
      ClimateExplanationKind.UNSPECIFIED,
    ])
  })

  it('tallies an hour with a run continued from the hour before', () => {
    const decoded = onTheWire(RoomHistorySampleSchema, {
      reasons: [{ kind: ClimateExplanationKind.WINDOW_OPEN, count: 2, seconds: 840, continued: 1 }],
    })

    expect(decoded.reasons[0].continued).toBe(1)
  })

  it('gives the apartment summary no reasons', () => {
    expect(ClimatePeriodMeanSchema.fields.map((f) => f.name)).not.toContain('reasons')
  })

  it('asks for a room reason summary by room and period', () => {
    const decoded = onTheWire(ManagementRequestSchema, {
      request: {
        case: 'getRoomReasonSummary',
        value: { roomId: { value: 'room-1' }, period: ClimateSummaryPeriod.WEEK },
      },
    })

    expect(decoded.request.case).toBe('getRoomReasonSummary')
  })

  it('answers a room reason summary as its own result', () => {
    const decoded = onTheWire(ManagementResultSchema, {
      result: {
        case: 'roomReasonSummary',
        value: {
          roomId: { value: 'room-1' },
          period: ClimateSummaryPeriod.DAY,
          periods: [create(RoomReasonPeriodSchema, { countedTo: timestampFromMs(43_200_000) })],
        },
      },
    })

    expect(decoded.result.case).toBe('roomReasonSummary')
  })

  it('says how an applied curve will be confirmed', () => {
    const decoded = onTheWire(HeatCurveAppliedSchema, { confirmsBy: HeatCurveConfirmBy.NONE })

    expect(decoded.confirmsBy).toBe(HeatCurveConfirmBy.NONE)
  })
})
