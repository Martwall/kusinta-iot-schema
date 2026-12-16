// @ts-check
import { describe, it, expect } from 'vitest'
import { create, toBinary, fromBinary } from '@bufbuild/protobuf'
import { timestampFromMs } from '@bufbuild/protobuf/wkt'
import { ManagementRequestSchema } from '../kusinta/iot/webrtc/v1/management_pb.js'
import { ManagementResultSchema } from '../kusinta/iot/webrtc/v1/envelope_pb.js'
import { FloorBackupHoldSchema } from '../kusinta/iot/heating/v1/heating_pb.js'

/**
 * A request through the wire and back.
 *
 * @param {import('../kusinta/iot/webrtc/v1/management_pb.js').ManagementRequest['request']} request
 */
const roundTrip = (request) =>
  fromBinary(
    ManagementRequestSchema,
    toBinary(ManagementRequestSchema, create(ManagementRequestSchema, { request })),
  ).request

describe('floor backup holds', () => {
  it('reads a home\'s holds with GetFloorBackupHolds', () => {
    const decoded = roundTrip({
      case: 'getFloorBackupHolds',
      value: { homeId: { value: 'home-1' } },
    })
    expect(
      decoded.case === 'getFloorBackupHolds' && decoded.value.homeId?.value,
    ).toBe('home-1')
  })

  it('resets the hold of one zone\'s control room with ResetFloorBackupHold', () => {
    const decoded = roundTrip({
      case: 'resetFloorBackupHold',
      value: { homeId: { value: 'home-1' }, zoneId: 'zone-1' },
    })
    expect(
      decoded.case === 'resetFloorBackupHold' && decoded.value.zoneId,
    ).toBe('zone-1')
  })

  it('answers both with the home\'s holds, each its zones and its end', () => {
    const result = create(ManagementResultSchema, {
      inReplyTo: 'm-1',
      result: {
        case: 'floorBackupHolds',
        value: {
          homeId: { value: 'home-1' },
          holds: [
            create(FloorBackupHoldSchema, {
              zoneIds: ['zone-1', 'zone-2'],
              until: timestampFromMs(1_800_000_000_000),
            }),
          ],
        },
      },
    })
    const decoded = fromBinary(
      ManagementResultSchema,
      toBinary(ManagementResultSchema, result),
    )
    expect(
      decoded.result.case === 'floorBackupHolds' &&
        decoded.result.value.holds[0].zoneIds,
    ).toEqual(['zone-1', 'zone-2'])
  })

  it('carries no figure of the room: only zones and an end', () => {
    expect(FloorBackupHoldSchema.fields.map((f) => f.name)).toEqual([
      'zone_ids',
      'until',
    ])
  })
})
