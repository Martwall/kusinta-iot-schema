// @ts-check
import { describe, it, expect } from 'vitest'
import { create, toBinary, fromBinary } from '@bufbuild/protobuf'
import {
  ManagementRequestSchema,
  PrivacyDisclosureSchema,
  BuildingElectricityDisclosureSchema,
} from '../kusinta/iot/webrtc/v1/management_pb.js'
import {
  ElectricityMeterSchema,
  ElectricityResolution,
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

/**
 * A meter through the wire and back.
 *
 * @param {import('@bufbuild/protobuf').MessageInitShape<typeof ElectricityMeterSchema>} init
 */
const meterRoundTrip = (init) =>
  fromBinary(
    ElectricityMeterSchema,
    toBinary(ElectricityMeterSchema, create(ElectricityMeterSchema, init)),
  )

describe('a building meter that may measure the homes', () => {
  it('keeps an unanswered meter unanswered, never false', () => {
    const decoded = meterRoundTrip({ meterId: 'meter-1' })
    expect(decoded.includesHomes).toBeUndefined()
  })

  it('carries an answer of false as false', () => {
    const decoded = meterRoundTrip({ meterId: 'meter-1', includesHomes: false })
    expect(decoded.includesHomes).toBe(false)
  })

  it('puts the answer with PutElectricityMeter', () => {
    const decoded = roundTrip({
      case: 'putElectricityMeter',
      value: { meter: { meterId: 'meter-1', includesHomes: true } },
    })
    expect(
      decoded.case === 'putElectricityMeter' && decoded.value.meter?.includesHomes,
    ).toBe(true)
  })

  it('asks for day totals with GetSpaceElectricity', () => {
    const decoded = roundTrip({
      case: 'getSpaceElectricity',
      value: {
        spaceId: { value: 'building-1' },
        resolution: ElectricityResolution.DAY,
      },
    })
    expect(
      decoded.case === 'getSpaceElectricity' && decoded.value.resolution,
    ).toBe(ElectricityResolution.DAY)
  })

  it('tells residents of each building meter how finely it is given', () => {
    const disclosure = create(PrivacyDisclosureSchema, {
      spaceId: { value: 'home-1' },
      buildingElectricity: [
        {
          commonArea: false,
          finestResolution: ElectricityResolution.HOUR,
          liveGiven: false,
        },
      ],
    })
    const decoded = fromBinary(
      PrivacyDisclosureSchema,
      toBinary(PrivacyDisclosureSchema, disclosure),
    )
    expect(decoded.buildingElectricity[0].finestResolution).toBe(
      ElectricityResolution.HOUR,
    )
  })

  it('names no device, reading or person in the disclosure', () => {
    expect(
      BuildingElectricityDisclosureSchema.fields.map((f) => f.name),
    ).toEqual(['common_area', 'includes_homes', 'finest_resolution', 'live_given'])
  })
})
