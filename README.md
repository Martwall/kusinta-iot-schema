# kusinta-iot-schema

Protobuf schema definitions for the Kusinta building automation system.

## Architecture overview

- **Device model**: [Matter 1.5.1](https://csa-iot.org/developer-resource/specifications-download-request/) device type IDs and cluster attribute names throughout.
- **Vendor extensions**: HomeMatic-specific properties that have no Matter equivalent live in `proto/vendor/homematic/`.

## Repository layout

```
proto/
  common/          # shared enums (SpaceType, DeviceOwnershipType, ConnectorTransport, …)
  identity/        # strongly-typed ID wrappers (DeviceId, GatewayId, UserId, …)
  device/          # DeviceDescriptor, per-type Properties messages, Device/Endpoint, PropertyUpdate
  space/           # Space (building hierarchy)
  access/          # Role, PermissionAction, DeviceAcl, EffectivePermissions
  climate/         # RoomClimate, ClimateMode, room history, apartment summaries
  heating/         # HeatingPlant, circuits, floor zones, comfort loads, contact bindings
  reporting/       # gateway → api-server reports: open problems, service reach, served spaces,
                   #   members, invite routes
  planning/        # api-server → gateway planning inputs: day-ahead prices, weather forecast
  connector/       # ConnectorToGatewayMessage, GatewayToConnectorMessage, gRPC service
  webrtc/          # GatewayMessage, AppMessage, DeviceCommand, DeviceStateSnapshot, …
  vendor/
    homematic/     # HomematicDeviceIdentity, HmThermostatProps, HmMaintenanceProps
    lorawan/       # LorawanProvisioning — device onboarding credentials (not an extension)

gen/
  js/              # @kusinta/iot-schema npm package (generated, committed)
  python/          # kusinta-iot-schema Python package (generated, committed)
  dart/            # kusinta_iot_schema Dart package (generated, committed)

check.sh           # runs every check Jenkins runs (lint, generate, all three legs)
set-version.sh     # bumps version in all three package manifests at once
buf.gen.yaml       # buf generate config (remote plugins for JS, Python, Dart)
buf.yaml           # buf lint + breaking-change config
Jenkinsfile        # lint → generate → test → tag → npm publish
```

## Device types

The schema is **hybrid**: thirteen device types have typed properties messages, and everything
else is carried generically by cluster. An endpoint whose device type is unmodelled — or which
hosts an optional cluster beyond its device type's set, which Matter permits — reports through
`Endpoint.clusters` rather than going silent. `ClusterState` also carries `ClusterRevision`,
`FeatureMap` and the accepted-command list, so a consumer can tell "not supported" from "not
yet reported" and know what a device accepts without guessing from its device type.

**One value, one place.** An attribute with a typed field lives there and never in
`ClusterState.attributes`; one without lives only in `ClusterState`. Cluster *metadata* is the
exception — it may accompany a fully modelled cluster, because it has nowhere else to live.

A `Device` is a Matter node, **or** one device behind a bridge: a bridge exposes many devices
and each gets its own `DeviceId`, naming its bridge in `DeviceDescriptor.bridged_by`. Twelve
bridged bulbs are twelve rows, because that is what a user sees.

A device presents one or more **endpoints**, each carrying a single Matter device type and the
properties belonging to it — a wall thermostat is a Thermostat *and* a Humidity Sensor, a
4-channel actuator is four On/Off Lights, a battery valve is also a Power Source. Filing and
ownership stay per physical device: `DeviceId`, claiming and placement are unaffected.

`endpoint_id` is scoped to one device — an endpoint is identified by the pair
`(DeviceId, endpoint_id)`, and nothing coordinates numbering between devices. Producers must
keep it unique within the device and **stable for the device's life**: access grants reference
the pair, so renumbering on restart silently retargets permissions rather than failing.

`Device.endpoints` is the single endpoint list: each entry carries an `endpoint_id`, the Matter
device type it presents, and what it has reported. `Device` travels on **both** legs — a
connector announces one with `DeviceAnnouncement` — so there is one shape everywhere and no
parallel copy to keep in step.

There is no primary-device-type field. It was derived data guarded by a rule, so an icon could
disagree with the readings under it; compute it from the lowest-numbered endpoint where you
need it. Vendor *identity* (a device's address and model in its vendor's terms) is on
`DeviceDescriptor`; vendor *readings* are per endpoint.

All device type IDs are Matter 1.5.1 `uint32` values.

| Proto message | Matter device type | Cluster |
|---|---|---|
| `ThermostatProperties` | `0x0301` | Thermostat `0x0201` |
| `TemperatureSensorProperties` | `0x0302` | Temperature Measurement `0x0402` |
| `HumiditySensorProperties` | `0x0307` | Relative Humidity `0x0405` |
| `OccupancySensorProperties` | `0x0107` | Occupancy Sensing `0x0406` |
| `ContactSensorProperties` | `0x0015` | Boolean State `0x0045` |
| `WindowCoveringProperties` | `0x0202` | Window Covering `0x0102` |
| `DoorLockProperties` | `0x000A` | Door Lock `0x0101` |
| `OnOffLightProperties` | `0x0100` | On/Off `0x0006` |
| `DimmableLightProperties` | `0x0101` | On/Off `0x0006` + Level Control `0x0008` |
| `ColorTemperatureLightProperties` | `0x010C` | On/Off + Level + Color Control `0x0300` |
| `EnergySensorProperties` | `0x0510` | Electrical Power Measurement `0x0090`, Electrical Energy Measurement `0x0091` |
| `PressureSensorProperties` | `0x0305` | Pressure Measurement `0x0403` |
| `PowerSourceProperties` | `0x0011` | Power Source `0x002F` |

Temperatures are `sint32` centidegrees (°C × 100), matching Matter's `int16 × 0.01°C` encoding.
`EnergySensorProperties` values are `sint64` in Matter's own mW / mV / mA / mHz, so a connector
forwards what the cluster reports without rescaling; `active_power` and `active_current` go
negative on export. The cumulative energy counters are `uint64` milliwatt-hours, imported and
exported apart; a reading lower than the last is a counter reset. Values wider than 32 bits
travel in `PropertyUpdate.int64_value` / `uint64_value`, and a reported null in `null_value`.

`PowerSourceProperties.bat_percent_remaining` is Matter's **half-percent, 0–200** — 200 is a full
battery. Divide by two for display; do not rescale on the wire.

Vendor extensions occupy `Endpoint` fields 50–99: the `vendor_properties` oneof
(`hm_thermostat` at 50, `hm_maintenance` at 51), separate from `Endpoint.matter_properties`,
and `radio_link` at 52 outside that oneof. Separate oneofs so an endpoint
carries typed Matter properties *and* its vendor extension — one oneof spanning both made every
vendor field unreachable in practice.

A device's radio link is `Endpoint.radio_link`, a `RadioLink` — outside `vendor_properties`, so
it rides beside whichever vendor case the endpoint carries (on a HomeMatic device, the Power
Source endpoint's `hm_maintenance`). It is technology-agnostic: a `quality` rating made by the
device's connector, whose thresholds are not part of the contract, plus `rssi_dbm` and, where
the radio measures it, `snr_db`. Every field is `optional`, like every vendor reading. It
travels as vendor-branch updates under the key `"kusinta.radio"`, attributes `"quality"`,
`"rssi_dbm"` and `"snr_db"`. `quality` is a `uint32` holding the `RadioQuality` number
(`GOOD = 1`, `FAIR = 2`, `POOR = 3`) and crosses as `uint_value`, as every enum-valued reading
does. The schema keeps radio attribute names disjoint from every `vendor_properties` case's, so
`Endpoint.vendor_attribute_names` stays one flat list.

This table is documentation only. The mapping itself lives in the schema as custom options
(see below), so consumers never transcribe it.

## Operations

Matter has four operations against a cluster, and the schema carries all four. Each is
guarded by its own `PermissionAction`:

| Matter operation | Message | Guarded by |
|---|---|---|
| Read attribute | `PropertyReadRequest` | `READ` |
| Write attribute | `AttributeWriteRequest` | `WRITE` |
| Invoke command | `DeviceCommand` | `INVOKE` |
| Subscribe | `AppMessage.subscribe` → `PropertyReport` + `DeviceEventBatch` | `SUBSCRIBE` |

**Pairing is not one of these, and is guarded differently.** The four above act on a
cluster of an existing device, so each is gated by a `PermissionAction` against that
element. `StartPairing` has no device to gate on — that is the point of it — and names a
*connector*, or none at all, so it is authorized against the caller's role and what the
result may become: who ends up owning the device, and which space it may be filed into.
There is no fifth `PermissionAction`, and adding one would be a permission nothing consults.

It is answered twice, because whether a device joins is settled seconds or minutes later by
someone pressing a button on hardware that may be asleep or out of range. `PairingStarted`
reports whether the window opened and when it closes; `PairingFinished` reports what came of
it, once, listing every device the window produced. `common/v1/pairing.proto` carries
`PairingError` — one vocabulary both legs speak, so a connector's reason reaches the app
without a translation table in between.

A write and an invoke are different operations carrying different authority, which is why
they are separate messages and separate permissions. An action says *how* an element is
reached; *which* elements are reachable is decided by the three ref lists on `DeviceAcl` —
`allowed_attribute_refs`, `allowed_command_refs` and `allowed_event_refs`. Attributes and
commands default to all when the list is empty; **events default to none**, because a
journal of who did what is an explicit grant rather than something `SUBSCRIBE` confers.

`SUBSCRIBE` is a resource control, not a privacy boundary — anyone who may `READ` an
element can poll it. Everything is addressed numerically —
`cluster_id`, `attribute_id`, `matter_command_id` — and by one shared type, `AttributeRef`,
whether the attribute is being read, written, granted or bounded. `command.proto` states the
rules.

A refused command or write says why in `CommandError`. `code` is the closed vocabulary;
`metadata` carries structured detail for the app, as `GatewayError.metadata` does:
`reason` is a stable code to branch on (a reason such as a setting being governed by the
device's room), and `detail` is a sentence the app may show. `message` is for logs only and
is never rendered to a user.

## Connector backend health

A connector can be connected to the gateway while the backend it drives — a radio central, a
network server — is failing. The two are kept apart: `CONNECTOR_OFFLINE` is the
gateway↔connector stream down, `CONNECTOR_ERROR` is the stream up and the backend failing.

The connector states its backend's health as a `common.v1.BackendHealth` — a state (`OK`,
`FAILING`) and a coarse `BackendFailureReason` — in its handshake and in a
`BackendHealthReport` whenever either changes. A connector that never sends one is read as
`OK`. It reports on the session only to a gateway that sets
`HandshakeAck.supports_backend_health`; an older gateway is sent nothing new, and the
connector works as before. The report's free-text `detail` is for the gateway's logs; the
app is given only the `BackendHealth` on `ConnectorDescriptor.backend_health`, and the cloud
only the problem and its `backend_failure` category. `connector.v1.BackendHealthReport` has
the full rules; in short:

- **Backend in doubt.** From connecting to the gateway, a failed backend call or a
  re-initialisation the connector attempts, until the backend answers again. While in
  doubt the connector reports no device unreachable. It reports `FAILING` once the backend
  has been in doubt for 60 seconds within the last 120, sooner when its own
  retries are used up, and a requested re-initialisation's (`ReinitializeBackend`) outcome
  at once. An outage it rides out within 60 seconds opens no problem, and what the backend
  then says of its devices is reported as it is.
- **Re-report.** Within 30 seconds of the doubt ending, the connector reports every device's
  reachability, reachable ones included; if doubt comes back first, it still reports the ones
  it knows to be reachable, and the rest once the doubt ends.
- **Superseding.** While either connector problem is open, no `DEVICE_OFFLINE` opens for its
  devices, and each one open closes with a `SUPERSEDED_*` reason: at once outside a home, at
  the next quarter hour for a home device, so a receiver may briefly see both. A
  `DEVICE_OFFLINE` takes a `SUPERSEDED_*` reason if, and only if, its device is still
  reported and not removed, and a connector problem is still open as the gateway closes it
  (a queued clear keeps its reason). A connector problem that came and went before the
  quarter hour leaves the `DEVICE_OFFLINE` open.
- **Settling.** After a connector problem ends, the gateway lets the connector settle, for at
  least 2 and at most 5 minutes as it chooses; no `DEVICE_OFFLINE` opens meanwhile. Then its
  devices are judged afresh, on what the gateway last heard of each, and one still
  unreachable without a `DEVICE_OFFLINE` open opens one.
- **Closing.** An open `DEVICE_OFFLINE` closes `RECOVERED` only when the connector reports the
  device reachable again, never for the mere absence of a report; a move, a removal or
  leaving what is reported closes it as for any problem. A removed device always closes
  with `DEVICE_REMOVED`; any other subject that stops being reported always closes with
  `NO_LONGER_REPORTED`.
- **Connector problems.** `CONNECTOR_OFFLINE` closes `RECOVERED` on reconnect;
  `CONNECTOR_ERROR` closes `RECOVERED` when health is no longer `FAILING`, or
  `SUPERSEDED_BY_CONNECTOR_OFFLINE` when the connector's stream drops, with
  `CONNECTOR_OFFLINE` opening in the same step; either closes
  `NO_LONGER_REPORTED` when the gateway stops tracking the connector.

The gateway can ask a connector that declares `supports_backend_reinitialize` to
re-initialise its backend connection (`ReinitializeBackend`, answered by
`ReinitializeBackendResult`); `DONE` means the attempt finished, and whether it worked is the
health report sent just before it. A technician or the gateway's administrator asks for this
from the app with `ReconnectConnector`. Anyone else is refused with the code `NOT_ENTITLED`
alone; a refusal to a caller who may ask names a `reason` in `GatewayError.metadata`, as
listed on the message, and the app branches on that `reason`, with the code only as a
fallback.

## Room climate

A person controls a **room's** temperature, not a device's. `climate/v1/climate.proto`
gives a room (a `Space` of `SPACE_TYPE_ROOM`) a `RoomClimate`: the target, who or what set
it (`TargetChange`: a user in the app, or a device turned by hand), the owner's limits, the
sensors it measures with in order of preference, what the valves are actually held at, and
a one-word `condition`. The devices filed in that room are how the target is held — which
mechanism the gateway uses underneath (a device-to-device link, or a loop of its own) is not
part of the contract. A `ClimateMode` (away, holiday) sets back every room in an apartment,
and a room somebody changes during the mode keeps its own target until the mode ends.
A holiday ends its setback ahead of `ends_at` so the rooms are warm by then; the gateway
reports when in the read-only `warm_from`, absent when there is no lead.

A room's history (`GetRoomHistory`, needing `READ` on the room) comes back as a
`RoomHistory` of fixed 15-minute buckets aligned to UTC quarter hours: the mean measured
temperature, the target and effective target in force at each bucket's start, the mean
valve opening, and how long any valve was open. Every reading is optional. The requested
range is half-open — a bucket is returned when `from_time <= at < to_time` — so
back-to-back windows neither repeat nor skip one. Unset bounds mean `kept_from` and now,
and both are clamped to `[kept_from, now]`, `kept_from` being the earliest moment the
gateway still holds — for a room in the caller's own home, no earlier than the start of
their current residency nor than when the room last joined their home; for any other room, no
earlier than when it last left a home.

Times of day are read in the building's zone: `Space.time_zone` is an IANA name written on
the building (`CreateSpace` or `UpdateSpace`, refused on any other space), and a listing
fills it on every space with the value it inherits.

Setting a room's target (`SetRoomTarget`) is adjusting, and needs `WRITE` on the room — the
same act as turning a radiator's knob — and in a home it is its residents' alone (see below). Configuring what the room obeys
(`ConfigureRoomClimate`: limits, sensors, whether device controls are locked) is directing,
and stays with owners and filing roles — except the lock in a home, which is its
residents'. Both travel as `ManagementRequest` cases; changes are
pushed as `RoomClimateChanged` and `ClimateModeChanged`.

Device links (`link/v1`) remain, but as the mechanism underneath a room rather than something
a person sets a temperature on.

When a room is held somewhere other than plainly at its target, `RoomClimate.explanations`
says why, most significant first: heating ahead of an expensive hour, coasting on stored
heat, the heat source busy with hot water, the room already at the top of its comfort band.
Each is a cause from a closed list (`ClimateExplanationKind`): the gateway sends a kind and
the app names it in its user's language. A `subject` says what the cause acts on: the room
as a whole, or a part of its heating, so "price high" on a floor zone reads as the floor zone
held back for price. Each kind lists the subjects it may carry. A pair the kind does not
list, or an unknown or unset subject, is shown as nothing, never as the room. An optional `ends_at` closes it, and an app shows no explanation
past that, including while it cannot reach the gateway. No kind identifies another
household or its activity. A limit shared with other homes is told as "this room was
limited", never by whom. A kind driven by a source or limit shared with other homes is sent
only where at least three homes share it, because otherwise its onset would track a
neighbour's use. Offline, an app shows no explanation without an `ends_at`.

Three facts sit beside the list rather than in it, because they are states of the room and
not reasons:
- `planning`: whether a plan steers the room, none does, or one cannot be made right now.
- `comfort_band_low/high_centidegrees`: the band a plan may move the room within.
- `target_held_until`: how long a person's target holds before the gateway moves it again.

What `condition` and `target_change` already say (a window, a lost sensor, who set the
target) is never repeated in the list. In a home, all of this is withheld from service along
with the rest of the room's state.

## Heating records

`heating/v1/heating.proto` says what heats a space and which device outputs the gateway may
drive to steer it. A device is nothing to the heating for being filed in a room: a record
binds one of its outputs to a role, by name. Records are flat, each naming its parent, and
each is put (`PutHeatingPlant`, `PutHeatingCircuit`, `PutFloorZone`, `PutComfortLoad`) and
revisioned on its own; any is removed with `RemoveHeatingRecord`, by revision, once nothing
lies under it. Who may see a record goes by the rooms it names: a zone or comfort load in a
home is that home's, whatever space its plant serves, and may name its parent as a bare id.
A zone's rooms lie in one home, or all outside homes.

- **Plant:** one heat source, the device its own readings come from, its meter and its
  `control`. A heat pump is steered through its two **SG Ready** inputs (named by what each
  means closed alone), its **add-on heater block** and its **hot-water block**. All rest open,
  so the heat pump runs normally whenever the gateway stops. A plant without control is read only.
- **Circuit:** a radiator or a floor circuit. A floor circuit has its own mixing, supply cap
  and supply and return probes.
- **Floor zone:** one output on the wiring centre's thermostat input of a floor circuit. It
  rests closed, so the zone heats when the gateway is gone. A zone may heat several rooms and
  a room may have several zones. Area shares sum to 1000, and one **control room** alone
  steers the zone.
- **Comfort load:** a heated bathroom floor or towel heater, run in **time windows**
  (minutes of the building's local day, end exclusive, so 0–1440 is a whole day) rather
  than to a target. Residents set the windows (`SetComfortWindows`) under their own
  `windows_revision`, apart from the binding. An installer under a commissioning grant sees
  the load without them (`windows_withheld`).

Every role is a **`ContactBinding`**: an output and `closed_value`, the output value with
which the contact is closed. That is a wiring fact, not a device fact: a relay wired through
its normally closed contact closes it with the channel off. The gateway reads every state of
a role through it. It drives an output away from rest only while its producer states it
leased with a lapse value that leaves the contact where the role rests (checked at every
drive, not only at binding), and only while it holds a current pass of its commissioning test
(below). Writing the lapse value is always allowed: an output that stops being bound gets it
written at once.
In a home the records are given only to its residents and to an installer under a
commissioning grant, never to service.

Room history keeps a zone's heating in its own field (`floor_heating_seconds`), apart from
valve opening.

## Commissioning

`commissioning/v1/commissioning.proto` holds what is known about how a home's heating was
built, the tests the gateway has run on its outputs, and which features work because of them.

- **Facts:** one answer per key, about a space or a heating record in it, with its
  **provenance** (which party, what evidence, when, by whom). "Don't know" is an answer. The
  gateway's catalogue defines the keys; the ones a safety rule depends on are fixed in the
  proto: pump protection, how many floor zones may switch on at once, actuator travel time,
  fallback ceiling thermostat, maximum block length.
- **House facts and household data:** what an installer confirmed or the gateway measured
  describes the house and survives a household handover; what the household answered is
  wiped with it.
- **Templates:** the owner organisation describes each house type once
  (`PutHouseTemplate`, versioned) and says which homes follow it (`SetHomeTemplate`). A
  template answers for its homes only what a drawing can, never a safety key. A home's fact
  that departs from it names the template and version. The owner organisation never sees a
  home's facts or deviations, only what `ListHomeSetups` carries.
- **Feature states:** per home, each feature works, **needs** a fact or a test from a named
  party, or is **blocked for safety** with a reason. Residents who are not a household admin
  see states and blocks, not to-dos.
- **Ask on refusal:** where a room's model is held up for want of an answer about its air,
  the profile names the next question to ask about the room (`fit_questions`); the owner
  organisation sees only `HomeSetup.fit_question_open`.
- **Tests:** the gateway runs them on one record or one binding of it
  (`RunCommissioningTest`), every write leased to end by the test's `ends_at`.
  **OUTPUT_LEASE** (C1) proves an output leaves rest, holds through a renewal and returns to
  rest when the lease lapses, as its producer runs it. It runs only on outputs whose reads
  are stated real-time and whose lease bounds fit a lease of 60 seconds to 5 minutes, and ends
  within 15 minutes. An output is driven away from rest only while it holds a current pass. A pass ends when the binding or the device changes, or
  a floor zone's rooms or control room change. **ZONE_EFFECT** (C2) checks that a zone heats
  its control room. **PUMP_ALL_ZONES_OFF** (C3) holds a floor circuit's zones off while an
  installer watches the pump, and their verdict (`ConcludeCommissioningTest`) sets the pump
  fact. **OUTPUT_HOLD** proves nothing: it holds the add-on heater block or the hot-water block
  for a time a person chose, on leases of at most 15 minutes, and records what the heat source
  did (`CommissioningTest.output_hold`, OUTPUT HOLDS). State changes are pushed (`GatewayMessage.commissioning_test`).

## Linking a third-party account

`accountlink/v1/account_link.proto` links a home to its account at a third-party cloud
service (myUplink first), so the gateway can read through it. The tokens live on the
gateway, and the api-server is a confidential OAuth client that keeps nothing. The gateway
signs a single-use nonce (`RequestAccountLinkNonce`, claims in `AccountLinkNonceClaims`). The
app keeps it and passes the service only its SHA-256 as the OAuth `state`, then posts the
nonce with the code to the api-server. The api-server verifies it, exchanges the code and hands
the grant to that gateway over its stream (`AccountLinked`). A home's links are listed with
`ListAccountLinks` and ended with `UnlinkAccount`. Refresh and revocation go back
the same way (`RefreshToken`, `RevokeToken`), because only the api-server holds the client
secret. The proto file states the full flow.

## Invites

People are put on a space by invite rather than by user id (`webrtc/v1/invite.proto`). The
gateway mints a link token and a short code for each invite and keeps only their hashes;
an invite is Resident (a home only) or Technician, never an administrator or property
owner. The app redeems a secret through the api-server, which routes it to the one gateway
reporting that hash (`ReportInviteRoutes`) as a `RedeemInvite` on the signaling stream. An
invite bound to an email address files its verified owner at once. A home key — a Resident
invite with no address, made by a property owner or administrator — files whoever redeems it
at once and its secrets live shorter. A household invite, made by a resident, makes a join
request listed to and approved by that household alone; a Technician invite with no address
makes one that someone who may file there approves. `Invite.admission` says which, so the app
can tell the person what redeeming will do. A Technician invite may carry an end date
(`access_until`), which its join request carries too, so the approver sees it.

## Members

`webrtc/v1/members.proto` is how administrators and property owners manage people once they
are on the gateway: list them (`ListGatewayMembers`), ask one to become a property owner or an
administrator (`RequestPromotion`, never by invite) or take that away at once (`SetMemberRole`),
remove one from every space at once (`RemoveFromGateway`) and move a technician's end date
(`SetAccessUntil`). An end date only ever takes away a technician's role and service
memberships. `SetOwnerOrganisation` is superseded and refused: the owner's name comes with the
vouched administrators (below). Staff — technicians, property
owners and administrators — are listed by name and verified email (`AppTokenClaims.email`);
each residency as an entry of its own under a residency id the gateway mints for it, with
its home and since when (`MemberSpace.since`), never by name and never tied to the person's
user id, so becoming or stopping being staff ties no name to a home. A residency id may
stand for the member in `RemoveUserFromSpace` and `RemoveFromGateway`, never in
`SetMemberRole`: a resident becomes staff only by redeeming a Technician invite themselves. A resident's
`PrivacyDisclosure` names the people counted under each role, by the name they gave
(`AppTokenClaims.name`), without saying where anyone lives; a technician asking gets the
kinds of party alone. The residents of a home see the people they live with by name too
(`SpaceMember.name`), and no one else sees a resident's name; owners and administrators see
staff there by name. The roles a session holds come
with its snapshot and every `LivePermissionUpdate` (`SessionRoles`), so a promotion or
demotion reaches an open app at once.

## Organisations

A gateway's owner of record is an organisation the api-server keeps, with one or more
administrators; the gateway never decides who they are. Each of them gets `ROLE_GATEWAY_ADMIN`
in their app token, and the api-server tells the gateway the whole set on its signaling stream
(`signaling/v1` `VouchedAdministrators`): a snapshot when the stream opens and again on every
change, versioned so a lost, repeated or late set is harmless, and kept across restarts. The set
grants nothing alone — administration still needs the token — but it lists every one of them in
Members (`MemberDetail.vouched_admin`; `registering_admin` repeats it for older readers), gives
the disclosure the organisation's name, and ends the administration of open sessions of anyone it
drops, at once. The set may be empty, when the organisation's last administrator is erased; the
gateway then keeps everything but the vouched administrators until a new one is added.

**Transfers.** An administrator of the owning organisation offers the gateway to another, whose
administrator accepts. The gateway then gets a `TransferOutcome`: the new set, and for each
outgoing staff member — the sending organisation's administrators and anyone holding a promoted
admin or property-owner role — leave (the default) or stay as a technician with an optional end.
Leaving takes staff roles and service memberships, never a residency. Outcomes are queued while
the gateway is offline, applied once by `transfer_id`, and acknowledged.

**Promotion requests.** Becoming a property owner or an administrator on a gateway is a request
the person accepts or declines in their own session (`RequestPromotion`, `AnswerPromotion`),
pending at most 7 days and listed only to them and to whoever asked (`ListPromotionRequests`,
pushed as `PromotionRequests`). Taking a role away stays immediate.

**Delete, revoke and the ownership epoch.** Every owner record has an opaque ownership epoch,
new only at the first registration after the gateway was deleted. The gateway learns it from
`RegistrationComplete` and from `GatewayStreamOpened`, the api-server's first message on its
stream, and wipes people and history when it changes or when a connected gateway is told
`GatewayDeleted` — keeping the building's setup (spaces, devices, filing, links, connectors),
always renaming every space generically ("Apartment 1") in the same step, and reporting an empty
member snapshot. A delete may ask
for a factory reset instead (`WipeScope`); a gateway that cannot do one says so in `GatewayWiped`.
A revoke is not a delete: it keeps the owner and wipes nothing.

## Residents and service: what a home discloses

Reach says which spaces a user gets to; it does not say what they learn there. In a
**home** — an apartment and the rooms in it — that depends on how they stand to it, held
per membership as a `MembershipRelation` (`access/v1/roles.proto`) and set by
`AssignUserToSpace.relation`, which is required:

| How the user reaches the home | Building devices filed there | Devices a resident owns |
|---|---|---|
| `RESIDENT` on the apartment | everything, from when they moved in; operate them | if filed in their home |
| `SERVICE` on the apartment, a room, or a building or floor above; or as the administrator | a `ServiceStatus` each, of the part they reach; operate none | nothing |
| `RESIDENT` on a building or floor above | nothing: the home is out of reach | nothing |

`RESIDENT` is refused on rooms. Where several apply, the first row that matches wins.
Outside homes the relation changes nothing, except for devices a resident owns.

How it shows on the wire:

- A service view's `DeviceAcl` says `relation = SERVICE` and holds no action. Its `Device`
  carries a description and no values, and no reading or event of it is sent; its
  `ServiceStatus` (`webrtc/v1/device_state.proto`) is all it gets: reachable, battery, radio
  quality and faults, evaluated by the gateway each quarter hour. Every recipient gets a
  `ServiceStatus` for every device it sees — from the next quarter hour for one newly seen —
  so an app reads problems from one place.
- Withheld state is marked, not left looking empty: `RoomClimate.state_withheld`,
  `DeviceLink.details_withheld`, `Space.members_withheld`. Times from before a resident's
  residency are simply unset. A mode on a home goes to its residents only.
- Setting a target, switching a mode, locking device controls and changing a link in a home
  are its residents' alone; anyone else is refused `NOT_ENTITLED` — save that the property
  owner or administrator may switch a mode off: it ends one that is on while the home has
  no resident and whose setter is not a resident, and is otherwise accepted and does
  nothing, so the answer says nothing of who lives there.
  Service is refused `GetRoomHistory` on a room in a home; service that reaches the apartment itself gets
  `GetApartmentClimateSummary` instead: means over whole, closed periods of the disclosed
  length in the building's time zone, of the measured temperature and of the target
  somebody asked for, with how much of the period they rest on.
- Service sees a home's setup as it changes — its rooms, what is filed in it, its links,
  names and descriptions, its members where they are shown — and loses what it no longer
  reaches at once. What is withheld stays withheld; nothing else of the setup is held back,
  though a newly seen device's `ServiceStatus` still comes from the next quarter hour.
- When a user's view of a home changes, `LivePermissionUpdate.reset_spaces` tells the app
  to drop what it held of it and read it again.
- Changing who belongs to a home, or what is filed in it, is guarded by the gateway. Every
  change to a home's members shows in `Space.members`, which its residents see.
- `GetPrivacyDisclosure` tells a resident who can see what in their home, per kind of party
  and by name.

## Events, and how they differ from property updates

`PropertyUpdate` says what a device **is**; `DeviceEvent` says what **happened** to it —
latest-wins state versus an ordered log. Matter models both because neither substitutes for
the other, and so does this schema. `device_event.proto` explains when to reach for which.

A recipient is sent only the events its grant names, so a skip in `event_number` is not a
gap. On the app leg the gateway fills `previous_event_number`, the previous event *this
user* was due within their grant, whether or not a session was open, and `follows_loss`, set
when it missed events itself. An app first drops an event numbered at or below the last it
holds for that device under the same `numbering_id` — a resend. A gap is then
`previous_event_number` set and above the last number the app received for that device under
the same `numbering_id`, or `follows_loss` on an event above it or when it holds none.
Otherwise — unset, or no number held under that numbering — continuity is unknown.

## Property or attribute?

The same datum, named from two sides, and both names are load-bearing:

- **Attribute** is Matter's word, used wherever the schema names a spec identity —
  `PropertyUpdate.attribute_name`, the `(matter_attribute)` annotation, `AttributeRef` in the
  ACL. It is the authoritative spelling, owned by the Matter specification.
- **Properties** is this schema's typed container — `ThermostatProperties`,
  `Endpoint.matter_properties`. A *field* of a Properties message **is** a Matter attribute;
  the annotations on it are what say which one.

So "grant the resident this attribute" and "the thermostat's properties" describe the same
values at different granularity. Vendor parameters work identically one namespace over:
`(vendor_attribute)` names them, `Endpoint.vendor_properties` holds them.

## Matter annotations

`proto/kusinta/iot/device/v1/matter_options.proto` defines the Matter annotations, and
`proto/kusinta/iot/vendor/v1/vendor_options.proto` the vendor ones. They live in separate packages
because vendor extension files import the vendor options while `device/v1` imports the extension
files — together they would form a package import cycle.

| Option | Applies to | Meaning |
|---|---|---|
| `(matter_cluster_id)` | properties field | Matter cluster ID, e.g. `0x0201` |
| `(matter_attribute)` | properties field | Matter attribute name, e.g. `"PIROccupiedToUnoccupiedDelay"` |
| `(matter_attribute_id)` | properties field | Matter attribute ID, e.g. `0x0012` — **what resolution matches on** |
| `(matter_attribute_capabilities)` | properties field | What the spec says the attribute supports: `READ = 1`, `WRITE = 2`, `REPORT = 4` |
| `(matter_device_type)` | properties message | Matter device type IDs modelled, repeated |
| `(matter_command_cluster)` | command params message | The Matter cluster the command belongs to |
| `(matter_command_ids)` | command params message | Which command IDs the message can express, repeated |
| `(vendor_attribute)` | vendor field | Vendor parameter in the vendor's own spelling, e.g. `"VALVE_STATE"` |
| `(vendor_attribute_capabilities)` | vendor field | Same bitmask, from the upstream system's own answer about its parameter |
| `(vendor_extension)` | vendor message | Stable key selecting the extension, e.g. `"homematic.thermostat"` |

A `PropertyUpdate` resolves in three steps, all read from the descriptor:

1. **Endpoint** — the `Device.endpoints` entry whose `endpoint_id` matches. Required; an
   unaddressed update is a miss, never defaulted to the primary endpoint.
2. **Message** — Matter branch (no `vendor_extension` set): the `Endpoint.matter_properties` case whose
   message declares `(matter_device_type) == Endpoint.matter_device_type_id`. Vendor branch: the
   `Endpoint` field — a `vendor_properties` case, or `radio_link` — whose message declares the
   named `(vendor_extension)`.
3. **Field** — Matter branch: exact match on `(matter_cluster_id, matter_attribute_id)` against
   `(cluster_id, attribute_id)`. Vendor branch: exact match on `(vendor_attribute)` against
   `attribute_name`; no cluster is involved.

**Failing step 2 or 3 on the Matter branch is not a miss.** It means the schema does not model
this device type, or models it without this attribute — both legitimate. The value is stored
in the endpoint's `ClusterState` for that cluster instead. A miss now means only an unknown
endpoint, or a vendor reference that resolves to nothing.

Addressing is numeric because the generic carrier must reach attributes of clusters this
schema does not model, and a vendor-defined cluster has no specification name.
`attribute_name` is carried for logs and for rendering, and is what the *vendor* branch
matches on — there is no numeric ID for a vendor parameter.

Both branches are the same shape — pick a message by a message option, then one field by a
field option. Nothing nests and nothing is searched recursively. Cluster IDs are `uint32` on
the wire, matching the `(matter_cluster_id)` annotation, so no parsing stands between an update
and the comparison.

Steps 2 and 3 are fixed by the schema, not by the update. Build both maps **once at startup**
and resolve with lookups; walking the descriptor per update is ~30 option reads on the
highest-volume message here.

Proto field names are *not* derived from attribute names — `covering_type` carries the bare `Type`
attribute, and no case transformation reaches `PIROccupiedToUnoccupiedDelay` — so name-based
matching is wrong, not merely fragile. A device type the schema does not model leaves that
endpoint's oneof unset and the endpoint intact; it is not an error.

`property_update.proto` states the rule normatively, including what to do with an update that
resolves to nothing (log and count — never drop silently). Reading options at runtime:
`getOption(field, matter_attribute)` in JS, `field.GetOptions().Extensions[matter_attribute]` in
Python, and in Dart by parsing the generated `*Descriptor` bytes from `*.pbjson.dart` with the
`Matter_options` extension registry (the `$json` maps drop custom options; the binary descriptors
keep them).

**When adding a properties or vendor message or field, annotate it.** Nothing in `buf lint` enforces this;
the completeness tests do — `matter_options.test.js` / `test_matter_options.py` for the Matter
annotations, `test_endpoint.py` for the vendor ones, `test_capabilities.py` for the capability
masks on both. All of them derive their message lists from the `Endpoint` oneofs, so a new
message is swept automatically.

## Three questions the schema keeps apart

"Can this be written?" has three different answers, and conflating any two of them produces a
UI that offers a control the device will reject, or hides one the user is entitled to.

| Question | Where it lives | Nature |
|---|---|---|
| What is this attribute *capable* of? | `(matter_attribute_capabilities)`, `(vendor_attribute_capabilities)` | Compile-time, from the spec (or the vendor's own parameter description). Same for every device. |
| Does *this device* have it? | `ClusterState.attribute_ids` (Matter's `AttributeList`, `0xFFFB`), `Endpoint.vendor_attribute_names` | Runtime, per endpoint, sent at announcement. Model-varying. |
| May *this user* do it? | `access/v1/acl.proto` — `PermissionAction`, `DeviceAcl.allowed_actions` | Per user, per device. Orthogonal to both. |

The first two together are what an app needs to decide whether to draw a control, draw a
value, or draw nothing. Presence alone cannot: an absent field means "never reported", which
is indistinguishable from "this device has no such hardware" — and for a parameter like
`SABOTAGE`, "no tamper detected" and "cannot detect tamper" must not render the same. Naming
the attribute in the implemented list with no value in the properties message says
*implemented, not yet reported*; omitting it says *the device does not have it*. An empty list
is "not stated", never "implements nothing".

## What a write leaves behind

A fourth question sits beside those three: once written, how long does a value stay? A
producer states it per attribute in an `AttributeBehaviour`. For a cluster attribute it goes
in `ClusterState.attribute_behaviours`, per endpoint. For a vendor parameter it goes in
`Endpoint.vendor_attribute_behaviours`, keyed by vendor name. The `write` oneof is one of:

- **`sticky`**: the device holds the value until something writes it again, through the
  writer's absence and a lost network.
- **`leased`**: the device itself returns the attribute to `lapse_value` when the write's
  lease runs out, whether or not anything is still talking to it.
  - The lease is the device's own timer or link watchdog. A value that lapses only because
    its writer keeps re-sending is sticky to anyone who must plan for the writer failing.
  - A leased write carries its length in `AttributeWriteRequest.lease_seconds`, within the
    stated bounds. A command that sets a leased attribute (On and Off set OnOff) carries it
    in `DeviceCommand.lease_seconds`.
  - A lease with no `lapse_value` is read as a write kind not stated.
  - Writing the `lapse_value` itself needs no lease and ends any lease running; that is
    how a writer ends a lease early. A report of the lapse value after a lease runs out is
    the lease ending, not a person's change.
  - Where the device fixes the lease length itself (a configured boost time), the producer
    states it as both bounds.
  - The producer refuses a mismatch as `INVALID_COMMAND`: no lease on a leased attribute, a
    lease on any other attribute, or a lease of zero or out of bounds. Writers send leases
    before producers state attributes as leased.
  - Only the gateway sets a lease. It refuses a lease from an app (`INVALID_COMMAND`), and
    an app's write or command to a leased attribute (`HELD_BY_GATEWAY`): a person changes
    such an output through the room's target and comfort band.
  - A device whose timer returns the output to whatever it held before is leased only if
    its producer keeps that earlier value fixed; otherwise it is stated sticky.

`lapse_value` is what a site falls back to whenever its writer is gone. `power_on_value`
says what the attribute takes when power returns, but only where the cluster has no startup
attribute of its own (such as `StartUpOnOff`) to say it.

How often a device can take a write without dropping one is a device-wide budget, because
two attributes still share one radio. It goes in `Device.min_write_interval_seconds`, which
is a lower bound: a shared radio gateway, hub or vendor account may need writes spaced
further apart. `Device.max_write_delay_seconds` says how long a write can take to arrive (a
device that listens only after its own report), and a writer renews a lease at least that
long before it runs out.

`read_latency` answers the matching question for reads. `REAL_TIME` means a reported value
reaches the producer within minutes. `DELAYED` means it arrives late enough that acting on
it as current would be wrong, such as values a vendor's service hands on in batches.

Not stated is read as the worst case:
- A write of unstated kind is held as if sticky.
- A reading of unstated latency is never treated as real-time.
- A consumer that drives outputs while it may go quiet refuses one whose behaviour is not
  stated. This is the opposite default to `attribute_ids` or `known_links`, where not stated
  only means not known. The heating records are one: they bind only outputs stated leased.

## Field presence in properties

Every field in `properties.proto` and in the vendor extension messages is `optional` — explicit
presence.
These messages are assembled incrementally from a `PropertyUpdate` stream, and Matter gives zero
a meaning nearly everywhere: `SystemMode` `Off=0`, `LockState` `NotFullyLocked=0`, `Type`
`Rollershade=0`, a dimmer at level `0`, `0.00 °C`, `0 W`. `StateValue` is the sharpest — `false`
means contact open, which is the alarm.

- **absent** — the device has never reported this attribute
- **present** — a reading, including zero

Check presence (`HasField` / `hasX()` / `!== undefined`), never treat zero as "no data", and never
populate a field to mean "default" — leave it absent. New fields go in as `optional`; the presence
tests in `gen/python/tests/test_presence.py` and `gen/js/src/__tests__/presence.test.js` enforce it.

`DeviceDescriptor` is deliberately excluded: it is set once at announcement, not stream-assembled.

## Consuming the packages

| Language | Package | README |
|---|---|---|
| JavaScript / TypeScript | `@kusinta/iot-schema` | [gen/js/README.md](gen/js/README.md) |
| Python | `kusinta-iot-schema` | [gen/python/README.md](gen/python/README.md) |
| Dart | `kusinta_iot_schema` | [gen/dart/README.md](gen/dart/README.md) |

## Regenerating code

Requires: [`buf` CLI](https://buf.build/docs/installation) (remote plugins — no local protoc needed).

```bash
buf generate
```

## Checks

`./check.sh` runs everything Jenkins runs, in the same order, from the repo root — and
regenerates first, because the suites read the generated trees and not the protos. Editing
a `.proto` and running the tests without regenerating tests the old schema, and passes.

```bash
./check.sh            # everything
./check.sh proto      # buf lint + format + version + the last release
./check.sh js         # vitest
./check.sh python     # pytest
./check.sh dart       # dart analyze
```

A failing suite does not stop the run; failures are listed at the end. `check.sh` and
Jenkins both run the `buf` that `./buf.sh` pins, so it needs no local install. Generation
that changes a file under `gen/` fails: the Dart package is read from the git tag, so what
is committed is what a consumer gets.

The individual commands, if you want one directly:

```bash
cd gen/js     && npm test
cd gen/python && python3 -m venv .venv && .venv/bin/pip install -e ".[dev]" \
              && .venv/bin/python -m pytest tests -q
cd gen/dart   && dart pub get && dart analyze --no-fatal-warnings
```

The Python suite imports the generated `kusinta` package, so the editable install is what
puts it on the path — `pytest` alone will not find it. Dart has no test suite; `analyze` is
the check, and it is what catches an ambiguous export across the leg barrels, which `buf`
and the other two suites cannot see.

## Linting and what is held to the releases

```bash
./buf.sh lint
./release-checks.sh version    # the manifests agree; a changed package has a new version
./release-checks.sh compare    # nothing of the newest release is broken or lost
```

Both release checks run on every branch and on `main`, before a release is tagged.

- **version**: where the tag for the manifests' version exists, `proto/`, the generated code
  and the manifests must equal what it holds. Tests, documents and development dependencies
  need no new version. A version with no tag must be newer than every release.
- **compare**: `buf breaking` against the newest release tag; no annotation of a published
  name changed or removed, which `buf breaking` does not look at; no export of the npm
  package removed or pointed elsewhere.

Before generating, `./release-checks.sh clear` removes what generation writes: `buf`
removes nothing, so the code of a deleted proto would otherwise stay committed.

`compare` needs the release tags (`git fetch --tags`) and `gen/python/.venv`.

## Proto rules

- **never reuse a field number** after removal. Reserve removed numbers with a
`reserved` statement.

```protobuf
// HmThermostatProps, after LEVEL moved to ThermostatProperties.pi_heating_demand
reserved 6;
reserved "level";
```

## Versioning

Use `set-version.sh` to bump the version — it updates all three package manifests in one step:

```bash
./set-version.sh 0.2.0
```

Jenkins verifies all three manifests match before tagging and publishing to npm. Consumers install by version:

```bash
npm install @kusinta/iot-schema@<version>
```

When adding a new proto package, add an `exports` entry to `gen/js/package.json`.
