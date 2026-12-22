// @ts-check
import { describe, it, expect } from 'vitest'
import { create, toBinary, fromBinary } from '@bufbuild/protobuf'
import {
  ClimateExplanationKind,
  RoomClimateSchema,
} from '../kusinta/iot/climate/v1/climate_pb.js'

/**
 * A room's climate through the wire and back.
 *
 * @param {import('@bufbuild/protobuf').MessageInitShape<typeof RoomClimateSchema>} room
 */
const roundTrip = (room) =>
  fromBinary(RoomClimateSchema, toBinary(RoomClimateSchema, create(RoomClimateSchema, room)))

describe('a room held warmer than chosen', () => {
  it('names a setback floor for a heat source drawing the room\'s exhaust air', () => {
    expect(ClimateExplanationKind.SETBACK_FLOOR_HEAT_SOURCE).toBe(22)
  })

  it('names a setback floor for a heat source serving three homes or more', () => {
    expect(ClimateExplanationKind.SETBACK_FLOOR_SHARED_HEAT_SOURCE).toBe(23)
  })

  it('names a setback held shallower to be warm by a holiday\'s end', () => {
    expect(ClimateExplanationKind.SETBACK_SHALLOWER_FOR_RETURN).toBe(24)
  })

  it('carries where any setback stops in the room', () => {
    const decoded = roundTrip({
      setbackFloor: {
        centidegrees: 1800,
        kind: ClimateExplanationKind.SETBACK_FLOOR_HEAT_SOURCE,
      },
    })
    expect([decoded.setbackFloor?.centidegrees, decoded.setbackFloor?.kind]).toEqual([
      1800,
      ClimateExplanationKind.SETBACK_FLOOR_HEAT_SOURCE,
    ])
  })

  it('carries the heat source\'s exhaust-air limit where it is known', () => {
    const decoded = roundTrip({
      setbackFloor: { centidegrees: 1800, exhaustAirLimitCentidegrees: 1600 },
    })
    expect(decoded.setbackFloor?.exhaustAirLimitCentidegrees).toBe(1600)
  })

  it('leaves the exhaust-air limit unset where it is not known', () => {
    const decoded = roundTrip({ setbackFloor: { centidegrees: 1800 } })
    expect(decoded.setbackFloor?.exhaustAirLimitCentidegrees).toBeUndefined()
  })

  it('carries how long the room takes to warm back up', () => {
    const decoded = roundTrip({ warmUpLeadMinutes: 1440 })
    expect(decoded.warmUpLeadMinutes).toBe(1440)
  })

  it('tells a room with no warm-up lead from one of zero minutes', () => {
    const decoded = roundTrip({})
    expect(decoded.warmUpLeadMinutes).toBeUndefined()
  })
})
