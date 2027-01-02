// This is a generated file - do not edit.
//
// Generated from kusinta/iot/heating/v1/heating.proto.

// @dart = 3.3

// ignore_for_file: annotate_overrides, camel_case_types, comment_references
// ignore_for_file: constant_identifier_names
// ignore_for_file: curly_braces_in_flow_control_structures
// ignore_for_file: deprecated_member_use_from_same_package, library_prefixes
// ignore_for_file: non_constant_identifier_names

import 'dart:core' as $core;

import 'package:protobuf/protobuf.dart' as $pb;

class HeatSourceKind extends $pb.ProtobufEnum {
  static const HeatSourceKind HEAT_SOURCE_KIND_UNSPECIFIED =
      HeatSourceKind._(0, _omitEnumNames ? '' : 'HEAT_SOURCE_KIND_UNSPECIFIED');
  static const HeatSourceKind HEAT_SOURCE_KIND_EXHAUST_AIR_HEAT_PUMP =
      HeatSourceKind._(
          1, _omitEnumNames ? '' : 'HEAT_SOURCE_KIND_EXHAUST_AIR_HEAT_PUMP');
  static const HeatSourceKind HEAT_SOURCE_KIND_GROUND_SOURCE_HEAT_PUMP =
      HeatSourceKind._(
          2, _omitEnumNames ? '' : 'HEAT_SOURCE_KIND_GROUND_SOURCE_HEAT_PUMP');
  static const HeatSourceKind HEAT_SOURCE_KIND_AIR_WATER_HEAT_PUMP =
      HeatSourceKind._(
          3, _omitEnumNames ? '' : 'HEAT_SOURCE_KIND_AIR_WATER_HEAT_PUMP');
  static const HeatSourceKind HEAT_SOURCE_KIND_DISTRICT_HEATING =
      HeatSourceKind._(
          4, _omitEnumNames ? '' : 'HEAT_SOURCE_KIND_DISTRICT_HEATING');
  static const HeatSourceKind HEAT_SOURCE_KIND_ELECTRIC_BOILER =
      HeatSourceKind._(
          5, _omitEnumNames ? '' : 'HEAT_SOURCE_KIND_ELECTRIC_BOILER');
  static const HeatSourceKind HEAT_SOURCE_KIND_FUEL_BOILER =
      HeatSourceKind._(6, _omitEnumNames ? '' : 'HEAT_SOURCE_KIND_FUEL_BOILER');

  static const $core.List<HeatSourceKind> values = <HeatSourceKind>[
    HEAT_SOURCE_KIND_UNSPECIFIED,
    HEAT_SOURCE_KIND_EXHAUST_AIR_HEAT_PUMP,
    HEAT_SOURCE_KIND_GROUND_SOURCE_HEAT_PUMP,
    HEAT_SOURCE_KIND_AIR_WATER_HEAT_PUMP,
    HEAT_SOURCE_KIND_DISTRICT_HEATING,
    HEAT_SOURCE_KIND_ELECTRIC_BOILER,
    HEAT_SOURCE_KIND_FUEL_BOILER,
  ];

  static final $core.List<HeatSourceKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 6);
  static HeatSourceKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatSourceKind._(super.value, super.name);
}

/// Whether a circuit is fed through a mixing valve, as its installer states it.
///
/// SUPPLY. What heats a circuit's radiators or slab is the water entering it. Where a circuit is
/// UNMIXED, fed straight from its heat source, that is the heat source's own measured supply,
/// less a little pipe loss (not the supply it aims for, and not while it heats hot water, when its
/// flow goes to the tank), and the gateway may use the heat source's reading for it. Where it is
/// MIXED, or a floor circuit's mixing is not stated (CIRCUIT_MIXING_UNSPECIFIED), the water is
/// cooler than the heat source makes and only a supply probe
/// after the mixer says what it is: without one, a model of what the circuit heats cannot be
/// fitted on its heated quarters. A return probe is never required: without one a circuit is
/// modelled on its rooms alone.
class CircuitMixing extends $pb.ProtobufEnum {
  /// Not stated. Read for the supply as the usual case for the circuit's kind: a floor circuit as
  /// MIXED (the heat source's reading is not used), a radiator circuit as UNMIXED (it is). An
  /// installer's answer always wins.
  static const CircuitMixing CIRCUIT_MIXING_UNSPECIFIED =
      CircuitMixing._(0, _omitEnumNames ? '' : 'CIRCUIT_MIXING_UNSPECIFIED');

  /// A mixing (shunt) valve blends return water into the circuit's supply.
  static const CircuitMixing CIRCUIT_MIXING_MIXED =
      CircuitMixing._(1, _omitEnumNames ? '' : 'CIRCUIT_MIXING_MIXED');

  /// No mixing valve: the circuit takes the heat source's supply as it is.
  static const CircuitMixing CIRCUIT_MIXING_UNMIXED =
      CircuitMixing._(2, _omitEnumNames ? '' : 'CIRCUIT_MIXING_UNMIXED');

  static const $core.List<CircuitMixing> values = <CircuitMixing>[
    CIRCUIT_MIXING_UNSPECIFIED,
    CIRCUIT_MIXING_MIXED,
    CIRCUIT_MIXING_UNMIXED,
  ];

  static final $core.List<CircuitMixing?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static CircuitMixing? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const CircuitMixing._(super.value, super.name);
}

/// A price rule (PRICE RULES). A closed list that grows only by a release of this schema: a
/// client words a rule it does not know as a price rule, unnamed, and offers no switch for it.
class PriceRule extends $pb.ProtobufEnum {
  /// Not stated, or a rule this client's schema does not know. Refused in a request.
  static const PriceRule PRICE_RULE_UNSPECIFIED =
      PriceRule._(0, _omitEnumNames ? '' : 'PRICE_RULE_UNSPECIFIED');

  /// Blocks the add-on heater (HeatPumpControl.add_on_heater_block) in the day's dearest quarter
  /// hours, the compressor running on: each block within "plant.max_block_minutes"
  /// (commissioning.v1), and ended early where a room it heats falls below its comfort band or,
  /// where the plant reports it, its hot water runs low. A blocking rule. On a plant with a
  /// hot-water tank — one that binds hot_water_block, or whose heat source reports its tank
  /// (device.v1.HeatSourceReadings: a hot-water temperature, or its periodic increase), or that is
  /// answered to heat the hot water (commissioning.v1 "hot_water.heated_by_heat_source") — it keeps
  /// clear of the heat source's periodic increase as PRICE_RULE_HOT_WATER does, since the add-on
  /// heater may be what lifts the tank to the step's temperature: no block starts in a quarter
  /// hour of a scheduled step, and one that would run into it is planned to end at its start
  /// (HEAT_BLOCK_END_PLANNED). On such a plant, LIVE, it drives nothing while the periodic
  /// increase is not known, as PRICE_RULE_HOT_WATER says. So it does where it is not known whether
  /// the plant has a hot-water tank (none reported or bound, and the question unanswered or answered
  /// "Don't know"): a block could then run across a periodic increase nobody knows of. In SHADOW the
  /// rule is scored there as on a plant without a tank.
  ///
  /// It holds nothing while the heat source may need its add-on, the compressor unable to run or
  /// not known to: from an alarm of the heat source (save one the gateway knows for its make to be
  /// information only) until 2 hours after the quarter hour the alarm was last active in, and while the
  /// compressor's state is not known. Each quarter hour is judged as it begins, by the heat
  /// source's state in the quarter hours before it; LIVE also ends a block under way within
  /// seconds of the heat source reporting an alarm active. A block so ended ends
  /// HEAT_BLOCK_END_INTERRUPTED. A heat source that reports no
  /// compressor state is never blocked; one that reports no alarm is released by none.
  static const PriceRule PRICE_RULE_ADD_ON_HEATER_BLOCK =
      PriceRule._(1, _omitEnumNames ? '' : 'PRICE_RULE_ADD_ON_HEATER_BLOCK');

  /// Heats the plant's floor zones (FloorZone) ahead in cheap quarter hours, within the top of
  /// their rooms' comfort band, and holds them off in dear ones, within its bottom. Holds no input
  /// of the plant: not a blocking rule.
  static const PriceRule PRICE_RULE_FLOOR_PRE_HEAT =
      PriceRule._(2, _omitEnumNames ? '' : 'PRICE_RULE_FLOOR_PRE_HEAT');

  /// Makes the heat source's hot water on a schedule (HOT-WATER SCHEDULE), its two levers each
  /// switched by a commissioning.v1 key: the add-on heater held off through the tank's charges
  /// (HeatPumpControl.add_on_heater_block, "hot_water.rule_add_on_hold"), so that the compressor
  /// makes their heat, and up to "hot_water.max_windows_per_day" charge windows a day in the day's
  /// cheapest quarter hours, the hot water held outside them (hot_water_block,
  /// "hot_water.rule_windows"). A blocking rule, whose inputs are hot_water_block and
  /// add_on_heater_block; SHADOW models them whether or not they are bound. Each hold of the hot
  /// water, and each of the add-on through a charge, is within "plant.max_block_minutes", the hot
  /// water's within the rules of a block that stops the compressor (commissioning.v1, BLOCKS ON A
  /// COMPRESSOR), ended early where the tank's top falls to "hot_water.block_floor_centidegrees"
  /// (HEAT_BLOCK_END_HOT_WATER_LOW) or is not heard (HEAT_BLOCK_END_INTERRUPTED), and never across
  /// the heat source's periodic increase, whose quarter hours and the hour before them are released
  /// with the add-on not held. It holds nothing where the plant does not report its tank's top, or
  /// that report is not heard: without it the floor cannot be kept. LIVE, it drives nothing while
  /// the periodic increase is not known, since it could not keep clear of a step it does not know
  /// the time of. The periodic increase is known where "hot_water.periodic_increase" is false, or
  /// true with its interval and its start known: each read from the heat source where its readings
  /// report it (device.v1.HeatSourceReadings, periodic_increase_*), the reading standing over an
  /// answer, and otherwise answered with a value (commissioning.v1). False, whether reported or
  /// answered, is an answer: no periodic increase to keep clear of. While it is not known whether
  /// the plant has a hot-water tank, it is not known either, whatever is answered of it. It is put
  /// LIVE only while "hot_water.block_floor_centidegrees" is answered; SHADOW runs on the gateway's
  /// value for an unanswered floor, and says so (HotWaterScheduleScore.floor_answered).
  ///
  /// The add-on heater block is shared with PRICE_RULE_ADD_ON_HEATER_BLOCK: it is held while either
  /// rule, LIVE and not held off, holds it, and goes back to rest only once neither does. The add-on
  /// hold is released at once, for both holds, by an alarm of the heat source (save one
  /// the gateway knows for its make to be information only), and stays
  /// released until 2 hours after the quarter hour the alarm was last active in; it is not held where the compressor's state is
  /// not known, judged as each quarter hour begins, by the quarter hour before it, as
  /// PRICE_RULE_ADD_ON_HEATER_BLOCK judges it. Either releases the input whichever rule holds
  /// it, PRICE_RULE_ADD_ON_HEATER_BLOCK included, so that the add-on heats while the compressor may not; and, on a heat pump that takes its heat from the exhaust air, it is lifted as the
  /// exhaust air nears the temperature at which the heat source blocks its compressor. LIVE holds
  /// no add-on on such a heat pump while its exhaust air is not read; SHADOW scores the hold and
  /// counts those quarter hours (HotWaterScheduleScore.add_on_hold_unguarded_quarters).
  ///
  /// Where the payer's price for the plant's energy is fixed or a monthly average, so that moving
  /// use saves the payer nothing on energy, no windows are planned: the rule is "compressor first" alone, and SHADOW
  /// scores the windows at spot beside its saving, never in it
  /// (HotWaterScheduleScore.windows_scored_at_spot). Besides, where the plant binds
  /// sg_ready_boost, "plant.boost_compressor_only" is true and "plant.boost_uses_add_on" is false
  /// (commissioning.v1), it may start a charge in one of its windows through that input, only
  /// while that input too may be driven (PRICE_RULE_MODE_LIVE): never otherwise, since a boost
  /// that brings in the add-on or immersion heater buys its heat at the dearest rate. A household
  /// releases both holds for a while by HOT WATER NOW: a release of this rule alone
  /// (webrtc.v1.ReleaseHeatBlock.rule).
  static const PriceRule PRICE_RULE_HOT_WATER =
      PriceRule._(3, _omitEnumNames ? '' : 'PRICE_RULE_HOT_WATER');

  /// Holds each of the plant's floor zones (FloorZone) on for a share of a fixed cycle, the share
  /// set from its control room's error against its target, instead of on until the room reaches
  /// its target and off until it falls back. Not steered by price, and saves nothing by price: its
  /// shadow days are counts only (ShadowDay.counts_only), judged by how near their targets the
  /// rooms were held and how often the zones started (ShadowDay.floor_control,
  /// floor_control_as_run). Zones whose control room is one hold one share. The cycle, the share
  /// and how it follows the error are the gateway's. Where a zone's control room is not heard it
  /// runs a cautious fixed share (climate.v1.CLIMATE_EXPLANATION_KIND_NO_READING), and where no
  /// share is yet known for it, its output is left at its rest value as bound (ContactBinding):
  /// the contact closed and the zone heating, capped only by its circuit's supply limiter, as when
  /// the gateway is gone — never held off. A window open in the control room holds the
  /// zone off, and a price rule that drives the zone (PRICE_RULE_FLOOR_PRE_HEAT, LIVE) decides it
  /// over the share while it does. Holds no input of the plant: not a blocking rule.
  ///
  /// It is the gateway's floor control: run for every plant in a home that has a floor zone on
  /// one of its floor circuits, whatever its source (heating.v1.HeatSourceKind) and whether or
  /// not the gateway steers the heat source, and started LIVE (PRICE RULES, WHO SWITCHES THEM).
  /// A zone's share is held from its first day: before the zone's own running says what share
  /// holds its room, the gateway starts from an estimate for the floor's construction
  /// (commissioning.v1 "floor.construction"), and the error closes the rest. A control room that
  /// runs too cold or too warm under the share for longer than the gateway lets it try puts its
  /// zones under on/off control, the backup, until it is back near its target
  /// (climate.v1.CLIMATE_EXPLANATION_KIND_COMFORT_FALLBACK_COLD, COMFORT_FALLBACK_WARM).
  static const PriceRule PRICE_RULE_FLOOR_TIME_SHARE =
      PriceRule._(4, _omitEnumNames ? '' : 'PRICE_RULE_FLOOR_TIME_SHARE');

  static const $core.List<PriceRule> values = <PriceRule>[
    PRICE_RULE_UNSPECIFIED,
    PRICE_RULE_ADD_ON_HEATER_BLOCK,
    PRICE_RULE_FLOOR_PRE_HEAT,
    PRICE_RULE_HOT_WATER,
    PRICE_RULE_FLOOR_TIME_SHARE,
  ];

  static final $core.List<PriceRule?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static PriceRule? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PriceRule._(super.value, super.name);
}

/// How a price rule runs on a plant.
class PriceRuleMode extends $pb.ProtobufEnum {
  /// Not stated, or a mode this client's schema does not know: read as OFF. Refused in a
  /// request.
  static const PriceRuleMode PRICE_RULE_MODE_UNSPECIFIED =
      PriceRuleMode._(0, _omitEnumNames ? '' : 'PRICE_RULE_MODE_UNSPECIFIED');

  /// The rule decides nothing and drives nothing. A plant's rules start OFF, save as the rollout
  /// note under PRICE RULES (WHO SWITCHES THEM) says.
  static const PriceRuleMode PRICE_RULE_MODE_OFF =
      PriceRuleMode._(1, _omitEnumNames ? '' : 'PRICE_RULE_MODE_OFF');

  /// The rule decides as LIVE would and records what it decided (HeatBlock, ShadowSummary), but
  /// drives nothing, so that its saving, and any comfort it would have cost, can be judged before
  /// it goes live (commissioning.v1 READINESS). Needs no input bound, and no hold applies to it.
  static const PriceRuleMode PRICE_RULE_MODE_SHADOW =
      PriceRuleMode._(2, _omitEnumNames ? '' : 'PRICE_RULE_MODE_SHADOW');

  /// The rule decides and drives. It drives only while the gateway may drive the input it steers:
  /// bound, under a current pass of its commissioning test, the plant's feature not blocked
  /// (commissioning.v1 FEATURE_PLANT), "plant.max_block_minutes" answered for a blocking rule, the
  /// periodic increase known for HOT_WATER and for ADD_ON_HEATER_BLOCK on a plant not known to have
  /// no hot-water tank (PRICE_RULE_HOT_WATER, PRICE_RULE_ADD_ON_HEATER_BLOCK), the heat source's own
  /// price function answered off for a rule steered by price ("plant.own_price_function" false,
  /// commissioning.v1; every rule but PRICE_RULE_FLOOR_TIME_SHARE), no hold running
  /// (HeatBlockRelease), and no output hold on the input nor its rest after one (commissioning.v1
  /// OUTPUT HOLDS). Meanwhile it drives nothing and stays LIVE, and the plant's feature status says
  /// why, or, for the heat source's own price function answered on, the rule's readiness
  /// (commissioning.v1 PriceRuleReadiness.live_holds). A rule is put LIVE only while the input it
  /// steers is bound and holds a current pass of its commissioning test, where it needs the periodic
  /// increase known, while it is, and, steered by price, while the heat source's own price function
  /// is answered off (webrtc.v1.SetPriceRuleMode); one whose pass stops being current, whose
  /// periodic increase stops being known, or whose heat source's own price function stops being
  /// answered off, later stays LIVE and drives nothing until all hold again.
  static const PriceRuleMode PRICE_RULE_MODE_LIVE =
      PriceRuleMode._(3, _omitEnumNames ? '' : 'PRICE_RULE_MODE_LIVE');

  static const $core.List<PriceRuleMode> values = <PriceRuleMode>[
    PRICE_RULE_MODE_UNSPECIFIED,
    PRICE_RULE_MODE_OFF,
    PRICE_RULE_MODE_SHADOW,
    PRICE_RULE_MODE_LIVE,
  ];

  static final $core.List<PriceRuleMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static PriceRuleMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const PriceRuleMode._(super.value, super.name);
}

/// How a heat block ended (HeatBlock.end).
class HeatBlockEnd extends $pb.ProtobufEnum {
  /// Under way, or a cause this client's schema does not know: an app shows that it ended,
  /// without a cause.
  static const HeatBlockEnd HEAT_BLOCK_END_UNSPECIFIED =
      HeatBlockEnd._(0, _omitEnumNames ? '' : 'HEAT_BLOCK_END_UNSPECIFIED');

  /// It ran to the end its rule planned for it.
  static const HeatBlockEnd HEAT_BLOCK_END_PLANNED =
      HeatBlockEnd._(1, _omitEnumNames ? '' : 'HEAT_BLOCK_END_PLANNED');

  /// A room the plant heats fell below its comfort band (climate.v1.ComfortPreference, THE
  /// BAND).
  static const HeatBlockEnd HEAT_BLOCK_END_ROOM_BELOW_BAND =
      HeatBlockEnd._(2, _omitEnumNames ? '' : 'HEAT_BLOCK_END_ROOM_BELOW_BAND');

  /// The plant's hot water ran low, where the plant reports it.
  static const HeatBlockEnd HEAT_BLOCK_END_HOT_WATER_LOW =
      HeatBlockEnd._(3, _omitEnumNames ? '' : 'HEAT_BLOCK_END_HOT_WATER_LOW');

  /// Released by hand (webrtc.v1.ReleaseHeatBlock; HeatBlockRelease).
  static const HeatBlockEnd HEAT_BLOCK_END_RELEASED =
      HeatBlockEnd._(4, _omitEnumNames ? '' : 'HEAT_BLOCK_END_RELEASED');

  /// Its rule's mode changed (PriceRuleChange).
  static const HeatBlockEnd HEAT_BLOCK_END_RULE_SWITCHED =
      HeatBlockEnd._(5, _omitEnumNames ? '' : 'HEAT_BLOCK_END_RULE_SWITCHED');

  /// The gateway stopped holding it for a cause of its own: the input could no longer be driven
  /// (PRICE_RULE_MODE_LIVE), a reading its rule bounds it by was not heard, the heat source was
  /// in alarm or its compressor's state was not known (PRICE_RULE_ADD_ON_HEATER_BLOCK), a
  /// commissioning test took it, or the gateway restarted.
  static const HeatBlockEnd HEAT_BLOCK_END_INTERRUPTED =
      HeatBlockEnd._(6, _omitEnumNames ? '' : 'HEAT_BLOCK_END_INTERRUPTED');

  /// Ended early for a cause not told to the recipient (WHO SEES THEM).
  static const HeatBlockEnd HEAT_BLOCK_END_UNSTATED =
      HeatBlockEnd._(7, _omitEnumNames ? '' : 'HEAT_BLOCK_END_UNSTATED');

  static const $core.List<HeatBlockEnd> values = <HeatBlockEnd>[
    HEAT_BLOCK_END_UNSPECIFIED,
    HEAT_BLOCK_END_PLANNED,
    HEAT_BLOCK_END_ROOM_BELOW_BAND,
    HEAT_BLOCK_END_HOT_WATER_LOW,
    HEAT_BLOCK_END_RELEASED,
    HEAT_BLOCK_END_RULE_SWITCHED,
    HEAT_BLOCK_END_INTERRUPTED,
    HEAT_BLOCK_END_UNSTATED,
  ];

  static final $core.List<HeatBlockEnd?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static HeatBlockEnd? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatBlockEnd._(super.value, super.name);
}

/// What a shadow's money figures include (PRICE BASIS). A basis this client's schema does not know:
/// a client shows the figure without saying what it includes.
class ShadowPriceBasis extends $pb.ProtobufEnum {
  /// Not stated: a day kept before price bases, or from a gateway that predates them. Read as SPOT.
  static const ShadowPriceBasis SHADOW_PRICE_BASIS_UNSPECIFIED =
      ShadowPriceBasis._(
          0, _omitEnumNames ? '' : 'SHADOW_PRICE_BASIS_UNSPECIFIED');

  /// The raw day-ahead spot price (planning.v1.PriceInterval) on every kWh: no VAT, no energy tax,
  /// no adder.
  static const ShadowPriceBasis SHADOW_PRICE_BASIS_SPOT =
      ShadowPriceBasis._(1, _omitEnumNames ? '' : 'SHADOW_PRICE_BASIS_SPOT');

  /// The payer's price, as PRICE BASIS parts it between energy moved and extra energy.
  static const ShadowPriceBasis SHADOW_PRICE_BASIS_PAYER =
      ShadowPriceBasis._(2, _omitEnumNames ? '' : 'SHADOW_PRICE_BASIS_PAYER');

  static const $core.List<ShadowPriceBasis> values = <ShadowPriceBasis>[
    SHADOW_PRICE_BASIS_UNSPECIFIED,
    SHADOW_PRICE_BASIS_SPOT,
    SHADOW_PRICE_BASIS_PAYER,
  ];

  static final $core.List<ShadowPriceBasis?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static ShadowPriceBasis? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ShadowPriceBasis._(super.value, super.name);
}

/// Where the adder in force comes from (ENERGY PRICE ADDER).
class EnergyPriceAdderSource extends $pb.ProtobufEnum {
  /// Not stated: no adder applies (a SPOT day, a payer whose building has no price area).
  static const EnergyPriceAdderSource ENERGY_PRICE_ADDER_SOURCE_UNSPECIFIED =
      EnergyPriceAdderSource._(
          0, _omitEnumNames ? '' : 'ENERGY_PRICE_ADDER_SOURCE_UNSPECIFIED');

  /// The gateway's default for the price area's country. A figure priced with it is approximate.
  static const EnergyPriceAdderSource ENERGY_PRICE_ADDER_SOURCE_DEFAULT =
      EnergyPriceAdderSource._(
          1, _omitEnumNames ? '' : 'ENERGY_PRICE_ADDER_SOURCE_DEFAULT');

  /// The payer's own, set with webrtc.v1.SetEnergyPriceAdder.
  static const EnergyPriceAdderSource ENERGY_PRICE_ADDER_SOURCE_STATED =
      EnergyPriceAdderSource._(
          2, _omitEnumNames ? '' : 'ENERGY_PRICE_ADDER_SOURCE_STATED');

  static const $core.List<EnergyPriceAdderSource> values =
      <EnergyPriceAdderSource>[
    ENERGY_PRICE_ADDER_SOURCE_UNSPECIFIED,
    ENERGY_PRICE_ADDER_SOURCE_DEFAULT,
    ENERGY_PRICE_ADDER_SOURCE_STATED,
  ];

  static final $core.List<EnergyPriceAdderSource?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static EnergyPriceAdderSource? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const EnergyPriceAdderSource._(super.value, super.name);
}

/// The kind of reason a zone limits a heat curve (HeatCurveLimit). A closed list that grows only
/// by a release of this schema.
class HeatCurveLimitReason extends $pb.ProtobufEnum {
  /// Not known, as with too few zones to compare, not given, as to a home told ON MONDAYS, or a
  /// reason this client's schema does not know: a client shows the limit without a reason.
  static const HeatCurveLimitReason HEAT_CURVE_LIMIT_REASON_UNSPECIFIED =
      HeatCurveLimitReason._(
          0, _omitEnumNames ? '' : 'HEAT_CURVE_LIMIT_REASON_UNSPECIFIED');

  /// Only this zone runs high while most others run low: it is short of flow rather than of
  /// supply temperature. It points to balancing the system, not to the curve.
  static const HeatCurveLimitReason HEAT_CURVE_LIMIT_REASON_HYDRAULIC_BALANCE =
      HeatCurveLimitReason._(
          1, _omitEnumNames ? '' : 'HEAT_CURVE_LIMIT_REASON_HYDRAULIC_BALANCE');

  /// Most zones run high: what is heated needs the supply the curve gives.
  static const HeatCurveLimitReason HEAT_CURVE_LIMIT_REASON_DEMAND =
      HeatCurveLimitReason._(
          2, _omitEnumNames ? '' : 'HEAT_CURVE_LIMIT_REASON_DEMAND');

  static const $core.List<HeatCurveLimitReason> values = <HeatCurveLimitReason>[
    HEAT_CURVE_LIMIT_REASON_UNSPECIFIED,
    HEAT_CURVE_LIMIT_REASON_HYDRAULIC_BALANCE,
    HEAT_CURVE_LIMIT_REASON_DEMAND,
  ];

  static final $core.List<HeatCurveLimitReason?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static HeatCurveLimitReason? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveLimitReason._(super.value, super.name);
}

/// The kind of zone that limits a heat curve (HeatCurveLimit.zone_kind). A closed list that grows
/// only by a release of this schema.
class HeatCurveZoneKind extends $pb.ProtobufEnum {
  /// Not known, withheld (HeatCurveLimit.home_withheld), or a kind this client's schema does not
  /// know: a client reads floor_zone_id and floor_zone_ids_together as they stand.
  static const HeatCurveZoneKind HEAT_CURVE_ZONE_KIND_UNSPECIFIED =
      HeatCurveZoneKind._(
          0, _omitEnumNames ? '' : 'HEAT_CURVE_ZONE_KIND_UNSPECIFIED');

  /// A radiator valve, judged by its opening.
  static const HeatCurveZoneKind HEAT_CURVE_ZONE_KIND_RADIATOR =
      HeatCurveZoneKind._(
          1, _omitEnumNames ? '' : 'HEAT_CURVE_ZONE_KIND_RADIATOR');

  /// One floor zone, judged by its steady duty (floor_zone_id).
  static const HeatCurveZoneKind HEAT_CURVE_ZONE_KIND_FLOOR_ZONE =
      HeatCurveZoneKind._(
          2, _omitEnumNames ? '' : 'HEAT_CURVE_ZONE_KIND_FLOOR_ZONE');

  /// Floor zones whose outputs switch together, judged as one by their steady duty
  /// (floor_zone_ids_together).
  static const HeatCurveZoneKind HEAT_CURVE_ZONE_KIND_FLOOR_ZONES_TOGETHER =
      HeatCurveZoneKind._(
          3, _omitEnumNames ? '' : 'HEAT_CURVE_ZONE_KIND_FLOOR_ZONES_TOGETHER');

  static const $core.List<HeatCurveZoneKind> values = <HeatCurveZoneKind>[
    HEAT_CURVE_ZONE_KIND_UNSPECIFIED,
    HEAT_CURVE_ZONE_KIND_RADIATOR,
    HEAT_CURVE_ZONE_KIND_FLOOR_ZONE,
    HEAT_CURVE_ZONE_KIND_FLOOR_ZONES_TOGETHER,
  ];

  static final $core.List<HeatCurveZoneKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static HeatCurveZoneKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveZoneKind._(super.value, super.name);
}

/// A plant's update mode (UPDATES). A closed list that grows only by a release of this schema.
class HeatCurveUpdateMode extends $pb.ProtobufEnum {
  /// Not given, as where figures are withheld; never a setting.
  static const HeatCurveUpdateMode HEAT_CURVE_UPDATE_MODE_UNSPECIFIED =
      HeatCurveUpdateMode._(
          0, _omitEnumNames ? '' : 'HEAT_CURVE_UPDATE_MODE_UNSPECIFIED');

  /// A lower curve is suggested as the firm bands move it, grouped. A plant's setting until set
  /// otherwise.
  static const HeatCurveUpdateMode HEAT_CURVE_UPDATE_MODE_ONGOING =
      HeatCurveUpdateMode._(
          1, _omitEnumNames ? '' : 'HEAT_CURVE_UPDATE_MODE_ONGOING');

  /// A lower curve is suggested once, at the end of each heating season.
  static const HeatCurveUpdateMode HEAT_CURVE_UPDATE_MODE_ONCE_PER_SEASON =
      HeatCurveUpdateMode._(
          2, _omitEnumNames ? '' : 'HEAT_CURVE_UPDATE_MODE_ONCE_PER_SEASON');

  static const $core.List<HeatCurveUpdateMode> values = <HeatCurveUpdateMode>[
    HEAT_CURVE_UPDATE_MODE_UNSPECIFIED,
    HEAT_CURVE_UPDATE_MODE_ONGOING,
    HEAT_CURVE_UPDATE_MODE_ONCE_PER_SEASON,
  ];

  static final $core.List<HeatCurveUpdateMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static HeatCurveUpdateMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveUpdateMode._(super.value, super.name);
}

/// How a heating season was told (HEATING SEASON). A closed list that grows only by a release of
/// this schema.
class HeatingSeasonBasis extends $pb.ProtobufEnum {
  /// A basis this client's schema does not know: a client shows the season without it.
  static const HeatingSeasonBasis HEATING_SEASON_BASIS_UNSPECIFIED =
      HeatingSeasonBasis._(
          0, _omitEnumNames ? '' : 'HEATING_SEASON_BASIS_UNSPECIFIED');

  /// By the days the heat source ran on space heating, from its running totals.
  static const HeatingSeasonBasis HEATING_SEASON_BASIS_SPACE_HEATING =
      HeatingSeasonBasis._(
          1, _omitEnumNames ? '' : 'HEATING_SEASON_BASIS_SPACE_HEATING');

  /// By the heat source's own averaged outdoor temperature against its stop heating limit.
  static const HeatingSeasonBasis HEATING_SEASON_BASIS_OUTDOOR_BELOW_STOP =
      HeatingSeasonBasis._(
          2, _omitEnumNames ? '' : 'HEATING_SEASON_BASIS_OUTDOOR_BELOW_STOP');

  /// The plant was first heard during the season: it counts from then.
  static const HeatingSeasonBasis HEATING_SEASON_BASIS_JOINED =
      HeatingSeasonBasis._(
          3, _omitEnumNames ? '' : 'HEATING_SEASON_BASIS_JOINED');

  static const $core.List<HeatingSeasonBasis> values = <HeatingSeasonBasis>[
    HEATING_SEASON_BASIS_UNSPECIFIED,
    HEATING_SEASON_BASIS_SPACE_HEATING,
    HEATING_SEASON_BASIS_OUTDOOR_BELOW_STOP,
    HEATING_SEASON_BASIS_JOINED,
  ];

  static final $core.List<HeatingSeasonBasis?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static HeatingSeasonBasis? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatingSeasonBasis._(super.value, super.name);
}

/// What a heat source's hot-water charges say of its add-on heat (HOT-WATER ADD-ON). A closed
/// list that grows only by a release of this schema.
class HeatCurveHotWaterAddOnFinding extends $pb.ProtobufEnum {
  /// No finding: the add-on runs in too few of the charges, or nothing explains it. Also a finding
  /// this client's schema does not know: a client then says nothing of it unless asked.
  static const HeatCurveHotWaterAddOnFinding
      HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_UNSPECIFIED =
      HeatCurveHotWaterAddOnFinding._(
          0,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_UNSPECIFIED');

  /// The add-on ran from the start of most charges: the heat source's own settings for its add-on
  /// in hot-water charging decide that, not the mode's stop.
  static const HeatCurveHotWaterAddOnFinding
      HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_JOINS_AT_START =
      HeatCurveHotWaterAddOnFinding._(
          1,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_JOINS_AT_START');

  /// The mode in force stops above where the compressor levelled off by itself: the add-on joined
  /// the charges.
  static const HeatCurveHotWaterAddOnFinding
      HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_STOP_ABOVE_COMPRESSOR =
      HeatCurveHotWaterAddOnFinding._(
          2,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_STOP_ABOVE_COMPRESSOR');

  static const $core.List<HeatCurveHotWaterAddOnFinding> values =
      <HeatCurveHotWaterAddOnFinding>[
    HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_UNSPECIFIED,
    HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_JOINS_AT_START,
    HEAT_CURVE_HOT_WATER_ADD_ON_FINDING_STOP_ABOVE_COMPRESSOR,
  ];

  static final $core.List<HeatCurveHotWaterAddOnFinding?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static HeatCurveHotWaterAddOnFinding? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveHotWaterAddOnFinding._(super.value, super.name);
}

/// A plant's automatic savings setting (AUTOMATIC SAVINGS). A closed list that grows only by a
/// release of this schema.
class HeatCurveAutomaticSavings extends $pb.ProtobufEnum {
  /// Not given, as where figures are withheld; never a setting.
  static const HeatCurveAutomaticSavings
      HEAT_CURVE_AUTOMATIC_SAVINGS_UNSPECIFIED = HeatCurveAutomaticSavings._(
          0, _omitEnumNames ? '' : 'HEAT_CURVE_AUTOMATIC_SAVINGS_UNSPECIFIED');

  /// The gateway applies what lowers the curve, where the heat source takes a write of it
  /// (AUTOMATIC SAVINGS). A plant's setting until set off.
  static const HeatCurveAutomaticSavings HEAT_CURVE_AUTOMATIC_SAVINGS_ON =
      HeatCurveAutomaticSavings._(
          1, _omitEnumNames ? '' : 'HEAT_CURVE_AUTOMATIC_SAVINGS_ON');

  /// The gateway applies nothing unasked.
  static const HeatCurveAutomaticSavings HEAT_CURVE_AUTOMATIC_SAVINGS_OFF =
      HeatCurveAutomaticSavings._(
          2, _omitEnumNames ? '' : 'HEAT_CURVE_AUTOMATIC_SAVINGS_OFF');

  static const $core.List<HeatCurveAutomaticSavings> values =
      <HeatCurveAutomaticSavings>[
    HEAT_CURVE_AUTOMATIC_SAVINGS_UNSPECIFIED,
    HEAT_CURVE_AUTOMATIC_SAVINGS_ON,
    HEAT_CURVE_AUTOMATIC_SAVINGS_OFF,
  ];

  static final $core.List<HeatCurveAutomaticSavings?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static HeatCurveAutomaticSavings? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveAutomaticSavings._(super.value, super.name);
}

/// How sure the gateway is of one point of an optimised curve (CONFIDENCE). A closed list that
/// grows only by a release of this schema.
class HeatCurvePointConfidence extends $pb.ProtobufEnum {
  /// Not known, or a confidence this client's schema does not know: read as estimated.
  static const HeatCurvePointConfidence
      HEAT_CURVE_POINT_CONFIDENCE_UNSPECIFIED = HeatCurvePointConfidence._(
          0, _omitEnumNames ? '' : 'HEAT_CURVE_POINT_CONFIDENCE_UNSPECIFIED');

  /// Enough days seen in the point's band to judge it, not yet firm: an estimate that may still
  /// move (LIVING CURVE).
  static const HeatCurvePointConfidence HEAT_CURVE_POINT_CONFIDENCE_SEEN =
      HeatCurvePointConfidence._(
          1, _omitEnumNames ? '' : 'HEAT_CURVE_POINT_CONFIDENCE_SEEN');

  /// Extrapolated from the seen points, cautiously (CONFIDENCE).
  static const HeatCurvePointConfidence HEAT_CURVE_POINT_CONFIDENCE_ESTIMATED =
      HeatCurvePointConfidence._(
          2, _omitEnumNames ? '' : 'HEAT_CURVE_POINT_CONFIDENCE_ESTIMATED');

  /// Its bands are firm (LIVING CURVE): the curve a suggestion sets follows it. A client that
  /// does not know it reads it as estimated.
  static const HeatCurvePointConfidence HEAT_CURVE_POINT_CONFIDENCE_FIRM =
      HeatCurvePointConfidence._(
          3, _omitEnumNames ? '' : 'HEAT_CURVE_POINT_CONFIDENCE_FIRM');

  static const $core.List<HeatCurvePointConfidence> values =
      <HeatCurvePointConfidence>[
    HEAT_CURVE_POINT_CONFIDENCE_UNSPECIFIED,
    HEAT_CURVE_POINT_CONFIDENCE_SEEN,
    HEAT_CURVE_POINT_CONFIDENCE_ESTIMATED,
    HEAT_CURVE_POINT_CONFIDENCE_FIRM,
  ];

  static final $core.List<HeatCurvePointConfidence?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static HeatCurvePointConfidence? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurvePointConfidence._(super.value, super.name);
}

/// Why nothing is suggested for a plant (SUGGESTION): one reason, what stopped a suggestion.
/// Where several hold, the first of these: CAUSE_NOT_GIVEN; else ROOMS_SHORT; else COLD_END_UNKNOWN
/// where the cold end alone stopped a curve; else SLOPE_TOO_FLAT; else, where a lower curve is
/// found, what holds it, never while rooms are short: LOWER_CURVE_WAS_TOO_LOW,
/// WAITING_FOR_SEASON_END or UPDATE_HELD (UPDATES); else RAISE_NOT_FIRM_YET; else ROOM_NOT_HEARD,
/// as a silent device is sooner mended than a sensor is fitted; else ROOM_WITHOUT_SENSOR; else
/// SET_BACK_TOO_OFTEN; else NOTHING_FIRM_YET, TOO_LITTLE_SEEN, SHIFT_UNKNOWN, CURVE_UNKNOWN,
/// CURVE_CLOSE or OWN_CURVE_CLOSE, OFFSET_AT_LIMIT.
///
/// WHAT A CALLER IS NOT GIVEN. For a plant outside homes, ROOMS_SHORT, LOWER_CURVE_WAS_TOO_LOW,
/// ROOM_NOT_HEARD and ROOM_WITHOUT_SENSOR are judged on what may be told first: rooms outside
/// homes, and, for ROOMS_SHORT and LOWER_CURVE_WAS_TOO_LOW, rooms of two homes or more. Where one
/// of the four may be told, it is given in its own place, and CAUSE_NOT_GIVEN is not. Where none
/// may, and one of them holds all the same, the reason is CAUSE_NOT_GIVEN, before every other,
/// whichever it stands for: neither it nor where it comes says which. Then whoever is given it is
/// given no band's limit, no optimised curve and no preview, as what they leave out would tell. A
/// home that shares the plant is not told so, and is given its limits all the same: gone, they
/// would tell it that another home is short of heat or not heard. A home's own plant
/// has no CAUSE_NOT_GIVEN: it could stand for one thing alone there. Where LOWER_CURVE_WAS_TOO_LOW
/// holds and may not be told, for a plant in a home or outside, the lower curve counts as not
/// found, so that neither WAITING_FOR_SEASON_END nor UPDATE_HELD is given: ended by the cause, they
/// would tell it.
///
/// A closed list that grows only by a release of this schema: a client that does not know a value
/// says that nothing is suggested, without a reason.
class HeatCurveNoSuggestionReason extends $pb.ProtobufEnum {
  /// No reason given: a suggestion is given, figures are withheld, or a reason this client's
  /// schema does not know.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_UNSPECIFIED =
      HeatCurveNoSuggestionReason._(0,
          _omitEnumNames ? '' : 'HEAT_CURVE_NO_SUGGESTION_REASON_UNSPECIFIED');

  /// Too little seen to judge the curve: no band seen yet, or, for a step of the shift, none at
  /// or below 0 °C. For a home's own plant, also where LOWER_CURVE_WAS_TOO_LOW holds and may not be
  /// told to this caller: too little is seen then of what the rooms need. For a plant outside homes,
  /// never in place of a cause this caller is not given (CAUSE_NOT_GIVEN).
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_TOO_LITTLE_SEEN =
      HeatCurveNoSuggestionReason._(
          1,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_TOO_LITTLE_SEEN');

  /// A curve would save at the points seen, but the curve in force is not known at the colder
  /// points it would set (as with a numbered curve whose shape the gateway does not hold), and
  /// no step of the shift can be suggested either.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_COLD_END_UNKNOWN =
      HeatCurveNoSuggestionReason._(
          2,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_COLD_END_UNKNOWN');

  /// Rooms are short of heat in some band, and no raise is suggested: HeatCurveView.
  /// rooms_short_cause says why, where it is known and given (ROOMS SHORT OF HEAT). For a plant
  /// outside homes, never while rooms of one home alone are short.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_ROOMS_SHORT =
      HeatCurveNoSuggestionReason._(3,
          _omitEnumNames ? '' : 'HEAT_CURVE_NO_SUGGESTION_REASON_ROOMS_SHORT');

  /// The heat source's own curve is in force and within 2 °C of the optimised one at every point
  /// seen: nothing worth changing.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_OWN_CURVE_CLOSE =
      HeatCurveNoSuggestionReason._(
          4,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_OWN_CURVE_CLOSE');

  /// The heat source's shift is not read, so no step of it can be suggested.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_SHIFT_UNKNOWN =
      HeatCurveNoSuggestionReason._(
          5,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_SHIFT_UNKNOWN');

  /// The curve in force is not known at any point seen, so no saving against it can be told.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_CURVE_UNKNOWN =
      HeatCurveNoSuggestionReason._(
          6,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_CURVE_UNKNOWN');

  /// At some point seen the rooms need less than 2 °C below the curve in force: it is already
  /// close to what they need there (a step of the shift down needs every point seen, where the
  /// curve in force is known, 2 °C or more above the need).
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_CURVE_CLOSE =
      HeatCurveNoSuggestionReason._(7,
          _omitEnumNames ? '' : 'HEAT_CURVE_NO_SUGGESTION_REASON_CURVE_CLOSE');

  /// A step of the shift is called for, but the shift is at the end of its range.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_OFFSET_AT_LIMIT =
      HeatCurveNoSuggestionReason._(
          8,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_OFFSET_AT_LIMIT');

  /// The gateway needs more days of its own readings before it is known whether the curve can be
  /// lowered: a lower curve is estimated, but no band of it is firm yet (LIVING CURVE), or a room
  /// has been short of heat for too little time to tell. It can take a whole heating season. A client
  /// says that the gateway itself needs more days, and that nobody is asked to do anything: not that
  /// measurements are to be made, that it is soon done, that the curve can be lowered, nor that no
  /// room is cold. Where the preview is given, it shows the estimate, and each point how far it has
  /// got.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_NOTHING_FIRM_YET =
      HeatCurveNoSuggestionReason._(
          9,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_NOTHING_FIRM_YET');

  /// The plant's update mode is once per season (UPDATES) and its season can be told: a lower
  /// curve found is suggested at the end of the season under way, or out of season at the next
  /// one's. Never while rooms are short of heat. The preview stands meanwhile.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_WAITING_FOR_SEASON_END =
      HeatCurveNoSuggestionReason._(
          10,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_WAITING_FOR_SEASON_END');

  /// A lower curve is found, but the gateway's interval since the last lowering suggestion or
  /// apply of the preview has not passed (UPDATES): it is suggested no sooner than
  /// HeatCurveView.next_proposal_at. Never while rooms are short of heat. The preview stands
  /// meanwhile.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_UPDATE_HELD =
      HeatCurveNoSuggestionReason._(11,
          _omitEnumNames ? '' : 'HEAT_CURVE_NO_SUGGESTION_REASON_UPDATE_HELD');

  /// A curve higher than the one in force is estimated at some point seen, by a whole degree or
  /// more, but that point is not firm yet, and no band's rooms are short of heat: nothing is
  /// suggested until it is firm. The preview shows the estimate meanwhile, and each point how far
  /// it has got. Never given as the curve being close.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_RAISE_NOT_FIRM_YET =
      HeatCurveNoSuggestionReason._(
          12,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_RAISE_NOT_FIRM_YET');

  /// A lower curve is found, but rooms got too cold on the last one applied, and a higher one was
  /// set again: none is suggested until the rooms have been seen, in like weather, to need less
  /// than they did. Never while rooms are short of heat. For a plant outside homes, only where the
  /// rooms that got too cold lie in two homes or more, or one lies outside homes; for a home's plant,
  /// never by what was before its household's start or its last Clear history. Not given to a
  /// resident where all of it was before their current residency, nor to an installer where it was
  /// before their grant. Where it holds and is not given, the reason is TOO_LITTLE_SEEN for a home's
  /// plant, CAUSE_NOT_GIVEN for one outside homes.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_LOWER_CURVE_WAS_TOO_LOW =
      HeatCurveNoSuggestionReason._(
          13,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_LOWER_CURVE_WAS_TOO_LOW');

  /// A room the plant heats has no sensor, and nothing else read of it says what it needs, so
  /// nothing says whether it would stay warm on a lower curve. Given only where such a room holds a
  /// lower curve back: a room judged by its valves does not. Only a room with no sensor filed: one
  /// whose sensor is not heard is ROOM_NOT_HEARD. HeatCurveView.rooms_without_sensor names the
  /// rooms. For a plant outside homes, given only for a room outside homes: where such rooms all lie
  /// in homes, it is CAUSE_NOT_GIVEN and no room is named. It ends when a sensor is filed and heard
  /// in the room, or the plant heats the room no more.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_ROOM_WITHOUT_SENSOR =
      HeatCurveNoSuggestionReason._(
          14,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_ROOM_WITHOUT_SENSOR');

  /// A numbered curve is in force whose slope is too flat for the rooms: they need more heat as it
  /// gets colder than it adds, and a step of the shift moves the mild days as much as the cold ones.
  /// A steeper numbered curve, or an own curve, is set at the heat source by hand.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_SLOPE_TOO_FLAT =
      HeatCurveNoSuggestionReason._(
          15,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_SLOPE_TOO_FLAT');

  /// A sensor, a valve or a floor zone's relay filed for a room the plant heats is not heard: no
  /// longer, or not once since it was filed. Nothing says what the room needs now, and that holds a
  /// lower curve back. HeatCurveView.rooms_not_heard names the rooms. For a plant outside homes,
  /// given only for a room outside homes, as ROOM_WITHOUT_SENSOR is. It ends when the device is
  /// heard, is replaced by one that is, or is filed there no more: never by the silence going on.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_ROOM_NOT_HEARD =
      HeatCurveNoSuggestionReason._(
          16,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_ROOM_NOT_HEARD');

  /// For a plant outside homes alone: there is a cause, and this caller is not given it, as it is of
  /// homes, or of a time, that are not theirs to know of (WHAT A CALLER IS NOT GIVEN). A client says
  /// that and no more: not that too little is seen, that the curve suits, or what the cause may be.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_CAUSE_NOT_GIVEN =
      HeatCurveNoSuggestionReason._(
          17,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_CAUSE_NOT_GIVEN');

  /// The rooms are set back so often, by times away, a night or a schedule, that they do not get
  /// warm again in between, so they are never seen as they are lived in, and the curve cannot be
  /// judged. Never for a plant outside homes. For a home's own plant, given to those of the home's
  /// residents who are given the view's figures (WHO SEES IT), and of setbacks since the latest of
  /// their current residency's start, the home's last Clear history and its wipe. It tells of the
  /// household's days: anyone else is given the first reason after it that holds by itself,
  /// TOO_LITTLE_SEEN among them, as if this value did not exist, and never UNSPECIFIED because of it.
  /// It only explains: no suggestion, preview or figure is withheld or changed for it, so nothing
  /// anyone else is given begins or ends with it.
  static const HeatCurveNoSuggestionReason
      HEAT_CURVE_NO_SUGGESTION_REASON_SET_BACK_TOO_OFTEN =
      HeatCurveNoSuggestionReason._(
          18,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_NO_SUGGESTION_REASON_SET_BACK_TOO_OFTEN');

  static const $core.List<HeatCurveNoSuggestionReason> values =
      <HeatCurveNoSuggestionReason>[
    HEAT_CURVE_NO_SUGGESTION_REASON_UNSPECIFIED,
    HEAT_CURVE_NO_SUGGESTION_REASON_TOO_LITTLE_SEEN,
    HEAT_CURVE_NO_SUGGESTION_REASON_COLD_END_UNKNOWN,
    HEAT_CURVE_NO_SUGGESTION_REASON_ROOMS_SHORT,
    HEAT_CURVE_NO_SUGGESTION_REASON_OWN_CURVE_CLOSE,
    HEAT_CURVE_NO_SUGGESTION_REASON_SHIFT_UNKNOWN,
    HEAT_CURVE_NO_SUGGESTION_REASON_CURVE_UNKNOWN,
    HEAT_CURVE_NO_SUGGESTION_REASON_CURVE_CLOSE,
    HEAT_CURVE_NO_SUGGESTION_REASON_OFFSET_AT_LIMIT,
    HEAT_CURVE_NO_SUGGESTION_REASON_NOTHING_FIRM_YET,
    HEAT_CURVE_NO_SUGGESTION_REASON_WAITING_FOR_SEASON_END,
    HEAT_CURVE_NO_SUGGESTION_REASON_UPDATE_HELD,
    HEAT_CURVE_NO_SUGGESTION_REASON_RAISE_NOT_FIRM_YET,
    HEAT_CURVE_NO_SUGGESTION_REASON_LOWER_CURVE_WAS_TOO_LOW,
    HEAT_CURVE_NO_SUGGESTION_REASON_ROOM_WITHOUT_SENSOR,
    HEAT_CURVE_NO_SUGGESTION_REASON_SLOPE_TOO_FLAT,
    HEAT_CURVE_NO_SUGGESTION_REASON_ROOM_NOT_HEARD,
    HEAT_CURVE_NO_SUGGESTION_REASON_CAUSE_NOT_GIVEN,
    HEAT_CURVE_NO_SUGGESTION_REASON_SET_BACK_TOO_OFTEN,
  ];

  static final $core.List<HeatCurveNoSuggestionReason?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 18);
  static HeatCurveNoSuggestionReason? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveNoSuggestionReason._(super.value, super.name);
}

/// Why no raise is suggested though rooms are short of heat (ROOMS SHORT OF HEAT). Where several
/// hold, the first of these that is known and given: HEAT_SOURCE_BELOW_CURVE,
/// MIXING_VALVE_BELOW_SUPPLY, RAISE_DID_NOT_HELP, ONE_ROOM_SHORT, SOME_ROOMS_SHORT,
/// HEAT_SOURCE_AT_HIGHEST, HIGHEST_SUPPLY_EXCEEDED, HIGHEST_SUPPLY_TO_STATE_AGAIN,
/// HIGHEST_SUPPLY_NOT_STATED, EMITTERS_AT_HIGHEST, RAISE_NOT_POSSIBLE, CURVE_NOT_READ. Down to HEAT_SOURCE_AT_HIGHEST they say
/// that a higher curve would not help, or is not the first thing to do; the others, that it cannot
/// be suggested. A closed list that grows only by a release of this schema: a client that does not
/// know a value says that rooms are short of heat, without why.
///
/// THE HIGHEST SUPPLY. A steeper curve asks for hotter water when it is colder, and a floor or a
/// radiator may take harm. A raise that would ask for more than the emitters are taken to bear is
/// suggested only where the heat source itself keeps the supply down: a highest supply is stated
/// (commissioning.v1 "plant.max_supply_centidegrees"), and the heat source has not been read to aim
/// for more since. It is judged on calculated_supply_centidegrees (device.v1.HeatSourceReadings),
/// never while it makes hot water. HIGHEST_SUPPLY_NOT_STATED, _TO_STATE_AGAIN and _EXCEEDED are what
/// a person can put right; where the heat source does not tell enough to judge it by, stating a
/// figure frees nothing, and EMITTERS_AT_HIGHEST is given.
class HeatCurveRoomsShortCause extends $pb.ProtobufEnum {
  /// Not known, not given, or a cause this client's schema does not know: a client says that rooms
  /// are short of heat, without why.
  static const HeatCurveRoomsShortCause
      HEAT_CURVE_ROOMS_SHORT_CAUSE_UNSPECIFIED = HeatCurveRoomsShortCause._(
          0, _omitEnumNames ? '' : 'HEAT_CURVE_ROOMS_SHORT_CAUSE_UNSPECIFIED');

  /// The heat source gives a lower supply than its curve asks for: a higher curve asks for more of
  /// what it does not give.
  static const HeatCurveRoomsShortCause
      HEAT_CURVE_ROOMS_SHORT_CAUSE_HEAT_SOURCE_BELOW_CURVE =
      HeatCurveRoomsShortCause._(
          1,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_ROOMS_SHORT_CAUSE_HEAT_SOURCE_BELOW_CURVE');

  /// The curve was raised, and the rooms that were short got no warmer. Not given where every such
  /// raise was made before what this caller may know of, as LOWER_CURVE_WAS_TOO_LOW says.
  static const HeatCurveRoomsShortCause
      HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_DID_NOT_HELP =
      HeatCurveRoomsShortCause._(
          2,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_DID_NOT_HELP');

  /// The rooms are heated behind a mixing valve that gives them a lower supply than the heat source
  /// does: the valve holds it, not the heat source's curve.
  static const HeatCurveRoomsShortCause
      HEAT_CURVE_ROOMS_SHORT_CAUSE_MIXING_VALVE_BELOW_SUPPLY =
      HeatCurveRoomsShortCause._(
          3,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_ROOMS_SHORT_CAUSE_MIXING_VALVE_BELOW_SUPPLY');

  /// The curve or its shift is already as high as the heat source's own range lets it be set.
  static const HeatCurveRoomsShortCause
      HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_NOT_POSSIBLE =
      HeatCurveRoomsShortCause._(
          4,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_NOT_POSSIBLE');

  /// A higher curve would in colder weather ask for more than the plant's emitters are taken to
  /// bear (THE HIGHEST SUPPLY), and none of the causes about a stated highest supply is given. A
  /// client never advises a higher curve then: it may harm a floor.
  static const HeatCurveRoomsShortCause
      HEAT_CURVE_ROOMS_SHORT_CAUSE_EMITTERS_AT_HIGHEST =
      HeatCurveRoomsShortCause._(
          5,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_ROOMS_SHORT_CAUSE_EMITTERS_AT_HIGHEST');

  /// The curve in force, or its shift, is not read, so there is nothing to raise it from.
  static const HeatCurveRoomsShortCause
      HEAT_CURVE_ROOMS_SHORT_CAUSE_CURVE_NOT_READ = HeatCurveRoomsShortCause._(
          6,
          _omitEnumNames ? '' : 'HEAT_CURVE_ROOMS_SHORT_CAUSE_CURVE_NOT_READ');

  /// The curve was raised, and one room is still short while most of the others have heat to spare:
  /// a window ajar, a closed thermostat or a radiator that does not get warm is likelier than the
  /// curve, and balancing the system helps more than raising it again. A person may still raise it
  /// by hand. For a home's own plant alone, never for one outside homes. It names no room.
  static const HeatCurveRoomsShortCause
      HEAT_CURVE_ROOMS_SHORT_CAUSE_ONE_ROOM_SHORT = HeatCurveRoomsShortCause._(
          7,
          _omitEnumNames ? '' : 'HEAT_CURVE_ROOMS_SHORT_CAUSE_ONE_ROOM_SHORT');

  /// As EMITTERS_AT_HIGHEST, but a highest supply stated would free the raise, and none is: a client
  /// asks for it to be set at the heat source, no higher than the emitters take, and stated.
  static const HeatCurveRoomsShortCause
      HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_NOT_STATED =
      HeatCurveRoomsShortCause._(
          8,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_NOT_STATED');

  /// As HIGHEST_SUPPLY_NOT_STATED, but one is stated that counts for nothing until it is stated
  /// again, the same figure too. A client says that it has to be stated again, and never that none
  /// is. For a home's own plant, to its household admins alone; anyone else is given another cause.
  /// The figure is HeatCurveView.max_supply_to_state_again_centidegrees.
  static const HeatCurveRoomsShortCause
      HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_TO_STATE_AGAIN =
      HeatCurveRoomsShortCause._(
          9,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_TO_STATE_AGAIN');

  /// A highest supply is stated, and the heat source has been read to aim for more since. The curve
  /// is held to what is stated until it is stated again. Given for as long as rooms are short and
  /// that holds the raise. A client speaks of what the heat source aims for, not of how hot the
  /// water was: one may tell its curve's value uncut and still limit the water after it. The figure is
  /// HeatCurveView.exceeded_max_supply_centidegrees, which is set also while no room is short.
  static const HeatCurveRoomsShortCause
      HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_EXCEEDED =
      HeatCurveRoomsShortCause._(
          10,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_EXCEEDED');

  /// Rooms are short only while the heat source gives the highest supply it is set to: a higher
  /// curve gives no more then, and too much in milder weather.
  static const HeatCurveRoomsShortCause
      HEAT_CURVE_ROOMS_SHORT_CAUSE_HEAT_SOURCE_AT_HIGHEST =
      HeatCurveRoomsShortCause._(
          11,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_ROOMS_SHORT_CAUSE_HEAT_SOURCE_AT_HIGHEST');

  /// As ONE_ROOM_SHORT, but several rooms are still short, while at least half of the others have
  /// heat to spare. The curve may have been raised a good deal by then, and each raise may have
  /// warmed the rooms a little: that does not tell a curve too low from rooms with something wrong
  /// in them. A client says to look in those rooms first, and that the curve can still be raised by
  /// hand where nothing is found: no further raise is suggested while this stands. For a home's own
  /// plant alone, never for one outside homes. It names no room, and does not say how many.
  static const HeatCurveRoomsShortCause
      HEAT_CURVE_ROOMS_SHORT_CAUSE_SOME_ROOMS_SHORT =
      HeatCurveRoomsShortCause._(
          12,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_ROOMS_SHORT_CAUSE_SOME_ROOMS_SHORT');

  static const $core.List<HeatCurveRoomsShortCause> values =
      <HeatCurveRoomsShortCause>[
    HEAT_CURVE_ROOMS_SHORT_CAUSE_UNSPECIFIED,
    HEAT_CURVE_ROOMS_SHORT_CAUSE_HEAT_SOURCE_BELOW_CURVE,
    HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_DID_NOT_HELP,
    HEAT_CURVE_ROOMS_SHORT_CAUSE_MIXING_VALVE_BELOW_SUPPLY,
    HEAT_CURVE_ROOMS_SHORT_CAUSE_RAISE_NOT_POSSIBLE,
    HEAT_CURVE_ROOMS_SHORT_CAUSE_EMITTERS_AT_HIGHEST,
    HEAT_CURVE_ROOMS_SHORT_CAUSE_CURVE_NOT_READ,
    HEAT_CURVE_ROOMS_SHORT_CAUSE_ONE_ROOM_SHORT,
    HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_NOT_STATED,
    HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_TO_STATE_AGAIN,
    HEAT_CURVE_ROOMS_SHORT_CAUSE_HIGHEST_SUPPLY_EXCEEDED,
    HEAT_CURVE_ROOMS_SHORT_CAUSE_HEAT_SOURCE_AT_HIGHEST,
    HEAT_CURVE_ROOMS_SHORT_CAUSE_SOME_ROOMS_SHORT,
  ];

  static final $core.List<HeatCurveRoomsShortCause?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 12);
  static HeatCurveRoomsShortCause? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveRoomsShortCause._(super.value, super.name);
}

/// The kind of change a suggestion makes (SUGGESTION). A closed list that grows only by a release
/// of this schema.
class HeatCurveSuggestionKind extends $pb.ProtobufEnum {
  /// A kind this client's schema does not know: a client shows the suggestion's settings and
  /// saving, and offers no apply it cannot describe.
  static const HeatCurveSuggestionKind HEAT_CURVE_SUGGESTION_KIND_UNSPECIFIED =
      HeatCurveSuggestionKind._(
          0, _omitEnumNames ? '' : 'HEAT_CURVE_SUGGESTION_KIND_UNSPECIFIED');

  /// Set the own curve to the optimised one, with the shift at 0.
  static const HeatCurveSuggestionKind HEAT_CURVE_SUGGESTION_KIND_CURVE =
      HeatCurveSuggestionKind._(
          1, _omitEnumNames ? '' : 'HEAT_CURVE_SUGGESTION_KIND_CURVE');

  /// Move the shift one step, before a curve can be suggested.
  static const HeatCurveSuggestionKind HEAT_CURVE_SUGGESTION_KIND_SHIFT =
      HeatCurveSuggestionKind._(
          2, _omitEnumNames ? '' : 'HEAT_CURVE_SUGGESTION_KIND_SHIFT');

  static const $core.List<HeatCurveSuggestionKind> values =
      <HeatCurveSuggestionKind>[
    HEAT_CURVE_SUGGESTION_KIND_UNSPECIFIED,
    HEAT_CURVE_SUGGESTION_KIND_CURVE,
    HEAT_CURVE_SUGGESTION_KIND_SHIFT,
  ];

  static final $core.List<HeatCurveSuggestionKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static HeatCurveSuggestionKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveSuggestionKind._(super.value, super.name);
}

/// What became of a past suggestion (HISTORY). A closed list that grows only by a release of this
/// schema.
class HeatCurveHistoryOutcome extends $pb.ProtobufEnum {
  /// An outcome this client's schema does not know: a client shows the entry without one.
  static const HeatCurveHistoryOutcome HEAT_CURVE_HISTORY_OUTCOME_UNSPECIFIED =
      HeatCurveHistoryOutcome._(
          0, _omitEnumNames ? '' : 'HEAT_CURVE_HISTORY_OUTCOME_UNSPECIFIED');

  /// Applied (APPLYING), by a write, by hand or by the gateway itself.
  static const HeatCurveHistoryOutcome HEAT_CURVE_HISTORY_OUTCOME_APPLIED =
      HeatCurveHistoryOutcome._(
          1, _omitEnumNames ? '' : 'HEAT_CURVE_HISTORY_OUTCOME_APPLIED');

  /// Applied, and later set back (webrtc.v1.ApplyHeatCurve.revert).
  static const HeatCurveHistoryOutcome HEAT_CURVE_HISTORY_OUTCOME_REVERTED =
      HeatCurveHistoryOutcome._(
          2, _omitEnumNames ? '' : 'HEAT_CURVE_HISTORY_OUTCOME_REVERTED');

  /// Declined (webrtc.v1.DeclineHeatCurve), and not reopened.
  static const HeatCurveHistoryOutcome HEAT_CURVE_HISTORY_OUTCOME_DECLINED =
      HeatCurveHistoryOutcome._(
          3, _omitEnumNames ? '' : 'HEAT_CURVE_HISTORY_OUTCOME_DECLINED');

  /// Replaced by a new suggestion on a material change (SUGGESTION) before anything was done.
  static const HeatCurveHistoryOutcome HEAT_CURVE_HISTORY_OUTCOME_SUPERSEDED =
      HeatCurveHistoryOutcome._(
          4, _omitEnumNames ? '' : 'HEAT_CURVE_HISTORY_OUTCOME_SUPERSEDED');

  static const $core.List<HeatCurveHistoryOutcome> values =
      <HeatCurveHistoryOutcome>[
    HEAT_CURVE_HISTORY_OUTCOME_UNSPECIFIED,
    HEAT_CURVE_HISTORY_OUTCOME_APPLIED,
    HEAT_CURVE_HISTORY_OUTCOME_REVERTED,
    HEAT_CURVE_HISTORY_OUTCOME_DECLINED,
    HEAT_CURVE_HISTORY_OUTCOME_SUPERSEDED,
  ];

  static final $core.List<HeatCurveHistoryOutcome?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static HeatCurveHistoryOutcome? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveHistoryOutcome._(super.value, super.name);
}

/// How a curve came to be applied (APPLYING). A closed list that grows only by a release of this
/// schema.
class HeatCurveApplyMode extends $pb.ProtobufEnum {
  static const HeatCurveApplyMode HEAT_CURVE_APPLY_MODE_UNSPECIFIED =
      HeatCurveApplyMode._(
          0, _omitEnumNames ? '' : 'HEAT_CURVE_APPLY_MODE_UNSPECIFIED');

  /// Written to the heat source at someone's request.
  static const HeatCurveApplyMode HEAT_CURVE_APPLY_MODE_WRITTEN =
      HeatCurveApplyMode._(
          1, _omitEnumNames ? '' : 'HEAT_CURVE_APPLY_MODE_WRITTEN');

  /// Set by hand at the heat source, and confirmed as set.
  static const HeatCurveApplyMode HEAT_CURVE_APPLY_MODE_BY_HAND =
      HeatCurveApplyMode._(
          2, _omitEnumNames ? '' : 'HEAT_CURVE_APPLY_MODE_BY_HAND');

  /// Written by the gateway itself, unasked (APPLYING). Never requested.
  static const HeatCurveApplyMode HEAT_CURVE_APPLY_MODE_GATEWAY =
      HeatCurveApplyMode._(
          3, _omitEnumNames ? '' : 'HEAT_CURVE_APPLY_MODE_GATEWAY');

  static const $core.List<HeatCurveApplyMode> values = <HeatCurveApplyMode>[
    HEAT_CURVE_APPLY_MODE_UNSPECIFIED,
    HEAT_CURVE_APPLY_MODE_WRITTEN,
    HEAT_CURVE_APPLY_MODE_BY_HAND,
    HEAT_CURVE_APPLY_MODE_GATEWAY,
  ];

  static final $core.List<HeatCurveApplyMode?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static HeatCurveApplyMode? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveApplyMode._(super.value, super.name);
}

/// Whether an applied curve is the one in force (APPLYING). A closed list that grows only by a
/// release of this schema.
class HeatCurveVerification extends $pb.ProtobufEnum {
  /// A state this client's schema does not know: read as not yet verified.
  static const HeatCurveVerification HEAT_CURVE_VERIFICATION_UNSPECIFIED =
      HeatCurveVerification._(
          0, _omitEnumNames ? '' : 'HEAT_CURVE_VERIFICATION_UNSPECIFIED');

  /// Not yet known: waiting for a read-back, or for enough quarter hours since the apply.
  static const HeatCurveVerification HEAT_CURVE_VERIFICATION_PENDING =
      HeatCurveVerification._(
          1, _omitEnumNames ? '' : 'HEAT_CURVE_VERIFICATION_PENDING');

  /// Found as applied (HeatCurveApplied.verified_by says how).
  static const HeatCurveVerification HEAT_CURVE_VERIFICATION_VERIFIED =
      HeatCurveVerification._(
          2, _omitEnumNames ? '' : 'HEAT_CURVE_VERIFICATION_VERIFIED');

  /// Found otherwise than applied (HeatCurveApplied.mismatches says how).
  static const HeatCurveVerification HEAT_CURVE_VERIFICATION_MISMATCH =
      HeatCurveVerification._(
          3, _omitEnumNames ? '' : 'HEAT_CURVE_VERIFICATION_MISMATCH');

  /// Neither read back nor measurable: the confirmation is all there is.
  static const HeatCurveVerification HEAT_CURVE_VERIFICATION_UNVERIFIABLE =
      HeatCurveVerification._(
          4, _omitEnumNames ? '' : 'HEAT_CURVE_VERIFICATION_UNVERIFIABLE');

  static const $core.List<HeatCurveVerification> values =
      <HeatCurveVerification>[
    HEAT_CURVE_VERIFICATION_UNSPECIFIED,
    HEAT_CURVE_VERIFICATION_PENDING,
    HEAT_CURVE_VERIFICATION_VERIFIED,
    HEAT_CURVE_VERIFICATION_MISMATCH,
    HEAT_CURVE_VERIFICATION_UNVERIFIABLE,
  ];

  static final $core.List<HeatCurveVerification?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static HeatCurveVerification? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveVerification._(super.value, super.name);
}

/// How an applied curve was verified. A closed list that grows only by a release of this schema.
class HeatCurveVerifiedBy extends $pb.ProtobufEnum {
  static const HeatCurveVerifiedBy HEAT_CURVE_VERIFIED_BY_UNSPECIFIED =
      HeatCurveVerifiedBy._(
          0, _omitEnumNames ? '' : 'HEAT_CURVE_VERIFIED_BY_UNSPECIFIED');

  /// The heat source's curve settings, read back.
  static const HeatCurveVerifiedBy HEAT_CURVE_VERIFIED_BY_READ_BACK =
      HeatCurveVerifiedBy._(
          1, _omitEnumNames ? '' : 'HEAT_CURVE_VERIFIED_BY_READ_BACK');

  /// The measured supply against the curve applied, at the outdoor temperatures seen since, where
  /// the heat source reports no calculated supply (APPLYING).
  static const HeatCurveVerifiedBy HEAT_CURVE_VERIFIED_BY_MEASURED_SUPPLY =
      HeatCurveVerifiedBy._(
          2, _omitEnumNames ? '' : 'HEAT_CURVE_VERIFIED_BY_MEASURED_SUPPLY');

  /// The heat source's calculated supply against the curve applied, at the outdoor temperatures
  /// seen since (APPLYING).
  static const HeatCurveVerifiedBy HEAT_CURVE_VERIFIED_BY_CALCULATED_SUPPLY =
      HeatCurveVerifiedBy._(
          3, _omitEnumNames ? '' : 'HEAT_CURVE_VERIFIED_BY_CALCULATED_SUPPLY');

  static const $core.List<HeatCurveVerifiedBy> values = <HeatCurveVerifiedBy>[
    HEAT_CURVE_VERIFIED_BY_UNSPECIFIED,
    HEAT_CURVE_VERIFIED_BY_READ_BACK,
    HEAT_CURVE_VERIFIED_BY_MEASURED_SUPPLY,
    HEAT_CURVE_VERIFIED_BY_CALCULATED_SUPPLY,
  ];

  static final $core.List<HeatCurveVerifiedBy?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static HeatCurveVerifiedBy? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveVerifiedBy._(super.value, super.name);
}

/// What was found otherwise than applied. A closed list that grows only by a release of this
/// schema.
class HeatCurveMismatchKind extends $pb.ProtobufEnum {
  /// A kind this client's schema does not know: a client says the curve is not as applied.
  static const HeatCurveMismatchKind HEAT_CURVE_MISMATCH_KIND_UNSPECIFIED =
      HeatCurveMismatchKind._(
          0, _omitEnumNames ? '' : 'HEAT_CURVE_MISMATCH_KIND_UNSPECIFIED');

  /// The shift is not 0 under an own curve (HeatCurveMismatch.found_offset).
  static const HeatCurveMismatchKind HEAT_CURVE_MISMATCH_KIND_SHIFT_NOT_ZERO =
      HeatCurveMismatchKind._(
          1, _omitEnumNames ? '' : 'HEAT_CURVE_MISMATCH_KIND_SHIFT_NOT_ZERO');

  /// The own curve is not the one in force.
  static const HeatCurveMismatchKind
      HEAT_CURVE_MISMATCH_KIND_OWN_CURVE_NOT_IN_FORCE = HeatCurveMismatchKind._(
          2,
          _omitEnumNames
              ? ''
              : 'HEAT_CURVE_MISMATCH_KIND_OWN_CURVE_NOT_IN_FORCE');

  /// One point of the own curve, read back, is set otherwise (outdoor_centidegrees,
  /// expected_supply_centidegrees, found_supply_centidegrees).
  static const HeatCurveMismatchKind HEAT_CURVE_MISMATCH_KIND_POINT =
      HeatCurveMismatchKind._(
          3, _omitEnumNames ? '' : 'HEAT_CURVE_MISMATCH_KIND_POINT');

  /// The shift, read back, is not the one a shift suggestion set (found_offset).
  static const HeatCurveMismatchKind HEAT_CURVE_MISMATCH_KIND_SHIFT =
      HeatCurveMismatchKind._(
          4, _omitEnumNames ? '' : 'HEAT_CURVE_MISMATCH_KIND_SHIFT');

  /// The supply is off the curve applied at an outdoor temperature seen since, by the quarter
  /// hours APPLYING counts (outdoor_centidegrees, expected_supply_centidegrees,
  /// found_supply_centidegrees: the median calculated supply, or measured where none is
  /// calculated).
  static const HeatCurveMismatchKind HEAT_CURVE_MISMATCH_KIND_SUPPLY =
      HeatCurveMismatchKind._(
          5, _omitEnumNames ? '' : 'HEAT_CURVE_MISMATCH_KIND_SUPPLY');

  /// The bend's offset is not 0 under an own curve (found_bend_offset_centidegrees, with
  /// outdoor_centidegrees its outdoor point where read).
  static const HeatCurveMismatchKind HEAT_CURVE_MISMATCH_KIND_BEND_NOT_NEUTRAL =
      HeatCurveMismatchKind._(
          6, _omitEnumNames ? '' : 'HEAT_CURVE_MISMATCH_KIND_BEND_NOT_NEUTRAL');

  /// A revert to a numbered curve (webrtc.v1.ApplyHeatCurve.revert), read back, finds it not in
  /// force as set back: another numbered curve (found_curve), or the own curve still in force
  /// (found_curve unset).
  static const HeatCurveMismatchKind HEAT_CURVE_MISMATCH_KIND_NUMBERED_CURVE =
      HeatCurveMismatchKind._(
          7, _omitEnumNames ? '' : 'HEAT_CURVE_MISMATCH_KIND_NUMBERED_CURVE');

  static const $core.List<HeatCurveMismatchKind> values =
      <HeatCurveMismatchKind>[
    HEAT_CURVE_MISMATCH_KIND_UNSPECIFIED,
    HEAT_CURVE_MISMATCH_KIND_SHIFT_NOT_ZERO,
    HEAT_CURVE_MISMATCH_KIND_OWN_CURVE_NOT_IN_FORCE,
    HEAT_CURVE_MISMATCH_KIND_POINT,
    HEAT_CURVE_MISMATCH_KIND_SHIFT,
    HEAT_CURVE_MISMATCH_KIND_SUPPLY,
    HEAT_CURVE_MISMATCH_KIND_BEND_NOT_NEUTRAL,
    HEAT_CURVE_MISMATCH_KIND_NUMBERED_CURVE,
  ];

  static final $core.List<HeatCurveMismatchKind?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 7);
  static HeatCurveMismatchKind? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveMismatchKind._(super.value, super.name);
}

/// How the gateway will confirm an applied curve (HeatCurveApplied.confirms_by): what it expects
/// to verify it by, where HeatCurveVerifiedBy says what it was verified by. A closed list that
/// grows only by a release of this schema.
class HeatCurveConfirmBy extends $pb.ProtobufEnum {
  /// Not stated, or a value this client's schema does not know: a client says nothing of how
  /// the change will be confirmed.
  static const HeatCurveConfirmBy HEAT_CURVE_CONFIRM_BY_UNSPECIFIED =
      HeatCurveConfirmBy._(
          0, _omitEnumNames ? '' : 'HEAT_CURVE_CONFIRM_BY_UNSPECIFIED');

  /// From the heat source's curve settings, read back where it reports them.
  static const HeatCurveConfirmBy HEAT_CURVE_CONFIRM_BY_READ_BACK =
      HeatCurveConfirmBy._(
          1, _omitEnumNames ? '' : 'HEAT_CURVE_CONFIRM_BY_READ_BACK');

  /// From the supply temperature against the curve applied, at the outdoor temperatures seen
  /// since: calculated where the heat source reports it, else measured.
  static const HeatCurveConfirmBy HEAT_CURVE_CONFIRM_BY_SUPPLY =
      HeatCurveConfirmBy._(
          2, _omitEnumNames ? '' : 'HEAT_CURVE_CONFIRM_BY_SUPPLY');

  /// It cannot be confirmed: neither read back nor measurable (HeatCurveVerification
  /// UNVERIFIABLE). The person checks the heat source's own display.
  static const HeatCurveConfirmBy HEAT_CURVE_CONFIRM_BY_NONE =
      HeatCurveConfirmBy._(
          3, _omitEnumNames ? '' : 'HEAT_CURVE_CONFIRM_BY_NONE');

  static const $core.List<HeatCurveConfirmBy> values = <HeatCurveConfirmBy>[
    HEAT_CURVE_CONFIRM_BY_UNSPECIFIED,
    HEAT_CURVE_CONFIRM_BY_READ_BACK,
    HEAT_CURVE_CONFIRM_BY_SUPPLY,
    HEAT_CURVE_CONFIRM_BY_NONE,
  ];

  static final $core.List<HeatCurveConfirmBy?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 3);
  static HeatCurveConfirmBy? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatCurveConfirmBy._(super.value, super.name);
}

/// The resolution of a space's electricity (SpaceElectricity).
class ElectricityResolution extends $pb.ProtobufEnum {
  /// In a request: the gateway chooses, as webrtc.v1.GetSpaceElectricity says. Never in an
  /// answer.
  static const ElectricityResolution ELECTRICITY_RESOLUTION_UNSPECIFIED =
      ElectricityResolution._(
          0, _omitEnumNames ? '' : 'ELECTRICITY_RESOLUTION_UNSPECIFIED');

  /// Each reading kept, at its own time: at most one a minute (SpaceElectricity, RECORDING).
  static const ElectricityResolution ELECTRICITY_RESOLUTION_RAW =
      ElectricityResolution._(
          1, _omitEnumNames ? '' : 'ELECTRICITY_RESOLUTION_RAW');

  /// 15-minute buckets (:00, :15, :30, :45).
  static const ElectricityResolution ELECTRICITY_RESOLUTION_QUARTER_HOUR =
      ElectricityResolution._(
          2, _omitEnumNames ? '' : 'ELECTRICITY_RESOLUTION_QUARTER_HOUR');

  /// Hour buckets, each made of its quarter hours.
  static const ElectricityResolution ELECTRICITY_RESOLUTION_HOUR =
      ElectricityResolution._(
          3, _omitEnumNames ? '' : 'ELECTRICITY_RESOLUTION_HOUR');

  /// Day buckets: the building's local date (space.v1.Space.time_zone), from local midnight to
  /// the next, so 23 or 25 hours on a day the clocks change; while the building's time zone is
  /// not known, the UTC date. Cut from the hours kept when read, by the time zone in force then,
  /// so one answer's days never overlap, and a change of time zone recuts every day. A day is
  /// made of the hours that begin in it, and given once its last hour has been made (an hour
  /// that holds nothing, in a gap or while no meter was bound, counts as made): never before it
  /// ends. A day of whose hours none holds anything is left out. Given as long as its hours are
  /// kept.
  static const ElectricityResolution ELECTRICITY_RESOLUTION_DAY =
      ElectricityResolution._(
          4, _omitEnumNames ? '' : 'ELECTRICITY_RESOLUTION_DAY');

  static const $core.List<ElectricityResolution> values =
      <ElectricityResolution>[
    ELECTRICITY_RESOLUTION_UNSPECIFIED,
    ELECTRICITY_RESOLUTION_RAW,
    ELECTRICITY_RESOLUTION_QUARTER_HOUR,
    ELECTRICITY_RESOLUTION_HOUR,
    ELECTRICITY_RESOLUTION_DAY,
  ];

  static final $core.List<ElectricityResolution?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 4);
  static ElectricityResolution? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const ElectricityResolution._(super.value, super.name);
}

/// HEAT SOURCE HOLIDAY. Many heat sources have a holiday mode of their own, set at the heat source:
/// for a time they heat less, and may ventilate less and make less hot water, whatever the gateway
/// steers the rooms to. The rooms then run below their targets for no fault of the heat curve, and
/// what is measured meanwhile says nothing of the curve in force. A gateway never sets or ends a
/// heat source's holiday: it notices one, leaves the time out of what it judges the heating by, and
/// asks.
///
/// NOTICED. A gateway notices a holiday from how the heat source runs: chiefly a supply well below
/// what it gave before at the same outdoor temperature, for hours, with no cause the gateway knows.
/// It is a guess, and worded as one to whoever is asked. A heat source that reports too little for
/// it is never noticed, and may still be answered for (ANSWERED). How a holiday was noticed is not
/// given.
///
/// ANSWERED. A home's household admins may answer for its plants (webrtc.v1
/// AnswerHeatSourceHoliday):
///   * YES, with when it ends and, where the household says so, when it started: its time, and the
///     warming up after it, is left out, however the heat source runs meanwhile. Without a start
///     given, it keeps the start of the YES in force, else it started when it was noticed, else at
///     the answer. It may be given unasked, and before it starts. It ends by itself at ends_at;
///   * NO: the time is left out no longer and is not asked about again. The answer holds while the
///     supply stays low; a later holiday is asked about anew.
/// An answer is changed by another and withdrawn by the same request; withdrawn, the question
/// stands again where the supply is still low. Where a holiday is noticed and not answered, the
/// gateway leaves its time out for a limited time only, then takes the lower supply for the curve
/// in force. The question stands while the supply stays low against what it was before the holiday
/// was noticed, and a YES given later leaves the time out from its start.
///
/// A YES does not lower the rooms' targets. A client offers the household a mode of the gateway's
/// own with the same end (climate.v1.CLIMATE_MODE_KIND_HOLIDAY) where none is set, and tells it to
/// end the heat source's holiday about a day before it is back: the heat source warms nothing up
/// before its holiday ends.
///
/// WHO SEES IT. A home's holidays are given to the home's household admins alone: that a heat source
/// is on holiday tells that the home may be empty. Not to its other residents, a technician under a
/// commissioning grant, service, the property owner or the gateway administrators. The quarter hours
/// left out leave what others read of the heating (HEAT CURVE) as those under an external adjustment
/// do: they are not there, and nothing names the holiday as the reason or counts them apart. Only
/// the plants of the home itself: a plant outside homes is not asked about.
///
/// KEPT. The answer alone, with its times, never who made it, and no record of the holidays
/// noticed. The gateway deletes it once the time it covers is no longer judged by, and
/// at the home's wipe (webrtc.v1 household.proto, WIPE) and its household's ClearClimateHistory.
class HeatSourceHolidayAnswer extends $pb.ProtobufEnum {
  /// Not answered.
  static const HeatSourceHolidayAnswer HEAT_SOURCE_HOLIDAY_ANSWER_UNSPECIFIED =
      HeatSourceHolidayAnswer._(
          0, _omitEnumNames ? '' : 'HEAT_SOURCE_HOLIDAY_ANSWER_UNSPECIFIED');

  /// The heat source is in its holiday mode, until HeatSourceHoliday.ends_at.
  static const HeatSourceHolidayAnswer HEAT_SOURCE_HOLIDAY_ANSWER_YES =
      HeatSourceHolidayAnswer._(
          1, _omitEnumNames ? '' : 'HEAT_SOURCE_HOLIDAY_ANSWER_YES');

  /// It is not.
  static const HeatSourceHolidayAnswer HEAT_SOURCE_HOLIDAY_ANSWER_NO =
      HeatSourceHolidayAnswer._(
          2, _omitEnumNames ? '' : 'HEAT_SOURCE_HOLIDAY_ANSWER_NO');

  static const $core.List<HeatSourceHolidayAnswer> values =
      <HeatSourceHolidayAnswer>[
    HEAT_SOURCE_HOLIDAY_ANSWER_UNSPECIFIED,
    HEAT_SOURCE_HOLIDAY_ANSWER_YES,
    HEAT_SOURCE_HOLIDAY_ANSWER_NO,
  ];

  static final $core.List<HeatSourceHolidayAnswer?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static HeatSourceHolidayAnswer? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HeatSourceHolidayAnswer._(super.value, super.name);
}

/// Whether a day of the hot-water rule was planned (HotWaterScheduleScore.plan). A value this
/// client's schema does not know: shown as not planned, without a cause.
class HotWaterPlanOutcome extends $pb.ProtobufEnum {
  static const HotWaterPlanOutcome HOT_WATER_PLAN_OUTCOME_UNSPECIFIED =
      HotWaterPlanOutcome._(
          0, _omitEnumNames ? '' : 'HOT_WATER_PLAN_OUTCOME_UNSPECIFIED');

  /// Windows were planned, with the add-on hold where it applies.
  static const HotWaterPlanOutcome HOT_WATER_PLAN_OUTCOME_PLANNED =
      HotWaterPlanOutcome._(
          1, _omitEnumNames ? '' : 'HOT_WATER_PLAN_OUTCOME_PLANNED');

  /// No windows, by "hot_water.rule_windows" false or by price basis (PRICE_RULE_HOT_WATER): the
  /// add-on hold alone ("compressor first").
  static const HotWaterPlanOutcome HOT_WATER_PLAN_OUTCOME_COMPRESSOR_FIRST =
      HotWaterPlanOutcome._(
          2, _omitEnumNames ? '' : 'HOT_WATER_PLAN_OUTCOME_COMPRESSOR_FIRST');

  /// The plant reports no tank top, or it was not heard as the day began: nothing held.
  static const HotWaterPlanOutcome HOT_WATER_PLAN_OUTCOME_NO_TANK_READING =
      HotWaterPlanOutcome._(
          3, _omitEnumNames ? '' : 'HOT_WATER_PLAN_OUTCOME_NO_TANK_READING');

  /// No plan keeps the floor, the busy times and the day's bounds: nothing held.
  static const HotWaterPlanOutcome HOT_WATER_PLAN_OUTCOME_NO_PLAN =
      HotWaterPlanOutcome._(
          4, _omitEnumNames ? '' : 'HOT_WATER_PLAN_OUTCOME_NO_PLAN');

  /// "plant.max_block_minutes" is unanswered: no hold is bounded, the add-on hold's included
  /// (commissioning.v1, BLOCKS ON A COMPRESSOR), so nothing is held or scored as held.
  static const HotWaterPlanOutcome HOT_WATER_PLAN_OUTCOME_NO_BLOCK_CAP =
      HotWaterPlanOutcome._(
          5, _omitEnumNames ? '' : 'HOT_WATER_PLAN_OUTCOME_NO_BLOCK_CAP');

  static const $core.List<HotWaterPlanOutcome> values = <HotWaterPlanOutcome>[
    HOT_WATER_PLAN_OUTCOME_UNSPECIFIED,
    HOT_WATER_PLAN_OUTCOME_PLANNED,
    HOT_WATER_PLAN_OUTCOME_COMPRESSOR_FIRST,
    HOT_WATER_PLAN_OUTCOME_NO_TANK_READING,
    HOT_WATER_PLAN_OUTCOME_NO_PLAN,
    HOT_WATER_PLAN_OUTCOME_NO_BLOCK_CAP,
  ];

  static final $core.List<HotWaterPlanOutcome?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 5);
  static HotWaterPlanOutcome? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HotWaterPlanOutcome._(super.value, super.name);
}

/// Why what is learnt is not given (HotWaterBusyTimes.withheld). A value this client's schema does
/// not know: shown as not given, without a cause.
class HotWaterBusyTimesWithheld extends $pb.ProtobufEnum {
  /// Given.
  static const HotWaterBusyTimesWithheld
      HOT_WATER_BUSY_TIMES_WITHHELD_UNSPECIFIED = HotWaterBusyTimesWithheld._(
          0, _omitEnumNames ? '' : 'HOT_WATER_BUSY_TIMES_WITHHELD_UNSPECIFIED');

  /// Too little is learnt yet to tell busy times.
  static const HotWaterBusyTimesWithheld
      HOT_WATER_BUSY_TIMES_WITHHELD_LEARNING = HotWaterBusyTimesWithheld._(
          1, _omitEnumNames ? '' : 'HOT_WATER_BUSY_TIMES_WITHHELD_LEARNING');

  /// A plant outside homes with fewer occupied homes contributing than the minimum (WHO SEES
  /// THEM).
  static const HotWaterBusyTimesWithheld
      HOT_WATER_BUSY_TIMES_WITHHELD_TOO_FEW_HOMES = HotWaterBusyTimesWithheld._(
          2,
          _omitEnumNames ? '' : 'HOT_WATER_BUSY_TIMES_WITHHELD_TOO_FEW_HOMES');

  static const $core.List<HotWaterBusyTimesWithheld> values =
      <HotWaterBusyTimesWithheld>[
    HOT_WATER_BUSY_TIMES_WITHHELD_UNSPECIFIED,
    HOT_WATER_BUSY_TIMES_WITHHELD_LEARNING,
    HOT_WATER_BUSY_TIMES_WITHHELD_TOO_FEW_HOMES,
  ];

  static final $core.List<HotWaterBusyTimesWithheld?> _byValue =
      $pb.ProtobufEnum.$_initByValueList(values, 2);
  static HotWaterBusyTimesWithheld? valueOf($core.int value) =>
      value < 0 || value >= _byValue.length ? null : _byValue[value];

  const HotWaterBusyTimesWithheld._(super.value, super.name);
}

const $core.bool _omitEnumNames =
    $core.bool.fromEnvironment('protobuf.omit_enum_names');
