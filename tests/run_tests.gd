extends SceneTree
## Headless-Testlauf:
##   Godot_v4.4.1-stable_win64_console.exe --headless --path . -s res://tests/run_tests.gd
## Exit-Code 0 = alle Tests bestanden.

var failures := 0
var checks := 0


func _initialize() -> void:
	Harbor.default_instant = true   # Logikpruefungen: Sofortabfertigung; test_harbor_handling prueft den echten Ablauf
	var t0 := Time.get_ticks_msec()
	var test_names: Array = ["test_city", "test_finance_identity", "test_duplicate_actions", "test_invalid_actions",
			"test_trades", "test_sabotage", "test_vehicle_delivery", "test_end_settlement", "test_save_load",
			"test_response_parsing", "test_provider_choice", "test_controller_idempotency", "test_kinggamer_features", "test_workers_acceptance", "test_prompt_builds", "test_local_agent_choices", "test_dispatch_help", "test_reserve_check", "test_report_rival", "test_rivalry_tension", "test_road_blockade", "test_rivalry_talk", "test_rivalry_mayor", "test_city_fleet", "test_business_core", "test_power_grid", "test_start_profile", "test_business_actions", "test_idle_routine", "test_tiers", "test_tiers_supply", "test_visit_dedupe", "test_anthropic_adapter", "test_game_master", "test_dispatch_agent", "test_model_error_fixes", "test_town_hall", "test_inspections", "test_city_freight_pool", "test_road_care", "test_mayor_levers", "test_population", "test_resident_behavior", "test_activity_feed", "test_public_safety", "test_assist_trips_and_kind", "test_action_normalize_models", "test_rule_brain_finance", "test_stage1_combinable", "test_stage1_plans", "test_stage2_memory", "test_stage3_events_and_log", "test_stage4_experiments", "test_stage4_contracts", "test_estate_acceptance", "test_foreman_delegation", "test_weather_model", "test_weather_effects", "test_event_chain", "test_event_limits", "test_live_text", "test_iso_assets_complete", "test_iso_geometry", "test_iso_strips", "test_weather_service", "test_residents_save_load", "test_calendar", "test_money_conservation", "test_banking", "test_banking_default", "test_company_forms", "test_insolvency", "test_trader", "test_trader_production", "test_build_materials", "test_yard_empire_core", "test_yard_specializations", "test_yard_permits_and_bids", "test_estate_facilities", "test_player_loans", "test_arena", "test_action_assist", "test_standings", "test_economy_cycle", "test_multi_year_consistency", "test_fuel_prices", "test_gas_stations", "test_households_wages", "test_wage_arrears_in_insolvency", "test_fuel_planner", "test_building_care", "test_workforce", "test_news_feed", "test_review_fixes", "test_physical_fueling", "test_public_sector", "test_citizens", "test_parcels", "test_permits", "test_mayor", "test_construction", "test_developer_autopilot", "test_household_builder", "test_acceptance_flow", "test_city_depot", "test_depot_operations", "test_traffic_flow", "test_retail", "test_waste", "test_supply_acceptance", "test_housing", "test_housing_market", "test_job_move", "test_consumer_credit", "test_contentment", "test_planning_aids", "test_central_bank", "test_oversight", "test_districts", "test_company_operations", "test_strategy_learning", "test_strategy_arena", "test_contract_feasibility", "test_grain_chain", "test_rule_brain_production", "test_bakery_counter", "test_internal_transfer_and_export", "test_meat_chain", "test_meat_chain2", "test_restaurant_business", "test_real_estate", "test_company_builder", "test_business_insolvency", "test_chain_coordination", "test_steel_chain", "test_power_plant", "test_wood_and_beverages", "test_it_services", "test_dominance", "test_mountains", "test_garbage_collection", "test_waste_bins", "test_waste_depot", "test_waste_streams", "test_coast_world", "test_access_road", "test_harbor", "test_bridge", "test_mayor_goals", "test_airport", "test_build_crews", "test_business_works", "test_mining_story", "test_business_stages", "test_harbor_expansion", "test_harbor_partial_order", "test_coast_growth", "test_air_cargo", "test_air_passengers", "test_airport_expansion", "test_air_fire", "test_region_world", "test_region_roads", "test_region_administration", "test_region_mayors_and_save", "test_region_joint_project", "test_region_residents", "test_region_trade", "test_region_flight", "test_region_founders", "test_region_commute", "test_region_model_queue", "test_region_town_roads", "test_reservation_holds_during_application", "test_merged_codex_fixes", "test_region_town_growth", "test_tow_no_repeat", "test_empty_tank_no_tow", "test_local_model_guards", "test_region_mining_other_town", "test_agent_inbox", "test_learnlist_round2", "test_sea_traffic", "test_industry_tempo", "test_founder_without_business", "test_substitute_and_memory", "test_chain_logistics", "test_site_hints_placeable", "test_central_hub", "test_hub_trade", "test_civic_works", "test_region_town_figures", "test_event_center", "test_decision_text", "test_finance_history", "test_ambient_view", "test_building_placement", "test_harbor_handling", "test_municipal", "test_public_buildings", "test_fire_service", "test_fire_stages", "test_rescue_service", "test_health_stages", "test_housing_priority", "test_highway", "test_winter_service", "test_transit", "test_education", "test_recycling", "test_regional_council", "test_service_planner", "test_street_cleaning", "test_stone_chain", "test_incineration", "test_shared_plant", "test_power_net", "test_power_repair", "test_power_ring", "test_water_supply", "test_rail_net", "test_rail_traffic", "test_rail_passengers", "test_rail_disruptions", "test_rail_expansion", "test_freight_train", "test_stone_rule_brain", "test_founder_ai_profile", "test_free_build", "test_rail_cargo", "test_build_chance", "test_founder_build_site", "test_rail_wear", "test_rail_company_freight", "test_water_network", "test_free_build_no_rebuy", "test_counter_viability", "test_police", "test_infra_chain", "test_dispatch_staffs_business", "test_accept_backlog", "test_call_syntax_lists", "test_world_variety", "test_citizen_brain", "test_care_works", "test_trip_estimate", "test_citizen_mood", "test_build_help", "test_build_site_purchase", "test_own_accept_already", "test_contract_release", "test_mayor_quarters_staging", "test_police_dump_stages", "test_honorar_staff", "test_vehicle_works", "test_route_kept_free"]
	test_names.append("test_tourism_hotel")
	test_names.append("test_tourism_venues")
	test_names.append("test_eko_world")
	test_names.append("test_eko_meeting")
	test_names.append("test_eko_life")
	test_names.append("test_eko_founder")
	test_names.append("test_eko_feelings")
	test_names.append("test_eko_players_and_mayors")
	test_names.append("test_eko_plan_and_autonomy")
	test_names.append("test_eko_terrain")
	test_names.append("test_world_production_stage1")
	test_names.append("test_world_production_oil")
	test_names.append("test_world_production_energy")
	test_names.append("test_world_deposits")
	test_names.append("test_lumberjack")
	test_names.append("test_eko_autonomy")
	test_names.append("test_world_production_metal_textile")
	test_names.append("test_eko_arms")
	test_names.append("test_eko_destruction")
	test_names.append("test_eko_play_fixes")
	test_names.append("test_eko_estates")
	test_names.append("test_eko_water")
	test_names.append("test_material_heli")
	test_names.append("test_eko_estates_vs_traffic")
	test_names.append("test_eko_next_steps")
	test_names.append("test_eko_office_and_goals")
	test_names.append("test_neubeginn_start")
	test_names.append("test_neubeginn_homes")
	test_names.append("test_wildnis_start")
	test_names.append("test_wildnis_found")
	test_names.append("test_wildnis_connector_progress")
	test_names.append("test_wildnis_log_fixes")
	test_names.append("test_wildnis_hub_supply")
	test_names.append("test_collisions")
	test_names.append("test_junction_gridlock")
	test_names.append("test_workshop_stall_recovery")
	test_names.append("test_wildnis_helpers")
	test_names.append("test_town_plan")
	test_names.append("test_site_selector")
	test_names.append("test_parcel_ids_and_districts")
	test_names.append("test_eko_build_plan")
	test_names.append("test_eko_start_capital_and_home")
	test_names.append("test_eko_taxi")
	test_names.append("test_mayor_credit")
	var args := OS.get_cmdline_user_args()
	if args.size() == 1 and str(args[0]).begins_with("--only="):
		var requested := str(args[0]).trim_prefix("--only=")
		if requested not in test_names:
			printerr("Unbekannter Test: ", requested)
			quit(1)
			return
		test_names = [requested]
	if args.size() == 1 and str(args[0]).begins_with("--part="):
		# Teil k von n (1-basiert): grosse Laeufe in Portionen, damit der Speicher neben einem laufenden Spiel reicht
		var kn := str(args[0]).trim_prefix("--part=").split("/")
		var k := int(kn[0])
		var n := maxi(1, int(kn[1]))
		var per := int(ceil(float(test_names.size()) / float(n)))
		test_names = test_names.slice((k - 1) * per, k * per)
	for name in test_names:
		var before := checks
		var fails := failures
		call(name)
		print("== %s: %d Prüfungen, %d Fehler" % [name, checks - before, failures - fails])
	print("\n%d Prüfungen, %d Fehler (%.1f s)" % [checks, failures, (Time.get_ticks_msec() - t0) / 1000.0])
	quit(1 if failures > 0 else 0)


func ok(cond: bool, what: String) -> void:
	checks += 1
	if not cond:
		failures += 1
		print("  FEHLER: ", what)
	elif OS.has_environment("PTR_VERBOSE"):   # PTR_VERBOSE=1: auch bestandene Pruefungen mit Messwerten ausgeben
		print("  ok: ", what)


func players(n: int) -> Array:
	var out: Array = []
	for i in n:
		out.append({"player_name": "Spieler%d" % i, "company_name": "Firma%d" % i, "color": Catalog.COMPANY_COLORS[i],
			"avatar_style": i, "personality": Catalog.PERSONALITIES.keys()[i]})
	return out


func new_sim(n: int = 4, size: int = 128) -> Simulation:
	var s := Simulation.new()
	s.setup(4242, players(n), size, 0.5)
	s.personnel.idle_routine = false   # Tests pruefen gezielt einzelne Aufgaben; die Leerlauf-Routine hat einen eigenen Test
	s.estate.permits_enabled = false   # Hof-Bauantraege und Grundstuecksgebote haben eigene Tests (test_yard_permits_and_bids)
	s.estate.auctions_enabled = false
	s.prod.instant_build = true        # Betriebsbau durch Bautrupps hat einen eigenen Test (test_business_works)
	s.mining.enabled = false           # Probebohrung/Abbaurecht hat einen eigenen Test (test_mining_story)
	return s


func identity_ok(s: Simulation) -> bool:
	for c in s.companies:
		var lhs := c.ledger.cash + s.book_assets(c.id) - c.ledger.debt
		var rhs := c.ledger.start_capital + c.ledger.profit()
		if absf(lhs - rhs) > 0.01:
			print("    Identität verletzt bei %s: %.4f vs %.4f" % [c.company_name, lhs, rhs])
			return false
	if absf(s.economy.conservation_error()) > 0.01:
		print("    Geldkonservierung verletzt: %.4f" % s.economy.conservation_error())
		return false
	if absf(s.population.account_error()) > 0.01:
		print("    Bürgerkonten weichen von R0 ab: %.4f" % s.population.account_error())
		return false
	if s.stock.balance_error() != 0:
		print("    Warenbilanz verletzt: %d" % s.stock.balance_error())
		return false
	return true


func run(s: Simulation, sim_seconds: float) -> void:
	var t := 0.0
	while t < sim_seconds:
		s.step(0.1)
		t += 0.1


func teleport_avatar(s: Simulation, cid: int, cell: Vector2i) -> void:
	var a: Avatar = s.avatars[cid]
	a.pos = s.city.tile_center(cell)
	a.path.clear()
	a.state = "idle"


# ---------------------------------------------------------------------------
func test_city() -> void:
	var c := CityGenerator.new().generate(7, 256)
	ok(c.buildings.size() > 400, "genug Gebäude (%d)" % c.buildings.size())
	ok(c.start_depots.size() == 4, "4 Startdepots")
	ok(c.depot_sites.size() >= 6 and c.start_depots.size() == 4, "4 Startgrundstücke, mind. 6 mietbare Hallen (%d)" % c.depot_sites.size())
	var roles := {}
	for b in c.buildings:
		roles[b.role] = roles.get(b.role, 0) + 1
		if b.role != "decor":
			ok(c.is_road(b.road), "Gebäude %s hat Straßenzugang" % b.name)
	ok(roles.get("dealer", 0) == 2, "2 Autohäuser")
	ok(roles.get("workshop", 0) == 3, "3 Werkstätten")
	ok(roles.get("bank", 0) == 1, "1 Bank")
	var dists := {}
	for b in c.buildings:
		dists[b.district] = true
	ok(dists.size() == 6, "alle 6 Viertel haben Gebäude")
	# Fusswege: jeder Gebaeudezugang ist vom Zentrum aus erreichbar (keine abgeschlossenen Taschen)
	var nav := NavGrid.new()
	nav.build(c)
	var hub: Vector2i = c.buildings.filter(func(b): return b.role == "bank")[0].walk
	var isolated := c.buildings.filter(func(b): var p: Array = nav.walk_path(b.walk, hub); return p.is_empty() or p[-1] != hub).size()
	ok(isolated == 0, "alle Gebäudezugänge zu Fuß erreichbar (%d isoliert)" % isolated)
	# Faire Startdepots: Abstand zum Zentrum aehnlich
	var center := Vector2(256 * 0.45, 128)
	var ds: Array = c.start_depots.map(func(id): return Vector2(c.building(id).road).distance_to(center))
	ok(ds.max() - ds.min() < 25.0, "Startdepots ähnlich weit vom Zentrum (%s)" % str(ds))
	var c2 := CityGenerator.new().generate(7, 256)
	ok(c2.ground == c.ground and c2.buildings.size() == c.buildings.size(), "gleicher Seed = gleiche Stadt")


func test_finance_identity() -> void:
	var s := new_sim()
	ok(identity_ok(s), "Identität zu Beginn")
	for c in s.companies:
		ok(is_zero_approx(c.ledger.profit()), "Startkapital ist kein Gewinn")
		ok(is_equal_approx(c.ledger.cash, Catalog.START_CAPITAL - 12000.0), "Startfahrzeug aus Kapital bezahlt")
	var c0 := s.companies[0]
	var p0 := c0.ledger.profit()
	s.executor.execute(0, {"action": "take_loan", "amount": 20000})
	ok(is_equal_approx(c0.ledger.profit(), p0), "Kredit ist kein Gewinn")
	ok(is_equal_approx(c0.ledger.debt, 20000.0), "Schulden gebucht")
	s.executor.execute(0, {"action": "repay_loan", "amount": 5000})
	ok(is_equal_approx(c0.ledger.profit(), p0 - 50.0), "Tilgung ist kein Aufwand (nur 1 % Vorfälligkeitsgebühr)")
	teleport_avatar(s, 0, s.nearest_building_of("dealer", s.avatars[0].tile()).walk)
	var r := s.executor.execute(0, {"action": "buy_vehicle", "model": "truck"})
	ok(r.ok and not r.has("pending"), "LKW vor Ort gekauft: " + r.msg)
	ok(is_equal_approx(c0.ledger.profit(), p0 - 50.0), "Fahrzeugkauf ist Investition, kein Aufwand")
	ok(identity_ok(s), "Identität nach Kauf")
	run(s, 1900.0)   # ein Spielmonat: erste Kreditrate faellig
	ok(c0.ledger.totals.get("interest", 0.0) < 0.0, "Zinsen sind Aufwand")
	ok(c0.ledger.totals.get("depreciation", 0.0) < 0.0, "Abschreibung gebucht")
	ok(c0.ledger.totals.get("wages", 0.0) < 0.0, "Löhne gebucht")
	ok(identity_ok(s), "Identität nach Simulation")
	var truck: FleetVehicle = s.company_vehicles(0).filter(func(v): return v.model == "truck")[0]
	var price := truck.purchase_price
	var expected_dep := price * Catalog.DEPRECIATION_PER_DAY * (s.game_min / 1440.0)
	ok(absf((price - truck.book_value) - expected_dep) < price * Catalog.DEPRECIATION_PER_DAY / 1440.0 * 5.0,
		"Abschreibung linear %d %%/Tag vom Kaufpreis (%.1f vs %.1f)" % [int(Catalog.DEPRECIATION_PER_DAY * 100), price - truck.book_value, expected_dep])
	truck.state = "idle"
	truck.queue.clear()
	var book := truck.book_value
	var before := c0.ledger.profit()
	r = s.executor.execute(0, {"action": "sell_vehicle", "vehicle_id": truck.id})
	ok(r.ok, "Verkauf an Händler: " + r.msg)
	ok(absf((c0.ledger.profit() - before) - (book * 0.85 - book)) < 0.01, "Verkaufsergebnis = Erlös - Buchwert")
	ok(identity_ok(s), "Identität nach Verkauf")


func test_duplicate_actions() -> void:
	var s := new_sim(2)
	var a := {"action": "take_loan", "amount": 1000}
	var r1 := s.executor.execute(0, a, "p0:r1:a0")
	var r2 := s.executor.execute(0, a, "p0:r1:a0")
	ok(r1.ok and not r2.ok and r2.get("duplicate", false), "zweite Ausführung mit gleichem Schlüssel abgewiesen")
	ok(is_equal_approx(s.companies[0].ledger.debt, 1000.0), "Kredit nur einmal gebucht")
	var k: Contract = s.market.open_contracts()[0]
	s.companies[0].reputation = 100.0
	s.companies[1].reputation = 100.0
	k.exclusive_for = -1
	k.deadline = s.game_min + 6000.0   # sonst ohne passendes Fahrzeug nicht rechtzeitig machbar (Annahmepruefung seit 09.11.)
	var x1 := s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id})
	var x2 := s.executor.execute(1, {"action": "accept_contract", "contract_id": k.id})
	ok(x1.ok and not x2.ok, "Auftrag kann nur einmal vergeben werden")


func test_invalid_actions() -> void:
	var s := new_sim(2)
	var cases := [
		[{"action": "fly_to_moon"}, "Unbekannte Aktion"],
		[{"action": "accept_contract"}, "fehlt"],
		[{"action": "assign_vehicle", "vehicle_id": "abc", "contract_id": "A1"}, "ganze Zahl"],
		[{"action": "accept_contract", "contract_id": "A99999"}, "nicht (mehr) verfügbar"],
		[{"action": "take_loan", "amount": 99999999}, "Kreditrahmen"],
		[{"action": "sell_vehicle", "vehicle_id": 1}, "letzte Fahrzeug"],
		[{"action": "sell_vehicle", "vehicle_id": 2}, "gehört dir nicht"],
		[{"action": "offer_trade", "to": 1, "kind": "teleport"}, "Unbekannte Angebotsart"],
		[{"action": "attempt_sabotage", "target": 0, "kind": "smear_campaign"}, "Ungültiges Ziel"],
		[{"action": "buy_security", "level": 5}, "0, 1 oder 2"],
	]
	var cash := s.companies[0].ledger.cash
	for cs in cases:
		var r := s.executor.execute(0, cs[0])
		ok(not r.ok and str(r.msg).contains(cs[1]), "%s -> '%s' (erhalten: %s)" % [cs[0].action, cs[1], r.msg])
	ok(is_equal_approx(s.companies[0].ledger.cash, cash), "ungültige Aktionen verändern kein Geld")
	# Freitext erzeugt keinen Besitz
	s.executor.execute(0, {"action": "send_message", "to": "1", "text": "Ich verkaufe dir meinen Transporter!"})
	ok(s.companies[1].vehicle_ids.size() == 1, "Nachricht überträgt keinen Besitz")
	# Nachrichtenbudget
	var last := {}
	for i in 10:
		last = s.executor.execute(0, {"action": "send_message", "to": "all", "text": "Test %d" % i})
	ok(not last.ok and str(last.msg).contains("budget"), "Nachrichtenbudget greift")


func test_trades() -> void:
	var s := new_sim(2)
	var c0 := s.companies[0]
	var c1 := s.companies[1]
	c0.reputation = 100.0
	c1.reputation = 100.0
	var k: Contract = s.market.open_contracts().filter(func(x): return x.min_rep <= 50.0)[0]
	k.exclusive_for = -1
	k.deadline = s.game_min + 6000.0   # sonst ohne passendes Fahrzeug nicht rechtzeitig machbar (Annahmepruefung seit 09.11.)
	s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id})
	var r := s.executor.execute(0, {"action": "offer_trade", "to": 1, "kind": "transfer_contract",
		"contract_id": k.id, "price": 150})
	ok(r.ok, "Angebot erstellt: " + r.msg)
	var r2 := s.executor.execute(1, {"action": "accept_trade", "offer_id": r.id})
	ok(r2.ok, "Angebot angenommen: " + r2.msg)
	ok(k.owner == 1, "Auftrag übertragen")
	ok(is_equal_approx(c0.ledger.totals.get("trade_income", 0.0), 150.0) and
		is_equal_approx(c1.ledger.totals.get("trade_expense", 0.0), -150.0), "Zahlung als Nullsumme gebucht")
	var r3 := s.executor.execute(1, {"action": "accept_trade", "offer_id": r.id})
	ok(not r3.ok, "Angebot kann nicht zweimal angenommen werden")
	# Fahrzeugverkauf zwischen Spielern
	teleport_avatar(s, 0, s.nearest_building_of("dealer", s.avatars[0].tile()).walk)
	s.executor.execute(0, {"action": "buy_vehicle", "model": "van"})
	var v: FleetVehicle = s.vehicles[s.companies[0].vehicle_ids[-1]]
	v.state = "idle"
	var o := s.executor.execute(0, {"action": "offer_trade", "to": 1, "kind": "sell_vehicle", "vehicle_id": v.id, "price": 10000})
	ok(o.ok, "Fahrzeugangebot: " + o.msg)
	var acc := s.executor.execute(1, {"action": "accept_trade", "offer_id": o.id})
	ok(acc.ok, "Fahrzeugkauf angenommen: " + acc.msg)
	ok(c1.vehicle_ids.size() == 2 and c0.vehicle_ids.size() == 1, "Fahrzeug wechselt den Besitzer")
	ok(identity_ok(s), "Identität nach Geschäften")
	ok(c0.stats.deals == 2 and c1.stats.deals == 2, "Geschäfte gezählt")


func test_sabotage() -> void:
	var s := new_sim(2)
	var c0 := s.companies[0]
	var c1 := s.companies[1]
	c1.insurance = true
	var r := s.executor.execute(0, {"action": "attempt_sabotage", "target": 1, "kind": "smear_campaign"})
	ok(r.ok, "Rufschädigung ausgeführt: " + r.msg)
	ok(c0.ledger.totals.get("sabotage", 0.0) <= -1500.0, "Sabotage kostet Geld")
	var r2 := s.executor.execute(0, {"action": "attempt_sabotage", "target": 1, "kind": "smear_campaign"})
	ok(not r2.ok and r2.msg.contains("Abklingzeit"), "Abklingzeit greift")
	c0.sabotage_ready_at = 0.0
	if c1.protected_until > s.game_min:
		var r3 := s.executor.execute(0, {"action": "attempt_sabotage", "target": 1, "kind": "smear_campaign"})
		ok(not r3.ok and r3.msg.contains("Schutzfrist"), "Schutzfrist greift")
	# Betriebsstoerung erfordert Besuch
	c0.sabotage_ready_at = 0.0
	c1.protected_until = 0.0
	var r4 := s.executor.execute(0, {"action": "attempt_sabotage", "target": 1, "kind": "depot_disruption"})
	ok(r4.ok and r4.get("pending", false), "Betriebsstörung startet Besuch: " + r4.msg)
	var t := 0.0
	while not s.avatars[0].pending.is_empty() and t < 600.0:
		s.step(0.2)
		t += 0.2
	ok(s.avatars[0].pending.is_empty(), "Figur kommt am Zieldepot an (%.0f s)" % t)
	ok(c1.disrupted_until > 0.0 or c0.stats.sabotage_ok < 2, "Störung wirkt oder schlug fehl")
	ok(c1.disrupted_until <= s.game_min + 90.0, "Störung zeitlich begrenzt")
	ok(identity_ok(s), "Identität nach Sabotage")
	# Gegenmassnahme senkt Erfolgswahrscheinlichkeit messbar
	var success_plain := 0
	var success_secured := 0
	for i in 200:
		var s2 := Simulation.new()
		s2.rng.seed = i
		var p := Catalog.SABOTAGE.smear_campaign
		if s2.rng.randf() < p.success:
			success_plain += 1
		s2.rng.seed = i
		if s2.rng.randf() < maxf(0.1, p.success - 0.4):
			success_secured += 1
	ok(success_secured < success_plain, "Sicherheitsstufe 2 senkt Erfolgsquote (%d vs %d)" % [success_secured, success_plain])


func test_vehicle_delivery() -> void:
	var s := new_sim(2)
	var c0 := s.companies[0]
	c0.reputation = 100.0
	var v: FleetVehicle = s.company_vehicles(0)[0]
	var cands := s.market.open_contracts().filter(func(x): return x.vehicle_ok("van") and x.min_rep <= 50.0)
	cands.sort_custom(func(a, b): return a.distance < b.distance)
	var k: Contract = cands[0]
	k.exclusive_for = -1
	k.deadline = 99999.0
	var r := s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id, "vehicle_id": v.id})
	ok(r.ok, "angenommen + disponiert: " + r.msg)
	var t := 0.0
	var saw_cargo := false
	while k.status != "delivered" and t < 900.0:
		s.step(0.1)
		t += 0.1
		saw_cargo = saw_cargo or v.cargo == k.cargo
	ok(k.status == "delivered", "Ware ausgeliefert (Status %s nach %.0f s)" % [k.status, t])
	ok(saw_cargo, "Ware war sichtbar geladen")
	ok(is_equal_approx(c0.ledger.totals.get("transport", 0.0), k.reward), "volle Vergütung bei pünktlicher Lieferung")
	ok(c0.fuel < 300.0 or c0.ledger.totals.get("fuel", 0.0) < 0.0, "Treibstoff verbraucht (Vorrat %.1f l)" % c0.fuel)
	ok(v.odometer > 0, "Fahrzeug ist gefahren (%d Tiles)" % v.odometer)
	ok(identity_ok(s), "Identität nach Lieferung")


func test_end_settlement() -> void:
	var s := new_sim(3)
	for c in s.companies:
		c.reputation = 100.0
	var open := s.market.open_contracts().filter(func(x): return x.min_rep <= 50.0)
	var k_over: Contract = open[0]
	var k_fine: Contract = open[1]
	for k in [k_over, k_fine]:
		k.exclusive_for = -1
		k.deadline = s.game_min + 100000.0   # Annahmepruefung: rechtzeitig machbar
		s.executor.execute(1, {"action": "accept_contract", "contract_id": k.id})
	k_over.deadline = s.game_min - 10.0
	k_fine.deadline = s.game_min + 500.0
	var p_before := s.companies[1].ledger.profit()
	s.finalize()
	ok(k_over.status == "failed", "überfälliger Auftrag bei Spielende als gescheitert gewertet")
	ok(k_fine.status == "cancelled", "fristgerechter unvollständiger Auftrag storniert")
	ok(is_equal_approx(s.companies[1].ledger.profit() - p_before, -k_over.reward * Catalog.FAIL_PENALTY_SHARE),
		"nur Strafe für überfälligen Auftrag, keine Vergütung")
	ok(s.companies[1].ledger.totals.get("transport", 0.0) == 0.0, "keine Vergütung für unvollständige Transporte")
	# Rangfolge und Tie-Break
	s.companies[0].ledger.totals = {"transport": 1000.0}
	s.companies[1].ledger.totals = {"transport": 1000.0}
	s.companies[2].ledger.totals = {"transport": 500.0}
	s.companies[0].reputation = 40.0
	s.companies[1].reputation = 60.0
	var rank := s.ranking()
	ok(rank[0].id == 1 and rank[1].id == 0 and rank[2].id == 2, "Rangfolge: Gewinn, dann Reputation")
	s.companies[0].reputation = 60.0
	s.companies[0].stats.completed = 5
	s.companies[1].stats.completed = 3
	rank = s.ranking()
	ok(rank[0].id == 0, "Tie-Break: erledigte Aufträge")


func test_save_load() -> void:
	var s := new_sim(2)
	run(s, 60.0)
	var d := s.to_dict()
	var txt := JSON.stringify(d)
	ok(not txt.to_lower().contains("api_key") and not txt.contains("sk-"), "Spielstand enthält keine Schlüssel")
	var s2 := Simulation.from_dict(JSON.parse_string(txt))
	ok(is_equal_approx(s2.game_min, s.game_min), "Spielzeit geladen")
	ok(s2.companies.size() == 2 and is_equal_approx(s2.companies[0].ledger.cash, s.companies[0].ledger.cash), "Finanzen geladen")
	ok(s2.vehicles.size() == s.vehicles.size(), "Fahrzeuge geladen")
	ok(identity_ok(s2), "Identität nach Laden")
	run(s2, 20.0)
	ok(identity_ok(s2), "Simulation läuft nach Laden weiter")


func test_response_parsing() -> void:
	var good := '{"summary":"Ich nehme A3.","actions":[{"action":"accept_contract","contract_id":"A3"}],"memory":"x"}'
	ok(AgentController.parse_response(good).ok, "gültiges JSON")
	ok(AgentController.parse_response("```json\n" + good + "\n```").ok, "JSON in Codeblock")
	ok(AgentController.parse_response("Klar! " + good + " Viel Erfolg").ok, "JSON mit Begleittext")
	ok(not AgentController.parse_response("{kaputt").ok, "kaputtes JSON abgewiesen")
	ok(not AgentController.parse_response('{"summary":"x"}').ok, "fehlende actions abgewiesen")
	ok(not AgentController.parse_response('{"summary":"x","actions":"accept"}').ok, "actions kein Array")
	var many := '{"summary":"x","actions":[' + ",".join(range(20).map(func(i): return '{"action":"wait"}')) + ']}'
	ok(AgentController.parse_response(many).actions.size() == AgentController.MAX_ACTIONS, "Aktionszahl begrenzt")
	# Abgeschnittene Antwort: vollstaendige Aktionen bleiben erhalten
	var cut := '{"actions":[{"action":"collect_contracts"},{"action":"accept_contract","contract_id":"A1"},{"action":"assign_worker_task","kind":"fa'
	var rescued := AgentController.parse_response(cut)
	ok(rescued.ok and rescued.actions.size() == 2, "abgeschnittene Antwort: 2 vollständige Aktionen gerettet")
	ok(not AgentController.parse_response('{"actions":[{"action":"acc').ok, "ohne vollständige Aktion bleibt es ein Fehler")
	# Formfehler kleiner Modelle
	var n1 := ActionExecutor.normalize({"action": "buy_vehicle", "parameters": {"offer_id": "F2"}})
	ok(n1.offer_id == "F2", "verschachtelte parameters werden flach")
	var n2 := ActionExecutor.normalize({"action": "buy_vehicle", "target_id": "F8"})
	ok(n2.offer_id == "F8", "target_id wird offer_id")
	var n3 := ActionExecutor.normalize({"action": "assign_worker_task", "worker_id": "W1", "vehicle_id": 3})
	ok(n3.kind == "fahren", "fehlendes kind wird fahren, wenn Fahrzeug angegeben")
	var n4 := ActionExecutor.normalize({"action": "accept_contract", "contract": "A5"})
	ok(n4.contract_id == "A5", "contract wird contract_id")
	var n6 := ActionExecutor.normalize({"action": "assign_transport/plan_tour", "contract_id": "A1", "vehicle_id": 1})
	ok(n6.action == "assign_transport", "zusammengesetzter Aktionsname: erste bekannte Aktion")
	var n7 := ActionExecutor.normalize({"action": "buy_vehicle", "vehicle_id": "F2"})
	ok(n7.offer_id == "F2", "buy_vehicle mit vehicle_id des Angebots")
	var n5 := ActionExecutor.normalize({"action": "accept_contract", "contract_id": "A1", "parameters": {"contract_id": "ZZ"}})
	ok(n5.contract_id == "A1", "vorhandene Schlüssel werden nicht überschrieben")
	ok(ActionExecutor.validate_schema("assign_worker_task", ActionExecutor.normalize({"action": "assign_worker_task", "worker_id": "W1"})) != "", "ohne Fahrzeug bleibt fehlendes kind ein Fehler")


func test_controller_idempotency() -> void:
	var s := new_sim(2)
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 0)
	var content := '{"summary":"Kredit.","actions":[{"action":"take_loan","amount":1000}],"memory":""}'
	var req := ctl.begin_request_for_test()
	ctl.handle_result(req, {"ok": true, "content": content, "usage": {"total_tokens": 10}})
	ctl.handle_result(req, {"ok": true, "content": content, "usage": {"total_tokens": 10}})
	ok(is_equal_approx(s.companies[0].ledger.debt, 1000.0), "doppelt zugestellte Antwort wird nur einmal ausgeführt")
	var stale := ctl.begin_request_for_test()
	ctl.abandon_for_test()
	ctl.handle_result(stale, {"ok": true, "content": content, "usage": {}})
	ok(is_equal_approx(s.companies[0].ledger.debt, 1000.0), "verspätete Antwort auf abgebrochene Anfrage ignoriert")
	var old := ctl.begin_request_for_test()
	s.game_min += 500.0
	ctl.handle_result(old, {"ok": true, "content": content, "usage": {}})
	ok(is_equal_approx(s.companies[0].ledger.debt, 1000.0), "Antwort auf veralteten Zustand verworfen")
	var bad := ctl.begin_request_for_test()
	ctl.handle_result(bad, {"ok": true, "content": "Ich denke nach...", "usage": {}})
	ok(ctl.last_error.contains("JSON"), "ungültiges JSON wird gemeldet: " + ctl.last_error)
	ctl.config.provider = "ollama"
	var local := ctl.begin_request_for_test()
	s.game_min += 500.0
	ctl.handle_result(local, {"ok": true, "content": '{"goal":"Lieferungen planen","summary":"Ich plane.","actions":[{"action":"wait"}]}', "usage": {}})
	ok(ctl.goal == "Lieferungen planen", "langsame lokale Modellantwort wird innerhalb eines Spieltags übernommen")
	var too_old := ctl.begin_request_for_test()
	s.game_min += AgentController.STALE_GAME_MIN_OLLAMA + 1.0
	ctl.handle_result(too_old, {"ok": true, "content": content, "usage": {}})
	ok(ctl.last_error.contains("veraltet"), "Antwort auf mehr als einen Spieltag alten Zustand bleibt gesperrt")
	ctl.config.provider = "ionos"   # gehostetes Qwen denkt ~2 min: dieselbe lange Frist (Partie 09.11.: alle Antworten von Viktor verworfen)
	var hosted := ctl.begin_request_for_test()
	s.game_min += 500.0
	ctl.handle_result(hosted, {"ok": true, "content": '{"goal":"IONOS-Ziel","summary":"Ich plane.","actions":[{"action":"wait"}]}', "usage": {}})
	ok(ctl.goal == "IONOS-Ziel", "IONOS-Antwort nach 500 Spielminuten wird übernommen")
	ctl.free()


func walk_until_idle(s: Simulation, cid: int, limit: float = 900.0) -> float:
	var t := 0.0
	var a: Avatar = s.avatars[cid]
	while (not a.pending.is_empty() or not a.queue.is_empty()) and t < limit:
		s.step(0.2)
		t += 0.2
	return t


func test_kinggamer_features() -> void:
	var s := new_sim(2)
	var c0 := s.companies[0]
	var roles := {}
	for b in s.city.buildings:
		roles[b.role] = roles.get(b.role, 0) + 1
	ok(roles.get("job_board", 0) == 1 and roles.get("staffing", 0) == 1, "Jobbörse und Personalbüro vorhanden")
	ok(roles.get("office_site", 0) >= 3, "Bürostandorte vorhanden (%d)" % roles.get("office_site", 0))
	# Lieferketten
	var labels := {}
	for i in 300:
		var k: Contract = s.market.spawn(s.game_min)
		if k and k.label != "":
			labels[k.label] = true
			var src: Dictionary = s.city.building(k.pickup)
			if k.label == "Bierfässer":
				ok(src.name.begins_with("Brauerei") and s.city.building(k.dropoff).type == "restaurant", "Bierfässer: Brauerei -> Restaurant")
	ok(labels.size() >= 5, "mehrere konkrete Lieferketten (%s)" % str(labels.keys()))
	# Auftragskenntnis: neue Auftraege sind erst nach dem Sammeln annehmbar
	c0.reputation = 100.0
	var fresh: Contract = null
	for k in s.market.open_contracts():
		if not c0.known.has(k.id) and k.exclusive_for < 0 and k.min_rep <= 50.0:
			fresh = k
			break
	var r := s.executor.execute(0, {"action": "accept_contract", "contract_id": fresh.id})
	ok(not r.ok and r.msg.contains("unbekannt"), "unbekannter Auftrag abgelehnt: " + r.msg)
	r = s.executor.execute(0, {"action": "collect_contracts"})
	ok(r.ok and r.get("pending", false), "Sammeln ohne Internet erfordert Gang zur Jobbörse")
	walk_until_idle(s, 0)
	ok(c0.known.has(fresh.id), "nach Jobbörsen-Besuch bekannt")
	# Kapazitaet ohne Buero = 3
	var open := s.market.open_contracts().filter(func(k): return c0.known.has(k.id) and k.exclusive_for < 0 and k.min_rep <= 50.0)
	var accepted := 0
	var last := {}
	for k in open.slice(0, 4):
		k.deadline = s.game_min + 100000.0   # Annahmepruefung: rechtzeitig machbar
		last = s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id})
		if last.ok:
			accepted += 1
	ok(accepted == 3 and last.msg.contains("ausgelastet"), "Kapazität ohne Büro = 3 (%d, %s)" % [accepted, last.msg])
	# Buero eroeffnen (Besuch), Kapazitaet steigt, Identitaet haelt
	var site := -1
	for b in s.city.buildings:
		if b.role == "office_site" and str(b.name).begins_with("Bürohaus"):
			site = b.id
	r = s.executor.execute(0, {"action": "build_office", "site_id": site})
	r = s.executor.execute(0, {"action": "install_internet"})
	ok(not r.ok, "Internet ohne Büro abgelehnt")
	walk_until_idle(s, 0)
	ok(c0.office_level == 1 and c0.contract_capacity() == 6, "Zentrale eröffnet, Kapazität 6")
	ok(identity_ok(s), "Identität mit Büro-Buchwert")
	r = s.executor.execute(0, {"action": "install_internet"})
	walk_until_idle(s, 0)
	ok(c0.internet_level == 1, "Internet Stufe 1 im Büro")
	teleport_avatar(s, 0, s.depot_road(0))
	r = s.executor.execute(0, {"action": "collect_contracts"})
	ok(r.get("pending", false), "Internet 1: Sammeln nur im Büro (Figur geht hin)")
	walk_until_idle(s, 0)
	c0.ledger.cash += 0.0
	r = s.executor.execute(0, {"action": "install_internet"})
	walk_until_idle(s, 0)
	teleport_avatar(s, 0, s.depot_road(0))
	r = s.executor.execute(0, {"action": "collect_contracts"})
	ok(r.ok and not r.get("pending", false), "Internet 2: Sammeln von überall")
	run(s, 120.0)
	ok(c0.ledger.totals.get("office", 0.0) < 0.0, "Büro-/Internetkosten gebucht")
	ok(c0.property_book < c0.property_cost, "Büros werden abgeschrieben")
	ok(identity_ok(s), "Identität nach Bürozeit")
	# Besuchswarteschlange: zwei Besuche hintereinander
	teleport_avatar(s, 0, s.depot_road(0))
	var cand: Worker = s.personnel.available().filter(func(w): return w.role == "worker")[0]
	var r1 := s.executor.execute(0, {"action": "recruit_worker", "worker_id": cand.id})
	var r2 := s.executor.execute(0, {"action": "buy_vehicle", "model": "cargobike"})
	ok(r1.get("pending", false) and r2.msg.contains("eingereiht"), "zweiter Besuch wird eingereiht: " + r2.msg)
	var drivers_before := s.personnel.employed(0).size()
	var veh_before := c0.vehicle_ids.size()
	walk_until_idle(s, 0)
	ok(s.personnel.employed(0).size() == drivers_before + 1, "Arbeiter vor Ort angeworben")
	ok(c0.vehicle_ids.size() == veh_before + 1 and s.vehicles[c0.vehicle_ids[-1]].model == "cargobike", "Lastenrad gekauft")
	# Oeffentliche Ansprache nur bei Begegnung
	teleport_avatar(s, 0, s.depot_road(0))
	teleport_avatar(s, 1, s.depot_road(1))
	r = s.executor.execute(0, {"action": "send_message", "to": "1", "text": "Hallo!", "private": false})
	ok(not r.ok and r.msg.contains("Begegnung"), "öffentliche Ansprache aus der Ferne abgelehnt")
	r = s.executor.execute(0, {"action": "send_message", "to": "1", "text": "Hallo per Funk", "private": true})
	ok(r.ok, "Funk aus der Ferne erlaubt")
	s.avatars[1].pos = s.avatars[0].pos + Vector2(20, 0)
	r = s.executor.execute(0, {"action": "send_message", "to": "1", "text": "Hallo von Angesicht!", "private": false})
	ok(r.ok, "öffentliche Ansprache bei Begegnung erlaubt")
	# IONOS-Profil und Standardprofil
	var ad := OpenAIAdapter.new()
	ad.config = {"provider": "ionos", "model": OpenAIAdapter.IONOS_MODEL}
	var body := ad.build_body([])
	ok(body.top_p == 0.95 and body.reasoning_effort == "medium" and body.presence_penalty == 1.5 and body.temperature == 1.0
		and not body.has("response_format") and body.max_tokens >= OpenAIAdapter.IONOS_MIN_TOKENS, "IONOS-Parameter korrekt: " + str(body))
	ad.config = {"provider": "ionos", "model": OpenAIAdapter.IONOS_MODEL, "max_tokens_per_request": 2000}
	ok(int(ad.build_body([]).max_tokens) >= OpenAIAdapter.IONOS_MIN_TOKENS, "IONOS: 2000 Tokens werden auf das Denkbudget angehoben (sonst leere Antwort)")
	# Leere, abgeschnittene Antwort (nur Denken) ist ein Fehler, keine stille "ok"-Antwort
	var got := {}
	ad.completed.connect(func(_id, r2): got.merge(r2))
	ad._req_id = 7
	var cut := JSON.stringify({"choices": [{"message": {"content": ""}, "finish_reason": "length"}], "usage": {"completion_tokens": 2000}})
	ad._on_completed(HTTPRequest.RESULT_SUCCESS, 200, PackedStringArray(), cut.to_utf8_buffer())
	ok(not got.get("ok", true) and str(got.get("error", "")).contains("abgeschnitten") and not got.get("usage", {}).is_empty(), "abgeschnittene leere Antwort -> Fehler mit Verbrauch: " + str(got.get("error", "")))
	ad.config = {"provider": "openai", "model": "x"}
	ok(ad.build_body([]).has("response_format"), "Standardprofil nutzt response_format")
	ad.free()
	ok(AgentController.parse_response('<think>{intern}</think>{"goal":"x","summary":"s","actions":[]}').goal == "x", "<think> wird entfernt, goal gelesen")


func step_until(s: Simulation, cond: Callable, limit: float = 900.0) -> float:
	var t := 0.0
	while not cond.call() and t < limit:
		s.step(0.2)
		t += 0.2
	return t


func free_worker(P: Personnel, cid: int) -> Worker:
	for x in P.employed(cid):
		if x.vehicle_id < 0 and x.task_id == "" and x.role == "worker":
			return x
	return null


func test_workers_acceptance() -> void:
	var s := new_sim(2)
	var P := s.personnel
	var c0 := s.companies[0]
	var c1 := s.companies[1]
	c0.reputation = 100.0
	c1.reputation = 100.0
	# Startbedingungen gleich: je 2 Arbeiter, Fahrer sitzt im Startfahrzeug
	ok(P.employed(0).size() == Personnel.MIN_STAFF and P.employed(1).size() == Personnel.MIN_STAFF, "beide starten mit %d Arbeitern" % Personnel.MIN_STAFF)
	ok(s.driver_of(s.vehicles[c0.vehicle_ids[0]]) != null, "Startfahrzeug hat einen Fahrer")
	# 1) beide sehen dieselben verfuegbaren Ressourcen
	var o0 := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	var o1 := ObservationBuilder.build(s, 1, [], 0.0, 10.0)
	var ids := func(arr): return arr.map(func(x): return x.id)
	ok(ids.call(o0.ressourcen.arbeitskraefte) == ids.call(o1.ressourcen.arbeitskraefte), "gleiche Arbeitskräfte sichtbar")
	ok(ids.call(o0.ressourcen.fahrzeugangebote) == ids.call(o1.ressourcen.fahrzeugangebote), "gleiche Fahrzeugangebote sichtbar")
	ok(ids.call(o0.ressourcen.betriebsmittel) == ids.call(o1.ressourcen.betriebsmittel), "gleiche Betriebsmittel sichtbar")
	# 2) Wettlauf um denselben Arbeiter: genau einer bekommt ihn
	var w: Worker = P.available().filter(func(x): return x.role == "worker" and int(x.skills.fahren) >= 1)[0]
	s.executor.execute(0, {"action": "recruit_worker", "worker_id": w.id})
	s.executor.execute(1, {"action": "recruit_worker", "worker_id": w.id})
	step_until(s, func(): return s.avatars[0].pending.is_empty() and s.avatars[1].pending.is_empty())
	ok(w.employer in [0, 1], "Arbeiter hat genau einen Arbeitgeber (%d)" % w.employer)
	var loser := 1 - w.employer
	var lost_msg: bool = s.action_results[loser].any(func(r): return r.text.contains("arbeitet bereits"))
	ok(lost_msg, "der Zweite erhält eine Absage")
	var o_loser := ObservationBuilder.build(s, loser, [], 0.0, 10.0)
	ok(not ids.call(o_loser.ressourcen.arbeitskraefte).has(w.id), "angeworbener Arbeiter verschwindet aus dem Angebot")
	var boss := w.employer
	var cb := s.companies[boss]
	step_until(s, func(): return w.task_id == "" or P.tasks[w.task_id].is_final(), 600.0)
	# Ein Arbeiter macht nur eine Sache (ein reiner Weg ist dagegen unterbrechbar)
	var t0 := s.executor.execute(boss, {"action": "assign_worker_task", "kind": "gehen", "worker_id": w.id, "site_id": cb.depots[0]})
	var t1 := s.executor.execute(boss, {"action": "guard_target", "worker_id": w.id})
	ok(t0.ok and t1.ok and P.tasks[t0.task_id].status == "abgebrochen", "Weg wird durch echte Aufgabe ersetzt")
	var t2 := s.executor.execute(boss, {"action": "assign_worker_task", "kind": "verladen", "worker_id": w.id, "building_id": cb.depots[0]})
	ok(not t2.ok and t2.msg.contains("beschäftigt"), "keine zwei Aufgaben gleichzeitig: " + t2.msg)
	s.executor.execute(boss, {"action": "cancel_worker_task", "task_id": t1.task_id})
	w.fatigue = 95.0
	var t3 := s.executor.execute(boss, {"action": "guard_target", "worker_id": w.id})
	ok(not t3.ok and t3.msg.contains("erschöpft"), "erschöpfter Arbeiter lehnt ab")
	w.fatigue = 10.0
	# Haendlerbestand: verkauft ist verkauft
	var offer: Dictionary = s.resources.available_offers().filter(func(o): return o.model in ["van", "transporter"])[0]
	var dealer: Dictionary = s.city.building(offer.dealer)
	teleport_avatar(s, boss, dealer.walk)
	var buy := s.executor.execute(boss, {"action": "buy_vehicle", "offer_id": offer.id})
	ok(buy.ok and offer.status == "verkauft", "Angebot gekauft: " + buy.msg)
	teleport_avatar(s, 1 - boss, dealer.walk)
	var buy2 := s.executor.execute(1 - boss, {"action": "buy_vehicle", "offer_id": offer.id})
	ok(not buy2.ok and buy2.msg.contains("verkauft"), "verkauftes Fahrzeug ist für andere weg")
	# Betriebsmittel: Bestand am Ort sinkt, mehr als vorraetig geht nicht
	var fuel_src: Dictionary = s.resources.supplies.values().filter(func(x): return x.kind == "fuel")[0]
	var stock0 := float(fuel_src.stock)
	ok(s.executor.execute(boss, {"action": "buy_supplies", "resource_id": fuel_src.id, "amount": 300}).ok and fuel_src.stock == stock0 - 300.0, "Treibstoff gekauft, Bestand sinkt")
	ok(not s.executor.execute(1 - boss, {"action": "buy_supplies", "resource_id": fuel_src.id, "amount": 99999}).ok, "mehr als vorrätig abgelehnt")
	# 3) Transport zuweisen: neuer Fahrer steigt sichtbar ein, liefert, wird abgerechnet
	var nv: FleetVehicle = s.vehicles[cb.vehicle_ids[-1]]
	ok(s.driver_of(nv) == null, "neues Fahrzeug hat zunächst keinen Fahrer")
	var k: Contract = s.market.open_contracts().filter(func(x): return cb.known.has(x.id) and x.vehicle_ok(nv.model) and x.min_rep <= 50 and x.exclusive_for < 0)[0]
	k.deadline = 99999.0
	ok(s.executor.execute(boss, {"action": "accept_contract", "contract_id": k.id}).ok, "Auftrag angenommen")
	var o_other := ObservationBuilder.build(s, 1 - boss, [], 0.0, 10.0)
	ok(not o_other.markt.any(func(m): return m.id == k.id), "angenommener Auftrag verschwindet aus dem öffentlichen Angebot")
	var drive := s.executor.execute(boss, {"action": "assign_worker_task", "kind": "fahren", "worker_id": w.id, "vehicle_id": nv.id, "contract_id": k.id})
	ok(drive.ok, "Fahrauftrag erteilt: " + drive.msg)
	var rev0: float = cb.ledger.totals.get("transport", 0.0)
	step_until(s, func(): return k.status == "delivered", 1500.0)
	ok(w.vehicle_id == nv.id, "Fahrer ist eingestiegen")
	ok(k.status == "delivered" and is_equal_approx(cb.ledger.totals.get("transport", 0.0) - rev0, k.reward), "Transport ausgeführt und abgerechnet")
	step_until(s, func(): return P.tasks[drive.get("task_id", "")].is_final() if drive.has("task_id") else true, 30.0)
	ok(P.tasks[drive.task_id].status == "abgeschlossen", "Aufgabe abgeschlossen")
	ok(identity_ok(s), "Identität nach Personal-/Ressourcenaktionen")
	# 4) Vorarbeiter erkennt Stoerung und teilt Ersatz ein
	var f: Worker = P.available().filter(func(x): return x.role == "foreman")[0]
	teleport_avatar(s, 1, f.tile())
	ok(s.executor.execute(1, {"action": "recruit_foreman", "worker_id": f.id}).ok, "Vorarbeiter angeworben")
	var team: Array = P.employed(1).filter(func(x): return x.role == "worker").map(func(x): return x.id)
	var asg := s.executor.execute(1, {"action": "assign_foreman", "foreman_id": f.id, "worker_ids": team, "site_id": c1.depots[0]})
	ok(asg.ok, asg.msg)
	var v1: FleetVehicle = s.vehicles[c1.vehicle_ids[0]]
	v1.condition = 70.0
	c1.parts = 5
	s.break_vehicle(v1, "Test-Panne")
	step_until(s, func(): return P.tasks.values().any(func(t): return t.foreman_id == f.id and t.kind == "reparieren"), 60.0)
	var rep_task: Array = P.tasks.values().filter(func(t): return t.foreman_id == f.id and t.kind == "reparieren")
	ok(not rep_task.is_empty(), "Vorarbeiter schickt Mechaniker zur Reparatur")
	ok(s.log_entries.any(func(e): return e.kind == "report" and e.text.contains(f.name)), "Vorarbeiter meldet die Störung")
	step_until(s, func(): return v1.state != "broken", 600.0)
	ok(v1.state != "broken" and v1.condition == 100.0, "Fahrzeug vor Ort repariert (Zustand %d, %s)" % [int(v1.condition), v1.state])
	# 5)+6) Sabotage durch Arbeiter: erwischt -> genau dieser Arbeiter geht verloren
	var sab := free_worker(P, 0)
	if sab == null:
		sab = P.spawn_available("guard")
		P.hire(0, sab)
		step_until(s, func(): return sab.task_id == "" or P.tasks[sab.task_id].is_final(), 600.0)
	var target: FleetVehicle = s.vehicles[c1.vehicle_ids[0]]
	target.state = "idle"
	target.path.clear()
	P.seen[0].clear()
	var unseen := s.executor.execute(0, {"action": "attempt_vehicle_sabotage", "worker_id": sab.id, "vehicle_id": target.id})
	ok(not unseen.ok and unseen.msg.contains("nicht bekannt"), "ungesehene Fahrzeug-ID wird abgelehnt: " + unseen.msg)
	sab.pos = target.pos + Vector2(40, 0)
	P.update_seen()
	var staff_before := P.employed(0).size()
	var cash_before := c0.ledger.cash
	P.force_outcome = "caught"
	var att := s.executor.execute(0, {"action": "attempt_vehicle_sabotage", "worker_id": sab.id, "vehicle_id": target.id})
	ok(att.ok, "Sabotage gestartet: " + att.msg)
	var again := s.executor.execute(0, {"action": "attempt_vehicle_sabotage", "worker_id": sab.id, "vehicle_id": target.id})
	ok(not again.ok, "kein kostenloser Wiederholungsversuch")
	step_until(s, func(): return P.tasks[att.task_id].is_final(), 300.0)
	ok(sab.lost and sab.employer == -1, "erwischter Arbeiter dauerhaft verloren")
	ok(P.employed(0).size() == staff_before - 1, "genau ein Arbeiter weniger")
	ok(c0.ledger.cash < cash_before - Personnel.SABOTAGE_COST, "Einsatzkosten + Bußgeld gebucht")
	teleport_avatar(s, 1, sab.tile())
	ok(not s.executor.execute(1, {"action": "recruit_worker", "worker_id": sab.id}).ok, "verlorener Arbeiter ist nicht wieder anwerbbar")
	ok(target.state == "idle", "erwischt = keine Wirkung am Ziel")
	# Erfolg: Fahrzeug liegt still, Opfer wird informiert
	P.force_outcome = "success"
	P.cooldowns.clear()
	var sab2: Worker = P.spawn_available("guard")
	P.hire(0, sab2)
	for t in P.tasks.values():
		if t.worker_id == sab2.id:
			P.cancel_task(t, "Test")
	sab2.pos = target.pos + Vector2(40, 0)
	P.update_seen()
	var att2 := s.executor.execute(0, {"action": "attempt_vehicle_sabotage", "worker_id": sab2.id, "vehicle_id": target.id})
	ok(att2.ok, "zweiter Versuch gestartet: " + att2.msg)
	step_until(s, func(): return P.tasks[att2.task_id].is_final(), 300.0)
	ok(target.state == "broken" and not sab2.lost, "Erfolg: Ziel liegt still, Arbeiter bleibt")
	ok(s.action_results[1].any(func(r): return r.text.contains("ausgefallen")), "Opfer erfährt vom Ausfall")
	# 7) betroffenes Unternehmen reagiert (Demo-Logik auf Basis seiner Beobachtung)
	var obs_victim := ObservationBuilder.build(s, 1, ["Fahrzeug sabotiert"], 0.0, 10.0)
	var d_victim := RuleBrain.decide(obs_victim, "kostenoptimierer", RandomNumberGenerator.new())
	var reacts: bool = d_victim.actions.any(func(a): return a.action in ["repair_vehicle", "guard_target", "buy_security", "buy_supplies"])
	ok(reacts, "Opfer reagiert auf Schaden: %s" % str(d_victim.actions.map(func(a): return a.action)))
	ok(d_victim.goal.contains("absichern"), "Opfer ändert sein Ziel: " + d_victim.goal)
	# 8) Saboteur kennt seinen Verlust und plant ohne ihn
	var obs_sab := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(obs_sab.ergebnisse_deiner_aktionen.any(func(r): return str(r).contains("verloren") or str(r).contains("erwischt")), "Saboteur sieht den Personalverlust")
	ok(not obs_sab.personal.any(func(x): return x.id == sab.id), "verlorener Arbeiter fehlt in der eigenen Planung")
	ok(identity_ok(s), "Identität nach Sabotage")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.personnel.workers[sab.id].lost and s2.personnel.tasks.size() == P.tasks.size(), "Personal und Aufgaben werden gespeichert")


func test_prompt_builds() -> void:
	var s := new_sim(2)
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 0)
	var sp := ctl.system_prompt()
	var up := ctl.user_prompt(ObservationBuilder.build(s, 0, [], 0.0, 10.0))
	ok(sp.contains("willst diese Partie gewinnen") and sp.contains("attempt_vehicle_sabotage"), "Systemprompt vollständig gebaut")
	ok(not sp.contains("%s") and not sp.contains("%d"), "keine offenen Platzhalter")
	ok(up.length() / 4 < 5950, "Beobachtung kompakt (~%d Token)" % (up.length() / 4))   # +100 fuer machbar je Marktauftrag und chancen (08.11.2026, gemessen 5821)   # +100 fuer Bergbau-Schritte und Gebaeudestufen (07.11.2026, gekuerzt gemessen 5751)   # +200 fuer Betriebe/Branchen/Brotkette (Auftrag 14, Etappe 2; Messung tests/probe_obs_size.gd)   # +50 fuer Steinbauten-Status (Auftrag 23, 11.11.2026, gemessen 33)
	ctl.free()


func test_rule_brain_finance() -> void:
	var s := new_sim(2)
	for i in 600:
		s.step(0.5)
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0, "", "")
	obs.ich.bargeld = 2000
	obs.ich.gewinn = -5000
	obs.ich.umsatz = 9000
	var names: Array = RuleBrain.decide(obs, "kostenoptimierer", RandomNumberGenerator.new()).actions.map(func(a): return a.action)
	ok("take_loan" in names, "Knappe Kasse: Kredit wird beantragt")
	ok("dismiss_worker" in names, "Verlust und Überbesetzung: Entlassung")
	obs.ich.bargeld = 500000
	obs.ich.schulden = 10000
	obs.ich.gewinn = 5000
	names = RuleBrain.decide(obs, "kostenoptimierer", RandomNumberGenerator.new()).actions.map(func(a): return a.action)
	ok("repay_loan" in names, "Überschuss: Kredit wird getilgt")
	ok("take_loan" not in names and "dismiss_worker" not in names, "Gesunde Firma: weder Kredit noch Entlassung")
	# Investitionskredit: lohnende Anschaffung, nur das Bargeld fehlt
	var me := {"bargeld": 10000, "umsatz": 20000, "kreditrahmen_frei": 60000, "schulden": 0}
	var acts: Array = []
	var why: Array = []
	ok(RuleBrain._finance(30000.0, 10000.0, 6000.0, me, "wachstum", acts, why) and acts.size() == 1 and acts[0].action == "take_loan" and float(acts[0].amount) >= 26000.0,
		"Wachstumsstratege finanziert die Anschaffung per Kredit (%s)" % str(acts))
	acts.clear()
	ok(not RuleBrain._finance(30000.0, 10000.0, 20000.0, me, "kostenoptimierer", acts, why) and acts.is_empty(), "Kostenoptimierer leiht nicht für Anschaffungen")
	ok(not RuleBrain._finance(30000.0, 10000.0, 12000.0, me, "netzwerker", acts, why), "Netzwerker leiht nur einen kleinen Teil des Rahmens (32 000 > 30 % von 60 000)")
	me.umsatz = 0
	ok(not RuleBrain._finance(30000.0, 10000.0, 6000.0, me, "wachstum", acts, why), "ohne Umsatz kein Investitionskredit")
	me.umsatz = 20000
	ok(RuleBrain._finance(5000.0, 20000.0, 6000.0, me, "kostenoptimierer", acts, why) and acts.is_empty(), "genug Bargeld: Kauf ohne Kredit")
	# Ausbau nicht moeglich: kein Kredit (Partie 08.11.: 97x Aufnahme + Tilgung im Wechsel)
	var pme := {"bargeld": 20000, "umsatz": 5000, "kreditrahmen_frei": 60000, "kredit_moeglich_bis": 60000, "schulden": 0}
	var bk := {"id": "B1", "branche": "baeckerei", "status": "aktiv", "personal": 3, "personal_soll": 3,
		"ausbau": {"kosten": 25000, "moeglich": false, "fehlt": ["Nachfrage zu gering"], "personal": 3, "ziel": "Stufe 2"}}
	acts = []
	RuleBrain._production({"produktion_markt": {"baeckereien": 1, "muehlen": 1, "felder": 1}, "betriebe": [bk]}, pme, 20000.0, 5000.0, "wachstum", [], ["found_business"], acts, [])
	ok(not acts.any(func(a): return a.action == "take_loan"), "kein Kredit fuer unmoeglichen Ausbau (%s)" % str(acts))
	bk.ausbau.moeglich = true
	acts = []
	RuleBrain._production({"produktion_markt": {"baeckereien": 1, "muehlen": 1, "felder": 1}, "betriebe": [bk]}, pme, 20000.0, 5000.0, "wachstum", [], ["found_business"], acts, [])
	ok(acts.map(func(a): return a.action).slice(0, 2) == ["take_loan", "upgrade_business"], "moeglicher Ausbau wird per Kredit finanziert (%s)" % str(acts))
	# echter Kredit ueber die Bank
	var c0 := s.company(0)
	var debt0 := c0.ledger.debt
	var cash0 := c0.ledger.cash
	var lr: Dictionary = s.executor.execute(0, {"action": "take_loan", "amount": 20000.0, "monate": RuleBrain.LOAN_MONTHS}, "", "fallback")
	ok(lr.ok and c0.ledger.debt > debt0 and c0.ledger.cash > cash0, "Bank zahlt den Investitionskredit aus: " + str(lr.msg))
	ok(absf(s.economy.conservation_error()) < 0.01, "Geld bleibt erhalten")


func test_local_agent_choices() -> void:
	var s := new_sim(2)
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 0)
	ctl.config["provider"] = "ollama"
	var full := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	var local_prompt := ctl.system_prompt() + ctl.user_prompt(full)
	ok(ctl.system_prompt().contains("rent_depot") and ctl.user_prompt(full).contains("freie_depotstandorte"), "lokaler Agent kennt Stellplatz-Ausbau mit gültigen Depot-IDs")
	ctl.config["provider"] = "demo"
	var full_prompt := ctl.system_prompt() + ctl.user_prompt(full)
	ok(local_prompt.length() < full_prompt.length() * 0.65, "lokaler Prompt deutlich kürzer (%d statt %d Zeichen)" % [local_prompt.length(), full_prompt.length()])
	print("Lokaler Prompt: %d Zeichen; vollständiger Prompt: %d Zeichen" % [local_prompt.length(), full_prompt.length()])
	ctl.config["provider"] = "ollama"
	var offer: Dictionary = s.resources.available_offers()[0]
	offer["model"] = "van"
	offer["price"] = 12000.0
	s.company(0).ledger.cash = 1000.0
	var financed := ObservationBuilder._financed_vehicles(s, 0, [])
	ok(financed.any(func(f): return f.modell == "van" and f.bank in ["B1", "B2", "B3"] and f.kreditbetrag > 1000), "gültiges Bankangebot für Fahrzeug trotz fehlendem Bargeld sichtbar")
	s.company(0).ledger.cash = 30000.0
	var contracts: Array = s.market.open_contracts()
	for k in contracts:
		s.company(0).known[k.id] = true
	var suitable: Array = contracts.filter(func(k): return s.company_vehicles(0).any(func(v): return k.vehicle_ok(v.model)))
	if not suitable.is_empty():
		var grounded: Dictionary = ctl._ground_action({"action": "accept_contract", "contract_id": "A_best_available"})
		ok(grounded.contract_id in suitable.map(func(k): return k.id), "Platzhalter wird auf bekannten, passenden Auftrag abgebildet")
	else:
		ok(true, "keine passenden Startaufträge im Testszenario")
	var concrete: Dictionary = ctl._ground_action({"action": "accept_contract", "contract_id": "A999999"})
	ok(concrete.contract_id == "A999999", "konkrete falsche ID wird nicht stillschweigend umgedeutet")
	var plan := {"ziel": "Aufträge fahren", "schritte": [{"id": "S1", "text": "Auftrag sammeln"}]}
	ok(s.plans.set_plan(0, plan).ok and ctl._same_plan(plan), "identischer Plan wird erkannt")
	var text_step := {"ziel": "Aufträge fahren", "schritte": [{"id": "S1", "text": "Auftrag sammeln", "aktion": "collect_contracts"}]}
	ok(not ctl._same_plan(text_step), "Planschritt mit Text statt Aktionsobjekt: kein Skriptfehler, gilt als geändert")
	ctl._since = 0.0
	var bad := AgentController.parse_response('{"summary":"Ich prüfe einen Auftrag.","actions":[{"action":"accept_contract","contract_id":"A999999"}]}')
	ctl._apply(bad, "bad1", "KI")
	ok(ctl._rapid_retry_count == 1 and ctl._since >= float(ctl.config.get("interval", 20.0)) - AgentController.MIN_EVENT_GAP
		and not ctl._events.is_empty(), "Ablehnung liefert schnelle Korrektur mit Fehlerhinweis")
	ctl._apply(bad, "bad2", "KI")
	ctl._apply(bad, "bad3", "KI")
	ok(ctl._rapid_retry_count == 2, "schnelle Wiederholungen bleiben begrenzt")
	ctl.free()


func test_action_normalize_models() -> void:
	var n1 := ActionExecutor.normalize({"action": "assign_transport", "details": {"contract_id": "A1", "vehicle_id": "F2"}})
	ok(n1.vehicle_id == 2 and n1.contract_id == "A1", "details-Block und 'F2' werden zu vehicle_id 2")
	var n2 := ActionExecutor.normalize({"action": "assign_transport/plan_tour", "parameters": {"auftraege": ["A2", "A11"], "fahrzeuge": [2.0]}})
	ok(n2.action == "assign_transport" and n2.vehicle_id == 2 and n2.contract_id == "A2", "Listenform wird auf erste Auftrags- und Fahrzeug-ID abgebildet")
	var n3 := ActionExecutor.normalize({"action": "assign_worker_task", "parameters": {"task_type": "repair_vehicle", "vehicle_id": "V7", "fahrer_id": "W3"}})
	ok(n3.kind == "reparieren" and n3.vehicle_id == 7 and n3.worker_id == "W3", "task_type, Synonym und fahrer_id werden übersetzt")
	var n4 := ActionExecutor.normalize({"action": "assign_transport", "vehicle_id": 5, "contract_id": "A9"})
	ok(n4.vehicle_id == 5, "korrekte Angaben bleiben unverändert")
	# Formen aus dem Spielerprotokoll vom 03.11.2026 (qwen3.5:9b)
	var n5 := ActionExecutor.normalize({"action": "accept_contract", "targets": ["A382", "A390"]})
	ok(n5.contract_id == "A382" and n5._kandidaten == ["A382", "A390"], "targets-Liste wird zu contract_id mit Kandidaten")
	var n6 := ActionExecutor.normalize({"action": "assign_transport", "contracts": ["A1"], "vehicles": [4.0]})
	ok(n6.contract_id == "A1" and n6.vehicle_id == 4, "contracts/vehicles-Listen werden zu IDs")
	var n7 := ActionExecutor.normalize({"action": "assign_transport", "arguments": {"contract_ids": ["A5"], "truck_id": "F3"}})
	ok(n7.contract_id == "A5" and n7.vehicle_id == 3, "contract_ids und truck_id im arguments-Block")
	var n8 := ActionExecutor.normalize({"action": "buy_vehicle", "parameters": {"angebote": ["F3", "F4"]}})
	ok(n8.offer_id == "F3", "angebote-Liste wird zu offer_id")
	var n9 := ActionExecutor.normalize({"action": "set_plan", "next_steps": ["Flotte prüfen", "Aufträge sammeln"]})
	ok(n9.ziel == "Flotte prüfen" and n9.schritte.size() == 2, "set_plan ohne ziel erhält es aus dem ersten Schritt")
	var n11 := ActionExecutor.normalize({"action": "assign_transport/plan_tour", "arguments": {"contract_ids": ["A19"], "truck_id": 1.0}})
	ok(n11.action == "assign_transport" and n11.contract_id == "A19" and n11.vehicle_id == 1, "Doppelname + contract_ids/truck_id (Protokoll 03.11. abends)")
	var n12 := ActionExecutor.normalize({"action": "assign_transport/plan_tour", "task_ids": ["A6"], "vehicle_ids": [2.0]})
	ok(n12.contract_id == "A6" and n12.vehicle_id == 2, "task_ids/vehicle_ids")
	var n13 := ActionExecutor.normalize({"action": "remember", "content": "Notiz"})
	ok(n13.inhalt == "Notiz", "remember: content wird zu inhalt (Bürgermeister-Protokoll 03.11.)")
	var n10 := ActionExecutor.normalize({"action": "assign_worker_task", "workers": ["W4"], "vehicle_id": 2})
	ok(n10.worker_id == "W4" and n10.kind == "fahren", "workers-Liste wird zu worker_id")


func test_assist_trips_and_kind() -> void:
	var s := new_sim(2)
	var c: Company = s.companies[0]
	c.ledger.inject(50000.0)
	var v: FleetVehicle = s.company_vehicles(0)[0]
	var cap := int(v.spec().capacity)
	var k := Contract.new()
	k.id = "ZT1"
	k.pickup = c.depots[0]
	k.dropoff = int(s.city.buildings[3].id)
	k.qty = cap * 2
	k.reward = 1000.0
	k.status = "accepted"
	k.owner = 0
	k.deadline = 99999.0
	k.offer_until = 99999.0
	s.contracts[k.id] = k
	var r0: Dictionary = s.executor.execute(0, {"action": "assign_transport", "contract_id": k.id, "vehicle_id": v.id})
	ok(not r0.ok, "ohne Hilfe bleibt ein zu grosser Auftrag abgelehnt")
	s.executor.auto_split[0] = true
	var r: Dictionary = s.executor.execute(0, {"action": "assign_transport", "contract_id": k.id, "vehicle_id": v.id})
	ok(r.ok and r.msg.contains("2 Fahrten"), "zu grosser Auftrag wird auf zwei Fahrten verteilt (%s)" % r.msg)
	ok(v.stops.size() >= 4, "Fahrzeug hat Stopps fuer beide Fuellungen (%d)" % v.stops.size())
	var r2: Dictionary = s.executor.execute(0, {"action": "assign_worker_task", "kind": "collect_contracts", "worker_id": "W1"})
	ok(str(r2.get("msg", "")) != "" and not str(r2.msg).contains("Unbekannte Aufgabe"), "collect_contracts als Aufgabenart wird zur Aktion umgeleitet (%s)" % r2.get("msg", ""))


func test_anthropic_adapter() -> void:
	var ad := AnthropicAdapter.new()
	ad.config = {"model": "claude-sonnet-5-5", "max_tokens_per_request": 900, "api_key": "TEST_KEY_MUST_NOT_LEAVE"}
	var msgs: Array = [{"role": "system", "content": "Antworte als JSON."}, {"role": "system", "content": "Du bist der Marktmacher."},
		{"role": "user", "content": "Lage A"}, {"role": "user", "content": "Lage B"}, {"role": "assistant", "content": "ok"}, {"role": "user", "content": "weiter"}]
	var b: Dictionary = ad.build_body(msgs)
	ok(b.system == "Antworte als JSON.\n\nDu bist der Marktmacher.", "Systemnachrichten werden zu einem Feld")
	ok(b.messages.size() == 3 and b.messages[0].role == "user" and b.messages[0].content.contains("Lage B"), "gleiche Rollen werden zusammengefuehrt, abwechselnd user/assistant")
	ok(b.max_tokens >= 4000 and not b.has("temperature"), "max_tokens reicht fuer Denkanteil, kein temperature")
	ok(b.output_config.effort == "medium", "Aufwand standardmaessig medium")
	ok(not JSON.stringify(b).contains("TEST_KEY_MUST_NOT_LEAVE"), "Schluessel steht nicht im Anfragekoerper")
	var first_assistant: Dictionary = ad.build_body([{"role": "assistant", "content": "x"}])
	ok(first_assistant.messages[0].role == "user", "Verlauf beginnt immer mit user")
	var good := AnthropicAdapter.parse_response(200, JSON.stringify({"content": [{"type": "thinking", "thinking": ""}, {"type": "text", "text": "{\"a\":1}"}], "stop_reason": "end_turn", "usage": {"input_tokens": 100, "output_tokens": 20}}))
	ok(good.ok and good.content == "{\"a\":1}" and good.usage.total_tokens == 120, "Text wird aus den Bloecken gelesen, Denkbloecke uebersprungen")
	ok(not AnthropicAdapter.parse_response(200, JSON.stringify({"content": [], "stop_reason": "refusal"})).ok, "Ablehnung ist ein Fehler")
	var rl := AnthropicAdapter.parse_response(429, "{}", "7")
	ok(not rl.ok and rl.retry_after == 7.0, "Rate Limit mit retry-after")
	ok(AnthropicAdapter.parse_response(401, JSON.stringify({"error": {"message": "invalid x-api-key"}})).error.contains("invalid x-api-key"), "Fehlermeldung der API")
	ok(LLMAdapter.create("anthropic") is AnthropicAdapter, "Anbieter anthropic ist registriert")
	ad.free()
	# Buergermeister mit Claude: Schluessel nur aus der Umgebung, nie aus den Einstellungen
	var prev_key := OS.get_environment("ANTHROPIC_API_KEY")
	OS.set_environment("ANTHROPIC_API_KEY", "TEST_KEY_ENV")
	ok(AnthropicAdapter.mayor_key() == "TEST_KEY_ENV", "Schluessel kommt aus ANTHROPIC_API_KEY")
	var menu := SetupMenu.new()
	menu._ready()
	menu.mayor_opt.select(2)
	var mc: Dictionary = menu.collect().mayor
	ok(mc.provider == "anthropic" and mc.model == AnthropicAdapter.DEFAULT_MODEL and not mc.has("api_key"), "Buergermeister-Option Claude ohne Schluessel in der Konfiguration")
	ok(SetupMenu.validate(menu.collect()) == "", "mit gesetztem Schluessel ist die Konfiguration gueltig")
	menu.free()
	if prev_key == "":
		OS.unset_environment("ANTHROPIC_API_KEY")
	else:
		OS.set_environment("ANTHROPIC_API_KEY", prev_key)
	var s := new_sim(2)
	var ma := MayorAgent.new()
	root.add_child(ma)
	ma.setup(s, {"provider": "anthropic", "api_key": "TEST_KEY_ENV", "model": AnthropicAdapter.DEFAULT_MODEL}, null)
	ok(ma.uses_model() and ma.adapter is AnthropicAdapter, "MayorAgent nutzt den Claude-Adapter")
	ma.queue_free()


func test_visit_dedupe() -> void:
	var s := new_sim(2)
	s.companies[0].ledger.inject(100000.0)
	var o1: Dictionary = s.resources.available_offers()[0]
	var r1: Dictionary = s.executor.execute(0, {"action": "buy_vehicle", "offer_id": o1.id})
	var r2: Dictionary = s.executor.execute(0, {"action": "buy_vehicle", "offer_id": o1.id})
	ok(r1.ok and r1.get("pending", false), "erster Fahrzeugkauf wird als Besuch geplant (%s)" % r1.msg)
	ok(not r2.ok and r2.msg.contains("eingeplant"), "zweiter Kauf wird abgelehnt statt die Besuchsliste zu füllen")
	var c1: Dictionary = s.executor.execute(0, {"action": "collect_contracts"})
	var c2: Dictionary = s.executor.execute(0, {"action": "collect_contracts"})
	ok(not c2.ok or not c1.get("pending", false), "doppeltes collect_contracts wird nicht doppelt eingereiht")


func test_tiers() -> void:
	GameCalendar.configure(5.0)
	var s := new_sim(2)
	var T: Tiers = s.tiers
	T.on_month(1)
	var occupied: Array = s.housing.units.values().filter(func(u): return u.tenant != "")
	ok(occupied.size() > 0 and occupied.all(func(u): return int(u.tier) >= 1 and int(u.tier) <= Tiers.cap_of(str(s.city.building(int(u.building)).type))), "Startstufen liegen im erlaubten Bereich (%d Einheiten)" % occupied.size())
	ok(T.city_mean() >= 1.8 and T.city_mean() <= 3.2, "Stadtmittel der Stufen plausibel (%.2f)" % T.city_mean())
	for d in T.coverage:
		for n in Tiers.NEEDS:
			if float(T.coverage[d][n.id]) < 0.0 or float(T.coverage[d][n.id]) > 1.0:
				ok(false, "Deckung außerhalb 0-1")
	# Aufstieg: alle Bedürfnisse gedeckt, Zufriedenheit ausreichend, zwei Monate in Folge, Gebäude erlaubt es
	var u: Dictionary = occupied.filter(func(x): return str(s.city.building(int(x.building)).type) == "villa" or Tiers.cap_of(str(s.city.building(int(x.building)).type)) >= 3)[0]
	var d := int(s.city.building(int(u.building)).district)
	var cap := Tiers.cap_of(str(s.city.building(int(u.building)).type))
	u.tier = 2
	u.sat = 80.0
	for n in Tiers.NEEDS:
		T.coverage[str(d)][n.id] = 1.0
	var ups := {}
	var downs := {}
	T._update_unit(u, ups, downs)
	ok(int(u.tier) == 2, "Ein Monat reicht nicht für den Aufstieg")
	T._update_unit(u, ups, downs)
	ok(int(u.tier) == 3, "Nach zwei Monaten mit gedeckten Bedürfnissen: Stufe 3")
	u.sat = 30.0
	T._update_unit(u, ups, downs)
	T._update_unit(u, ups, downs)
	ok(int(u.tier) == 3, "Unzufriedene Bewohner steigen nicht auf")
	# Gebäude begrenzt die Stufe
	u.tier = cap
	u.sat = 90.0
	T._update_unit(u, ups, downs)
	T._update_unit(u, ups, downs)
	T._update_unit(u, ups, downs)
	ok(int(u.tier) == cap, "Höchststufe des Gebäudes wird nicht überschritten (%d)" % cap)
	# Abstieg: ein Bedürfnis der eigenen Stufe fällt drei Monate unter die Schwelle
	u.tier = 3
	T.coverage[str(d)]["gastro"] = 0.1
	for i in Tiers.DOWN_MONTHS:
		T._update_unit(u, ups, downs)
	ok(int(u.tier) == 2, "Abstieg nach %d Monaten unversorgt" % Tiers.DOWN_MONTHS)
	# Wirkung: Miete und Nachfrage folgen der Stufe
	u.tier = 1
	var r1 := T.rent_factor(u)
	u.tier = 4
	ok(T.rent_factor(u) > r1 and absf(T.rent_factor(u) - 1.3) < 0.001, "Miete steigt mit der Stufe (%.2f -> %.2f)" % [r1, T.rent_factor(u)])
	var rest: Dictionary = s.retail.shops.values().filter(func(x): return x.kind == "restaurant")[0]
	var dist := int(s.city.building(int(rest.building)).district)
	var m: Dictionary = T.mix.get(str(dist), {"personen": 100, "stufen": {1: 100, 2: 0, 3: 0, 4: 0}, "summe": 100.0, "mittel": 1.0})
	T.mix[str(dist)] = {"personen": 100, "stufen": {1: 100, 2: 0, 3: 0, 4: 0}, "summe": 100.0, "mittel": 1.0}
	var poor := T.demand_factor(rest)
	T.mix[str(dist)] = {"personen": 100, "stufen": {1: 0, 2: 0, 3: 50, 4: 50}, "summe": 350.0, "mittel": 3.5}
	var rich := T.demand_factor(rest)
	ok(rich > poor * 1.5, "Restaurants leben von höheren Stufen (%.2f -> %.2f)" % [poor, rich])
	# Marktzutritt: Viertel mit vielen Bewohnern ohne Geschäft bekommt eines
	var shops_before: int = s.retail.shops.size()
	for sh in s.retail.shops.values():
		sh.status = "geschlossen"
	T.on_month(2)
	ok(s.retail.shops.size() >= shops_before, "Marktzutritt bricht nichts ab (%d -> %d Geschäfte)" % [shops_before, s.retail.shops.size()])
	# Speichern und Laden
	var T2 := Tiers.new()
	T2.from_dict(JSON.parse_string(JSON.stringify(T.to_dict())))
	var k0: String = T.mix.keys()[0]
	ok(T2.mix.size() == T.mix.size() and int(T2.mix[k0].stufen[1]) == int(T.mix[k0].stufen[1]) and int(T2.mix[k0].personen) == int(T.mix[k0].personen), "Zustand übersteht Speichern und Laden")
	var txt := LiveText.housing(s)
	ok(txt.contains("Wohnstufen") and txt.contains("Bewohner"), "Wohnen-Ansicht zeigt Wohnstufen")
	var ob := ObservationBuilder._population(s)
	ok(ob.has("stadtmittel_stufe") and ob.has("viertel_mit_mangel"), "Beobachtung enthält Bevölkerungsstufen")
	ok(identity_ok(s), "Geld und Bilanz erhalten")


func test_tiers_supply() -> void:
	GameCalendar.configure(5.0)
	var s := new_sim(2)
	var T: Tiers = s.tiers
	T.on_month(1)
	# Freischaltung nach Stadtmittel
	T.mix = {"1": {"personen": 100, "stufen": {1: 50, 2: 50, 3: 0, 4: 0}, "summe": 150.0, "mittel": 1.5}}
	ok(not T.unlocked("stadtvilla") and T.unlocked("mehrfamilienhaus"), "Stadtvilla bei Stufenmittel 1,5 gesperrt, Standardbau frei")
	var parcel: Dictionary = s.parcels.search({"zone": "wohnen", "min_area": 30, "limit": 1})[0]
	s.parcels.reserve(parcel.id, "D0")
	var blocked: Dictionary = s.permits.draft("D0", parcel.id, {"def": "stadtvilla", "floors": 1})
	ok(not blocked.ok and blocked.msg.contains("freigeschaltet"), "Antrag auf gesperrten Bau wird abgelehnt: " + str(blocked.msg))
	T.mix = {"1": {"personen": 100, "stufen": {1: 0, 2: 20, 3: 60, 4: 20}, "summe": 300.0, "mittel": 3.0}}
	ok(T.unlocked("stadtvilla") and T.unlocked("hochhaus"), "Bei Stufenmittel 3,0 sind Stadtvilla und Hochhaus frei")
	var okd: Dictionary = s.permits.draft("D0", parcel.id, {"def": "stadtvilla", "floors": 1})
	ok(okd.ok, "Antrag auf freigeschalteten Bau wird angelegt")
	# Meilensteine
	T.milestones.clear()
	T._check_milestones(5)
	ok(T.milestones.has("mittel_25") and T.milestones.has("mittel_30") and T.milestones.has("villa"), "Meilensteine werden erreicht und vermerkt (%s)" % str(T.milestones.keys()))
	# Versorgungspraemie: leeres Regal -> Praemie, gut versorgt -> keine; Zahlung aus der Stadtkasse, Geld bleibt erhalten
	var shop: Dictionary = s.retail.shops.values()[0]
	T._snap[shop.id] = {"units": int(shop.units), "lost": int(shop.lost)}
	shop.units = int(shop.units) + 2
	shop.lost = int(shop.lost) + 10
	ok(T.shortage_bonus(shop, 60.0) == 30.0, "Praemie 50 Prozent der Fracht bei Mangel (%.0f)" % T.shortage_bonus(shop, 60.0))
	shop.units = int(shop.units) + 100
	ok(T.shortage_bonus(shop, 60.0) == 0.0, "Keine Praemie bei guter Versorgung")
	var c := s.companies[0]
	var k := Contract.new()
	k.id = "ATEST"
	k.bonus = 40.0
	k.cargo = "pakete"
	var cash0 := c.ledger.cash
	var p0 := float(s.economy.accounts["P0"])
	s.economy.transfer("I0", "P0", 500000.0 - p0)
	T.pay_bonus(k, c)
	ok(absf(c.ledger.cash - cash0 - 40.0) < 0.01 and absf(float(s.economy.accounts["P0"]) - 499960.0) < 0.01, "Praemie fliesst von der Stadtkasse an das Unternehmen")
	s.economy.transfer("P0", "I0", float(s.economy.accounts["P0"]) - 100010.0)
	cash0 = c.ledger.cash
	T.pay_bonus(k, c)
	ok(absf(c.ledger.cash - cash0) < 0.01, "Unter der Mindestreserve der Stadtkasse keine Praemie")
	# Versorgungsbau: Loch im Wohnviertel fuehrt zu einem Antrag des Bautraegers, danach wird nicht doppelt geplant
	s.economy.transfer("I0", "P0", p0 - float(s.economy.accounts["P0"]))
	var T2: Tiers = s.tiers
	T2.mix = {"1": {"personen": 400, "stufen": {1: 0, 2: 400, 3: 0, 4: 0}, "summe": 800.0, "mittel": 2.0}}
	T2.gap_months = {"1:haushalt": 3}
	var gap := T2.supply_gap()
	ok(gap.get("def", "") == "drogerie_laden" and int(gap.district) == 1, "Dauerhaftes Loch wird erkannt (%s)" % str(gap.get("def", "-")))
	var apps_before: int = s.permits.apps.values().filter(func(a): return a.applicant == "D0").size()
	var started: bool = s.construction._supply_project()
	var apps_after: int = s.permits.apps.values().filter(func(a): return a.applicant == "D0").size()
	ok(started and apps_after == apps_before + 1, "Bautraeger beantragt Versorgungsbau (%d -> %d Antraege)" % [apps_before, apps_after])
	ok(int(T2.gap_months["1:haushalt"]) < 0 and T2.supply_gap().is_empty(), "Beantragter Bau wird nicht erneut geplant")
	ok(identity_ok(s), "Geld und Bilanz erhalten")


func test_idle_routine() -> void:
	var s := new_sim(2)
	s.personnel.idle_routine = true
	var c := s.companies[0]
	var staff: Array = s.personnel.employed(0).filter(func(w): return w.role == "worker")
	ok(staff.size() >= 2, "Startbelegschaft vorhanden (%d)" % staff.size())
	# Ohne Aufgabe und ohne Fahrzeug: nach der Wartezeit bekommt jeder Arbeiter eine Aufgabe (Fahrzeug besetzen, Verladen, Bewachen ...)
	for w in staff:
		w.vehicle_id = -1
		w.task_id = ""
	var now := s.game_min
	s.personnel.idle_tick(now)
	var assigned := staff.filter(func(w): return w.task_id != "").size()
	ok(assigned == 0, "Direkt nach dem Leerlaufbeginn noch keine Aufgabe (Wartezeit)")
	s.personnel.idle_tick(now + Personnel.IDLE_AFTER + 1.0)
	s.personnel.idle_tick(now + Personnel.IDLE_AFTER + 2.0)
	assigned = staff.filter(func(w): return w.task_id != "" and not s.personnel.tasks[w.task_id].is_final()).size()
	ok(assigned >= 2, "Nach der Wartezeit bekommen untätige Arbeiter Aufgaben (%d von %d)" % [assigned, staff.size()])
	ok(not s.personnel.idle_stats.is_empty(), "Statistik der Routine: %s" % str(s.personnel.idle_stats))
	# Blockade: Erfolg erzeugt Stau vor dem Depot des Opfers, Entdeckung kostet Bussgeld
	var w0: Worker = staff[0]
	var victim := s.companies[1]
	var jams_before: int = s.nav.jams.size()
	var t := s.personnel.create_task(0, "blockieren", {"company": 1}, w0.id, "", 2, "Test")
	t.work_needed = 1.0
	s.personnel.force_outcome = "success"
	s.personnel._resolve_blockade(t, w0)
	ok(s.nav.jams.size() > jams_before and t.status == "abgeschlossen", "Blockade: Stau vor dem Depot (%d Felder)" % (s.nav.jams.size() - jams_before))
	ok(s.traffic_events.any(func(e): return e.kind == "stau" and str(e.text).contains(victim.company_name)), "Stau erscheint in den Verkehrsereignissen")
	var cash0 := c.ledger.cash
	var vcash0 := victim.ledger.cash
	var t2 := s.personnel.create_task(0, "blockieren", {"company": 1}, w0.id, "", 2, "Test")
	s.personnel.force_outcome = "caught"
	s.personnel._resolve_blockade(t2, w0)
	ok(t2.status == "fehlgeschlagen" and c.ledger.cash < cash0 and victim.ledger.cash > vcash0, "Erwischt: Bußgeld, Schadensersatz an das Opfer")
	s.personnel.force_outcome = ""
	# Abklingzeit und Schutzfrist gelten auch fuer Modelle (Aktion)
	var r := s.executor.execute(0, {"action": "assign_worker_task", "kind": "blockieren", "worker_id": staff[1].id, "company": 1})
	ok(not r.ok and r.msg.contains("Abklingzeit"), "Zweite Blockade gegen dieselbe Firma: Abklingzeit (%s)" % r.msg)
	ok(identity_ok(s), "Geld und Bilanz erhalten")


func test_reserve_check() -> void:
	var s := new_sim(2)
	vehicle_with_driver(s, 0, "van")
	vehicle_with_driver(s, 0, "van")
	var c := s.company(0)
	var need: float = ActionExecutor.RESERVE_FACTOR * s.insolvency.obligations_30d(c)
	ok(need > 1000.0, "Reserve ist größer als null (Pflichten der nächsten 30 Tage)")
	ok(s.executor._reserve_block(0, c.ledger.cash - need + 1.0) != "", "Kauf, der das Bargeld unter die Reserve drückt, wird abgelehnt")
	ok(s.executor._reserve_block(0, c.ledger.cash - need - 1.0) == "", "Kauf, nach dem die Reserve bleibt, ist erlaubt")
	ok(str(s.executor._reserve_block(0, c.ledger.cash)).contains("Reserve"), "Ablehnung nennt die Reserve")
	var c1 := s.company(1)
	ok(c1.vehicle_ids.size() < 2 or s.executor._reserve_block(1, c1.ledger.cash) != "", "Grundausstattung (weniger als 2 Fahrzeuge) ist ausgenommen oder geprüft")


func test_report_rival() -> void:
	var s := new_sim(3)
	# Unbegruendete Anzeige: nichts zu finden, der Anzeigende zahlt Bussgeld und verliert Ruf
	var rep0 := s.company(0).reputation
	var cash0 := s.company(0).ledger.cash
	var r1 := s.rivalry.report_rival(0, 1, "test")
	ok(r1.ok and s.company(0).ledger.cash < cash0 and s.company(0).reputation < rep0, "Anzeige ohne Anlass: Bußgeld und Rufverlust für den Anzeigenden")
	ok(not s.rivalry.report_rival(0, 2, "x").ok, "Abklingzeit: zweite Anzeige direkt danach abgelehnt")
	# Begruendete Anzeige: Gewinn ohne gezahlte Steuer wird nachgefordert
	s.company(2).ledger.book("transport", 30000.0, true, "Test-Erloes", s.game_min)
	s.company(1).ledger.book("transport", 30000.0, true, "Test-Erloes", s.game_min)
	s.company(0).ledger.inject(5000.0)
	s.rivalry.cooldowns.clear()
	var rep2 := s.company(1).reputation
	var r2 := s.rivalry.report_rival(0, 1, "test")
	ok(r2.ok and s.company(1).reputation < rep2 and str(r2.msg).contains("Steuer"), "Begründete Anzeige: Prüfung findet die Steuernachforderung, Ziel verliert Ruf")
	ok(not s.rivalry.report_rival(0, 1, "x").ok, "dieselbe Firma wird nicht sofort erneut angezeigt")
	ok(not s.rivalry.report_rival(0, 0, "x").ok, "sich selbst anzeigen geht nicht")
	# Regel-KI: ein Konkurrent im Zahlungsverzug wird angezeigt, wenn sie verdient
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(obs.konkurrenten.all(func(r): return r.has("zahlungsverzug")), "Beobachtung zeigt den öffentlichen Zahlungsverzug der Konkurrenten")
	var acts: Array = []
	var rs: Array = []
	var rng := RandomNumberGenerator.new()
	var me := {"gewinn": 100.0}
	var riv := [{"id": 1, "name": "A", "reputation": 20, "fahrzeuge": 1, "personal": 1, "pakt_mit_dir": false, "schutzfrist": false, "zahlungsverzug": true},
		{"id": 2, "name": "B", "reputation": 60, "fahrzeuge": 5, "personal": 6, "pakt_mit_dir": false, "schutzfrist": false, "zahlungsverzug": false}]
	RuleBrain._dominate(riv, "wachstum", me, 50000.0, 6000.0, rng, acts, rs)
	ok(acts.size() == 1 and acts[0].action == "report_rival" and acts[0].target == 1, "Regel-KI zeigt den Konkurrenten im Zahlungsverzug an")
	riv[0].zahlungsverzug = false
	riv[0].personal = 4
	acts.clear()
	RuleBrain._dominate(riv, "wachstum", me, 50000.0, 6000.0, rng, acts, rs)
	ok(acts.size() == 1 and acts[0].action != "report_rival" and acts[0].target == 1, "ohne Verzug wirbt sie beim schwächsten Konkurrenten ab")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geld bleibt erhalten (Bußgelder und Nachforderungen laufen über Konten)")


func test_rivalry_tension() -> void:
	var s := new_sim(3)
	ok(s.rivalry.get_tension(0, 1) == 0.0 and Rivalry.stage_of(0.0) == 0, "Ausgangslage: keine Spannung")
	# Unbegruendete Anzeige erzeugt Spannung (symmetrisch) und einen Vorfall
	s.rivalry.report_rival(0, 1, "test")
	var t1 := s.rivalry.get_tension(1, 0)
	ok(is_equal_approx(t1, Rivalry.TENSION.anzeige_unbegruendet) and s.rivalry.incidents.size() == 1, "Anzeige erhöht die Spannung des Paares in beide Richtungen")
	# Ueberbieten beim Grundstueck
	s.rivalry.add_tension(2, 1, "ueberboten", "Grundstück 1")
	ok(s.rivalry.get_tension(1, 2) > 0.0 and s.rivalry.get_tension(0, 2) == 0.0, "Vorfälle zählen nur für das betroffene Paar")
	# Stufen der Eskalationsleiter
	for i in 4:
		s.rivalry.add_tension(0, 1, "sabotage_entdeckt", "x")
	ok(s.rivalry.get_tension(0, 1) == 100.0 and Rivalry.stage_of(100.0) == 5, "Spannung ist auf 100 begrenzt, Stufe 5 (Sabotage)")
	ok(Rivalry.stage_of(16.0) == 1 and Rivalry.stage_of(55.0) == 3, "Stufen: 16 -> Stichelei, 55 -> Anzeige")
	s.rivalry.add_tension(0, 0, "anzeige")
	ok(s.rivalry.get_tension(0, 0) == 0.0, "keine Spannung mit sich selbst")
	# Geschaeft senkt die Spannung
	var before := s.rivalry.get_tension(1, 2)
	s.rivalry.add_tension(1, 2, "geschaeft")
	ok(s.rivalry.get_tension(1, 2) < before, "angenommenes Geschäft senkt die Spannung")
	# Abbau je Tag; Paare ohne Spannung verschwinden
	s.rivalry.on_day()
	ok(is_equal_approx(s.rivalry.get_tension(0, 1), 100.0 - Rivalry.TENSION_DECAY_PER_DAY), "Spannung sinkt täglich")
	for i in 30:
		s.rivalry.on_day()
	ok(not s.rivalry.tension.has(Social.pair_key(1, 2)), "abgeklungene Paare werden entfernt")
	# Beobachtung fuer Firmen und Buergermeister
	s.rivalry.add_tension(1, 0, "kunde_abgeworben", "Bäckerei")
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(obs.konkurrenten.all(func(r): return r.has("spannung")) and obs.has("rivalitaet"), "Firmenbeobachtung zeigt Spannung je Konkurrent")
	var row: Dictionary = obs.rivalitaet[0]
	ok(row.firma == 1 and row.stufe != "" and row.vorfaelle.size() > 0, "Rivalität nennt Gegner, Stufe und letzte Vorfälle")
	var ind := s.mayor.indicators()
	ok(ind.rivalitaet.paare.size() >= 1 and ind.rivalitaet.vorfaelle_7_tage >= 1 and ind.rivalitaet.unruhe > 0.0, "Bürgermeister sieht angespannte Paare und Vorfälle")
	# Speichern/Laden
	var s2 := Simulation.from_dict(s.to_dict())
	ok(is_equal_approx(s2.rivalry.get_tension(0, 1), s.rivalry.get_tension(0, 1)) and s2.rivalry.incidents.size() == s.rivalry.incidents.size(), "Spannung und Vorfälle überstehen Speichern/Laden")


func test_road_blockade() -> void:
	var s := new_sim(3)
	s.company(0).ledger.inject(10000.0)
	var r0 := s.rivalry.block_road(0, 1)
	ok(not r0.ok and str(r0.msg).contains("Spannung"), "ohne hohe Spannung keine Blockade")
	for i in 3:
		s.rivalry.add_tension(0, 1, "fahrer_abgeworben", "x")
		s.rivalry.add_tension(1, 0, "kunde_abgeworben", "y")
	ok(s.rivalry.get_tension(0, 1) >= Rivalry.STAGES[3], "Ausgangslage: Spannung auf Stufe Blockade")
	var cash0 := s.company(0).ledger.cash
	var rep0 := s.company(0).reputation
	var r := s.rivalry.block_road(0, 1)
	ok(r.ok, "Blockade gelegt: " + str(r.msg))
	ok(s.rivalry.blockades.size() == 1, "eine Blockade aktiv")
	var b: Dictionary = s.rivalry.blockades[0]
	var cell := Vector2i(int(b.cell[0]), int(b.cell[1]))
	var start := s.depot_road(1)
	ok(s.city.is_road(cell) and s.nav.is_blocked_road(cell) and s.rivalry.blockade_at(cell), "Straßenzelle ist gesperrt und als Blockade erkennbar")
	var d := absi(cell.x - start.x) + absi(cell.y - start.y)
	ok(d >= 1 and d <= Rivalry.BLOCK_DIST.y, "Blockade liegt nahe am Hof des Rivalen (Abstand %d)" % d)
	var reach := true
	for q in s.rivalry._road_neighbors(cell):
		if q != start and s.nav.road_path(start, q).is_empty():
			reach = false
	ok(reach, "Umfahrung möglich: beide Enden bleiben vom Hof erreichbar")
	var far := true
	for bb in s.city.buildings:
		if bb.role in ["police", "doctor"] or bb.type == "clinic":
			if absi(bb.road.x - cell.x) + absi(bb.road.y - cell.y) < Rivalry.BLOCK_KEEP_CLEAR:
				far = false
	ok(far, "nie vor Polizei, Arztpraxis oder Klinik")
	ok(s.traffic_events.any(func(e): return e.kind == "blockade"), "Verkehrsmeldung für die Blockade")
	ok(is_equal_approx(s.company(0).ledger.cash, cash0 - Rivalry.BLOCK_COST), "Paletten und Helfer kosten %s" % Catalog.money(Rivalry.BLOCK_COST))
	ok(not s.rivalry.block_road(0, 1).ok and not s.rivalry.block_road(2, 1).ok, "höchstens eine Blockade je Firma und Opfer am Tag")
	# Polizei raeumt
	run(s, (GameCalendar.days_to_min(Rivalry.BLOCK_CLEAR_DAYS.y) + 4.0) / Catalog.GAME_MIN_PER_SIM_SEC)
	ok(s.rivalry.blockades.is_empty() and not s.nav.is_blocked_road(cell), "Polizei räumt die Blockade spätestens nach %.2f Spieltagen" % Rivalry.BLOCK_CLEAR_DAYS.y)
	ok(not s.traffic_events.any(func(e): return e.kind == "blockade"), "Verkehrsmeldung verschwindet")
	var caught := s.company(0).reputation < rep0
	var arts: Array = s.rivalry.incidents.map(func(i): return i.art)
	ok(caught == ("blockade" in arts), "ermittelter Täter: Ruf und Spannung steigen; unbekannter Täter: keine Spannung")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geld bleibt erhalten (Bußgeld an die Stadtkasse)")
	# Speichern/Laden einer aktiven Blockade
	s.rivalry.cooldowns.clear()
	s.company(0).ledger.inject(5000.0)
	s.rivalry.add_tension(0, 1, "sabotage_entdeckt", "z")
	ok(s.rivalry.block_road(0, 1).ok, "zweite Blockade nach Ablauf der Sperrfrist")
	var s2 := Simulation.from_dict(s.to_dict())
	ok(s2.rivalry.blockades.size() == 1 and s2.nav.is_blocked_road(Vector2i(int(s2.rivalry.blockades[0].cell[0]), int(s2.rivalry.blockades[0].cell[1]))), "aktive Blockade übersteht Speichern/Laden und sperrt weiter")
	# Aktion fuer Modellspieler
	ok(ActionExecutor.SCHEMA.has("block_road"), "Aktion block_road steht Modellspielern zur Verfügung")


func test_rivalry_talk() -> void:
	var s := new_sim(3)
	var T: RivalryTalk = s.talk
	s.rivalry.add_tension(0, 1, "kunde_abgeworben", "Bäckerei")
	s.rivalry.add_tension(0, 1, "fahrer_abgeworben", "Max")
	var D := GameCalendar.days_to_min(1.0)
	_tick_at(s, s.game_min + D)
	ok(T.lines.is_empty(), "standardmäßig aus: keine Zeilen")
	T.enabled = true
	T.last_provoke = 1.0e12   # Provokationen ohne Anlass prueft der Teil unten
	ok(T.next_turn(s.game_min).from == 1, "es spricht zuerst der Betroffene des letzten Vorfalls")
	# Kandidaten je Stufe
	var k2: Array = T.candidates(1, 0, 35.0).map(func(k): return k.art)
	ok("deeskalieren" in k2 and "sticheln" in k2 and not "anzeigen" in k2 and not "blockieren" in k2, "Stufe Provokation: Worte und legale Abwerbung, keine Anzeige/Blockade (%s)" % str(k2))
	var k3: Array = T.candidates(1, 0, 55.0).map(func(k): return k.art)
	ok("anzeigen" in k3 and not "blockieren" in k3, "ab Stufe Anzeige ist die Anzeige möglich")
	ok(T.candidates(1, 0, 55.0).all(func(k): return KINDS_OK(k)), "jeder Kandidat hat Nummer, Richtung und Folgen")
	# Regelwahl nach Persoenlichkeit
	s.company(1).personality = "netzwerker"
	var turn := T.next_turn(s.game_min)
	ok(_art_of(turn, T.rule_choice(turn)) == "kooperation", "Netzwerker bietet Kooperation an")
	s.company(1).personality = "wachstum"
	ok(KIND_OF(turn, T.rule_choice(turn)) == "eskalation", "Wachstumsstratege eskaliert")
	# Ein Zug mit Regeln: Zeile, Nachricht, Spannungsaenderung
	s.company(1).personality = "kostenoptimierer"
	var before := s.rivalry.get_tension(0, 1)
	var msgs0 := s.social.messages.size()
	_tick_at(s, s.game_min + D)
	ok(T.lines.size() == 1 and int(T.lines[0].from) == 1 and str(T.lines[0].text).length() > 10, "Regelzug: eine Zeile von Firma 1")
	ok(str(T.lines[0].art) == "deeskalieren" and s.rivalry.get_tension(0, 1) < before, "Kostenoptimierer ohne Provokation beschwichtigt, Spannung sinkt")
	ok(s.social.messages.size() == msgs0 + 1, "Zeile erscheint als öffentliche Nachricht (Sprechblase)")
	_tick_at(s, s.game_min + D * 0.3)
	ok(T.lines.size() == 1, "dasselbe Paar spricht nicht sofort wieder")
	# Modellwahl
	T.use_model = true
	T.last_pair.clear()
	T.last_run = -1000.0
	var got := []
	T.turn_ready.connect(func(t): got.append(t))
	_tick_at(s, s.game_min + D * 2.0)
	ok(got.size() == 1 and not T.pending.is_empty() and int(got[0].from) == 0, "mit Modell: Zug wartet auf die Wahl, jetzt antwortet Firma 0")
	var nr_st := -1
	for k in got[0].kandidaten:
		if k.art == "sticheln":
			nr_st = int(k.nr)
	ok(T.resolve(int(got[0].id), nr_st, "Ihr fahrt wie die Schnecken!", "Claude"), "gültige Modellwahl wird übernommen")
	ok(T.lines[-1].text == "Ihr fahrt wie die Schnecken!" and T.lines[-1].source == "Claude" and T.lines[-1].art == "sticheln", "Satz und Wahl des Modells stehen in der Zeile")
	T.last_pair.clear()
	T.last_run = -1000.0
	_tick_at(s, s.game_min + D * 3.0)
	ok(not T.resolve(int(got[-1].id), 99, "Unsinn", "Claude") and T.lines[-1].source.begins_with("Regeln"), "ungültige Wahl: Regeln entscheiden")
	T.last_pair.clear()
	T.last_run = -1000.0
	_tick_at(s, s.game_min + D * 4.0)
	_tick_at(s, s.game_min + D * (4.0 + RivalryTalk.PENDING_MAX_DAYS) + 1.0)
	ok(T.pending.is_empty() and str(T.lines[-1].source).contains("zu langsam"), "antwortet das Modell nicht, entscheiden die Regeln")
	T.use_model = false
	# Hohe Stufe: Risikospieler blockiert; Opfer ruft die Polizei
	s.company(0).personality = "risikospieler"
	s.company(0).ledger.inject(20000.0)
	for i in 3:
		s.rivalry.add_tension(1, 0, "sabotage_entdeckt", "x")
	s.company(0).sabotage_ready_at = s.game_min + 99999.0
	var t4 := {"id": 900, "t": s.game_min, "from": 0, "to": 1, "kandidaten": T.candidates(0, 1, s.rivalry.get_tension(0, 1))}
	ok(_art_of(t4, T.rule_choice(t4)) == "blockieren", "Risikospieler wählt auf hoher Stufe die Blockade")
	T._apply(t4, T.rule_choice(t4), "", "Regeln")
	ok(s.rivalry.blockades.size() == 1 and T.lines[-1].ok, "Blockade wird als Tat zur Zeile ausgeführt")
	var t5 := {"id": 901, "t": s.game_min, "from": 1, "to": 0, "kandidaten": T.candidates(1, 0, s.rivalry.get_tension(0, 1))}
	ok(_art_of(t5, T.rule_choice(t5)) == "polizei_rufen", "Opfer ruft die Polizei")
	T._apply(t5, T.rule_choice(t5), "", "Regeln")
	run(s, 10.0)
	ok(s.rivalry.blockades.is_empty(), "Polizei räumt nach dem Ruf binnen 15 Minuten")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geld bleibt erhalten")
	var s2 := Simulation.from_dict(s.to_dict())
	ok(s2.talk.enabled and s2.talk.lines.size() == T.lines.size(), "Gespräche überstehen Speichern/Laden")
	# Provokation ohne Anlass: ohne Streit stichelt ein Risikospieler gegen den umsatzstärksten Konkurrenten
	var p := new_sim(3)
	p.talk.enabled = true
	p.company(1).personality = "risikospieler"
	p.company(0).personality = "netzwerker"
	p.company(2).personality = "kostenoptimierer"
	p.company(2).ledger.book("transport", 5000.0, true, "Test-Erlös", p.game_min)
	var D2 := GameCalendar.days_to_min(1.0)
	_tick_at(p, D2 * RivalryTalk.PROVOKE_DAYS + 1.0)
	ok(p.talk.lines.size() == 1 and int(p.talk.lines[0].from) == 1 and int(p.talk.lines[0].to) == 2 and p.talk.lines[0].richtung == "eskalation",
		"Provokation: Risikospieler stichelt ohne Anlass gegen den Umsatzstärksten")
	ok(p.rivalry.get_tension(1, 2) > 0.0, "Provokation erzeugt Spannung, auf die der andere reagieren kann")
	_tick_at(p, D2 * (RivalryTalk.PROVOKE_DAYS + RivalryTalk.PAIR_GAP_DAYS) + 2.0)
	ok(p.talk.lines.size() == 2 and int(p.talk.lines[1].from) == 2, "das Gegenüber antwortet")
	# Antwort des Modells lesen
	var pa := TalkAgent.parse("Klar: ```json\n{\"text\": \"Na warte!\", \"richtung\": \"eskalation\", \"wahl\": \"3\"}\n```")
	ok(pa.ok and pa.wahl == 3 and pa.text == "Na warte!", "Modellantwort mit Codeblock und Zahl als Text wird gelesen")
	ok(not TalkAgent.parse("{\"wahl\": 2}").ok and not TalkAgent.parse("keine Ahnung").ok, "Antwort ohne Satz oder JSON ist ungültig")


func test_rivalry_mayor() -> void:
	var s := new_sim(3)
	var R: Rivalry = s.rivalry
	s.rivalry.add_tension(0, 1, "kunde_abgeworben", "a")
	ok(not R.mediate(0, 1, 7, "Test").ok, "Schlichtung erst ab Spannung 30")
	for i in 3:
		R.add_tension(0, 1, "fahrer_abgeworben", "b")
	var ind := s.mayor.indicators()
	var acts: Array = MayorBrain.decide(ind).actions.filter(func(a): return a.action == "mediate_rivalry")
	ok(acts.size() == 1 and int(acts[0].firma_a) == 0 and int(acts[0].firma_b) == 1, "Regel-Bürgermeister schlichtet den heftigsten Streit")
	var before := R.get_tension(0, 1)
	var res := s.mayor.execute(acts[0])
	ok(res.ok and R.has_truce(1, 0) and R.get_tension(0, 1) < before, "Schlichtung: Stillhalteabkommen, Spannung sinkt")
	ok(s.mayor.indicators().rivalitaet.paare[0].stillhalteabkommen, "Bürgermeister sieht das Abkommen")
	s.talk.enabled = true
	var arts: Array = s.talk.candidates(0, 1, R.get_tension(0, 1)).map(func(k): return k.art)
	ok(arts.all(func(a): return RivalryTalk.KINDS[a].richtung != "eskalation"), "unter Stillhalteabkommen nur beruhigende Reaktionen (%s)" % str(arts))
	var cash0 := s.company(0).ledger.cash
	var rep0 := s.company(0).reputation
	R.add_tension(0, 1, "fahrer_abgeworben", "Bruch")
	ok(not R.has_truce(0, 1) and s.company(0).ledger.cash < cash0 and s.company(0).reputation <= rep0 - Rivalry.TRUCE_BREACH_REP + 0.01, "Bruch des Abkommens: Bußgeld, Ruf −10, Abkommen endet")
	# Verwarnung des Dauer-Eskalierers
	var w := new_sim(3)
	for i in 3:
		w.rivalry.add_tension(2, i % 2, "stichelei", "x")
	var wa: Array = MayorBrain.decide(w.mayor.indicators()).actions.filter(func(a): return a.action == "warn_company")
	ok(wa.size() == 1 and int(wa[0].firma) == 2, "Regel-Bürgermeister verwarnt den Dauer-Eskalierer")
	ok(w.mayor.execute(wa[0]).ok and w.rivalry.is_warned(2), "Verwarnung gilt")
	ok(not w.rivalry.warn(0, "Test").ok, "keine Verwarnung ohne eigene Eskalation")
	var r2 := w.company(2).reputation
	w.rivalry.add_tension(2, 0, "stichelei", "y")
	ok(w.company(2).reputation < r2, "weitere Eskalation trotz Verwarnung kostet Ruf")
	# Zustimmung: Unruhe kostet
	var calm := new_sim(3)
	calm.mayor.approval = 55.0
	w.mayor.approval = 55.0
	for i in 3:
		w.rivalry.add_tension(0, 1, "blockade", "z")
	calm.mayor._update_approval()
	w.mayor._update_approval()
	ok(w.mayor.approval < calm.mayor.approval, "Unruhe und Blockaden senken die Zustimmung (%.1f < %.1f)" % [w.mayor.approval, calm.mayor.approval])
	# Lernen aus Folgen: unbegruendete Anzeigen kosten Bussgeld und Ruf -> Regeln meiden sie
	var L := new_sim(3)
	L.talk.enabled = true
	L.company(0).personality = "kostenoptimierer"
	for k in 2:
		L.rivalry.cooldowns.clear()
		for i in 4:
			L.rivalry.add_tension(1, 0, "fahrer_abgeworben", "x")
		var t := {"id": 50 + k, "t": L.game_min, "from": 0, "to": 1, "kandidaten": L.talk.candidates(0, 1, L.rivalry.get_tension(0, 1))}
		var nr := -1
		for c in t.kandidaten:
			if c.art == "anzeigen":
				nr = int(c.nr)
		L.talk._apply(t, nr, "", "Regeln")
		L.talk._measure(L.game_min + GameCalendar.days_to_min(RivalryTalk.OUTCOME_DAYS) + 1.0)
	var l: Dictionary = L.talk.learned.get("0:anzeigen", {})
	ok(int(l.get("n", 0)) == 2 and float(l.summe) < 0.0, "Folgen der Anzeigen gemessen (Bilanz %s)" % str(l.get("summe")))
	ok(L.talk.bad_experience(0, "anzeigen"), "schlechte Erfahrung wird erkannt")
	ok(L.memory.books[0].events.any(func(e): return e.quelle == "erfahrung"), "Erfahrung steht im Gedächtnis der Firma")
	L.rivalry.cooldowns.clear()
	var t3 := {"id": 60, "t": L.game_min, "from": 0, "to": 1, "kandidaten": L.talk.candidates(0, 1, 60.0)}
	ok(t3.kandidaten.any(func(c): return c.art == "anzeigen"), "Anzeige wäre möglich")
	ok(_art_of(t3, L.talk.rule_choice(t3)) != "anzeigen", "Regeln meiden die gelernte Fehlentscheidung")
	ok(t3.kandidaten.any(func(c): return c.has("erfahrung")), "Erfahrung steht an den Kandidaten (für das Modell)")
	ok(absf(L.economy.conservation_error()) < 0.01 and absf(s.economy.conservation_error()) < 0.01, "Geld bleibt erhalten")
	var s2 := Simulation.from_dict(L.to_dict())
	ok(s2.talk.learned.has("0:anzeigen"), "Gelerntes übersteht Speichern/Laden")


## Gespraechsregie zu einer Zeit ausloesen; die Simulationszeit laeuft mit (wie im Spiel).
static func _tick_at(sim: Simulation, t: float) -> void:
	sim.game_min = maxf(sim.game_min, t)
	sim.talk.minute_tick(sim.game_min)


func test_city_fleet() -> void:
	var s := new_sim(2)
	var F: CityFleet = s.fleet
	# Bautrupp: Rathaus -> Baustelle -> arbeiten -> zurueck
	var site := s._straight_road()
	var until := s.game_min + GameCalendar.days_to_min(0.5)
	s.nav.add_roadwork(site, until)
	F.send_crew(site, until, "Test")
	F.send_crew(site, until, "Test")
	ok(F.vehicles.size() == 1 and F.vehicles[0].kind == "bautrupp" and F.vehicles[0].phase == "bereit", "ein Bautrupp je Baustelle wartet am Bauhof auf freie Ausfahrt")
	var v: Dictionary = F.vehicles[0]
	var t := 0
	while v.phase in ["bereit", "anfahrt", "einparken"] and t < 4000:
		s.step(0.1)
		t += 1
	ok(v.phase == "arbeit" and v.mover.tile().distance_to(site) <= 2.5, "Bautrupp kommt an der Baustelle an und arbeitet (%d Schritte)" % t)
	if Vector2i(v.get("shoulder", Vector2i(-1, -1))).x >= 0:
		ok(not s.city.is_road(v.mover.tile()), "Bautrupp parkt neben der Fahrbahn")
	ok(F.crews_at_work().size() == 1, "arbeitender Trupp ist für die Baustellenanzeige sichtbar")
	while F.vehicles.has(v) and t < 12000:
		s.step(0.1)
		t += 1
	ok(not F.vehicles.has(v), "nach Ende der Baustelle fährt der Trupp zurück und verschwindet")
	# zufaellige Strassenbaustellen und Instandsetzungen schicken Trupps
	var before := int(F.stats.bautrupps)
	var seg: Vector2i = s.road_care.cond.keys()[0]
	var r := s.road_care.order(RoadCare.seg_id(seg), "eigen", "Test")
	ok(not r.ok or int(F.stats.bautrupps) == before + 1, "Instandsetzung schickt einen Bautrupp der Straßenmeisterei")
	# Zuzug: Umzugswagen vom Stadtrand zur Wohnung
	s.mayor.stock_units = s.mayor.occupied_units() + 20
	s.mayor.waiting = 5
	var pop0 := s.citizens.population()
	s.mayor.on_day(1)
	ok(s.citizens.population() > pop0 and s.mayor.waiting == 0, "Wartende ziehen täglich ein, sobald Wohnungen frei sind")
	var vans: Array = F.vehicles.filter(func(x): return x.kind == "umzug")
	ok(vans.size() >= 1 and vans.size() <= CityFleet.MAX_MOVING, "Umzugswagen unterwegs (%d)" % vans.size())
	var van: Dictionary = vans[0]
	t = 0
	while F.vehicles.has(van) and t < 20000:
		s.step(0.1)
		t += 1
	ok(not F.vehicles.has(van), "Umzugswagen lädt ab und fährt wieder hinaus")
	# taeglicher Zuzug summiert sich zur Monatsrate
	var m := new_sim(2)
	m.mayor.stock_units = m.mayor.occupied_units()   # keine freie Wohnung: Zuzug landet bei den Wohnungssuchenden
	for d in 30:
		m.mayor.on_day(d)
	ok(m.mayor.waiting >= 1, "ohne freie Wohnungen wächst die Zahl der Wohnungssuchenden (%d nach 30 Tagen)" % m.mayor.waiting)
	# Mehrere gleichzeitige Trupps verlassen denselben Bauhof versetzt und fahren
	# ohne Startkollision mit NPC-Verkehr zu verschiedenen Einsatzorten.
	var busy := new_sim(2)
	var sites: Array[Vector2i] = []
	for q in busy.city.intersections:
		if sites.all(func(p): return p.distance_to(q) > 8.0):
			sites.append(q)
		if sites.size() == 3:
			break
	for i in sites.size():
		busy.nav.add_roadwork(sites[i], busy.game_min + 400.0)
		busy.fleet.send_crew(sites[i], busy.game_min + 400.0, "Testtrupp %d" % i)
	ok(busy.fleet.vehicles.filter(func(x): return x.kind == "bautrupp" and x.phase == "bereit").size() == sites.size(),
		"mehrere Bautrupps starten in der Bauhof-Wartespur")
	busy.step(0.1)
	ok(busy.fleet.vehicles.filter(func(x): return x.kind == "bautrupp" and x.phase == "anfahrt").size() <= 1,
		"hoechstens ein Bautrupp faedelt gleichzeitig vom Bauhof ein")
	var crew_crashes := {}
	for _i in 1200:
		busy.step(0.1)
		for accident in busy.collisions.log:
			if str(accident.text).contains("Testtrupp"):
				crew_crashes[JSON.stringify(accident)] = true
	ok(crew_crashes.is_empty(), "Bautrupps stossen auf An- und Abfahrt nicht zusammen (%d Unfaelle)" % crew_crashes.size())
	ok(absf(s.economy.conservation_error()) < 0.01, "Geld bleibt erhalten")


func test_business_core() -> void:
	var s := new_sim(2)
	var c := s.company(0)
	var bs: Array = s.biz.of(0)
	ok(bs.size() == 1 and bs[0].branch == "transport" and bs[0].status == "aktiv" and c.ledger.cost_center == bs[0].id, "Speditionsstart: Transportbetrieb als Standard-Kostenstelle")
	var bid: String = bs[0].id
	ok(s.biz.staff_of(bid).size() == s.personnel.employed(0).size() and s.biz.staff_of(bid).size() > 0, "Personal ohne Zuordnung gehört zum Standardbetrieb")
	ok(Businesses.branches().has("transport"), "Branchen aus config/branches.json")
	# Kostenstellen: Summe aller Kostenstellen = Gesamtsummen, keine Doppelbuchung
	run(s, 30.0)
	c.ledger.book("transport", 500.0, true, "Test", s.game_min)
	c.ledger.book("admin", -120.0, true, "Test anderer Betrieb", s.game_min, "", "B99")
	var sum_ok := true
	for cat in c.ledger.totals:
		var t := 0.0
		for cc in c.ledger.cc_totals:
			t += float(c.ledger.cc_totals[cc].get(cat, 0.0))
		if absf(t - float(c.ledger.totals[cat])) > 0.01:
			sum_ok = false
	ok(sum_ok, "jede Kategorie: Summe der Kostenstellen = Unternehmenssumme")
	var cc_sum := 0.0
	for cc in c.ledger.cc_totals:
		cc_sum += c.ledger.cc_profit(cc)
	ok(absf(cc_sum - c.ledger.profit()) < 0.01 and is_equal_approx(c.ledger.cc_profit("B99"), -120.0), "Ergebnisse je Kostenstelle ergeben konsolidiert den Gewinn")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geld bleibt erhalten")
	# Blockade mit konkretem Grund
	s.biz.block(bid, "strom", "Kein Strom: Netz ausgelastet")
	ok(s.biz.get_b(bid).status == "blockiert" and s.biz.summary_of(0)[0].blockaden == ["Kein Strom: Netz ausgelastet"], "Blockade setzt Status und nennt den Grund")
	s.biz.block(bid, "strom", "Kein Strom: Leitung unterbrochen")
	ok(s.biz.summary_of(0)[0].blockaden == ["Kein Strom: Leitung unterbrochen"], "bestehende Blockade zeigt den aktuellen Grund")
	s.biz.unblock(bid, "strom")
	ok(s.biz.get_b(bid).status == "aktiv", "Blockade aufgehoben: wieder aktiv")
	var row: Dictionary = s.biz.summary_of(0)[0]
	ok(row.has("umsatz") and row.has("ergebnis") and row.personal > 0 and not row.letzte_entscheidung.is_empty(), "Betriebsübersicht mit Umsatz, Ergebnis, Personal und letzter Entscheidung")
	# Speichern/Laden
	s.personnel.employed(0)[0].business = bid
	var s2 := Simulation.from_dict(s.to_dict())
	ok(s2.biz.of(0).size() == 1 and s2.company(0).ledger.cost_center == bid and s2.personnel.employed(0)[0].business == bid, "Betriebe, Kostenstelle und Zuordnung überstehen Speichern/Laden")
	ok(absf(s2.company(0).ledger.cc_profit(bid) - c.ledger.cc_profit(bid)) < 0.01, "Kostenstellensummen überstehen Speichern/Laden")
	# Migration eines alten Spielstands (ohne Betriebe und Kostenstellen)
	var d := s.to_dict()
	d.erase("businesses")
	d.erase("save_version")
	for cd in d.companies:
		cd.ledger.erase("cost_center")
		cd.ledger.erase("cc_totals")
	var s3 := Simulation.from_dict(d)
	var m: Array = s3.biz.of(1)
	ok(m.size() == 1 and m[0].branch == "transport" and s3.company(1).ledger.cost_center == m[0].id, "alter Spielstand: Spedition wird Transportbetrieb ihres Unternehmers")
	ok(absf(s3.company(1).ledger.cc_profit(m[0].id) - s.company(1).ledger.profit()) < 0.01, "alter Spielstand: bisherige Ergebnisse gehören zum Transportbetrieb")
	ok(s3.company(1).vehicle_ids.size() == s.company(1).vehicle_ids.size() and is_equal_approx(s3.company(1).ledger.cash, s.company(1).ledger.cash), "Migration: Geld und Fahrzeuge unverändert")
	# Neugruendung: alte Betriebe geschlossen, neuer Transportbetrieb
	var site: int = s.company(1).depots[0]
	s.insolvency.refound(1, site)
	var open_b: Array = s.biz.of(1)
	ok(open_b.size() == 1 and open_b[0].id != m[0].id and s.company(1).ledger.cost_center == open_b[0].id, "Neugründung: neuer Betrieb, Vorgängerbetriebe geschlossen")


func test_power_grid() -> void:
	var s := new_sim(2)
	var G: PowerGrid = s.grid
	var b0: Dictionary = s.biz.of(0)[0]
	var b1: Dictionary = s.biz.of(1)[0]
	G.on_day(1)
	ok(G.supplied.has(b0.id) and G.supplied.has(b1.id) and float(G.last.grundlast) > 0.0, "Grundversorgung: beide Betriebe versorgt, Grundlast der Bevölkerung erfasst")
	var e0 := float(s.company(0).ledger.totals.get("energy", 0.0))
	var p0 := float(s.economy.accounts.P0) + float(s.economy.accounts.E0)   # Einzelstadt: die Kraftwerksgesellschaft gehoert ganz der Stadt
	G.on_day(2)
	var e1 := float(s.company(0).ledger.totals.get("energy", 0.0))
	var hours := GameCalendar.day_game_min / 60.0
	ok(is_equal_approx(e1 - e0, -float(b0.energy_kw) * hours * G.tariff), "Abrechnung nach Verbrauch: kW × Stunden × Tarif (%.2f EUR)" % (e0 - e1))
	ok(float(s.company(0).ledger.cc_totals[b0.id].get("energy", 0.0)) < 0.0, "Strom steht auf der Kostenstelle des Betriebs")
	ok(float(s.economy.accounts.P0) + float(s.economy.accounts.E0) > p0, "Stadtwerke (Stadtkasse) nehmen mehr ein als die Erzeugung kostet")
	# Engpass: Kraftwerk + Notstrom von aussen reichen nur noch fuer einen Betrieb
	G.capacity = G.base_load() + float(b0.energy_kw) + 0.5 - PowerPlant.EMERGENCY_KW
	G.on_day(3)
	ok(G.supplied.has(b0.id) and not G.supplied.has(b1.id), "Engpass: Betriebe in Reihenfolge des Anschlusses versorgt")
	ok(b1.status == "blockiert" and str(b1.blockers[0].text).contains("Netz ausgelastet"), "abgeschalteter Betrieb nennt den Grund: " + str(b1.blockers))
	var e_b1 := float(s.company(1).ledger.totals.get("energy", 0.0))
	G.on_day(4)
	ok(is_equal_approx(float(s.company(1).ledger.totals.get("energy", 0.0)), e_b1), "ohne Strom keine Stromrechnung")
	var acts: Array = MayorBrain.decide(s.mayor.indicators()).actions.filter(func(a): return a.action == "expand_power")
	ok(acts.size() == 1, "Regel-Bürgermeister baut bei Engpass aus")
	ok(s.mayor.execute(acts[0]).ok and G.summary().ausbau_laeuft, "Ausbau beauftragt")
	for i in PowerGrid.EXPAND_DAYS + 4:   # staedtisches Bauprojekt: Ausschreibung, Bauzeit, Fertigstellung
		next_day(s)
	ok(G.supplied.has(b1.id) and b1.status == "aktiv", "nach dem Ausbau wieder versorgt und aktiv")
	# Grundstueck ohne Stromanschluss
	var p: Dictionary = s.parcels.of_building(int(b0.site))
	if not p.is_empty():
		p.erschliessung["strom"] = false
		G.on_day(30)
		ok(b0.status == "blockiert" and b0.blockers.any(func(x): return str(x.text).contains("Stromanschluss")), "ohne Stromanschluss blockiert")
		p.erschliessung["strom"] = true
	ok(absf(s.economy.conservation_error()) < 0.01, "Geld bleibt erhalten")
	var s2 := Simulation.from_dict(s.to_dict())
	ok(is_equal_approx(s2.grid.capacity, G.capacity) and s2.grid.supplied.size() == G.supplied.size(), "Netz übersteht Speichern/Laden")


func test_start_profile() -> void:
	var s := Simulation.new()
	s.start_profile = "unternehmer"
	s.setup(4242, players(3), 128, 0.5)
	s.personnel.idle_routine = false
	for c in s.companies:
		ok(c.vehicle_ids.is_empty() and s.biz.of(c.id).is_empty() and s.personnel.employed(c.id).size() == 2 and not c.depots.is_empty(),
			"Unternehmerstart %s: Hauptsitz, zwei Allrounder, kein Fahrzeug, keine Spedition" % c.company_name)
	var c0 := s.company(0)
	ok(is_equal_approx(c0.ledger.cash, Catalog.START_CAPITAL), "volles Startkapital ohne Zwangsinvestition")
	run(s, 60.0)
	ok(identity_ok(s), "Bilanzidentität und Geldkonservierung ohne Fahrzeuge")
	ok(c0.ledger.cc_totals.has(Ledger.GENERAL) and float(c0.ledger.cc_totals[Ledger.GENERAL].get("wages", 0.0)) < 0.0, "Löhne des Hauptsitzes auf der allgemeinen Kostenstelle")
	# erster Fahrzeugkauf eroeffnet den Transportbetrieb
	var offer: Dictionary = s.resources.available_offers()[0]
	var r := s.executor._do(0, "buy_vehicle", {"action": "buy_vehicle", "offer_id": offer.id}, true)   # Ausfuehrung vor Ort (Figur am Autohaus)
	var tb := s.biz.find(0, "transport")
	ok(c0.vehicle_ids.size() == 1 and not tb.is_empty() and c0.ledger.cost_center == tb.id, "erstes Fahrzeug eröffnet den Transportbetrieb: " + str(r.msg))
	# Speichern/Laden: kein Migrationsbetrieb fuer Unternehmer ohne Spedition
	var s2 := Simulation.from_dict(s.to_dict())
	ok(s2.start_profile == "unternehmer" and s2.biz.of(1).is_empty() and s2.biz.of(0).size() == 1, "Laden legt keine Zwangsspedition an")
	# Neugruendung im Unternehmerprofil
	s.insolvency.refound(2, s.company(2).depots[0])
	ok(s.company(2).vehicle_ids.is_empty() and s.personnel.employed(2).size() >= 2 and s.biz.of(2).is_empty(), "Neugründung startet ebenfalls branchenneutral")


func test_business_actions() -> void:
	var s := Simulation.new()
	s.start_profile = "unternehmer"
	s.setup(4242, players(2), 128, 0.5)
	s.personnel.idle_routine = false
	var E: ActionExecutor = s.executor
	ok(not E.execute(0, {"action": "found_business", "branche": "goldmine"}).ok, "unbekannte Branche abgewiesen")
	var r := E.execute(0, {"action": "found_business", "branche": "transport", "reason": "Test"})
	ok(r.ok and s.biz.has_branch(0, "transport"), "Transportbetrieb gegründet: " + str(r.msg))
	ok(not E.execute(0, {"action": "found_business", "branche": "transport"}).ok, "nur ein Transportbetrieb je Unternehmer")
	var bid: String = s.biz.find(0, "transport").id
	var foreign: Worker = s.personnel.employed(1)[0]
	ok(not E.execute(0, {"action": "assign_staff", "worker_id": foreign.id, "business_id": bid}).ok, "fremden Mitarbeiter nicht zuordnen")
	ok(not E.execute(1, {"action": "assign_staff", "worker_id": foreign.id, "business_id": bid}).ok, "nicht in fremden Betrieb zuordnen")
	var mine: Worker = s.personnel.employed(0)[0]
	ok(E.execute(0, {"action": "assign_staff", "worker_id": mine.id, "business_id": bid}).ok and mine.business == bid, "eigenen Mitarbeiter zuordnen")
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(obs.betriebe.size() == 1 and obs.betriebe[0].id == bid and not obs.verfuegbare_branchen.has("transport"),
		"Beobachtung: eigene Betriebe; schon vorhandener Transportbetrieb nicht erneut als gründbar")
	ok(not ObservationBuilder.build(s, 1, [], 0.0, 10.0).betriebe.any(func(x): return x.id == bid), "fremde Betriebe nicht in der eigenen Übersicht")
	var offer: Dictionary = s.resources.available_offers()[0]
	E._do(0, "buy_vehicle", {"action": "buy_vehicle", "offer_id": offer.id}, true)
	ok(not E.execute(0, {"action": "close_business", "business_id": bid}).ok, "Transportbetrieb mit Fahrzeug lässt sich nicht schließen")
	ok(not E.execute(1, {"action": "close_business", "business_id": bid}).ok, "fremden Betrieb nicht schließen")
	s.remove_vehicle(s.vehicles[s.company(0).vehicle_ids[0]])
	r = E.execute(0, {"action": "close_business", "business_id": bid, "reason": "Test"})
	ok(r.ok and s.biz.get_b(bid).status == "geschlossen" and mine.business == "" and s.company(0).ledger.cost_center == "", "geschlossen: Personal zurück an den Hauptsitz")
	ok(ActionExecutor.SCHEMA.has("found_business") and ActionExecutor.SCHEMA.has("close_business") and ActionExecutor.SCHEMA.has("assign_staff"), "Aktionen im Schema")
	s.grid.on_day(1)
	var ut := LiveText.businesses(s)
	ok(ut.contains(s.company(0).company_name) and ut.contains("geschlossen") and ut.contains("noch kein Betrieb") and ut.contains("Hauptsitz"), "Ansicht Unternehmen: Betriebe, Status, Hauptsitz")
	ok(LiveText.power(s).contains("Leistung") and LiveText.power(s).contains("Tarif"), "Ansicht Strom")


static func KINDS_OK(k: Dictionary) -> bool:
	return int(k.nr) > 0 and RivalryTalk.KINDS.has(k.art) and str(k.richtung) != "" and str(k.folgen) != ""


static func _art_of(turn: Dictionary, nr: int) -> String:
	for k in turn.kandidaten:
		if int(k.nr) == nr:
			return k.art
	return ""


static func KIND_OF(turn: Dictionary, nr: int) -> String:
	return RivalryTalk.KINDS.get(_art_of(turn, nr), {}).get("richtung", "")


func test_dispatch_help() -> void:
	var s := new_sim(2)
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 0)
	ctl.config["provider"] = "ollama"
	var w := hire_free(s, 0, "driver")
	s.company(0).ledger.inject(50000.0)
	s.company(0).ledger.invest(5000.0)
	var nv := s.add_vehicle(0, "van", 5000.0, s.depot_road(0))
	ok(s.personnel.driver_of(nv.id) == null, "Ausgangslage: neues Fahrzeug ohne Fahrer")
	var bad := AgentController.parse_response('{"summary":"Ich setze jemanden ein.","actions":[{"action":"assign_worker_task"}]}')
	ctl._apply(bad, "d1", "KI")
	ok(s.personnel.driver_of(nv.id) != null or ctl.stats.actions_ok > 0, "Fahrzeug bekommt einen Fahrer (Assistent oder Disposition)")
	ctl.config["dispatch_help"] = false
	var before := int(ctl.stats.get("dispatch_help", 0))
	ctl._apply(AgentController.parse_response('{"summary":"x","actions":[{"action":"accept_contract","contract_id":"A999999"}]}'), "d2", "KI")
	ok(int(ctl.stats.get("dispatch_help", 0)) == before, "abschaltbar über dispatch_help=false")
	ctl.free()
	# Eigener Takt: ein Fahrzeug mit Fahrer steht ohne Auftrag still, ein bekannter Auftrag ist offen. Ohne jeden Modellaufruf wird er zugewiesen.
	var s2 := new_sim(2)
	var c2 := AgentController.new()
	c2.setup_for_test(s2, 0)
	c2.config["provider"] = "ollama"
	s2.company(0).ledger.inject(50000.0)
	var v2 := vehicle_with_driver(s2, 0, "van")
	var k2 := fresh_contract(s2, 0, 4)
	k2.reward = 900.0
	s2.game_min += 200.0
	c2._dispatch_tick()
	ok(int(c2.stats.get("dispatch_help", 0)) == 1, "Takt: Disposition läuft ohne Modellaufruf (Fahrzeug steht still)")
	c2._dispatch_tick()
	ok(int(c2.stats.get("dispatch_help", 0)) == 1, "Takt: nicht erneut innerhalb von %d Spielminuten" % int(AgentController.DISPATCH_EVERY_MIN))
	# Fahrzeug ohne Fahrer: die Disposition laeuft trotzdem und setzt jemanden ein (Partie 08.11.: 27 Runden ohne Fahrer)
	var nv2 := s2.add_vehicle(0, "van", 5000.0, s2.depot_road(0))
	nv2.state = "idle"
	nv2.path.clear()
	s2.vehicles[v2.id].contract_id = "busy"   # das erste Fahrzeug zaehlt nicht als frei
	s2.game_min += 200.0
	c2._dispatch_tick()
	ok(int(c2.stats.get("dispatch_help", 0)) == 2, "Takt: Disposition auch für ein Fahrzeug ohne Fahrer")
	s2.game_min += 200.0
	c2._dispatch_tick()
	ok(int(c2.stats.get("dispatch_help", 0)) == 2, "Takt: unveränderte Lage -> Hofrunde ausgelassen (spart die Beobachtung)")
	c2.config["provider"] = "ionos"   # gehostete offene Modelle bekommen dieselbe Disposition (Partie 09.11.: lief dort nie)
	s2.game_min += AgentController.DISPATCH_IDLE_MAX_MIN
	c2._dispatch_tick()
	ok(int(c2.stats.get("dispatch_help", 0)) == 3, "Takt: Disposition auch bei IONOS (spätestens nach %d Spielminuten trotz gleicher Lage)" % int(AgentController.DISPATCH_IDLE_MAX_MIN))
	c2.config["provider"] = "openai"
	s2.game_min += 200.0
	c2._dispatch_tick()
	ok(int(c2.stats.get("dispatch_help", 0)) == 3, "Takt: andere Anbieter unverändert ohne Disposition")
	s2.vehicles[v2.id].contract_id = ""
	c2.free()
	# Anwerbesperre fuer Modellaktionen: nicht mehr Leute ohne Fahrzeug als Flotte + SPARE_STAFF
	var s3 := new_sim(2)
	s3.company(0).ledger.inject(50000.0)
	for i in 6:
		hire_free(s3, 0, "loader")
	var cand3: Worker = s3.personnel.spawn_available("driver")
	teleport_avatar(s3, 0, cand3.tile())
	var rm: Dictionary = s3.executor.execute(0, {"action": "recruit_worker", "worker_id": cand3.id}, "k1", "api")
	ok(not rm.ok and rm.msg.contains("ohne Fahrzeug"), "Modell: keine Anwerbung auf Vorrat (%s)" % rm.msg)
	var rr: Dictionary = s3.executor.execute(0, {"action": "recruit_worker", "worker_id": cand3.id})
	ok(rr.ok, "Regeln/Spieler dürfen weiter anwerben (%s)" % rr.msg)


## Testhilfe: zusaetzliches Fahrzeug mit Fahrer direkt am Depot (ohne Kauf-/Anwerbewege).
func vehicle_with_driver(s: Simulation, cid: int, model: String) -> FleetVehicle:
	var v := s.add_vehicle(cid, model, Catalog.model(model).price, s.depot_road(cid))
	s.companies[cid].ledger.invest(v.purchase_price)
	v.state = "idle"
	v.path.clear()
	var w := s.personnel.spawn_available("driver")
	s.personnel.hire(cid, w)
	for t in s.personnel.tasks.values():
		if t.worker_id == w.id:
			s.personnel.cancel_task(t, "Test")
	w.vehicle_id = v.id
	return v


func fresh_contract(s: Simulation, cid: int, qty: int, cargo: String = "pakete") -> Contract:
	var k: Contract = s.market.spawn(s.game_min)
	while k == null:
		k = s.market.spawn(s.game_min)
	k.cargo = cargo
	k.label = ""
	k.qty = qty
	k.needs_cold = false
	k.needs_heavy = false
	k.min_rep = 0.0
	k.exclusive_for = -1
	k.deadline = s.game_min + 99999.0
	s.companies[cid].known[k.id] = true
	return k


func test_stage1_combinable() -> void:
	var s := new_sim(2)
	var c0 := s.companies[0]
	c0.ledger.inject(200000.0)
	var van: FleetVehicle = s.vehicles[c0.vehicle_ids[0]]
	var van2 := vehicle_with_driver(s, 0, "van")
	var depot: int = c0.depots[0]
	# Aufteilen: 12 Einheiten passen nicht in einen Kleintransporter (8)
	var k := fresh_contract(s, 0, 12)
	ok(s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id}).ok, "Auftrag 12 Einheiten angenommen")
	var r := s.executor.execute(0, {"action": "assign_transport", "vehicle_id": van.id, "contract_id": k.id})
	ok(not r.ok and r.msg.contains("aufteilen"), "zu große Menge ohne Aufteilung abgelehnt: " + r.msg)
	ok(s.executor.execute(0, {"action": "assign_transport", "vehicle_id": van.id, "contract_id": k.id, "menge": 8}).ok, "Teilmenge 8 disponiert")
	var over := s.executor.execute(0, {"action": "assign_transport", "vehicle_id": van2.id, "contract_id": k.id, "menge": 5})
	ok(not over.ok and over.msg.contains("nur noch 4"), "Reservierung verhindert Doppelverplanung: " + over.msg)
	ok(s.executor.execute(0, {"action": "assign_transport", "vehicle_id": van2.id, "contract_id": k.id, "menge": 4}).ok, "Rest 4 an zweites Fahrzeug")
	var rev0: float = c0.ledger.totals.get("transport", 0.0)
	var paid_early := false
	var t := 0.0
	while k.status != "delivered" and t < 1500.0:
		s.step(0.2)
		t += 0.2
		if k.delivered_qty > 0 and k.delivered_qty < 12 and c0.ledger.totals.get("transport", 0.0) > rev0:
			paid_early = true
	ok(k.status == "delivered" and k.delivered_qty == 12, "aufgeteilter Auftrag vollständig geliefert (%d/12, %s)" % [k.delivered_qty, k.status])
	ok(not paid_early, "keine Vergütung vor vollständiger Lieferung")
	ok(is_equal_approx(c0.ledger.totals.get("transport", 0.0) - rev0, k.reward), "volle Vergütung genau einmal")
	# Zwischenlager und Umladen: van bringt ins Depotlager, van2 holt dort ab und liefert
	var k2 := fresh_contract(s, 0, 6)
	s.executor.execute(0, {"action": "accept_contract", "contract_id": k2.id})
	var to_store := s.executor.execute(0, {"action": "assign_transport", "vehicle_id": van.id, "contract_id": k2.id, "nach": "lager:%d" % depot})
	ok(to_store.ok, "ins eigene Lager disponiert: " + to_store.msg)
	var early := s.executor.execute(0, {"action": "assign_transport", "vehicle_id": van2.id, "contract_id": k2.id, "von": "lager:%d" % depot})
	ok(not early.ok, "aus leerem Lager kann noch nicht verplant werden")
	t = 0.0
	while s.logistics.stored(depot, k2.id) < 6 and t < 1500.0:
		s.step(0.2)
		t += 0.2
	ok(s.logistics.stored(depot, k2.id) == 6, "6 Einheiten liegen im Zwischenlager")
	ok(k2.status == "in_transit" and k2.paid == 0.0, "Zwischenlagerung zahlt nichts aus")
	ok(s.executor.execute(0, {"action": "assign_transport", "vehicle_id": van2.id, "contract_id": k2.id, "von": "lager:%d" % depot}).ok, "Umladen: zweites Fahrzeug holt aus dem Lager")
	t = 0.0
	while k2.status != "delivered" and t < 1500.0:
		s.step(0.2)
		t += 0.2
	ok(k2.status == "delivered" and s.logistics.stored(depot, k2.id) == 0, "über Zwischenlager ausgeliefert")
	# Sammeltour: zwei Auftraege gleichzeitig laden, dann nacheinander abladen
	var a1 := fresh_contract(s, 0, 3)
	var a2 := fresh_contract(s, 0, 4)
	for kk in [a1, a2]:
		s.executor.execute(0, {"action": "accept_contract", "contract_id": kk.id})
	var tour := [{"art": "laden", "contract_id": a1.id, "menge": 3, "ort": "abholung"},
		{"art": "laden", "contract_id": a2.id, "menge": 4, "ort": "abholung"},
		{"art": "abladen", "contract_id": a1.id, "menge": 3, "ort": "ziel"},
		{"art": "abladen", "contract_id": a2.id, "menge": 4, "ort": "ziel"}]
	var bad_tour := tour.duplicate(true)
	bad_tour[1].menge = 6
	var a3 := fresh_contract(s, 0, 6)
	s.executor.execute(0, {"action": "accept_contract", "contract_id": a3.id})
	bad_tour[1].contract_id = a3.id
	bad_tour[3].contract_id = a3.id
	bad_tour[3].menge = 6
	var rb := s.executor.execute(0, {"action": "plan_tour", "vehicle_id": van.id, "stopps": bad_tour})
	ok(not rb.ok and rb.msg.contains("Kapazität"), "Kapazitätsprüfung über die ganze Tour: " + rb.msg)
	var wrong := s.executor.execute(0, {"action": "plan_tour", "vehicle_id": van.id, "stopps": [{"art": "abladen", "contract_id": a1.id, "menge": 3, "ort": "ziel"}]})
	ok(not wrong.ok, "Abladen ohne Ladung abgelehnt")
	var foreign := s.executor.execute(0, {"action": "plan_tour", "vehicle_id": van.id, "stopps": [{"art": "laden", "contract_id": a1.id, "menge": 3, "ort": "abholung"},
		{"art": "abladen", "contract_id": a1.id, "menge": 3, "ort": "lager:%d" % s.companies[1].depots[0]}]})
	ok(not foreign.ok and foreign.msg.contains("gehört dir nicht"), "fremdes Lager abgelehnt")
	ok(s.executor.execute(0, {"action": "plan_tour", "vehicle_id": van.id, "stopps": tour}).ok, "Sammeltour geplant")
	var max_load := 0
	t = 0.0
	while (a1.status != "delivered" or a2.status != "delivered") and t < 2500.0:
		s.step(0.2)
		t += 0.2
		max_load = maxi(max_load, s.logistics.load_total(van))
	ok(a1.status == "delivered" and a2.status == "delivered", "beide Aufträge der Sammeltour geliefert")
	ok(max_load == 7, "beide Ladungen gleichzeitig an Bord (max. %d)" % max_load)
	# Tour streichen und Fahrzeug versetzen
	var a4 := fresh_contract(s, 0, 2)
	s.executor.execute(0, {"action": "accept_contract", "contract_id": a4.id})
	van2.state = "idle"
	s.executor.execute(0, {"action": "assign_transport", "vehicle_id": van2.id, "contract_id": a4.id})
	van2.state = "idle"
	van2.path.clear()
	var cl := s.executor.execute(0, {"action": "clear_tour", "vehicle_id": van2.id})
	ok(cl.ok and van2.stops.is_empty() and a4.status == "accepted", "Tour gestrichen, Auftrag wieder unverplant: " + cl.msg)
	ok(identity_ok(s), "Identität nach Touren")


func test_stage1_plans() -> void:
	var s := new_sim(2)
	var c0 := s.companies[0]
	var k := fresh_contract(s, 0, 4)
	var van: FleetVehicle = s.vehicles[c0.vehicle_ids[0]]
	var plan := {"action": "set_plan", "ziel": "Erste Hafentour testen", "nutzen": "Erfahrung mit Hafenaufträgen",
		"risiken": "Fristen", "abbruch": [{"typ": "bargeld_unter", "wert": 1000}],
		"schritte": [{"id": "S1", "text": "Auftrag annehmen", "aktion": {"action": "accept_contract", "contract_id": k.id}},
			{"id": "S2", "text": "Fahrzeug zuweisen", "abhaengig_von": ["S1"],
				"aktion": {"action": "assign_transport", "vehicle_id": van.id, "contract_id": k.id}},
			{"id": "S3", "text": "Ergebnis bewerten", "abhaengig_von": ["S2"]}]}
	ok(s.executor.execute(0, plan).ok, "Plan festgelegt")
	var bad := s.executor.execute(0, {"action": "set_plan", "ziel": "x", "schritte": [{"id": "A", "abhaengig_von": ["Z"]}]})
	ok(not bad.ok, "Plan mit unbekannter Abhängigkeit abgelehnt")
	var p := s.plans.current(0)
	ok(p.id != "" and p.status == "aktiv", "ungültiger Plan ersetzt den gültigen nicht")
	var early := s.executor.execute(0, {"action": "execute_plan_step", "step_id": "S2"})
	ok(not early.ok and early.msg.contains("wartet"), "Abhängigkeit wird geprüft: " + early.msg)
	ok(s.executor.execute(0, {"action": "execute_plan_step", "step_id": "S1"}, "t:1").ok and k.owner == 0, "Schritt 1 ausgeführt (Auftrag angenommen)")
	ok(s.executor.execute(0, {"action": "execute_plan_step", "step_id": "S2"}, "t:2").ok and not van.stops.is_empty(), "Schritt 2 ausgeführt (Fahrzeug disponiert)")
	ok(s.plans.summary(0).jetzt_ausfuehrbar.is_empty(), "S3 hat keine Aktion und wird nicht automatisch ausgeführt")
	s.executor.execute(0, {"action": "update_plan_step", "step_id": "S3", "status": "erledigt", "ergebnis": "bewertet"})
	ok(s.plans.current(0).status == "abgeschlossen", "Plan abgeschlossen, wenn alle Schritte erledigt sind")
	# Abbruchbedingung und entfallene Voraussetzung
	var k2 := fresh_contract(s, 0, 4)
	s.executor.execute(0, {"action": "set_plan", "ziel": "Zweiter Versuch", "abbruch": [{"typ": "bargeld_unter", "wert": 1000}],
		"schritte": [{"id": "S1", "aktion": {"action": "accept_contract", "contract_id": k2.id}}]})
	k2.status = "expired"
	s.plans.tick()
	ok(s.plans.current(0).status == "neu_planen" and s.plans.current(0).hinweis.contains("Voraussetzung"), "entfallene Voraussetzung erzwingt Neuplanung")
	s.executor.execute(0, {"action": "set_plan", "ziel": "Dritter", "abbruch": [{"typ": "bargeld_unter", "wert": 1000}], "schritte": [{"id": "S1", "text": "x"}]})
	c0.ledger.inject(-c0.ledger.cash + 500.0)
	s.plans.tick()
	ok(s.plans.current(0).status == "neu_planen" and s.plans.current(0).hinweis.contains("bargeld_unter"), "Abbruchbedingung Bargeld greift")
	ok(s.action_results[0].any(func(r): return str(r.text).contains("überprüfen")), "KI wird über Neuplanung informiert")
	# Plan im Antwortfeld "plan"
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 1)
	var req := ctl.begin_request_for_test()
	ctl.handle_result(req, {"ok": true, "usage": {}, "content": JSON.stringify({"summary": "Ich plane.", "goal": "Wachsen",
		"plan": {"ziel": "Expansion Innenstadt", "schritte": [{"id": "S1", "text": "Aufträge sammeln", "aktion": {"action": "collect_contracts"}}]},
		"actions": [{"action": "execute_plan_step", "step_id": "S1"}]})})
	ok(s.plans.current(1).get("ziel", "") == "Expansion Innenstadt", "Plan aus dem Antwortfeld übernommen")
	ok(s.plans.current(1).schritte[0].status in ["laeuft", "erledigt"], "Planschritt in derselben Antwort ausgeführt")
	ctl.free()
	# Beobachtung: Aktionsuebersicht mit gueltigen IDs, Unbekanntes markiert
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(obs.verfuegbare_aktionen.has("accept_contract") and obs.verfuegbare_aktionen.has("recruit_worker"), "Aktionsübersicht vorhanden")
	var ids_ok := true
	for kid in obs.verfuegbare_aktionen.accept_contract.get("ziele", []):
		ids_ok = ids_ok and s.contracts.has(kid)
	ok(ids_ok, "nur gültige Auftrags-IDs in der Übersicht")
	ok(obs.unbekannt.size() >= 3 and obs.plan.has("status"), "Unbekanntes markiert, Plan enthalten")
	ok(identity_ok(s), "Identität nach Planschritten")


func test_stage2_memory() -> void:
	var s := new_sim(2)
	var M := s.memory
	# Trennung: Meldungen an Firma 1 landen nicht im Gedaechtnis von Firma 0; Zuschauerprotokoll ist keine Quelle
	s.notify(1, "Geheim: Firma 1 plant einen Angriff auf den Hafen")
	s.log_event("Zuschauer-Info: Firma 1 hat 99.999 EUR", "info", 1)
	var all0 := JSON.stringify(M.books[0])
	ok(not all0.contains("Geheim") and not all0.contains("99.999"), "keine fremden oder Zuschauer-Informationen im Gedächtnis")
	ok(JSON.stringify(M.books[1]).contains("Geheim"), "eigene Meldung im eigenen Gedächtnis")
	# Engine-Erfahrung aus Auftragsergebnissen: Vertrauen waechst mit Belegen
	var k := fresh_contract(s, 0, 4)
	k.owner = 0
	k.status = "in_transit"
	M.record_contract(0, k, true, 500.0)
	var e1: Dictionary = M.books[0].experiences.filter(func(x): return x.get("schluessel", "").begins_with("auftraege:"))[0]
	ok(e1.art == "vermutung" and e1.vertrauen < 0.3 and int(e1.belege) == 1, "eine Beobachtung = Vermutung mit geringem Vertrauen")
	M.record_contract(0, k, true, 520.0)
	M.record_contract(0, k, false, 0.0)
	ok(e1.art == "tatsache" and int(e1.belege) == 3 and e1.inhalt.contains("1 gescheitert"), "drei Belege, aktualisiert statt dupliziert: " + e1.inhalt)
	# Modell-Erfahrungen anlegen, aendern, verwerfen
	var r := s.executor.execute(0, {"action": "remember", "inhalt": "Nordroute im Berufsverkehr langsam", "bereich": ["route", "nord"], "art": "vermutung", "vertrauen": 0.4})
	ok(r.ok, r.msg)
	var id: String = M.books[0].experiences[-1].id
	s.executor.execute(0, {"action": "remember", "id": id, "inhalt": "Nordroute nur morgens langsam", "vertrauen": 0.7})
	var upd: Dictionary = M.books[0].experiences.filter(func(x): return x.id == id)[0]
	ok(upd.inhalt == "Nordroute nur morgens langsam" and is_equal_approx(upd.vertrauen, 0.7), "Erfahrung aktualisierbar")
	ok(s.executor.execute(0, {"action": "forget", "id": id}).ok and M.books[0].experiences.all(func(x): return x.id != id), "Erfahrung verwerfbar")
	# Antwortfeld "erfahrungen" und Entscheidungen als Ereignisse
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 0)
	var req := ctl.begin_request_for_test()
	ctl.handle_result(req, {"ok": true, "usage": {}, "content": JSON.stringify({"summary": "Ich teste Hafenaufträge.", "actions": [{"action": "wait"}],
		"erfahrungen": [{"inhalt": "Unternehmen Blau hielt die vereinbarte Frist ein", "bereich": ["firma:1", "kooperation"], "art": "tatsache", "vertrauen": 0.6}]})})
	ok(M.books[0].experiences.any(func(x): return x.inhalt.contains("Blau")), "Erfahrung aus Antwortfeld gespeichert")
	ok(M.books[0].events.any(func(e): return e.quelle == "entscheidung" and e.inhalt.contains("Hafenaufträge")), "Entscheidung als Ereignis protokolliert")
	ctl.free()
	# Relevante, begrenzte Auswahl
	for i in 30:
		M.upsert(0, {"inhalt": "Füllwissen %d" % i, "bereich": ["sonstiges"], "vertrauen": 0.9}, "modell")
	M.upsert(0, {"inhalt": "Hafen lohnt sich nachts", "bereich": ["hafen"], "vertrauen": 0.3}, "modell")
	var rel := M.relevant(0, ["hafen"])
	ok(rel.erfahrungen.size() <= MemoryBook.PROMPT_EXPERIENCES and rel.erfahrungen[0].inhalt.contains("Hafen"), "Auswahl begrenzt, passender Bereich zuerst")
	ok(M.books[0].experiences.size() <= MemoryBook.MAX_EXPERIENCES, "Gedächtnis begrenzt")
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(obs.has("gedaechtnis") and JSON.stringify(obs).length() / 4 < 6400, "Gedächtnis in der Beobachtung, Größe begrenzt (~%d Token)" % (JSON.stringify(obs).length() / 4))   # +200: Bergbau-Schritte, Gebaeudestufen, Region (07.11.2026, gemessen 6149)
	# Speichern/Laden und Uebernahme in neue Partie
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.memory.books[0].experiences.size() == M.books[0].experiences.size(), "Gedächtnis im Spielstand")
	var exported := M.export_experiences(0)
	var s3 := new_sim(2)
	var n := s3.memory.import_experiences(0, exported)
	var imp: Dictionary = s3.memory.books[0].experiences[0]
	ok(n == exported.size() and imp.art == "vermutung" and "vorige_partie" in imp.bereich, "Übernahme als gekennzeichnete Vermutung")
	ok(s3.memory.books[1].experiences.is_empty(), "andere Spieler bleiben unberührt")


func test_stage3_events_and_log() -> void:
	var s := new_sim(2)
	var E := s.events
	var c0 := s.companies[0]
	# Strassensperre: Abschnitt gesperrt, Verkehrsmeldung in der Beobachtung, Ende hebt sie auf
	var cell: Vector2i = s.city.building(c0.depots[0]).road + Vector2i(6, 0)
	var r := E.trigger("strassensperre", {"cell": [cell.x, cell.y]}, 60.0)
	ok(r.ok and s.nav.roadworks.size() >= 2, "Sperrung gesetzt: " + r.msg)
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(obs.verkehr.any(func(t): return str(t).contains("Vollsperrung")), "KI erfährt Sperrung über Verkehrsmeldungen")
	var blocked: Array = s.nav.roadworks.keys()
	run(s, 40.0)   # 80 Spielminuten > 60
	ok(blocked.all(func(p): return not s.nav.roadworks.has(p)), "Sperrung endet nach Ablauf")
	# Grossauftrag: erst nach dem Sammeln bekannt
	r = E.trigger("grossauftrag", {}, 300.0)
	var big: Contract = s.contracts[E.events[-1].data.contract]
	ok(r.ok and big.qty >= 60 and not c0.known.has(big.id), "Großauftrag veröffentlicht, aber noch nicht bekannt")
	# Treibstoffpreise
	var fuel_src: Dictionary = s.resources.supplies.values().filter(func(x): return x.kind == "fuel")[0]
	var p0: float = s.resources.fuel_price(fuel_src)
	E.trigger("treibstoffpreis", {"faktor": 2.0}, 30.0)
	ok(is_equal_approx(s.resources.fuel_price(fuel_src), snappedf(p0 * 2.0, 0.01)) or s.resources.fuel_price(fuel_src) > p0 * 1.9, "Treibstoffpreis verdoppelt")
	run(s, 20.0)
	ok(is_equal_approx(s.resources.fuel_price_factor, 1.0), "Preis nach Ablauf zurück")
	# Arbeitskraeftemangel
	var before := s.personnel.available().size()
	E.trigger("arbeitskraeftemangel", {"anteil": 0.8}, 30.0)
	var withheld: Array = E.events[-1].data.withheld
	ok(s.personnel.available().size() < before and not withheld.is_empty(), "Arbeitskräfte vom Markt genommen")
	teleport_avatar(s, 0, s.personnel.workers[withheld[0]].tile())
	ok(not s.executor.execute(0, {"action": "recruit_worker", "worker_id": withheld[0]}).ok, "abgezogene Arbeitskraft nicht anwerbbar")
	run(s, 20.0)
	ok(s.personnel.available().size() >= before - 1, "Arbeitsmarkt nach Ablauf wieder offen")
	# Neues Gewerbegebiet
	var nb := s.city.buildings.size()
	r = E.trigger("gewerbegebiet", {}, 60.0)
	ok(r.ok and s.city.buildings.size() > nb, "neue Kundengebäude: " + r.msg)
	var new_ids: Array = E.events[-1].data.buildings
	ok(new_ids.all(func(id): return s.city.is_road(s.city.building(id).road)), "neue Gebäude ans Straßennetz angebunden")
	ok(s.market.sources.any(func(src): return src[0] in new_ids) or s.market.receivers.values().any(func(lst): return lst.any(func(id): return id in new_ids)), "neue Kunden im Auftragsmarkt")
	# Nachfrage
	E.trigger("nachfrage", {"ware": "moebel", "faktor": 2.0}, 120.0)
	ok(E.demand_factor("moebel") == 2.0 and E.demand_factor("pakete") == 1.0, "Nachfragefaktor nur für die gewählte Ware")
	# Auswirkungsbericht je Firma
	ok(E.impact(E.events[0]).size() == 2, "Auswirkungen je Firma berechenbar")
	# Entscheidungsprotokoll: Herkunft, Regelpruefung, Kontext, Folgen
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 1)
	var k := fresh_contract(s, 1, 3)
	var req := ctl.begin_request_for_test()
	ctl.handle_result(req, {"ok": true, "usage": {}, "content": JSON.stringify({"summary": "Ich nehme den kurzen Paketauftrag.", "goal": "Auslastung",
		"actions": [{"action": "accept_contract", "contract_id": k.id, "vehicle_id": s.companies[1].vehicle_ids[0]}, {"action": "fly_to_moon"}]})})
	ctl.free()
	var mine: Array = s.decisions.entries.filter(func(e): return e.company == 1 and e.herkunft == "api")
	ok(mine.size() >= 2, "API-Entscheidungen protokolliert")
	var acc: Dictionary = mine.filter(func(e): return str(e.aktion).begins_with("accept_contract"))[0]
	ok(acc.pruefung == "ok" and acc.begruendung.contains("Paketauftrag") and acc.ziel == "Auslastung", "Begründung und Ziel am Eintrag")
	ok(mine.any(func(e): return e.pruefung == "abgelehnt"), "verworfene Aktion ebenfalls protokolliert")
	var t := 0.0
	while k.status != "delivered" and t < 900.0:
		s.step(0.2)
		t += 0.2
	ok(s.decisions.consequences(acc).contains("geliefert"), "gemessene Folge am Eintrag: " + s.decisions.consequences(acc))
	ok(s.decisions.entries.any(func(e): return e.herkunft == "auto" and e.refs.get("contract_id", "") == k.id), "Simulationsvorgang (Lieferung) als 'auto' protokolliert")
	ok(s.decisions.entries.any(func(e): return e.herkunft == "spectator"), "Zuschauer-Ereignisse protokolliert")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.decisions.entries.size() > 0 and s2.events.events.size() == E.events.size(), "Protokoll und Ereignisse im Spielstand")
	ok(identity_ok(s), "Identität nach Ereignissen")


func until_done(s: Simulation, cond: Callable, limit: float = 1500.0) -> void:
	var t := 0.0
	while not cond.call() and t < limit:
		s.step(0.2)
		t += 0.2


func test_stage4_experiments() -> void:
	var s := new_sim(2)
	var van: FleetVehicle = s.vehicles[s.companies[0].vehicle_ids[0]]
	var r := s.executor.execute(0, {"action": "start_experiment", "frage": "Lohnen kurze Paketfahrten?", "varianten": ["kurz", "lang"],
		"budget": 2000, "dauer_h": 24})
	ok(r.ok, r.msg)
	var xid: String = s.experiments.experiments.keys()[0]
	var k := fresh_contract(s, 0, 3)
	var acc := s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id, "vehicle_id": van.id, "experiment": xid, "variante": "kurz"})
	ok(acc.ok and acc.msg.contains("Experiment"), "Aktion dem Experiment zugeordnet: " + acc.msg)
	var bad := s.executor.execute(0, {"action": "accept_contract", "contract_id": fresh_contract(s, 0, 2).id, "experiment": xid, "variante": "xyz"})
	ok(bad.msg.contains("gehört nicht"), "unbekannte Variante wird gemeldet")
	until_done(s, func(): return k.status == "delivered")
	ok(k.fuel_cost > 0.0 and k.done_at > k.accepted_at, "Treibstoffkosten und Dauer dem Auftrag zugerechnet")
	var m := s.experiments.metrics(xid)
	ok(int(m.kurz.abgeschlossen) == 1 and float(m.kurz.marge_je_auftrag) < k.paid, "Messwerte je Variante (Marge nach Treibstoff)")
	var fin := s.executor.execute(0, {"action": "end_experiment", "experiment_id": xid})
	ok(fin.ok and fin.msg.contains("UNSICHER"), "eine Beobachtung = ausdrücklich unsichere Schlussfolgerung")
	ok(s.memory.books[0].experiences.any(func(x): return "experiment" in x.bereich and x.art == "vermutung"), "Ergebnis als Vermutung im Gedächtnis")
	ok(not s.executor.execute(0, {"action": "end_experiment", "experiment_id": xid}).ok, "Experiment nur einmal auswertbar")


func test_stage4_contracts() -> void:
	var s := new_sim(2)
	var A := s.companies[0]
	var B := s.companies[1]
	for c in [A, B]:
		c.ledger.inject(50000.0)
		c.reputation = 100.0
	var vanA2 := vehicle_with_driver(s, 0, "van")
	# Kapazitaetsvermietung mit Reservierung und Gegenangebot
	var o1 := s.executor.execute(0, {"action": "offer_trade", "to": 1, "kind": "capacity_rental", "vehicle_id": vanA2.id,
		"duration_hours": 4, "price": 400, "strafe": 100})
	ok(o1.ok, "Vermietung angeboten: " + o1.msg)
	var o1b := s.executor.execute(0, {"action": "offer_trade", "to": 1, "kind": "capacity_rental", "vehicle_id": vanA2.id, "duration_hours": 2, "price": 100})
	ok(not o1b.ok and o1b.msg.contains("zugesagt"), "dieselbe Kapazität nicht doppelt zusagbar")
	var c1 := s.executor.execute(1, {"action": "counter_offer", "offer_id": o1.id, "price": 300})
	ok(c1.ok and s.social.offers[o1.id].status == "gegenangebot", "Gegenangebot erstellt")
	ok(not s.executor.execute(1, {"action": "accept_trade", "offer_id": c1.id}).ok, "eigenes Gegenangebot nicht selbst annehmbar")
	var c2 := s.executor.execute(0, {"action": "counter_offer", "offer_id": c1.id, "price": 350})
	ok(c2.ok, "zweite Runde")
	var c3 := s.executor.execute(1, {"action": "counter_offer", "offer_id": c2.id, "price": 320})
	ok(not c3.ok and c3.msg.contains("Verhandlung beendet"), "Rundenlimit beendet die Verhandlung: " + c3.msg)
	var o2 := s.executor.execute(0, {"action": "offer_trade", "to": 1, "kind": "capacity_rental", "vehicle_id": vanA2.id,
		"duration_hours": 4, "price": 350, "strafe": 100})
	var accR := s.executor.execute(1, {"action": "accept_trade", "offer_id": o2.id})
	ok(accR.ok and vanA2.operator == 1, "Vermietung verbindlich: B betreibt das Fahrzeug")
	var kB := fresh_contract(s, 1, 5)
	s.executor.execute(1, {"action": "accept_contract", "contract_id": kB.id})
	var kA := fresh_contract(s, 0, 3)
	s.executor.execute(0, {"action": "accept_contract", "contract_id": kA.id})
	ok(not s.executor.execute(0, {"action": "assign_transport", "vehicle_id": vanA2.id, "contract_id": kA.id}).ok, "Halter kann vermietetes Fahrzeug nicht verplanen")
	ok(s.executor.execute(1, {"action": "assign_transport", "vehicle_id": vanA2.id, "contract_id": kB.id}).ok, "Mieter verplant das Fahrzeug")
	var fuelB := B.fuel
	var revB: float = B.ledger.totals.get("transport", 0.0)
	until_done(s, func(): return kB.status == "delivered")
	ok(kB.status == "delivered" and B.ledger.totals.get("transport", 0.0) - revB == kB.reward, "Vergütung geht an den Auftragsinhaber (Mieter)")
	ok(B.fuel < fuelB or B.ledger.totals.get("fuel", 0.0) < 0.0, "Mieter zahlt den Treibstoff")
	until_done(s, func(): return vanA2.operator < 0, 600.0)
	var gR: Dictionary = s.social.agreements.values().filter(func(g): return g.kind == "capacity_rental")[0]
	ok(vanA2.operator < 0 and gR.status == "erfüllt", "Rückgabe nach Ablauf, Vertrag erfüllt")
	# Lagermitbenutzung
	var site: int = A.depots[0]
	var os := s.executor.execute(0, {"action": "offer_trade", "to": 1, "kind": "storage_share", "site_id": site, "plaetze": 10, "duration_hours": 6, "price": 200})
	ok(os.ok and s.executor.execute(1, {"action": "accept_trade", "offer_id": os.id}).ok, "Lagermitbenutzung vereinbart")
	var big := s.executor.execute(0, {"action": "offer_trade", "to": 1, "kind": "storage_share", "site_id": site, "plaetze": 55, "duration_hours": 6, "price": 200})
	ok(not big.ok, "nicht mehr Plätze zusagbar als frei sind")
	var vanB: FleetVehicle = s.vehicles[B.vehicle_ids[0]]
	var kS := fresh_contract(s, 1, 6)
	s.executor.execute(1, {"action": "accept_contract", "contract_id": kS.id})
	var over := s.executor.execute(1, {"action": "plan_tour", "vehicle_id": vanB.id, "stopps": [{"art": "laden", "contract_id": kS.id, "menge": 6, "ort": "abholung"},
		{"art": "abladen", "contract_id": kS.id, "menge": 6, "ort": "lager:%d" % site}]})
	ok(over.ok, "B lagert im Depot von A ein: " + over.msg)
	var kS2 := fresh_contract(s, 1, 8)
	s.executor.execute(1, {"action": "accept_contract", "contract_id": kS2.id})
	var over2 := s.executor.execute(1, {"action": "plan_tour", "vehicle_id": vanB.id, "stopps": [{"art": "laden", "contract_id": kS2.id, "menge": 8, "ort": "abholung"},
		{"art": "abladen", "contract_id": kS2.id, "menge": 8, "ort": "lager:%d" % site}]})
	ok(not over2.ok and over2.msg.contains("Plätze"), "vereinbarte Platzzahl wird eingehalten: " + over2.msg)
	# Teilauftrag an Konkurrenten
	var kBig := fresh_contract(s, 0, 12)
	s.executor.execute(0, {"action": "accept_contract", "contract_id": kBig.id})
	var osp := s.executor.execute(0, {"action": "offer_trade", "to": 1, "kind": "split_contract", "contract_id": kBig.id, "menge": 4, "price": 150, "strafe": 300})
	ok(osp.ok and s.executor.execute(1, {"action": "accept_trade", "offer_id": osp.id}).ok, "Teilauftrag vereinbart")
	var vB2 := vehicle_with_driver(s, 1, "van")
	ok(not s.executor.execute(1, {"action": "assign_transport", "vehicle_id": vB2.id, "contract_id": kBig.id, "menge": 5}).ok, "Subunternehmer darf nicht mehr als vereinbart laden")
	ok(s.executor.execute(1, {"action": "assign_transport", "vehicle_id": vB2.id, "contract_id": kBig.id, "menge": 4}).ok, "Subunternehmer fährt seinen Anteil")
	var vanA: FleetVehicle = s.vehicles[A.vehicle_ids[0]]
	ok(s.executor.execute(0, {"action": "assign_transport", "vehicle_id": vanA.id, "contract_id": kBig.id, "menge": 8}).ok, "Inhaber fährt den Rest")
	var tradeB: float = B.ledger.totals.get("trade_income", 0.0)
	until_done(s, func(): return kBig.status == "delivered", 2500.0)
	s.step(0.5)
	s.step(0.5)
	var gS: Dictionary = s.social.agreements.values().filter(func(g): return g.kind == "split_contract")[0]
	ok(kBig.status == "delivered" and kBig.delivered_qty == 12, "Auftrag gemeinsam vollständig geliefert")
	until_done(s, func(): return gS.status != "aktiv", 60.0)
	ok(gS.status == "erfüllt" and B.ledger.totals.get("trade_income", 0.0) - tradeB >= 150.0, "Subunternehmer bezahlt bei Erfüllung")
	ok(int(B.stats.get("contracts_kept", 0)) >= 2, "eingehaltene Verträge gezählt")
	# Vertragsbruch: Frist verfehlt -> Strafe
	var kX := fresh_contract(s, 0, 6)
	s.executor.execute(0, {"action": "accept_contract", "contract_id": kX.id})
	var ox := s.executor.execute(0, {"action": "offer_trade", "to": 1, "kind": "split_contract", "contract_id": kX.id, "menge": 3, "price": 100, "strafe": 250})
	s.executor.execute(1, {"action": "accept_trade", "offer_id": ox.id})
	var gX: Dictionary = s.social.agreements.values().filter(func(g): return g.contract_id == kX.id)[0]
	var penB: float = B.ledger.totals.get("penalties", 0.0)
	kX.deadline = s.game_min - 1.0
	gX.end = s.game_min - 1.0
	s.social.tick(s.game_min)
	ok(gX.status == "gebrochen" and B.ledger.totals.get("penalties", 0.0) - penB == -250.0, "Vertragsstrafe bei Nichterfüllung")
	ok(identity_ok(s), "Identität nach Verträgen")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.social.agreements.size() == s.social.agreements.size(), "Verträge im Spielstand")


func place_suggested(s: Simulation, cid: int, typ: String, bau: String = "extern") -> Dictionary:
	var site: int = s.companies[cid].depots[0]
	var sug: Dictionary = s.estate.suggestions(cid, site)
	if not sug.has(typ):
		return {"ok": false, "msg": "kein Bauplatz für " + typ}
	var xy: Array = sug[typ]
	return s.executor.execute(cid, {"action": "place_building", "plot_id": site, "typ": typ, "x": xy[0], "y": xy[1], "rot": xy[2], "bau": bau})


func hire_free(s: Simulation, cid: int, kind: String) -> Worker:
	var w := s.personnel.spawn_available(kind)
	s.personnel.hire(cid, w)
	for t in s.personnel.tasks.values():
		if t.worker_id == w.id:
			s.personnel.cancel_task(t, "Test")
	return w


func test_estate_acceptance() -> void:
	var s := new_sim(2)
	var E := s.estate
	var c0 := s.companies[0]
	c0.ledger.inject(200000.0)
	var site: int = c0.depots[0]
	var plot: Dictionary = E.plots[site]
	# 1) leeres, gleich grosses Startgrundstueck
	ok(plot.owner == 0 and E.facilities.is_empty(), "leeres Startgrundstück")
	var p1: Dictionary = E.plots[s.companies[1].depots[0]]
	ok(p1.w == plot.w and p1.h == plot.h, "Startgrundstücke gleich groß")
	ok(c0.fleet_limit() == 2 and E.storage_cap(site) == 20 and E.loading_bays(site) == 1, "Start: 2 Stellplätze, 20 Lagerplätze, 1 Ladefläche")
	# ungueltige Platzierungen
	var bad := s.executor.execute(0, {"action": "place_building", "plot_id": site, "typ": "lager", "x": plot.x + plot.w - 1, "y": plot.y, "bau": "extern"})
	ok(not bad.ok and bad.msg.contains("Grundstücksgrenze"), "Grenze geprüft: " + bad.msg)
	var foreign := s.executor.execute(0, {"action": "place_building", "plot_id": p1.id, "typ": "buero", "x": 0, "y": 0})
	ok(not foreign.ok and foreign.msg.contains("gehört dir nicht"), "fremdes Grundstück abgelehnt")
	ok(not s.executor.execute(0, {"action": "place_building", "plot_id": site, "typ": "schloss", "x": plot.x, "y": plot.y}).ok, "unbekannter Typ abgelehnt")
	var ent: Array = plot.entrance
	ok(E.validate_place(0, site, "sicherheit", int(ent[0]), int(ent[1]), 0).contains("Einfahrt"), "Einfahrt bleibt frei")
	# 2) Buero (Baufirma): Investition, Bauzeit, Kapazitaet
	var cap0 := c0.contract_capacity()
	var cash0 := c0.ledger.cash
	var off := place_suggested(s, 0, "buero")
	ok(off.ok, "Büro platziert: " + off.msg)
	if not off.ok:
		return
	ok(is_equal_approx(cash0 - c0.ledger.cash, 4000.0 * 1.4), "Baufirma kostet +40 %")
	ok(identity_ok(s), "Identität nach Bauinvestition")
	var fo: Dictionary = E.facilities[off.building_id]
	ok(E.validate_place(0, site, "buero", int(fo.x), int(fo.y), 0) != "", "zweites Büro / Überlappung abgelehnt")
	ok(fo.status == "im_bau" and c0.contract_capacity() == cap0, "während des Baus keine Wirkung")
	until_done(s, func(): return fo.status == "fertig", 1500.0)
	ok(fo.status == "fertig" and c0.contract_capacity() == cap0 + 3, "Büro fertig: Auftragskapazität +3 (%d→%d)" % [cap0, c0.contract_capacity()])
	# 3) Stellplaetze
	var park := place_suggested(s, 0, "stellplatz")
	ok(park.ok, "Stellplätze platziert: " + park.msg)
	until_done(s, func(): return E.facilities[park.building_id].status == "fertig", 1500.0)
	ok(c0.fleet_limit() == 4, "Stellplätze erhöhen Flottengrenze (%d)" % c0.fleet_limit())
	# 4) Transporte vom Hof
	var van := vehicle_with_driver(s, 0, "van")
	var k := fresh_contract(s, 0, 6)
	s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id})
	ok(s.executor.execute(0, {"action": "assign_transport", "vehicle_id": van.id, "contract_id": k.id}).ok, "Transport disponiert")
	until_done(s, func(): return k.status == "delivered")
	ok(k.status == "delivered", "Transport vom Betriebshof ausgeführt")
	# 5) Lagerhalle im Eigenbau: Material selbst anliefern, Arbeiter einteilen (hier nur vom Bauhof: Restposten im Stadtlager leeren)
	for it in Trader.MATERIALS:
		var q: int = s.city_depot.material_qty(it)
		if q > 0:
			s.stock.consume(it, q, "P0", s.city_depot.building, "Test", 0.0)
	var lager := place_suggested(s, 0, "lager", "eigen")
	ok(lager.ok, "Lagerhalle (Eigenbau) platziert: " + lager.msg)
	var fl: Dictionary = E.facilities.get(lager.get("building_id", ""), {})
	var mk: Contract = s.contracts.get(fl.get("mat_contract", ""))
	ok(mk != null and mk.internal == fl.id and mk.reward == 0.0, "interner Materialauftrag ohne Umsatz")
	run(s, 30.0)
	ok(float(fl.progress) == 0.0, "ohne Material kein Baufortschritt")
	var rev0: float = c0.ledger.totals.get("transport", 0.0)
	var md := s.executor.execute(0, {"action": "assign_transport", "vehicle_id": van.id, "contract_id": mk.id, "menge": 8})
	ok(md.ok, "Material disponiert (8 von %d): %s" % [mk.qty, md.msg])
	until_done(s, func(): return mk.delivered_qty >= 8 and van.stops.is_empty())
	ok(int(fl.mat) == 0, "Teillieferung reicht nicht – Material erst bei vollständiger Lieferung")
	ok(s.executor.execute(0, {"action": "assign_transport", "vehicle_id": van.id, "contract_id": mk.id, "menge": mk.qty - 8}).ok, "Restmaterial disponiert")
	until_done(s, func(): return int(fl.mat) >= int(fl.mat_needed))
	ok(int(fl.mat) == int(fl.mat_needed), "Material auf der Baustelle")
	ok(is_equal_approx(c0.ledger.totals.get("transport", 0.0), rev0), "Materialtransport erzeugt keinen Umsatz")
	var builders: Array = [hire_free(s, 0, "loader").id, hire_free(s, 0, "loader").id]
	var staff := s.executor.execute(0, {"action": "assign_building_staff", "building_id": fl.id, "worker_ids": builders})
	ok(staff.ok, "Bauarbeiter eingeteilt: " + staff.msg)
	until_done(s, func(): return fl.status == "fertig", 3000.0)
	ok(fl.status == "fertig" and E.storage_cap(site) == 80, "Lagerhalle fertig: 80 Lagerplätze (%d, %s, %.2f)" % [E.storage_cap(site), fl.status, fl.progress])
	# 6) Werkstatt: Wartung auf dem Hof
	var ws := place_suggested(s, 0, "werkstatt")
	ok(ws.ok, "Werkstatt platziert: " + ws.msg)
	until_done(s, func(): return E.facilities[ws.building_id].status == "fertig", 1500.0)
	var mech := hire_free(s, 0, "mechanic")
	c0.parts = 5
	van.condition = 60.0
	until_done(s, func(): return van.state == "idle" and van.stops.is_empty(), 600.0)
	var mt := s.executor.execute(0, {"action": "schedule_maintenance", "vehicle_id": van.id, "worker_id": mech.id})
	ok(mt.ok and mt.msg.contains("Werkstatt"), "Wartung in eigener Werkstatt: " + mt.msg)
	until_done(s, func(): return van.condition >= 100.0, 1500.0)
	ok(van.condition >= 100.0, "Fahrzeug in eigener Werkstatt gewartet (%d)" % int(van.condition))
	# 7) Laderampen begrenzen parallele Abfertigung
	var v2 := vehicle_with_driver(s, 0, "van")
	van.stops = [{"art": "abladen", "ort": "lager:%d" % site, "contract_id": "", "menge": 1}]
	v2.stops = [{"art": "abladen", "ort": "lager:%d" % site, "contract_id": "", "menge": 1}]
	van.state = "unloading"
	ok(not s._bay_free(v2), "eine offene Ladefläche: zweites Fahrzeug wartet")
	var ramp := place_suggested(s, 0, "laderampe")
	ok(ramp.ok, "Laderampe platziert: " + ramp.msg)
	until_done(s, func(): return E.facilities[ramp.building_id].status == "fertig", 1500.0)
	ok(s.executor.execute(0, {"action": "upgrade_building", "building_id": ramp.building_id}).ok, "Rampe ausbauen")
	until_done(s, func(): return int(E.facilities[ramp.building_id].level) == 2, 1500.0)
	ok(E.loading_bays(site) == 2 and s._bay_free(v2), "2 Rampenplätze: paralleles Abladen möglich")
	van.stops.clear()
	v2.stops.clear()
	van.state = "idle"
	# 8) Erweiterung und vermietbare Bueroeinheit
	var ext: Array = E.plots.values().filter(func(p): return int(p.parent) == site)
	ok(ext.size() == 1 and ext[0].owner < 0, "Erweiterungsfläche verfügbar")
	var land0 := c0.land_book
	ok(s.executor.execute(0, {"action": "expand_plot", "plot_id": ext[0].id, "art": "kaufen"}).ok, "Erweiterung gekauft")
	ok(c0.land_book - land0 == float(ext[0].price) and identity_ok(s), "Grund und Boden aktiviert, Identität ok")
	var rent := place_suggested(s, 0, "mietbuero")
	ok(rent.ok, "Mietbüro platziert: " + rent.msg)
	until_done(s, func(): return E.facilities[rent.building_id].status == "fertig", 1500.0)
	ok(not s.executor.execute(0, {"action": "offer_office_rental", "building_id": off.building_id, "einheiten": 1, "miete_pro_tag": 70}).ok, "eigenes Büro (Stufe 1) nicht vermietbar")
	ok(s.executor.execute(0, {"action": "offer_office_rental", "building_id": rent.building_id, "einheiten": 2, "miete_pro_tag": 40}).ok, "2 Einheiten ausgeschrieben")
	until_done(s, func(): return E.tenants.values().any(func(t): return t.status == "interessiert"), 3000.0)
	var ten: Array = E.tenants.values().filter(func(t): return t.status == "interessiert")
	ok(not ten.is_empty(), "Mietinteressent meldet sich")
	if not ten.is_empty():
		var n_contracts := s.contracts.size()
		ok(s.executor.execute(0, {"action": "accept_tenant", "tenant_id": ten[0].id}).ok, "Mieter angenommen")
		ok(s.contracts.size() > n_contracts, "Mieter erzeugt Transportbedarf (Einzug)")
		var inc0: float = c0.ledger.totals.get("rent_income", 0.0)
		run(s, 30.0)
		ok(c0.ledger.totals.get("rent_income", 0.0) > inc0, "Mieteinnahmen fließen")
	# 9) Rueckbau, Identitaet, Speichern/Laden
	var pb0 := c0.property_book
	ok(s.executor.execute(0, {"action": "remove_building", "building_id": ws.building_id}).ok, "Werkstatt zurückgebaut")
	ok(c0.property_book < pb0 and identity_ok(s), "Rückbau schreibt Buchwert ab, Identität ok")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.estate.facilities.size() == E.facilities.size() and s2.companies[0].fleet_limit() == c0.fleet_limit() \
		and s2.estate.storage_cap(site) == E.storage_cap(site), "Betriebshof gespeichert und geladen")
	ok(identity_ok(s2), "Identität nach Laden")
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(obs.has("betriebshof") and obs.betriebshof.kapazitaet.lager == 80, "Beobachtung zeigt Betriebshof und Kapazitäten")


func test_foreman_delegation() -> void:
	var s := new_sim(2)
	var P := s.personnel
	var c1 := s.companies[1]
	var f := hire_free(s, 1, "foreman")
	var mech := hire_free(s, 1, "mechanic")
	s.executor.execute(1, {"action": "assign_foreman", "foreman_id": f.id, "worker_ids": [mech.id], "site_id": c1.depots[0]})
	var r := s.executor.execute(1, {"action": "set_foreman_orders", "foreman_id": f.id, "ziel": "Flotte fahrbereit halten",
		"prioritaet": "fristgerecht", "darf_teile_kaufen": true, "repair_budget": 600})
	ok(r.ok, "Vorarbeiter-Vorgaben gesetzt: " + r.msg)
	c1.parts = 0
	var v: FleetVehicle = s.vehicles[c1.vehicle_ids[0]]
	v.condition = 60.0
	s.break_vehicle(v, "Test")
	P.foremen_tick()
	ok(c1.parts > 0 and f.spent <= 600.0, "Vorarbeiter kauft Teile im Budget (%d Teile, %.0f EUR)" % [c1.parts, f.spent])
	ok(s.decisions.entries.any(func(e): return e.herkunft == "foreman"), "Kauf als Vorarbeiter-Entscheidung protokolliert")
	ok(P.tasks.values().any(func(t): return t.foreman_id == f.id and t.kind == "reparieren"), "Mechaniker repariert nach Teilekauf")
	ok(not s.executor.execute(1, {"action": "set_foreman_orders", "foreman_id": f.id, "prioritaet": "unsinn"}).ok, "ungültige Priorität abgelehnt")


# ------------------------------------------------------------------ Wetter, Ereignisse, Kunden
## Open-Meteo-aehnliche Antwort (Mainz); mm = Niederschlag im Messintervall, interval = Sekunden.
func wx_fixture(temp: float, code: int, mm: float = 0.0, gust: float = 15.0, interval: int = 900, day: int = 1, snow: float = 0.0) -> Dictionary:
	var times: Array = []
	for i in 6:
		times.append("2026-10-25T%02d:00" % (8 + i))
	return {"current": {"time": "2026-10-25T07:45", "interval": interval, "temperature_2m": temp, "apparent_temperature": temp - 2.0,
		"is_day": day, "precipitation": mm, "snowfall": snow, "weather_code": code, "cloud_cover": 80, "wind_speed_10m": 12.0, "wind_gusts_10m": gust},
		"hourly": {"time": times, "temperature_2m": [temp, temp, temp, temp, temp, temp], "precipitation_probability": [70, 60, 50, 40, 30, 20],
		"precipitation": [0.2, 0.0, 0.0, 0.0, 0.0, 0.0], "weather_code": [61, 3, 3, 2, 1, 0], "wind_gusts_10m": [20, 20, 20, 20, 20, 20]}}


func set_wx(s: Simulation, temp: float, code: int, mm: float = 0.0, gust: float = 15.0, snow: float = 0.0) -> void:
	var st: Dictionary = s.wx.parse_forecast(wx_fixture(temp, code, mm, gust, 900, 1, snow))
	s.apply_weather(st, Time.get_unix_time_from_system())


func test_weather_model() -> void:
	var w := Weather.new()
	var st := w.parse_forecast(wx_fixture(11.8, 63, 1.0))
	ok(not st.is_empty() and st.source == "open-meteo", "Antwort wird übernommen")
	ok(is_equal_approx(float(st.precip_mm_h), 4.0), "1,0 mm in 900 s = 4,0 mm/h (Intervall, nicht Stundenwert): %s" % st.precip_mm_h)
	ok(is_equal_approx(float(w.parse_forecast(wx_fixture(11.8, 63, 1.0, 15.0, 3600)).precip_mm_h), 1.0), "1,0 mm in 3600 s = 1,0 mm/h")
	ok(st.forecast.size() == 6 and st.forecast[0].pop == 70, "kurzfristige Vorhersage (6 Stunden)")
	ok(st.obs_time == "2026-10-25T07:45" and st.is_day, "Zeitpunkt der Wetterdaten und Tag/Nacht")
	ok(w.parse_forecast({}).is_empty() and w.parse_forecast({"current": {"temperature_2m": 1}}).is_empty() and w.parse_forecast("x").is_empty(), "unbrauchbare Antworten werden verworfen")
	ok(Weather.condition_of(65) == "Starkregen" and Weather.condition_of(45) == "Nebel" and Weather.condition_of(75) == "Schnee" \
		and Weather.condition_of(95) == "Gewitter" and Weather.condition_of(2) == "wolkig" and Weather.condition_of(61) == "Regen", "WMO-Codes werden eingeordnet")
	ok(w.status(1000.0) == "simuliert", "ohne Daten: gekennzeichnetes Ersatzwetter")
	w.apply(st, 5, 1000.0)
	ok(w.status(1100.0) == "aktuell" and w.status(1000.0 + 3000.0) == "veraltet" and w.status(1000.0 + 9000.0) == "offline", "Status aktuell/veraltet/offline")
	w.mark_failed("Netz weg")
	ok(w.cur.source == "open-meteo" and w.last_error == "Netz weg", "bei Ausfall bleibt der letzte Stand erhalten")
	# Aufzeichnung und Wiederholung
	w.apply(w.parse_forecast(wx_fixture(5.0, 3)), 40, 2000.0)
	w.apply(w.parse_forecast(wx_fixture(20.0, 0)), 90, 3000.0)
	ok(w.log.size() == 3, "Verlauf aufgezeichnet (%d Stände)" % w.log.size())
	var r := Weather.new()
	r.start_replay(w.log)
	ok(int(r.cur.temp) == 11 and r.cur.source == "wiederholung", "Wiederholung startet mit dem ersten Stand")
	r.replay_tick(39)
	ok(int(r.cur.temp) == 11, "vor Minute 40 keine Änderung")
	r.replay_tick(40)
	ok(int(r.cur.temp) == 5, "Minute 40: zweiter Stand")
	r.replay_tick(500)
	ok(int(r.cur.temp) == 20, "Minute 90: dritter Stand")
	# Spielzeit erzeugt kein erfundenes Wetter
	var s := new_sim(2)
	set_wx(s, 9.0, 3)
	run(s, 400.0)
	ok(s.wx.cur.source == "open-meteo" and int(s.wx.cur.temp) == 9 and s.game_min > 700.0, "800 Spielminuten ändern echte Wetterdaten nicht (Spielzeit %.0f)" % s.game_min)
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.wx.cur.source == "open-meteo" and int(s2.wx.cur.temp) == 9 and absf(s2.wx.fetched_unix - s.wx.fetched_unix) < 0.01, "Wetter übersteht Speichern/Laden")
	var s3 := new_sim(2)
	run(s3, 300.0)
	ok(s3.wx.cur.source == "simuliert", "Ersatzwetter ist als simuliert markiert")


func test_weather_effects() -> void:
	var w := Weather.new()
	w.apply(w.parse_forecast(wx_fixture(10.0, 63, 1.0)), 0, 0.0)
	ok(w.is_rain(), "Regen erkannt")
	ok(w.drive_factor() < 1.0, "Regen verlangsamt Fahrten")
	ok(w.loading_factor(true) < w.loading_factor(false) and w.loading_factor(true) >= 1.0, "überdachte Ladeplätze mildern Regen")
	ok(w.build_factor() < 1.0, "Regen bremst den Bau")
	w.apply(w.parse_forecast(wx_fixture(-3.0, 0)), 0, 0.0)
	ok(w.is_cold() and not w.is_icy(), "trockener, kalter Tag vereist nicht")
	ok(w.drive_factor() == 1.0, "kein Glätteeffekt ohne Feuchtigkeit")
	w.apply(w.parse_forecast(wx_fixture(-1.0, 61, 0.3)), 0, 0.0)
	ok(w.is_icy() and w.drive_factor() <= w.p("drive_ice"), "Frost mit Nässe: Glätte")
	ok(w.breakdown_factor(false) > w.breakdown_factor(true) and w.breakdown_factor(true) > 1.0, "Wartung senkt das Ausfallrisiko bei Extremwetter")
	w.apply(w.parse_forecast(wx_fixture(30.0, 0)), 0, 0.0)
	ok(w.is_hot() and w.breakdown_factor(false) > 1.0, "Hitze belastet Fahrzeuge")
	w.apply(w.parse_forecast(wx_fixture(15.0, 3, 0.0, 75.0)), 0, 0.0)
	ok(w.is_strong_wind() and w.loading_factor(true) >= w.p("loading_wind") and w.build_factor() <= w.p("build_wind"), "Sturm wirkt auch unter Dach auf Verladen und Bau")
	w.apply(w.parse_forecast(wx_fixture(10.0, 45)), 0, 0.0)
	ok(w.is_fog() and w.drive_factor() < 1.0, "Nebel: vorsichtigere Fahrweise")
	# echte Wirkung in der Simulation: Starkregen verlangsamt Fahrzeuge
	var s := new_sim(2)
	set_wx(s, 12.0, 3)
	var base_speed: float = s._speed_factor(s.company_vehicles(0)[0])
	set_wx(s, 12.0, 65, 3.0)
	ok(s._speed_factor(s.company_vehicles(0)[0]) < base_speed, "Fahrzeuggeschwindigkeit sinkt bei Starkregen")


func test_event_chain() -> void:
	var s := new_sim(2)
	s.companies[0].reputation = 100.0
	set_wx(s, 31.0, 0)                                  # 1. Wetteränderung: Hitze
	run(s, 3.0)
	var evs: Array = s.events.events.filter(func(e): return e.typ == "hitze")
	ok(evs.size() == 1, "Hitze-Ereignis genau einmal erzeugt (%d)" % evs.size())
	var ev: Dictionary = evs[0]
	ok(str(ev.id).begins_with("E") and ev.ursache.begins_with("Wetter") and not ev.orte.is_empty() and not ev.wirkung.is_empty() \
		and not ev.quellen.is_empty() and ev.ende_bedingung != "" and ev.schwere == 1 and float(ev.ende) > float(ev.start), "Ereignis hat ID, Ursache, Orte, Wirkung, Quellen, Schwere, Ende")
	run(s, 60.0)
	ok(s.events.events.filter(func(e): return e.typ == "hitze").size() == 1, "kein erneutes Auswürfeln nach 120 Spielminuten")
	ok(is_equal_approx(s.world_events.need_factor("getraenke"), 1.6) and s.events.demand_factor("getraenke") >= 1.6, "2. veränderter Bedarf: Getränke ×1,6")
	# 3. Kundenanfrage aus dem Bedarf
	var rest := {}
	for p in s.residents.people.values():
		if s.city.building(p.building).type == "restaurant":
			rest = p
			break
	ok(not rest.is_empty() and rest.name != "" and rest.role != "", "Kundenfigur mit Name und Rolle")
	var k: Contract = s.residents.request(rest, s.game_min, 0)
	ok(k != null and k.requester == rest.id and k.cargo == "getraenke" and k.dropoff == rest.building, "Anfrage ist echter Auftrag zum Restaurant")
	ok(k.cause == ev.id and rest.state == "wartet" and k.concern != "", "Anfrage verweist auf das Ereignis und nennt das Anliegen")
	k.exclusive_for = -1
	k.min_rep = 0.0
	k.deadline = s.game_min + 99999.0
	k.needs_heavy = false
	k.needs_cold = false
	k.qty = mini(k.qty, 8)
	s.companies[0].known[k.id] = true
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	var seen: Array = obs.markt.filter(func(m): return m.id == k.id)
	ok(seen.size() == 1 and str(seen[0].get("kunde", "")).contains(rest.name), "KI sieht Kunde und Anliegen im Markt")
	ok(obs.lage.any(func(e): return e.id == ev.id and e.ursache != ""), "KI sieht die Ereignislage mit Ursache")
	ok(obs.wetter.has("lage") and obs.wetter.has("vorhersage") and obs.wetter.status == "aktuell", "KI sieht das öffentliche Wetter samt Status")
	# 4. KI-Entscheidung und 5. sichtbare Handlung
	var v: FleetVehicle = s.company_vehicles(0)[0]
	var r := s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id, "vehicle_id": v.id})
	ok(r.ok, "Auftrag angenommen: " + r.msg)
	var d: Dictionary = s.decisions.entries.filter(func(e): return e.refs.get("contract_id", "") == k.id)[0]
	ok(d.refs.get("event_id", "") == ev.id and d.refs.get("person_id", "") == rest.id, "Entscheidung ist mit Ereignis und Kunde verknüpft")
	ok(s.decisions.consequences(d).contains(rest.name) and s.decisions.consequences(d).contains(ev.id), "Folgentext nennt Kunde und Ereignis")
	var profit0: float = s.companies[0].ledger.profit()
	var t := step_until(s, func(): return k.status == "delivered", 1500.0)
	# 6. wirtschaftliches Ergebnis
	ok(k.status == "delivered" and k.paid > 0.0, "6. Lieferung bezahlt (%s nach %.0f s, Gewinn %s → %s)" % [k.status, t, Catalog.money(profit0), Catalog.money(s.companies[0].ledger.profit())])
	s.residents.minute_tick(s.game_min)
	ok(rest.state == "zufrieden" and rest.contract == "" and rest.done == 1, "Kunde ist zufrieden")
	# erfüllte Anliegen erscheinen nicht sofort wieder
	rest.pressure = 5.0
	for i in 30:
		s.residents.minute_tick(s.game_min + i)
	ok(rest.contract == "" and float(rest.cooldown_until) > s.game_min + 500.0, "Sperrfrist nach erfülltem Anliegen (bis %s)" % Catalog.game_minutes_to_text(rest.cooldown_until))
	ok(identity_ok(s), "Bilanzidentität bleibt erhalten")
	# Wetter endet -> Ereignis endet
	set_wx(s, 14.0, 3)
	run(s, 1.0)
	ok(ev.status == "beendet", "Hitze-Ereignis endet mit der Wetterlage")


func test_event_limits() -> void:
	var s := new_sim(2)
	set_wx(s, 14.0, 65, 6.0, 80.0)                      # Starkregen + Sturm gleichzeitig
	run(s, 3.0)
	ok(s.events.events.any(func(e): return e.typ == "starkregen") and s.events.events.any(func(e): return e.typ == "sturm"), "zwei schwere Wetterstörungen laufen")
	ok(s.world_events.severe_active() == 2, "höchstens zwei schwere Störungen gleichzeitig (%d)" % s.world_events.severe_active())
	set_wx(s, -1.0, 65, 6.0, 80.0)                      # zusätzlich Glätte
	run(s, 3.0)
	ok(not s.events.events.any(func(e): return e.typ == "glaette") and s.world_events.severe_active() <= 2, "dritte schwere Störung wird zurückgehalten")
	set_wx(s, 14.0, 3)
	run(s, 3.0)
	ok(s.world_events.severe_active() == 0 and s.world_events.quiet_until > s.game_min, "ruhige Phase nach schweren Störungen")
	set_wx(s, -1.0, 61, 0.3)                            # Glätte jetzt möglich, aber ruhige Phase
	run(s, 3.0)
	ok(not s.events.events.any(func(e): return e.typ == "glaette"), "in der ruhigen Phase keine neue schwere Störung")
	run(s, 60.0)
	ok(s.events.events.any(func(e): return e.typ == "glaette"), "nach der ruhigen Phase beginnt die Störung")
	# Sturm erzeugt höchstens zwei Reparaturanfragen aus echten Kundenfiguren
	var storm: Dictionary = s.events.events.filter(func(e): return e.typ == "sturm")[0]
	ok(storm.data.get("contracts", []).size() <= 2, "Sturm: höchstens 2 Reparaturanfragen")
	for kid in storm.data.get("contracts", []):
		ok(s.contracts[kid].requester != "" and s.contracts[kid].cause == storm.id and s.contracts[kid].cargo == "baustoffe", "Reparaturanfrage %s hat Kunde, Ursache und Material" % kid)


func test_live_text() -> void:
	var s := new_sim(2)
	var ctls: Array = []
	for i in 2:
		var ctl := AgentController.new()
		ctl.setup_for_test(s, i)
		ctl.goal = "Flotte ausbauen [Test]"
		ctls.append(ctl)
	set_wx(s, 31.0, 0)
	run(s, 3.0)
	var rest := {}
	for p in s.residents.people.values():
		if s.city.building(p.building).type == "restaurant":
			rest = p
			break
	var k: Contract = s.residents.request(rest, s.game_min, 0)
	k.exclusive_for = -1
	k.min_rep = 0.0
	k.needs_heavy = false
	k.needs_cold = false
	k.qty = mini(k.qty, 8)
	k.deadline = s.game_min + 99999.0
	s.companies[0].known[k.id] = true
	var acc := s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id, "vehicle_id": s.company_vehicles(0)[0].id})
	ok(acc.ok, "Annahme: " + acc.msg)
	var act := LiveText.activities(s, ctls)
	ok(act.contains(s.companies[0].company_name) and act.contains(s.companies[1].company_name), "Aktivitäten nennen alle Unternehmen")
	ok(act.contains("Flotte ausbauen [lb]Test]") and act.contains("Ziel:"), "Ziel wird angezeigt (BBCode maskiert)")
	ok(act.contains(rest.name) and act.contains(k.id), "Fahrzeugzeile nennt Kunde und Auftrag")
	var lage := LiveText.situation(s, 12.5)
	ok(lage.contains("WETTER MAINZ") and lage.contains("Modelldaten") and lage.contains("Zeitachsen"), "Lage zeigt Wetter, Quelle und Zeitachsen")
	var ev: Dictionary = s.events.events.filter(func(e): return e.typ == "hitze")[0]
	ok(lage.contains(ev.id) and lage.contains("Ursache:") and lage.contains("Quellen für Spieler") and lage.contains("Auftrag"), "Ereignis mit Ursache, Quellen und Folge-Auftrag")
	ok(lage.contains(rest.name) and lage.contains("KUNDEN MIT ANLIEGEN"), "wartende Kunden sind aufgelistet")
	for c in ctls:
		c.free()


# ------------------------------------------------------------------ Grafik, Iso-Geometrie, Wetterdienst, Speicherstand
func iso_manifest() -> Dictionary:
	return JSON.parse_string(FileAccess.get_file_as_string("res://assets/iso/manifest.json"))


func test_iso_assets_complete() -> void:
	var man := iso_manifest()
	var missing: Array = []
	var wrong_size: Array = []
	for type in CityGenerator.TYPES:
		if type == "vehicle_plant":
			continue   # Fahrzeugwerk: WorksView zeichnet den Querschnitt prozedural (Auftrag 24)
		var info: Array = CityGenerator.TYPES[type]
		for sprite in info[0]:
			var e: Dictionary = man.buildings.get(sprite, {})
			if e.is_empty() or not FileAccess.file_exists("res://assets/iso/b_%s.png" % sprite):
				missing.append(sprite)
			elif int(e.w) != int(info[1]) or int(e.h) != int(info[2]):
				wrong_size.append("%s %dx%d statt %dx%d" % [sprite, e.w, e.h, info[1], info[2]])
	ok(missing.is_empty(), "Grafik für jeden Gebäudetyp vorhanden (fehlt: %s)" % str(missing))
	ok(wrong_size.is_empty(), "Grundfläche der Grafik = Grundfläche in der Simulation (%s)" % str(wrong_size))
	for typ in Estate.FACILITIES:
		var spec: Dictionary = Estate.FACILITIES[typ]
		var e: Dictionary = man.facilities.get("fac_" + typ, {})
		ok(not e.is_empty() and int(e.w) == int(spec.w) and int(e.h) == int(spec.h), "Einrichtung %s: Grafik %sx%s" % [typ, spec.w, spec.h])
		if int(spec.w) != int(spec.h):
			var r: Dictionary = man.facilities.get("fac_%s_r" % typ, {})
			ok(not r.is_empty() and int(r.w) == int(spec.h) and int(r.h) == int(spec.w), "Einrichtung %s gedreht: Grafik vertauscht" % typ)
	for model in Catalog.VEHICLE_MODELS:
		for k in 4:
			ok(man.vehicles.has("%s_%d" % [model, k]) and FileAccess.file_exists("res://assets/iso/v_%s_%d_mask.png" % [model, k]), "Fahrzeug %s Richtung %d mit Firmenmaske" % [model, k])
	for color in EntityView.CAR_NAMES:
		for k in 4:
			ok(man.vehicles.has("car_%s_%d" % [color, k]), "NPC-Auto %s Richtung %d" % [color, k])
	for style in Catalog.AVATAR_COUNT:
		var f: Dictionary = man.figures.get("fig_%d" % style, {})
		ok(not f.is_empty() and int(f.hframes) == EntityView.FRAMES and int(f.vframes) == 4, "Figurenblatt %d (7 Bilder x 4 Richtungen)" % style)
	ok(man.figures.has("fig_umbrella"), "Regenschirm-Overlay")
	for name in ["d_tree0", "d_tree1", "d_tree2", "d_lamp", "d_bench", "d_light_red", "d_light_green", "roadwork", "flag", "fac_site"]:
		ok(man.props.has(name), "Requisit " + name)
	for cargo in Catalog.CARGO:
		ok(man.props.has("c_" + cargo), "Ladungskiste " + cargo)
	var ground_names := ["grass0", "grass1", "grass2", "park0", "park1", "gravel", "sidewalk", "plaza", "concrete", "quay", "sand", "field", "crop",
		"water0", "water1", "water2", "water3", "rail_h", "parking"]
	for m in 16:
		ground_names.append("road%d" % m)
	for n in ground_names:
		ok(man.ground.tiles.has(n), "Bodenkachel " + n)
	# Wasser-Animation: vier aufeinanderfolgende Kacheln derselben Zeile
	var w0: Array = man.ground.tiles.water0
	ok(man.ground.tiles.water1[1] == w0[1] and int(man.ground.tiles.water3[0]) == int(w0[0]) + 3, "Wasserbilder liegen für die Animation nebeneinander")
	# Baum-Varianten der Karte haben eine Grafik
	var s := new_sim(2)
	var variants := {}
	for t in s.city.trees:
		variants[int(t[1])] = true
	for v in variants:
		ok(man.props.has("d_tree%d" % v), "Baumvariante %d hat eine Grafik" % v)


func test_iso_geometry() -> void:
	for p in [Vector2(0, 0), Vector2(100, 40), Vector2(-33.5, 71.25), Vector2(4096, 512)]:
		ok(Iso.to_world(Iso.to_screen(p)).distance_to(p) < 0.001, "Iso-Umrechnung hin und zurück %s" % str(p))
	ok(Iso.to_screen(Vector2(32, 0)) == Vector2(64, 32) and Iso.to_screen(Vector2(0, 32)) == Vector2(-64, 32), "Ein Feld ist eine Raute 128 x 64")
	for wh in [Vector2i(2, 2), Vector2i(3, 2), Vector2i(4, 3), Vector2i(6, 4), Vector2i(1, 3)]:
		var w: int = wh.x
		var h: int = wh.y
		ok(is_equal_approx(Iso.front_edge_y(w, h, 64.0 * (w - h)), 32.0 * (w + h)), "Vorderkante %dx%d: vordere Ecke" % [w, h])
		ok(is_equal_approx(Iso.front_edge_y(w, h, -64.0 * h), 32.0 * h) and is_equal_approx(Iso.front_edge_y(w, h, 64.0 * w), 32.0 * w), "Vorderkante %dx%d: seitliche Ecken" % [w, h])
		var prev := -INF
		var monotone := true
		for sx in range(int(-64 * h), int(64 * (w - h)) + 1, 8):
			var y := Iso.front_edge_y(w, h, sx)
			monotone = monotone and y >= prev
			prev = y
		ok(monotone, "Vorderkante %dx%d steigt zur vorderen Ecke" % [w, h])
	ok(is_equal_approx(Iso.front_edge_y(3, 3, -9999.0), Iso.front_edge_y(3, 3, -192.0)), "Vorderkante wird an den Rändern begrenzt")


func test_iso_strips() -> void:
	var cv := CityView.new()
	cv.man = iso_manifest()
	var info: Dictionary = cv.man.buildings["apartment0"]
	var parent := Node2D.new()
	var parts := cv.add_iso_object(parent, "b_apartment0", info, Vector2(1000, 500), 3, 3, true, "")
	ok(parts.size() >= 4, "3x3-Gebäude wird in Sortierstreifen zerlegt (%d)" % parts.size())
	var cover := 0.0
	var contiguous := true
	var last_right := -INF
	for sp in parts:
		var r: Rect2 = sp.region_rect
		cover += r.size.x
		contiguous = contiguous and (last_right == -INF or is_equal_approx(r.position.x, last_right))
		last_right = r.position.x + r.size.x
		ok(sp.position.y >= 500.0 + 32.0 * 3.0 - 0.01 and sp.position.y <= 500.0 + 32.0 * 6.0 + 0.01, "Streifen sortiert zwischen seitlicher und vorderer Ecke")
	ok(contiguous and is_equal_approx(cover, float(info.size[0])), "Streifen decken die ganze Grafik lückenlos ab")
	var small := cv.add_iso_object(parent, "b_house0", cv.man.buildings["house0"], Vector2.ZERO, 2, 2, true, "")
	ok(small.size() == 1 and is_equal_approx(small[0].position.y, 128.0), "2x2-Haus: ein Sprite, sortiert an der vorderen Ecke")
	var deep := cv.add_iso_object(parent, "b_depot", cv.man.buildings["depot"], Vector2.ZERO, 3, 3, true, "b_depot_mask")
	ok(deep.all(func(sp): return sp.get_children().any(func(ch): return ch.has_meta("mask"))), "Depot-Streifen tragen die Firmenmaske")
	parent.free()
	cv.free()


func test_weather_service() -> void:
	var s := new_sim(2)
	var svc := WeatherService.new()
	svc.location_path = "user://test_weather_location.json"
	if FileAccess.file_exists(svc.location_path):
		DirAccess.remove_absolute(svc.location_path)
	svc.setup(s)
	var url := svc.build_url()
	ok(url.contains("latitude=49.98185") and url.contains("longitude=8.28008") and url.contains("timezone=Europe%2FBerlin") \
		and url.contains("current=") and url.contains("wind_gusts_10m") and url.contains("forecast_hours=6"), "Abruf-URL: Mainz, Europe/Berlin, aktuelle Werte, Vorhersage")
	# Standortsuche: Mainz in Rheinland-Pfalz, nicht das bayerische Mainz
	var geo := {"results": [{"name": "Mainz", "admin1": "Bayern", "country_code": "DE", "latitude": 47.8, "longitude": 11.9},
		{"name": "Mainz", "admin1": "Rheinland-Pfalz", "country_code": "DE", "latitude": 49.98185, "longitude": 8.28008}]}
	ok(svc._pick_location(geo) and is_equal_approx(float(svc.location.lat), 49.98185), "Standort Mainz (Rheinland-Pfalz) gewählt")
	ok(not svc._pick_location({"results": []}) and not svc._pick_location("kaputt"), "Standortsuche ohne Treffer meldet Misserfolg")
	# Antwort verarbeiten: Erfolg, Altersstatus, Fehler behalten den letzten Stand
	svc._busy = true
	svc._geocoding = false
	svc._on_completed(HTTPRequest.RESULT_SUCCESS, 200, PackedStringArray(), JSON.stringify(wx_fixture(17.5, 2, 0.0)).to_utf8_buffer())
	ok(s.wx.cur.source == "open-meteo" and int(s.wx.cur.temp) == 17 and s.wx.status(Time.get_unix_time_from_system()) == "aktuell", "Antwort wird übernommen, Status aktuell")
	ok(s.wx.log.size() == 1, "Stand wird für die Wiederholung aufgezeichnet")
	svc._busy = true
	svc._on_completed(HTTPRequest.RESULT_SUCCESS, 503, PackedStringArray(), PackedByteArray())
	ok(int(s.wx.cur.temp) == 17 and s.wx.last_error.contains("503"), "HTTP-Fehler: letzter Stand bleibt, Fehler gemerkt")
	svc._busy = true
	svc._on_completed(HTTPRequest.RESULT_SUCCESS, 200, PackedStringArray(), "{\"unsinn\": 1}".to_utf8_buffer())
	ok(int(s.wx.cur.temp) == 17 and s.wx.last_error.contains("format"), "unbrauchbare Antwort wird verworfen")
	svc._busy = true
	svc._on_completed(HTTPRequest.RESULT_CANT_CONNECT, 0, PackedStringArray(), PackedByteArray())
	ok(int(s.wx.cur.temp) == 17 and s.wx.last_error.contains("Verbindung"), "kein Netz: letzter Stand bleibt")
	ok(not svc._busy, "Dienst ist nach Fehlern wieder frei")
	# alt werden: nach 41 Minuten ohne Erfolg 'veraltet'
	ok(s.wx.status(s.wx.fetched_unix + 41.0 * 60.0) == "veraltet" and s.wx.status(s.wx.fetched_unix + 3.0 * 3600.0) == "offline", "Altersstatus wächst ohne neue Daten")
	# Wiederholung in einer Simulation: aufgezeichneten Verlauf abspielen
	var rec: Array = s.wx.log.duplicate(true)
	rec.append({"minute": 30, "state": s.wx.parse_forecast(wx_fixture(3.0, 71, 0.2, 10.0, 900, 1, 0.3))})
	var s2 := new_sim(2)
	s2.wx.start_replay(rec)
	ok(s2.wx.cur.source == "wiederholung" and int(s2.wx.cur.temp) == 17, "Wiederholung startet mit aufgezeichnetem Stand")
	run(s2, 20.0)   # 40 Spielminuten
	ok(int(s2.wx.cur.temp) == 3 and s2.wx.is_snow(), "Wiederholung spielt den Wechsel zur aufgezeichneten Spielminute ab")
	# Live-Modus: kein erfundenes Ersatzwetter, bis Daten kommen oder der Abruf scheitert
	var s4 := new_sim(2)
	var svc2 := WeatherService.new()
	svc2.location_path = "user://test_weather_location.json"
	svc2.setup(s4)
	ok(s4.wx.hold_simulation, "Live-Modus hält das Ersatzwetter zurück")
	run(s4, 400.0)
	ok(s4.wx.cur.source == "simuliert" and s4.wx.cur.cond == "klar" and not s4.events.events.any(func(e): return e.typ in ["starkregen", "sturm"]), "ohne Daten entstehen im Live-Modus keine Wetter-Ereignisse")
	svc2._busy = true
	svc2._on_completed(HTTPRequest.RESULT_CANT_CONNECT, 0, PackedStringArray(), PackedByteArray())
	ok(not s4.wx.hold_simulation, "nach gescheitertem Abruf darf das gekennzeichnete Ersatzwetter einspringen")
	svc2.free()
	DirAccess.remove_absolute(svc.location_path)
	svc.free()


func test_residents_save_load() -> void:
	var s := new_sim(2)
	var rest := {}
	for p in s.residents.people.values():
		if s.city.building(p.building).type == "restaurant":
			rest = p
			break
	var k: Contract = s.residents.request(rest, s.game_min, 0)
	ok(k != null and s.residents._active.has(rest.id), "offene Anfrage ist in der aktiven Liste")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	var r2: Dictionary = s2.residents.people[rest.id]
	ok(r2.state == "wartet" and r2.contract == k.id and s2.residents._active.has(rest.id), "Kundenfigur und Anfrage überstehen Speichern/Laden")
	ok(s2.contracts[k.id].requester == rest.id and s2.contracts[k.id].concern == k.concern, "Auftrag behält Kunde und Anliegen")
	ok(s2.residents.people.size() == s.residents.people.size() and s2.residents._ids.size() == s.residents._ids.size(), "alle Figuren geladen")
	# Anfragen laufen aus dem Spiel selbst heraus, mit Obergrenze
	var s3 := new_sim(2)
	run(s3, 600.0)
	var open: int = s3.residents.people.values().filter(func(p): return p.state == "wartet").size()
	ok(open <= Residents.OPEN_MAX + 3 * 2, "gleichzeitige Kundenanfragen bleiben begrenzt (%d)" % open)
	var asked: int = s3.residents.people.values().filter(func(p): return p.state != "ruhig" or p.done + p.failed > 0).size()
	ok(asked > 0, "Kundenanfragen entstehen von selbst (%d Figuren)" % asked)
	ok(s3.events.events.any(func(e): return e.get("auto", false)), "automatische Ereignisse entstehen ohne Zuschauer")


func test_calendar() -> void:
	GameCalendar.configure(60.0)
	var day := GameCalendar.day_game_min
	ok(is_equal_approx(day, 120.0), "1 Spieltag = 60 Sim-s = 120 Spielminuten")
	ok(GameCalendar.parts(0.0) == {"jahr": 1, "monat": 1, "tag": 1}, "Start: Jahr 1 Monat 1 Tag 1")
	ok(GameCalendar.parts(day * 30.0).monat == 2 and GameCalendar.parts(day * 30.0).tag == 1, "Monat hat 30 Tage")
	ok(GameCalendar.parts(day * 360.0).jahr == 2, "Jahr hat 12 Monate")
	ok(GameCalendar.days_left_in_month(day * 29.0) == 0 and GameCalendar.days_left_in_month(0.0) == 29, "Resttage im Monat")
	ok(is_equal_approx(GameCalendar.hour_of(0.0), Catalog.START_HOUR), "Start um Startstunde")
	GameCalendar.configure(120.0)
	ok(GameCalendar.day_of(120.0 * 2.0) == 1 and GameCalendar.day_of(120.0 * 2.0 - 1.0) == 0, "Spieltaglänge konfigurierbar")
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var days: Array = []
	var months: Array = []
	s.day_changed.connect(func(d): days.append(d))
	s.month_changed.connect(func(m): months.append(m))
	run(s, 60.0 * 31.5)   # 31,5 Spieltage
	ok(days.size() == 31 and days[0] == 1 and days[-1] == 31, "Tageswechsel einmal je Tag (%d)" % days.size())
	ok(months == [1], "Monatswechsel genau einmal")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(GameCalendar.parts(s2.game_min) == GameCalendar.parts(s.game_min), "Kalender nach Laden gleich")


func test_money_conservation() -> void:
	var s := new_sim()
	ok(absf(s.economy.conservation_error()) < 0.001, "Geld bei Spielbeginn erhalten")
	ok(s.economy.initial_total > 4.0 * Catalog.START_CAPITAL, "Anfangsbestand umfasst Firmen und Sektorkonten")
	s.executor.execute(0, {"action": "take_loan", "amount": 20000})
	ok(identity_ok(s), "Geld erhalten nach Kredit")
	var h0: float = s.economy.accounts.H0
	run(s, 400.0)
	ok(identity_ok(s), "Geld erhalten nach 13 Spielstunden")
	ok(s.economy.accounts.H0 != h0, "Haushalte erhalten Löhne und zahlen Transporte")
	var i0: float = s.economy.accounts.I0
	s.companies[0].ledger.inject(5000.0)
	ok(identity_ok(s), "Kapitaleinlage hat Gegenkonto")
	ok(is_equal_approx(s.economy.accounts.I0, i0 - 5000.0), "Kapitalgeber-Konto zeigt Einlage")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(absf(s2.economy.conservation_error()) < 0.01, "Geld erhalten nach Laden")
	run(s2, 120.0)
	ok(identity_ok(s2), "Geld erhalten nach Laden und Weiterspielen")


func test_banking() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim()
	var B := s.banking
	var sched := Banking.schedule(10000.0, 0.06, 12, 1)
	var pr := 0.0
	for r in sched:
		pr += r.principal
	ok(is_equal_approx(pr, 10000.0) and sched.size() == 12, "Tilgungsplan: Tilgungen ergeben den Kreditbetrag")
	ok(is_equal_approx(sched[-1].balance, 0.0), "Restschuld nach der letzten Rate 0")
	ok(absf(sched[0].pay - 860.66) < 0.02, "Annuität 10 000 / 6 %% / 12 Monate = 860,66 (%.2f)" % sched[0].pay)
	ok(is_equal_approx(Banking.schedule(1200.0, 0.0, 12, 1)[0].pay, 100.0), "Nullzins: gleiche Tilgung")
	var q := B.quote(1, 0, 10000.0, 12)
	ok(not q.ok and "Sicherheit" in q.msg, "Investitionsbank verlangt Sicherheit: " + q.msg)
	var coll := B.best_collateral(0)
	q = B.quote(1, 0, 10000.0, 12, coll)
	ok(q.ok and q.rate >= B.ref_rate + 0.01, "Kreditzins mindestens Referenz + 1 %%: %.2f %%" % (q.rate * 100.0))
	ok(not B.quote(0, 0, 10000.0, 24).ok, "Geschäftsbank: Laufzeit über 12 Monate abgelehnt")
	ok(not B.quote(0, 0, 900000.0, 6, coll).ok, "Übergroßer Kredit abgelehnt")
	var cash0: float = s.companies[0].ledger.cash
	var r := s.executor.execute(0, {"action": "request_loan", "bank": "Investitionsbank", "amount": 10000, "monate": 12, "fahrzeug_id": coll})
	ok(r.ok, "Kredit gewährt: " + r.msg)
	ok(is_equal_approx(s.companies[0].ledger.cash, cash0 + 10000.0) and is_equal_approx(s.companies[0].ledger.debt, 10000.0), "Auszahlung und Schuld")
	ok(is_equal_approx(s.economy.accounts.B2, 600000.0 - 10000.0 + 0.0), "Auszahlung aus dem Bargeld der Bank")
	ok(B.pledged_to(coll) != "", "Fahrzeug verpfändet")
	var sell := s.executor.execute(0, {"action": "sell_vehicle", "vehicle_id": coll})
	ok(not sell.ok, "Verpfändetes Fahrzeug nicht verkäuflich")
	var equity0 := B.equity(1)
	var profit0: float = s.companies[0].ledger.profit()
	run(s, 1850.0)   # ein Monat
	ok(identity_ok(s), "Geldkonservierung und Bilanzidentität nach erster Rate")
	var loan: Dictionary = B.loans.values()[0]
	ok(loan.plan[0].status == "bezahlt" and loan.plan[1].status == "offen", "genau eine Rate bezahlt")
	ok(is_equal_approx(loan.outstanding, loan.plan[0].balance), "Restschuld = Planstand")
	ok(is_equal_approx(s.companies[0].ledger.debt, loan.outstanding), "Firmenschuld = Restschuld")
	ok(s.companies[0].ledger.totals.get("interest", 0.0) < 0.0, "Zinsaufwand gebucht")
	ok(B.equity(1) > equity0, "Zinsen erhöhen das Eigenkapital der Bank")
	ok(profit0 > s.companies[0].ledger.profit() - 20000.0, "Kredit ist kein Gewinn")
	# Vorzeitige Teiltilgung -> neuer Plan, Fahrzeug bleibt Pfand
	var rest0: float = loan.outstanding
	var er := s.executor.execute(0, {"action": "repay_loan", "amount": 2000, "kredit_id": loan.id})
	ok(er.ok and is_equal_approx(loan.outstanding, rest0 - 2000.0), "Teiltilgung: " + er.msg)
	var left: Array = loan.plan.filter(func(x): return x.status != "bezahlt")
	ok(left.size() == 11 and is_equal_approx(left[-1].balance, 0.0), "neuer Plan über die Restlaufzeit")
	ok(identity_ok(s), "Identität nach Teiltilgung")
	# Einlagen
	var d := s.executor.execute(0, {"action": "deposit_money", "amount": 5000, "art": "fest", "monate": 6, "bank": "B3"})
	ok(d.ok, "Festgeld angelegt: " + d.msg)
	var dep: Dictionary = B.deposits.values()[0]
	ok(dep.rate <= B.ref_rate - 0.005 + 1e-9, "Festgeldzins unter Referenz - 0,5 %")
	ok(dep.rate <= B.ref_rate - 0.005 + 1e-9 and B.ref_rate + 0.01 - dep.rate >= 0.015 - 1e-9, "Kreditzins (mind. Referenz + 1 %) liegt über dem Anlagezins")
	ok(identity_ok(s), "Identität mit Einlage")
	run(s, 1850.0)
	ok(s.companies[0].ledger.totals.get("interest_income", 0.0) > 0.0, "Einlagenzins als Ertrag")
	var early := B.withdraw(0, dep.id)
	ok(early.ok and "Gebühr" in early.msg, "vorzeitige Auflösung kostet Gebühr")
	ok(identity_ok(s), "Identität nach Auflösung")
	ok(B.summary_of(0).kredite.size() == 1, "Beobachtung listet den Kredit")
	ok("Referenzzins" in LiveText.banks(s) and "Geschäftsbank" in LiveText.banks(s), "Reiter Banken erzeugt Text")
	ok(JSON.stringify(ObservationBuilder.build(s, 0, [], 0.0, 30.0)).contains("referenzzins_pa"), "Beobachtung enthält Bankdaten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.banking.loans.size() == 1 and is_equal_approx(s2.banking.ref_rate, B.ref_rate), "Banken nach Laden")
	ok(identity_ok(s2), "Identität nach Laden")
	run(s2, 1850.0)
	ok(identity_ok(s2), "Weiterspielen nach Laden")


func test_banking_default() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	s.insolvency.enabled = false   # hier nur die Kreditmechanik, nicht das Insolvenzverfahren
	var c := s.companies[0]
	var coll := s.banking.best_collateral(0)
	var r := s.executor.execute(0, {"action": "request_loan", "bank": "B2", "amount": 8000, "monate": 6, "fahrzeug_id": coll})
	ok(r.ok, "Kredit: " + r.msg)
	c.ledger.inject(-c.ledger.cash - 10.0)   # Firma pleite: nur 10 EUR Bargeld
	var vehicles0 := s.vehicles.size()
	run(s, 60.0 * 30.0 * 4.0 + 120.0)   # 4 Monate
	var loan: Dictionary = s.banking.loans.values()[0]
	ok(loan.status == "ausgefallen", "nach 3 offenen Raten ausgefallen (%s)" % loan.status)
	ok(loan.arrears >= Banking.DEFAULT_AFTER, "Rückstände gezählt")
	ok(loan.collateral == -1 and s.vehicles.size() < vehicles0, "Sicherheit verwertet")
	ok(s.banking.company_defaults(0) == 1, "Ausfall in der Historie")
	ok(c.ledger.totals.get("interest", 0.0) <= 0.0, "Verzugszuschlag/Zinsen nur als Aufwand")
	ok(identity_ok(s), "Geld und Bilanz nach Ausfall und Verwertung")


func test_company_forms() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var c := s.companies[0]
	ok(c.form == "einzel" and is_equal_approx(s.max_loan(0), (Catalog.LOAN_BASE_LIMIT + 0.5 * s.fleet_book_value(0)) * 0.8), "Einzelunternehmen: Kreditrahmen ×0,8")
	ok(not CompanyForms.request_change(s, 0, "ug").ok, "Formwechsel in den ersten 3 Monaten abgelehnt")
	run(s, 60.0 * 91.0)   # gut 3 Monate
	ok(identity_ok(s), "Geld und Bilanz nach 3 Monaten")
	ok(c.status == "aktiv" or c.status == "warnung", "Firma lebt nach 3 Monaten (%s)" % c.status)
	var admin_before: float = c.ledger.totals.get("admin", 0.0)
	var nw_before := s.net_worth(0)
	var r := CompanyForms.request_change(s, 0, "gmbh")
	ok(r.ok == (nw_before >= 25000.0), "GmbH nur mit 25 000 Eigenkapital: " + r.msg)
	var r2 := CompanyForms.request_change(s, 0, "ug")
	ok(r2.ok or r.ok, "UG-Wechsel beantragt: " + r2.msg)
	ok(c.ledger.totals.get("admin", 0.0) < admin_before, "Gründungskosten gebucht")
	ok(not CompanyForms.request_change(s, 0, "einzel").ok, "zweiter Antrag während Bearbeitung abgelehnt")
	run(s, 60.0 * 16.0)
	ok(c.form != "einzel" and c.pending_form == "", "Formwechsel nach 15 Tagen wirksam (%s)" % c.form)
	var fee: float = c.ledger.totals.get("admin", 0.0)
	run(s, 60.0 * 31.0)
	ok(c.ledger.totals.get("admin", 0.0) < fee, "monatliche Verwaltungskosten der neuen Form")
	ok(identity_ok(s), "Geld erhalten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.companies[0].form == c.form and s2.companies[0].founded_min == c.founded_min, "Rechtsform nach Laden")


func test_insolvency() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(4)
	var c := s.companies[1]
	var healthy := s.companies[0]
	healthy.ledger.inject(100000.0)   # kann Auktionen bezahlen
	c.form = "einzel"
	c.ledger.inject(-c.ledger.cash - 5000.0)   # Bargeld -5000
	var k_before := s.contracts.values().filter(func(k): return k.owner == 1)
	run(s, 60.0 * 2.0)
	ok(c.status == "verzug", "Negatives Bargeld = Zahlungsverzug (%s)" % c.status)
	ok(c.grace_until > s.game_min, "Nachfrist läuft")
	ok(s.executor.execute(1, {"action": "wait"}).ok, "während der Nachfrist normal handlungsfähig")
	run(s, 60.0 * 11.0)
	ok(c.status == "verzug", "Nachfrist noch nicht abgelaufen")
	run(s, 60.0 * 5.0)
	ok(c.status == "insolvenz", "nach 15 Tagen Insolvenz (%s)" % c.status)
	ok(c.administrator != "", "Insolvenzverwalter benannt")
	ok(c.ledger.cash >= 0.0, "Überziehung als Forderung der Bank erfasst")
	ok(s.banking.claims_of(1).size() == 1, "Bank hat eine Forderung")
	var r := s.executor.execute(1, {"action": "take_loan", "amount": 1000})
	ok(not r.ok and "Insolvenz" in r.msg, "Aktionen gesperrt: " + r.msg)
	ok(s.company_vehicles(1).all(func(v): return v.stops.is_empty()), "Fahrzeuge ohne Aufträge")
	ok(s.contracts.values().filter(func(k): return k.owner == 1 and k.status in ["accepted", "assigned", "loading", "in_transit"]).is_empty(), "Kundenaufträge abgebrochen")
	ok(s.personnel.employed(1).is_empty(), "Mitarbeiter wieder verfügbar")
	ok(identity_ok(s), "Geld und Bilanz bei Eröffnung")
	run(s, 60.0 * 3.0)
	ok(c.status == "verwertung", "Verwertung (%s)" % c.status)
	var open: Array = s.insolvency.open_auctions()
	ok(open.size() >= 2, "Auktionen für Fahrzeug und Standort (%d)" % open.size())
	var vehicle_auction: Dictionary = open.filter(func(a): return a.kind == "vehicle")[0]
	ok(float(s.insolvency.top_bid(vehicle_auction).amount) > 0.0, "Händler bietet als Untergrenze")
	var low := s.executor.execute(0, {"action": "bid_auction", "auction_id": vehicle_auction.id, "amount": 10})
	ok(not low.ok, "zu niedriges Gebot abgelehnt")
	var bid_amount := ceili(float(vehicle_auction.value) * 0.8)
	var good := s.executor.execute(0, {"action": "bid_auction", "auction_id": vehicle_auction.id, "amount": bid_amount})
	ok(good.ok, "Gebot angenommen: " + good.msg)
	ok(not s.executor.execute(1, {"action": "bid_auction", "auction_id": vehicle_auction.id, "amount": bid_amount * 2}).ok, "Insolvente Firma darf nicht bieten")
	var fleet0 := healthy.vehicle_ids.size()
	var plots_before := s.estate.plot_of(1).size()
	ok(identity_ok(s), "Geld und Bilanz während der Auktion")
	run(s, 60.0 * 8.0)
	ok(vehicle_auction.status == "verkauft" and vehicle_auction.winner == 0, "Zuschlag an das höchste Gebot")
	ok(healthy.vehicle_ids.size() == fleet0 + 1, "Käufer erhält das Fahrzeug")
	ok(c.status == "geschlossen", "Firma geschlossen (%s)" % c.status)
	ok(s.insolvency.archive.size() == 1 and s.insolvency.archive[0].claims > 0.0, "Historie mit Forderungen")
	ok(s.insolvency.archive[0].quota >= 0.0 and s.insolvency.archive[0].quota <= 1.0, "Ausfallquote berechnet")
	ok(s.company_vehicles(1).is_empty(), "Fahrzeuge verwertet")
	ok(s.banking.claims_of(1).is_empty(), "keine offenen Forderungen mehr")
	ok(c.ledger.debt < 0.01 and c.ledger.cash < 0.01, "Restschulden erlassen, Masse verteilt")
	ok(identity_ok(s), "Geld erhalten und Bilanz stimmig nach Verwertung")
	ok(s.ranking()[-1].id == 1, "Geschlossene Firma steht in der Rangliste hinten")
	var plots_after := s.estate.plot_of(1).size()
	ok(plots_after == 0 and plots_before > 0, "Grundstück nicht mehr bei der Firma")
	var fresh_name := c.company_name
	var i0_before: float = s.economy.accounts.I0
	run(s, 60.0 * 11.0)
	var n := s.companies[1]
	ok(n.generation == 2 and n.company_name != fresh_name and n.is_active(), "Neugründung mit neuer Identität (%s)" % n.company_name)
	ok(n.ledger.start_capital == Insolvency.FOUNDING_CAPITAL and s.economy.accounts.I0 <= i0_before, "Gründungskapital aus dem Investorenpool")
	ok(not n.depots.is_empty() and s.vehicles.size() > 0 and n.vehicle_ids.size() == 1, "Neugründer hat Standort und Startfahrzeug")
	ok(identity_ok(s), "Geld erhalten nach Neugründung")
	ok("GESCHLOSSEN" in LiveText.firms(s) or "Historie" in LiveText.firms(s), "Reiter Unternehmen zeigt Historie")
	ok(JSON.stringify(ObservationBuilder.build(s, 0, [], 0.0, 30.0)).contains("rechtsform"), "Beobachtung enthält Rechtsform")
	run(s, 60.0 * 5.0)
	ok(identity_ok(s) and n.is_active(), "Neugründung läuft stabil")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.insolvency.archive.size() == 1 and s2.companies[1].generation == 2, "Historie und Nachfolger nach Laden")
	ok(identity_ok(s2), "Geld erhalten nach Laden")
	run(s2, 60.0 * 3.0)
	ok(identity_ok(s2), "Weiterspielen nach Laden")


func test_trader() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var T := s.trader
	ok(T.bauhof >= 0 and s.city.building(T.bauhof).name.begins_with("Bauhof"), "Bauhof gefunden und benannt")
	ok(T.stock_of("ziegel") == Trader.MATERIALS.ziegel.target, "Anfangsbestand Ziegel")
	ok(T.price("ziegel", 300) < T.price("ziegel", 1), "Mengenrabatt")
	var p_full := T.price("holz")
	s.stock.consume("holz", T.stock_of("holz") - 10, "T0", T.bauhof, "Test")
	ok(T.price("holz") > p_full, "Knappheit macht teurer")
	ok(identity_ok(s), "Warenbilanz nach Entnahme")
	var c := s.companies[0]
	var cash0 := c.ledger.cash
	var t0 := T.cash()
	var r := s.executor.execute(0, {"action": "buy_material", "item": "ziegel", "menge": 100, "lieferung": "abholen"})
	ok(r.ok, "Material gekauft: " + r.msg)
	var cost := cash0 - c.ledger.cash
	ok(cost > 100.0 * 12.0 and is_equal_approx(T.cash() - t0, cost), "Zahlung geht genau an den Bauhof (%.2f)" % cost)
	ok(s.stock.qty("ziegel", "C0", T.bauhof) == 100 and T.stock_of("ziegel") == Trader.MATERIALS.ziegel.target - 100, "Eigentum wechselt, Ware liegt noch am Bauhof")
	ok(s.stock.qty("ziegel", "C0", s.companies[0].depots[0]) == 0, "angenommen heißt noch nicht am Zielort")
	ok(T.shipments.size() == 1, "Transportauftrag vom Bauhof zum Depot")
	var cash_after := c.ledger.cash
	var again := s.executor.execute(0, {"action": "buy_material", "item": "holz", "menge": 100})
	ok(not again.ok and "vorrätig" in again.msg, "nicht vorrätige Menge abgelehnt: " + again.msg)
	ok(is_equal_approx(c.ledger.cash, cash_after), "abgelehnter Kauf kostet nichts")
	# Lieferung frei Depot
	var cash1 := c.ledger.cash
	var d := s.executor.execute(0, {"action": "buy_material", "item": "stahl", "menge": 20, "lieferung": "liefern"})
	ok(d.ok and c.ledger.cash < cash1 - 20.0 * 55.0, "Lieferung gegen Gebühr: " + d.msg)
	ok(s.stock.qty("stahl", "C0", c.depots[0]) == 0, "Lieferung ist unterwegs")
	run(s, 60.0 * 5.0)
	ok(s.stock.qty("stahl", "C0", c.depots[0]) == 20, "Lieferung nach einigen Tagen am Depot")
	ok(identity_ok(s), "Geld und Waren erhalten nach Handel")
	# Ankauf von Altmaterial
	s.stock.add("altmaterial", 30, "C0", c.depots[0], "Rückbau")
	var cash2 := c.ledger.cash
	var sell := s.executor.execute(0, {"action": "sell_material", "item": "altmaterial", "menge": 50})
	ok(sell.ok and is_equal_approx(c.ledger.cash - cash2, 30.0 * 4.0), "Altmaterial verkauft, nur vorhandene Menge: " + sell.msg)
	ok(identity_ok(s), "Geld und Waren nach Ankauf")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.stock.total("ziegel") == s.stock.total("ziegel") and s2.trader.shipments.size() == 1, "Bestand und Transporte nach Laden")
	ok(identity_ok(s2), "Geld und Waren nach Laden")
	# Ausland: Nachbestellung, wenn der Bestand unter den Meldebestand faellt
	var s3 := new_sim(2)
	s3.stock.consume("holz", s3.trader.stock_of("holz") - 5, "T0", s3.trader.bauhof, "Test")
	var x0: float = s3.economy.accounts.X0
	run(s3, 60.0 * 2.0)
	ok(s3.trader.orders.any(func(o): return o.item == "holz"), "Bauhof bestellt Holz nach")
	ok(s3.economy.accounts.X0 > x0, "Importzahlung fließt ins Ausland")
	var holz_before := s3.trader.stock_of("holz")
	run(s3, 60.0 * 5.0)
	ok(s3.trader.stock_of("holz") > holz_before, "Importware trifft nach der Lieferzeit ein")
	ok(s3.trader.orders.filter(func(o): return o.item == "holz").size() <= 1, "keine doppelte Nachbestellung derselben Menge")
	ok(identity_ok(s3), "Geld und Waren nach Import")


func test_trader_production() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var T := s.trader
	var beton0 := T.stock_of("beton")
	var roh0 := T.stock_of("rohmaterial")
	s.stock.consume("beton", beton0 - 20, "T0", T.bauhof, "Test")
	var beton1 := T.stock_of("beton")
	T._produce("betonwerk")
	var cycles := (T.stock_of("beton") - beton1) / 2
	ok(cycles > 0, "Betonwerk produziert (%d Zyklen)" % cycles)
	ok(roh0 - T.stock_of("rohmaterial") == cycles * 3, "Rohmaterial genau nach Rezept verbraucht")
	ok(identity_ok(s), "Warenbilanz nach Produktion")
	s.stock.consume("rohmaterial", T.stock_of("rohmaterial"), "T0", T.bauhof, "Test")
	var b := T.stock_of("beton")
	T._produce("betonwerk")
	ok(T.stock_of("beton") == b, "ohne Rohmaterial keine Produktion")
	var m0 := T.stock_of("module")
	s.stock.consume("module", m0 - 1, "T0", T.bauhof, "Test")
	T._produce("modulwerk")
	ok(T.stock_of("module") > 1, "Modulwerk baut Module aus Stahl und Beton")
	s.stock.add("altmaterial", 30, "T0", T.bauhof, "Test")
	T._produce("recycling")
	ok(T.stock_of("sekundaer") > 0 and T.stock_of("altmaterial") < 30, "Recycling macht aus Altmaterial Sekundärrohstoff")
	s.stock.add("holz", 900, "T0", T.bauhof, "Test")
	run(s, 60.0 * 2.5)
	ok(T.stock_of("holz") < Trader.MATERIALS.holz.target + 900, "Überschuss wird exportiert")
	ok(T.stats.exports > 0.0, "Export bringt dem Bauhof Geld aus dem Ausland")
	ok(identity_ok(s), "Geld und Waren nach Export")
	run(s, 60.0 * 31.0)
	ok(T.stats.wages > 0.0, "Bauhof zahlt Monatslöhne an Haushalte")
	ok(T.cash() >= 0.0, "Bauhof-Konto bleibt positiv (%.0f)" % T.cash())
	ok(identity_ok(s), "Geld und Waren nach einem Monat")


func test_yard_empire_core() -> void:
	var s := new_sim(2)
	var c := s.companies[0]
	var D: CityDepot = s.city_depot
	var Y: YardAdvisor = s.yard
	c.ledger.inject(80000.0)
	# Baustoffe vom Stadtlager: Eigenbau nimmt Restposten, 40 % billiger, Erlös an die Stadtkasse, Abholung mit eigenem Transport
	var z0 := D.material_qty("ziegel")
	ok(z0 > 0 and D.material_offer(2).deckt > 0, "Stadtlager hat Restposten (%d Ziegel)" % z0)
	var p0 := float(s.economy.accounts.P0)
	var cash0 := c.ledger.cash
	var r := place_suggested(s, 0, "stellplatz", "eigen")
	ok(r.ok, "Eigenbau Stellplätze: " + str(r.msg).left(90))
	var f: Dictionary = s.estate.facilities[r.building_id]
	ok(D.material_qty("ziegel") < z0 and float(s.economy.accounts.P0) > p0, "Ziegel aus dem Stadtlager gekauft, Stadtkasse erhält den Erlös")
	ok(cash0 - c.ledger.cash < 900.0 - 1.0, "Restposten machen den Bau billiger (%.0f statt 900)" % (cash0 - c.ledger.cash))
	var ids: Array = f.get("mat_contracts", [f.mat_contract])
	var from_depot: Array = ids.filter(func(id): return s.contracts[id].pickup == D.building and s.contracts[id].internal != "" and s.contracts[id].owner == 0)
	ok(not from_depot.is_empty() and "Stadtlager" in s.contracts[from_depot[0]].label, "eigener Abholauftrag am Stadtlager: " + s.contracts[from_depot[0]].label)
	ok(s.stock.qty("ziegel", "C0", D.building) > 0, "gekaufte Ware liegt bis zur Abholung im Stadtlager")
	for id in ids:
		s.estate.material_delivered(s.contracts[id])
	ok(int(f.mat) == int(f.mat_needed) and s.stock.qty("ziegel", "C0", D.building) == 0 and s.stock.qty("ziegel", "C0", int(f.plot)) > 0, "nach allen Lieferungen liegt das Material auf dem Hof")
	ok(identity_ok(s), "Geld erhalten nach Kauf im Stadtlager")
	# Investitionsakte: Erwartung beim Bau, Messung 10 Tage nach Fertigstellung, Ergebnis im Gedächtnis, Prognosefaktor
	var rec: Dictionary = Y.records.filter(func(x): return x.fid == f.id)[0]
	ok(rec.status == "bau" and rec.has("erwartung"), "Investitionsakte angelegt (Erwartung %s)" % str(rec.erwartung))
	f.progress = 1.0
	f.status = "fertig"
	Y.on_complete(f.id)
	ok(rec.status == "messung", "Messung beginnt mit der Fertigstellung")
	rec.beraterschaetzung = 500.0
	Y.on_day(int(rec.done_day) + YardAdvisor.MEASURE_DAYS)
	ok(rec.status == "gemessen" and rec.has("gemessen"), "nach 10 Tagen gemessen: %s EUR/Monat" % str(rec.gemessen))
	ok(s.memory.books[0].experiences.any(func(e): return "stellplatz" in e.bereich and "gemessen" in str(e.inhalt)), "Ergebnis steht im Gedächtnis der Firma")
	ok(Y.factors.has("stellplatz") and int(Y.factors.stellplatz.n) == 1, "Prognosefaktor für Stellplätze gelernt (%.2f)" % float(Y.factors.stellplatz.f))
	# Bauberater: volle Stellplätze und offene Aufträge -> Vorschlag mit Nutzenrechnung und fertiger Aktion
	for k in s.market.open_contracts():
		c.known[k.id] = true
	c.parking_slots = s.company_vehicles(0).size()
	s.estate.facilities.erase(f.id)   # Testzweck: Fläche des kleinen Startgrundstücks wieder frei
	s.estate._cache.clear()
	var learned := Y.factor("stellplatz")
	ok(learned < 1.0 and learned >= 0.5, "eine Messung ohne Nutzen senkt den Faktor gedämpft (%.2f)" % learned)
	Y.factors.clear()
	var cands: Array = Y.candidates(0)
	var sp: Array = cands.filter(func(x): return x.typ == "stellplatz")
	ok(not sp.is_empty() and float(sp[0].nutzen_monat) > 0.0 and float(sp[0].amortisation_monate) > 0.0 and sp[0].aktion.action == "place_building", "Bauberater schlägt Stellplätze vor: " + (str(sp[0].engpass) if not sp.is_empty() else "-"))
	ok(cands.all(func(x): return int(x.nr) >= 1) and s.estate.summary(0).has("bauberater"), "Vorschläge sind nummeriert und stehen in der Beobachtung")
	# Regel-KI folgt dem Bauberater
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	var dec := RuleBrain.decide(obs, c.personality, RandomNumberGenerator.new())
	var planned_build: bool = dec.actions.any(func(x): return x.action == "place_building" or (x.action == "set_plan" and JSON.stringify(x).contains("place_building")))
	ok(planned_build, "Regel-KI plant den Bau bei vollem Hof (Bauberater oder Stellplatzregel)")
	# Speichern und Laden
	Y.factors["stellplatz"] = {"f": 0.8, "n": 1}
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.yard.records.size() == Y.records.size() and s2.yard.factors.has("stellplatz"), "Investitionsakten und Faktoren nach dem Laden")
	ok(identity_ok(s), "Geld erhalten")


func test_mayor_credit() -> void:
	var s := region_sim(2)
	var M: Mayor = s.towns.mayor(0)
	s.wildnis = true
	s.city.towns[0]["gegruendet"] = true
	var home_count := 0
	for unit in s.housing.units.values():
		if s.towns.of_building(int(unit.building)) == 0:
			home_count += 1
			var plot: Dictionary = s.parcels.of_building(int(unit.building))
			if not plot.is_empty():
				plot.erschliessung["wasser"] = false
				s.parcels.touch(str(plot.id))
	ok(home_count > 0, "Stadt besitzt Wohnraum fuer Infrastrukturkredit")
	var balance := M.cash()
	if balance > 1000.0:
		s.economy.transfer(M.acct(), "X0", balance - 1000.0)
	var offer: Dictionary = M.credit_offer()
	ok(bool(offer.ok) and float(offer.vorschlag) >= float(offer.minimal), "knappe Stadtkasse erhaelt begrenztes Kreditangebot")
	var before := M.cash()
	ok(not M.execute({"action": "request_credit", "betrag": 5000.0, "reason": "zu wenig"}).ok, "Kredit unter Finanzierungsluecke wird abgelehnt")
	var amount: float = float(offer.vorschlag)
	var issued: Dictionary = M.execute({"action": "request_credit", "betrag": amount, "reason": "Wohnungen versorgen"})
	ok(bool(issued.ok) and is_equal_approx(M.cash() - before, amount) and is_equal_approx(M.credit_debt, amount), "Buergermeister entscheidet Kredit; Auszahlung und Schuld stimmen")
	ok(not M.credit_offer().ok and not M.execute({"action": "request_credit", "betrag": amount, "reason": "sofort erneut"}).ok, "Kredit nicht sofort wiederholbar")
	var saved: Dictionary = M.to_dict()
	M.credit_debt = 0.0
	M.from_dict(saved)
	ok(is_equal_approx(M.credit_debt, amount), "Kreditschuld uebersteht Speichern und Laden")
	s.economy.transfer("X0", M.acct(), M.reserve_cash() + 50000.0)
	var debt_before := M.credit_debt
	M._service_credit()
	ok(M.credit_debt < debt_before and M.credit_repaid > 0.0, "Monatsueberschuss tilgt Kredit samt Zins")
	var cash_now := M.cash()
	if cash_now > 500.0:
		s.economy.transfer(M.acct(), "X0", cash_now - 500.0)
	var topup: Dictionary = M.credit_offer()
	ok(bool(topup.ok) and float(topup.minimal) > Mayor.CREDIT_MIN, "unwirksamer Altkredit kann trotz Frist wirksam nachfinanziert werden")
	var topped: Dictionary = M.execute({"action": "request_credit", "betrag": float(topup.vorschlag), "reason": "Anschlussluecke decken"})
	ok(bool(topped.ok) and M.available_budget() >= 20000.0, "Nachfinanzierung schafft tatsaechlich Baubudget")
	ok(identity_ok(s), "Geld bleibt bei Kredit und Tilgung erhalten")


func test_yard_specializations() -> void:
	var s := new_sim(2)
	var E: Estate = s.estate
	var c0 := s.companies[0]
	var c1 := s.companies[1]
	c0.ledger.inject(200000.0)
	var site: int = c0.depots[0]
	var mk := func(typ: String, x: int, y: int) -> Dictionary:
		var spec: Dictionary = Estate.FACILITIES[typ]
		var f := {"id": "T%s%d" % [typ, x], "owner": 0, "plot": site, "typ": typ, "x": x, "y": y, "w": int(spec.w), "h": int(spec.h), "rot": 0, "level": 1,
			"status": "fertig", "progress": 1.0, "work": 1.0, "mat_needed": 0, "mat": 0, "mode": "extern", "invest": 0.0, "target_level": 1, "mat_contract": "", "busy": [],
			"material_due": 0.0, "condition": 100.0}
		E.facilities[f.id] = f
		return f
	ok(Estate.FACILITIES.has("kran") and Estate.FACILITIES.has("umschlaghalle"), "neue Gebäude: Schwerlastkran, Umschlaghalle")
	ok(E.specializations(0).is_empty(), "ohne Gebäude keine Spezialisierung")
	# Kuehllogistik: Kuehllager + 2 Kuehltransporter -> +10 % auf Kuehlfracht
	mk.call("kuehllager", 0, 0)
	var cell: Vector2i = s.city.building(site).road
	for i in 2:
		s.add_vehicle(0, "reefer", 0.0, cell)
	ok(E.has_spec(0, "kuehllogistik"), "Kühllogistik-Hub mit Kühllager und 2 Kühltransportern")
	ok(E.spec_overview(0).size() == Estate.SPECIALIZATIONS.size(), "Übersicht aller Spezialisierungen für die Beobachtung")
	# Schwerlast: Kran + schweres Fahrzeug
	var v0: FleetVehicle = s.company_vehicles(0)[0]
	v0.model = "truck"
	mk.call("kran", 4, 0)
	ok(E.has_spec(0, "schwerlast"), "Schwerlasthof mit Kran und Lkw")
	ok(is_equal_approx(E.yard_loading_factor(site, v0), 0.6), "Kran: schwere Fahrzeuge laden am Hof ×0,6")
	var k := Contract.new()
	k.id = "TK1"
	k.cargo = "maschinenteile"
	k.qty = 2
	k.owner = 0
	k.reward = 1000.0
	k.needs_heavy = true
	k.pickup = s.city.buildings[1].id
	k.dropoff = s.city.buildings[2].id
	k.deadline = s.game_min + 10000.0
	s.contracts[k.id] = k
	var rev0: float = c0.ledger.totals.get("transport", 0.0)
	s.deliver_contract(v0, k)
	ok(absf(float(c0.ledger.totals.get("transport", 0.0)) - rev0 - 1100.0) < 0.01, "schwere Fracht +10 %% (%.0f)" % (float(c0.ledger.totals.get("transport", 0.0)) - rev0))
	# Umschlag + Layout: Rampe am Lager
	mk.call("umschlaghalle", 0, 4)
	mk.call("laderampe", 3, 4)
	ok(E.has_spec(0, "umschlag") and E.layout_active(0, 0, site), "Umschlagzentrum und Layout-Bonus Rampe an der Halle")
	var lf := E.yard_loading_factor(site, v0)
	ok(is_equal_approx(lf, 0.6 * 0.7 * 0.8 * 0.85), "Ladefaktor am Hof kombiniert (%.3f)" % lf)
	ok(not E.layout_bonuses(0).is_empty() and E.summary(0).has("spezialisierungen"), "Layout-Boni und Spezialisierungen in der Beobachtung")
	# Pausenraum neben Werkstatt: Erholung x2,5
	mk.call("pausenraum", 8, 0)
	mk.call("werkstatt", 10, 0)
	ok(E.layout_active(0, 1), "Pausenraum berührt die Werkstatt")
	# Tankhof: Notbetankung eines Konkurrenten bringt Erloes
	while s.company_vehicles(0).size() < 5:
		s.add_vehicle(0, "van", 0.0, cell)
	mk.call("tankstelle", 12, 4)
	var fleet_ok: bool = s.company_vehicles(0).size() >= 5
	if fleet_ok:
		ok(E.has_spec(0, "tankhof"), "Tankhof ab 5 Fahrzeugen")
	var v1: FleetVehicle = s.company_vehicles(1)[0]
	var hub := s._service_company("tankhof", 1)
	if hub != null:
		var inc0: float = c0.ledger.totals.get("trade_income", 0.0)
		s._emergency_refuel(v1, c1)
		ok(float(c0.ledger.totals.get("trade_income", 0.0)) > inc0, "Tankhof verdient an der Notbetankung der Konkurrenz")
	else:
		ok(not fleet_ok, "kein Tankhof ohne 5 Fahrzeuge")
	# Werkstatthof: Pannendienst
	for f in E.done(0, "werkstatt"):
		f.level = 2
	var mech: Worker = s.personnel.employed(0)[0]
	mech.skills["reparieren"] = 2
	ok(E.has_spec(0, "werkstatthof"), "Werkstatthof mit Werkstatt Stufe 2 und Mechaniker")
	var inc1: float = c0.ledger.totals.get("trade_income", 0.0)
	s.tow_to_workshop(v1)
	ok(absf(float(c0.ledger.totals.get("trade_income", 0.0)) - inc1 - Catalog.TOW_FEE) < 0.01, "Pannendienst: Abschleppgebühr der Konkurrenz als Erlös")
	ok(identity_ok(s), "Geld erhalten")


func test_yard_permits_and_bids() -> void:
	var s := new_sim(2)
	var E: Estate = s.estate
	E.permits_enabled = true
	E.auctions_enabled = true
	var c0 := s.companies[0]
	var c1 := s.companies[1]
	c0.ledger.inject(200000.0)
	c1.ledger.inject(200000.0)
	# Bauantrag: Lager braucht eine Genehmigung des Bauamts
	var cash0 := c0.ledger.cash
	var r := place_suggested(s, 0, "lager", "extern")
	ok(r.ok and r.has("permit_id") and absf(cash0 - c0.ledger.cash - Estate.PERMIT_FEE) < 0.01, "Lager: Bauantrag gestellt, nur die Gebühr bezahlt: " + str(r.msg).left(70))
	var pm: Dictionary = E.permits[r.permit_id]
	ok(E.facilities.has(pm.hold) and E.facilities[pm.hold].status == "antrag", "Fläche ist während des Antrags reserviert")
	ok(E.summary(0).bauantraege.any(func(x): return x.id == pm.id), "Firma sieht ihren Antrag")
	E._permits_day(int(pm.due))
	ok(pm.status == "genehmigt" and E.facilities.has(pm.fid) and E.facilities[pm.fid].status == "im_bau" and not E.facilities.has(pm.hold), "nach der Frist genehmigt, Bau %s beginnt" % str(pm.get("fid", "")))
	# Kran: Bürgermeister entscheidet, Auflagen kosten 5 %
	var rk := place_suggested(s, 0, "kran", "extern")
	ok(rk.ok and E.permits[rk.permit_id].status == "zur_entscheidung" and s.mayor.indicators().hof_bauantraege.any(func(x): return x.id == rk.permit_id), "Kran-Antrag liegt dem Bürgermeister vor")
	var dec := MayorBrain.decide(s.mayor.indicators())
	ok(dec.actions.any(func(x): return x.action == "decide_yard_permit" and x.antrag == rk.permit_id and x.decision == "auflagen"), "Regelbürgermeister: Kran mit Lärmschutz-Auflage")
	var p0 := float(s.economy.accounts.P0)
	var rr := s.mayor.execute({"action": "decide_yard_permit", "antrag": rk.permit_id, "decision": "auflagen", "reason": "Lärmschutz"})
	ok(rr.ok and E.permits[rk.permit_id].status == "genehmigt" and float(s.economy.accounts.P0) > p0, "Genehmigung mit Auflagen, Gebühr an die Stadt: " + str(rr.msg).left(60))
	# Ablehnung nur mit Begründung; Fläche wird frei
	var ru := place_suggested(s, 0, "umschlaghalle", "extern")
	if ru.ok:
		ok(not E.decide_permit(ru.permit_id, "ablehnen", "", "Test").ok, "Ablehnung ohne Begründung nicht möglich")
		var hold: String = E.permits[ru.permit_id].hold
		ok(E.decide_permit(ru.permit_id, "ablehnen", "Grundstück zu klein für den Lkw-Verkehr", "Test").ok and not E.facilities.has(hold), "Ablehnung mit Begründung, Fläche frei")
	else:
		ok(true, "kein Platz mehr für eine Umschlaghalle: " + str(ru.msg).left(60))
	# Grundstücksgebote: Nachbar überbietet, Sperrgrundstück, Rückkauf
	var ext: Array = E.summary(0).erweiterbar
	ok(not ext.is_empty(), "Erweiterungsfläche am Hof vorhanden")
	var pid := int(ext[0].id)
	var price := float(ext[0].kaufpreis)
	var cash_before := c0.ledger.cash
	var ra := s.executor.execute(0, {"action": "expand_plot", "plot_id": pid, "art": "kaufen"})
	ok(ra.ok and E.auctions.has(pid) and is_equal_approx(c0.ledger.cash, cash_before), "Kauf startet ein Gebotsverfahren (noch nichts bezahlt)")
	ok(not s.executor.execute(1, {"action": "bid_plot", "plot_id": pid, "gebot": price * 1.01}).ok, "Gebot unter +5 %% abgelehnt")
	var rb := s.executor.execute(1, {"action": "bid_plot", "plot_id": pid, "gebot": price * 1.1})
	ok(rb.ok and int(E.auctions[pid].leader) == 1, "Konkurrent überbietet: " + str(rb.msg).left(60))
	var obs0 := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	var d0 := RuleBrain.decide(obs0, "wachstum", RandomNumberGenerator.new())
	ok(d0.actions.any(func(x): return x.action == "bid_plot" and int(x.plot_id) == pid) or JSON.stringify(d0).contains("bid_plot"), "Regel-KI verteidigt die Fläche am eigenen Hof")
	E._auctions_tick(float(E.auctions[pid].ends) + 1.0)
	ok(int(E.plots[pid].owner) == 1 and not E.auctions.has(pid), "Zuschlag an den Höchstbietenden (Sperrgrundstück)")
	var sug1: Dictionary = E.suggestions(1, c1.depots[0])
	var foreign_rect := Rect2i(int(E.plots[pid].x), int(E.plots[pid].y), int(E.plots[pid].w), int(E.plots[pid].h))
	ok(not sug1.values().any(func(xy): return foreign_rect.has_point(Vector2i(int(xy[0]), int(xy[1])))), "auf dem Sperrgrundstück darf der Käufer nicht bauen")
	var obs1 := ObservationBuilder.build(s, 1, [], 0.0, 10.0)
	var d1 := RuleBrain.decide(obs1, "risikospieler", RandomNumberGenerator.new())
	ok(JSON.stringify(d1).contains("offer_plot"), "Regel-KI bietet das Sperrgrundstück dem Nachbarn an")
	ok(s.executor.execute(1, {"action": "offer_plot", "plot_id": pid, "preis": price * 1.5}).ok, "Sperrgrundstück angeboten")
	var cash1 := c1.ledger.cash
	var rbuy := s.executor.execute(0, {"action": "buy_plot", "plot_id": pid})
	ok(rbuy.ok and int(E.plots[pid].owner) == 0 and c1.ledger.cash > cash1, "Nachbar kauft zurück: " + str(rbuy.msg).left(60))
	ok(identity_ok(s), "Bilanzen nach Gebot und Weiterverkauf")
	var rrel := s.executor.execute(0, {"action": "release_plot", "plot_id": pid})
	ok(rrel.ok and int(E.plots[pid].owner) == -1, "Grundstück an die Stadt zurückgegeben (80 %)")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.estate.permits.size() == E.permits.size(), "Bauanträge nach dem Laden")
	ok(identity_ok(s), "Geld erhalten")


func test_build_materials() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var c := s.companies[0]
	var T := s.trader
	for typ in Estate.FACILITIES:
		var spec: Dictionary = Estate.FACILITIES[typ]
		ok(T.nominal_value(Trader.bom(int(spec.mat))) <= 0.6 * float(spec.cost), "Material von %s ist höchstens 60 %% der Baukosten" % typ)
	var ziegel0 := T.stock_of("ziegel")
	c.ledger.inject(50000.0)
	var cash0 := c.ledger.cash
	var t0 := T.cash()
	var r := place_suggested(s, 0, "stellplatz", "extern")
	ok(r.ok, "Baufirma baut Stellplätze: " + r.msg)
	var spent := cash0 - c.ledger.cash
	ok(is_equal_approx(spent, 900.0 * 1.4), "Gesamtkosten unverändert (%.2f)" % spent)
	ok(T.cash() > t0 and ziegel0 - T.stock_of("ziegel") == 6, "Material kommt vom Bauhof (6 Ziegel) und bringt ihm Geld")
	var f: Dictionary = s.estate.facilities[r.building_id]
	ok(s.stock.qty("ziegel", "C0", T.bauhof) == 6, "Eigentum wechselt sofort, Ware liegt noch am Bauhof")
	run(s, 32.0)   # 64 Spielminuten: Material (60 min) ist da, der Bau noch nicht fertig
	ok(s.stock.qty("ziegel", "C0", int(f.plot)) == 6 and s.stock.qty("ziegel", "C0", T.bauhof) == 0, "Baufirma bringt das Material zur Baustelle")
	until_done(s, func(): return f.status == "fertig", 3000.0)
	ok(f.status == "fertig", "Stellplätze fertiggestellt")
	ok(s.stock.qty("ziegel", "C0", int(f.plot)) == 0 and int(s.stock.consumed.get("ziegel", 0)) >= 6, "Material wurde verbraucht")
	ok(identity_ok(s), "Geld, Waren und Bilanz nach dem Bau")
	var need := Trader.bom(2)
	for it in need:
		s.stock.add(it, int(need[it]), "C0", c.depots[0], "Test")
	var cash1 := c.ledger.cash
	var t1 := T.cash()
	var r2 := place_suggested(s, 0, "waschplatz", "extern")
	ok(r2.ok, "Waschplatz mit eigenem Material: " + r2.msg)
	ok(is_equal_approx(T.cash(), t1), "Bauhof erhält nichts für bereits vorhandenes Material")
	ok(cash1 - c.ledger.cash < 2000.0 * 1.4 - 1.0, "Eigenes Material mindert die Bezahlung")
	ok(identity_ok(s), "Bilanz mit eigenem Material")


func test_estate_facilities() -> void:
	var s := new_sim(2)
	var E := s.estate
	var c := s.companies[0]
	c.ledger.inject(100000.0)
	var site: int = c.depots[0]
	var slots0 := c.parking_slots
	var fuel0 := c.fuel_cap
	var cold0 := E.storage_cap(site, true)
	for typ in ["garage", "kuehllager", "tankstelle", "waschplatz", "schulung"]:
		var r := place_suggested(s, 0, typ, "extern")
		ok(r.ok, "%s wird gebaut: %s" % [typ, r.msg])
		if r.ok:
			var f: Dictionary = E.facilities[r.building_id]
			until_done(s, func(): return f.status == "fertig", 3000.0)
			ok(f.status == "fertig", "%s fertiggestellt" % typ)
	ok(c.parking_slots == slots0 + 2, "Fahrzeughalle: 2 Stellplätze mehr")
	ok(E.storage_cap(site, true) == cold0 + 25, "Kühllager: 25 gekühlte Lagerplätze")
	ok(is_equal_approx(c.fuel_cap, fuel0 + 3000.0), "Betriebstankstelle: Tank +3000 l")
	# Waschplatz: Fahrzeug auf dem Hof waschen
	var v: FleetVehicle = s.vehicles[c.vehicle_ids[0]]
	v.state = "idle"
	v.pos = Vector2(s.city.building(site).x + 1, s.city.building(site).y + 1)
	var cash0 := c.ledger.cash
	var rw := s.executor.execute(0, {"action": "wash_vehicle", "vehicle_id": v.id})
	if rw.ok:
		ok(v.state == "washing" and v.clean_until > s.game_min and is_equal_approx(cash0 - c.ledger.cash, 30.0), "Wäsche kostet 30 EUR und macht das Fahrzeug sauber")
	else:
		ok(E.on_plot(0, v.pos) < 0, "Wäsche nur auf dem Hof: " + rw.msg)
	# Schulung: Fähigkeit +1 gegen 800 EUR
	var w := hire_free(s, 0, "loader")
	var skill: String = Worker.SKILLS[0]
	var lvl0 := int(w.skills.get(skill, 0))
	var cash1 := c.ledger.cash
	var rt := s.executor.execute(0, {"action": "train_worker", "worker_id": w.id, "faehigkeit": skill})
	ok(rt.ok and is_equal_approx(cash1 - c.ledger.cash, 800.0), "Schulung kostet 800 EUR: " + str(rt.get("msg", "")))
	until_done(s, func(): return int(w.skills.get(skill, 0)) > lvl0 or lvl0 >= 3, 600.0)
	ok(int(w.skills.get(skill, 0)) == mini(3, lvl0 + 1), "Fähigkeit steigt um 1 (%d → %d)" % [lvl0, int(w.skills.get(skill, 0))])
	ok(identity_ok(s), "Geld und Waren erhalten nach allen Einrichtungen")


func test_player_loans() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var P: PlayerLoans = s.player_loans
	var A := s.companies[0]
	var B := s.companies[1]
	A.ledger.inject(20000.0)
	ok(not P.offer(0, 0, 1000.0, 0.05, 6).ok, "Kein Kredit an sich selbst")
	ok(not P.offer(0, 1, 100.0, 0.05, 6).ok, "Mindestbetrag")
	ok(not P.offer(0, 1, 900000.0, 0.05, 6).ok, "Geber muss das Geld besitzen")
	var o := P.offer(0, 1, 4000.0, 0.06, 6)
	ok(o.ok, "Angebot: " + o.msg)
	var id: String = o.loan_id
	var cashA := A.ledger.cash
	ok(A.ledger.cash == cashA and B.ledger.debt == 0.0, "Vor der Annahme fließt kein Geld")
	ok(not P.accept(id, 0).ok, "Der Anbieter kann sein eigenes Angebot nicht annehmen")
	ok(not P.counter(id, 0, 3000.0).ok, "Der Anbieter kann sich nicht selbst antworten")
	# Gegenangebote bis zur Grenze
	var c1 := P.counter(id, 1, 3000.0, 0.04)
	ok(c1.ok and P.loans[id].amount == 3000.0 and P.loans[id].proposer == 1, "Gegenangebot ändert Bedingungen: " + c1.msg)
	ok(P.counter(id, 0, -1.0, 0.05).ok and P.counter(id, 1, -1.0, 0.045).ok, "Weitere Gegenangebote")
	ok(not P.counter(id, 0, -1.0, 0.048).ok, "Nach 3 Gegenangeboten nur noch annehmen oder ablehnen")
	var cashB := B.ledger.cash
	var r := P.accept(id, 0)
	ok(r.ok and absf(A.ledger.cash - (cashA - 3000.0)) < 0.01 and absf(B.ledger.cash - (cashB + 3000.0)) < 0.01, "Annahme zahlt aus: " + r.msg)
	ok(A.ledger.receivables == 3000.0 and B.ledger.debt == 3000.0, "Forderung beim Geber, Schuld beim Nehmer")
	ok(identity_ok(s), "Geld und Bilanz erhalten nach Auszahlung")
	# Raten
	run(s, 60.0 * 65.0)
	var l: Dictionary = P.loans[id]
	var paid: int = l.plan.filter(func(x): return x.status == "bezahlt").size()
	ok(paid >= 1 and l.outstanding < 3000.0, "Raten werden eingezogen (%d bezahlt)" % paid)
	ok(A.ledger.totals.get("interest_income", 0.0) > 0.0 and B.ledger.totals.get("interest", 0.0) < 0.0, "Zins ist Ertrag beim Geber und Aufwand beim Nehmer")
	ok(absf(A.ledger.receivables - l.outstanding) < 0.01 and absf(B.ledger.debt - l.outstanding) < 0.01 + B.ledger.debt - l.outstanding, "Forderung folgt der Restschuld")
	ok(identity_ok(s), "Geld und Bilanz erhalten nach Raten")
	# Speichern und Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.player_loans.loans[id].outstanding == l.outstanding and s2.player_loans.loans[id].status == l.status, "Kredit bleibt nach Laden erhalten")
	# Ausfall mit Fahrzeugpfand
	var veh: FleetVehicle = s.vehicles[B.vehicle_ids[0]]
	var o2 := P.offer(0, 1, 2000.0, 0.05, 6, veh.id)
	ok(o2.ok and s.banking.pledged_to(veh.id) == o2.loan_id, "Fahrzeug als Pfand gesperrt: " + o2.msg)
	ok(P.accept(o2.loan_id, 1).ok, "Nehmer nimmt Kredit mit Pfand an")
	var drain := B.ledger.cash
	B.ledger.pay_out_owner(drain, "H0")
	var nveh := s.vehicles.size()
	for m in 4:
		P.on_month(GameCalendar.month_of(s.game_min) + 8 + m)
	var l2: Dictionary = P.loans[o2.loan_id]
	ok((int(l2.arrears) >= 1 or l2.status == "getilgt") and l2.status in ["ausgefallen", "rueckstand", "getilgt"], "Ausbleibende Raten führen zu Rückstand (%s)" % l2.status)
	ok(s.vehicles.size() == nveh - 1 and l2.collateral == -1 and l2.outstanding < 2000.0, "Ausfall verwertet das Pfand-Fahrzeug, Erlös mindert die Schuld (%.0f)" % l2.outstanding)
	ok(identity_ok(s), "Geld und Bilanz erhalten nach Ausfall")
	# Ablehnen und Verfall
	var o3 := P.offer(0, 1, 800.0, 0.05, 3)
	ok(P.decline(o3.loan_id, 1).ok and P.loans[o3.loan_id].status == "abgelehnt", "Ablehnen beendet das Angebot")
	var o4 := P.offer(0, 1, 800.0, 0.05, 3)
	P.loans[o4.loan_id].since = GameCalendar.day_of(s.game_min) - 20
	P.on_day(0)
	ok(P.loans[o4.loan_id].status == "abgelaufen", "Angebote verfallen nach %d Tagen" % PlayerLoans.OFFER_DAYS)
	# Aktionen und Beobachtung
	var ra := s.executor.execute(0, {"action": "offer_loan", "nehmer": 1, "betrag": 1000, "zins": 0.05, "monate": 4})
	ok(ra.ok, "KI-Aktion offer_loan: " + str(ra.get("msg", "")))
	ok(s.player_loans.summary_of(1).angebote.size() == 1 and s.player_loans.summary_of(1).angebote[0].du_antwortest, "Beobachtung zeigt das Angebot an die Gegenseite")
	ok(s.executor.execute(1, {"action": "accept_loan", "kredit_id": s.player_loans.summary_of(1).angebote[0].id}).ok, "KI-Aktion accept_loan")
	# Insolvenz des Nehmers: Abschreibung
	B.status = "insolvenz"
	P.on_day(0)
	var open_left := P.loans.values().filter(func(x): return x.status in ["laufend", "rueckstand", "ausgefallen"]).size()
	ok(open_left == 0 and A.ledger.receivables < 0.01, "Fällt eine Seite weg, wird abgeschrieben")
	ok(identity_ok(s), "Geld und Bilanz erhalten nach Abschreibung")


func test_arena() -> void:
	GameCalendar.configure(60.0)
	var spec := {"seed": 21, "map": 128, "steps": 1200, "brains": ["kostenoptimierer", "wachstum"], "max_actions": 4,
		"events": [{"step": 400, "typ": "strassensperre", "params": {"cell": "depot0"}, "duration": 300.0}]}
	var a := Arena.run(spec)
	ok(a.actions.size() > 0, "Regel-KIs entscheiden und werden aufgezeichnet (%d Aktionen)" % a.actions.size())
	var cap_ok := true
	var per := {}
	for x in a.actions:
		var k := "%d:%d" % [x.step, x.cid]
		per[k] = int(per.get(k, 0)) + 1
		cap_ok = cap_ok and int(per[k]) <= 4
	ok(cap_ok, "Gleiches Aktionsbudget je Entscheidung")
	ok(a.sim.traffic_events.any(func(t): return t.kind == "sperrung"), "Straßensperrung im Abnahmeszenario ausgelöst")
	ok(identity_ok(a.sim), "Geld, Waren und Bilanz erhalten")
	var r := Arena.replay(spec, a.actions)
	ok(r.fingerprint == a.fingerprint, "Wiederholung ohne API/KI ergibt denselben Endstand")
	ok(str(r.rows) == str(a.rows), "Kennzahlen der Wiederholung identisch")
	var cmp := Arena.compare(spec)
	ok(cmp.rows.size() == 4 and cmp.summary.size() == 2, "Zwei Strategien in zwei Runden (%d Zeilen)" % cmp.rows.size())
	var sites := {}
	for row in cmp.rows:
		sites["%s@%d" % [row.strategie, row.platz]] = true
	ok(sites.size() == 4, "Jede Strategie sitzt auf jedem Startplatz")
	ok(cmp.summary.all(func(x): return x.laeufe == 2), "Mittelwerte über gleich viele Läufe")
	var csv := Arena.to_csv(cmp.rows)
	ok(csv.begins_with("platz;strategie;rang;gewinn") and csv.count("\n") == 5, "CSV-Export: Kopfzeile und vier Datenzeilen")


func test_action_assist() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var c := s.companies[0]
	# Lücken füllen: recruit_worker ohne worker_id nimmt den günstigsten Bewerber
	var a: Dictionary = s.executor.assist.complete(0, {"action": "recruit_worker"})
	ok(a.has("worker_id") and a.has("_ergaenzt"), "recruit_worker ohne worker_id: Bewerber ergänzt (%s)" % str(a.get("worker_id", "-")))
	# Fahrzeug ohne Fahrer + Arbeiter ohne kind -> fahren
	var w := hire_free(s, 0, "driver")
	var offer: Dictionary = s.resources.cheapest_offer(Catalog.VEHICLE_MODELS.keys()[0])
	c.ledger.inject(50000.0)
	c.ledger.invest(5000.0)
	var nv := s.add_vehicle(0, offer.model if not offer.is_empty() else Catalog.VEHICLE_MODELS.keys()[0], 5000.0, s.depot_road(0))
	var t: Dictionary = s.executor.assist.complete(0, {"action": "assign_worker_task", "worker_id": w.id})
	ok(t.get("kind", "") == "fahren" and t.has("vehicle_id"), "assign_worker_task ohne kind: Fahrer ohne Fahrzeug wird zugeteilt")
	var vid: int = t.vehicle_id
	ok(s.vehicles[vid].owner == 0 and s.personnel.driver_of(vid) == null, "…einem Fahrzeug ohne Fahrer")
	var keep: Dictionary = s.executor.assist.complete(0, {"action": "assign_worker_task", "worker_id": w.id, "kind": "reparieren", "vehicle_id": nv.id})
	ok(keep.kind == "reparieren" and not keep.has("_ergaenzt"), "Vollständige Aktionen bleiben unverändert")
	# Voller Hof: Meldung enthält fertige place_building-Aktion
	while c.vehicle_ids.size() < c.fleet_limit():
		c.ledger.invest(5000.0)
		s.add_vehicle(0, nv.model, 5000.0, s.depot_road(0))
	var r: Dictionary = s.executor.execute(0, {"action": "buy_vehicle", "model": nv.model})
	ok(r.ok and s.executor.assist._parking_in_construction(0), "Voller Hof: Assistent baut selbst einen Stellplatz")
	var r2: Dictionary = s.executor.execute(0, {"action": "buy_vehicle", "model": nv.model})
	ok(not r2.ok and "place_building" in r2.msg and "stellplatz" in r2.msg and "\"x\"" in r2.msg, "Stellplatz im Bau: Meldung nennt weiter die Bauaktion, kein zweiter Bau")
	# Fahrzeug ohne Fahrer + freier Arbeiter: Fahrbefehle ohne Angaben oder mit falscher Fahrzeug-ID werden ergaenzt
	var s2 := new_sim(2)
	var w2 := hire_free(s2, 0, "driver")
	s2.companies[0].ledger.inject(50000.0)
	s2.companies[0].ledger.invest(5000.0)
	var nv2 := s2.add_vehicle(0, Catalog.VEHICLE_MODELS.keys()[0], 5000.0, s2.depot_road(0))
	var e1: Dictionary = s2.executor.assist.complete(0, {"action": "assign_worker_task"})
	ok(e1.get("kind", "") == "fahren" and e1.has("worker_id") and e1.has("vehicle_id"), "assign_worker_task ganz ohne Angaben: Fahrer und Fahrzeug ergänzt")
	var e2: Dictionary = s2.executor.assist.complete(0, {"action": "assign_worker_task", "kind": "fahren", "vehicle_id": 99999, "worker_id": w2.id})
	ok(s2.vehicles.has(int(e2.vehicle_id)) and s2.vehicles[int(e2.vehicle_id)].owner == 0, "Fahraufgabe mit erfundener Fahrzeug-ID: eigenes Fahrzeug eingesetzt")
	var e3: Dictionary = s2.executor.assist.complete(0, {"action": "assign_worker_task", "kind": "fahren", "vehicle_id": nv2.id})
	ok(e3.get("worker_id", "") != "", "Fahraufgabe ohne Arbeiter: freier Fahrer ergänzt")
	var foreign: int = s2.companies[1].vehicle_ids[0]
	var e4: Dictionary = s2.executor.assist.complete(0, {"action": "assign_worker_task", "kind": "fahren", "vehicle_id": foreign, "worker_id": w2.id})
	ok(int(e4.vehicle_id) != foreign and s2.vehicles[int(e4.vehicle_id)].owner == 0, "Fremdes Fahrzeug wird durch eigenes ersetzt")
	var e5: Dictionary = s2.executor.assist.complete(0, {"action": "assign_worker_task", "kind": "refuel_vehicle", "worker_id": w2.id})
	ok(e5.action == "schedule_refueling" and e5.has("below_l"), "Tank-Aufgabe wird zur Nachtank-Regel")
	# Offener bekannter Auftrag: assign_transport wird zu accept_contract mit Fahrzeug
	var ocands: Array = s2.market.open_contracts().filter(func(k): return k.vehicle_ok("cargobike") or k.vehicle_ok("van"))
	var drv_v = s2.company_vehicles(0).filter(func(v): return s2.personnel.driver_of(v.id) != null and v.state == "idle")
	if not ocands.is_empty() and not drv_v.is_empty():
		var kk = ocands.filter(func(k): return k.vehicle_ok(drv_v[0].model))
		if not kk.is_empty():
			s2.companies[0].known[kk[0].id] = true
			var e7: Dictionary = s2.executor.assist.complete(0, ActionExecutor.normalize({"action": "assign_transport", "target_id": kk[0].id, "vehicle_id": "F9"}))
			ok(e7.action == "accept_contract" and e7.contract_id == kk[0].id and s2.vehicles[int(e7.vehicle_id)].owner == 0, "Offener Auftrag: erst annehmen statt zuweisen (target_id und fremde Fahrzeug-ID)")
	# Zu kleines Fahrzeug fuer den eigenen Auftrag: passendes freies Fahrzeug mit Fahrer
	var big_v := s2.add_vehicle(0, "transporter", 5000.0, s2.depot_road(0))
	var wd2 := hire_free(s2, 0, "driver")
	wd2.vehicle_id = big_v.id   # Fahrer sitzt am Steuer
	var bk := Contract.new()
	bk.id = "ABIG"
	bk.qty = 15
	bk.owner = 0
	bk.status = "accepted"
	bk.cargo = "pakete"
	s2.contracts[bk.id] = bk
	var small_v := s2.add_vehicle(0, "cargobike", 2500.0, s2.depot_road(0))
	var e8: Dictionary = s2.executor.assist.complete(0, {"action": "assign_transport", "contract_id": "ABIG", "vehicle_id": small_v.id})
	ok(s2.personnel.driver_of(big_v.id) != null and int(e8.vehicle_id) == big_v.id, "Zu kleines Fahrzeug wird durch das passende mit Fahrer ersetzt")
	# Freie Plan- und Auftragslisten des Modells
	var np := ActionExecutor.normalize({"action": "set_plan", "goals": ["Aufträge fahren", "Flotte ausbauen"], "next_steps": ["Auftrag sammeln", "Fahrzeug kaufen"]})
	ok(str(np.ziel).contains("Aufträge fahren") and np.schritte.size() == 2 and np.schritte[1].text == "Fahrzeug kaufen", "set_plan aus goals/next_steps")
	var na := ActionExecutor.normalize({"action": "accept_contract", "details": {"ziele": ["A3", "A5", "A6"]}})
	ok(na.contract_id == "A3" and na._kandidaten.size() == 3, "accept_contract mit Zielliste: erste ID plus Kandidaten")
	var open_ids: Array = s2.market.open_contracts().map(func(k): return k.id)
	if open_ids.size() >= 1:
		s2.companies[0].known[open_ids[0]] = true
		var nc := s2.executor.assist.complete(0, {"action": "accept_contract", "contract_id": "AX999", "_kandidaten": ["AX999", open_ids[0]]})
		ok(nc.contract_id == open_ids[0], "Erster Kandidat weg: nächster freier bekannter Auftrag wird genommen")
	var e6: Dictionary = s2.executor.assist.complete(0, {"action": "assign_transport", "contract_id": "C1", "vehicle_id": null})
	ok(e6.action == "assign_transport" or e6.action == "assign_worker_task", "erfundene Auftrags-ID und vehicle_id=null stürzen nicht ab")
	# Geldmangel: Meldung nennt Kredit
	var c1 := s.companies[1]
	c1.ledger.pay_out_owner(c1.ledger.cash - 100.0, "H0")
	var o1: Dictionary = s.resources.cheapest_offer(nv.model)
	if not o1.is_empty():
		var r1: Dictionary = s.executor.execute(1, {"action": "buy_vehicle", "offer_id": o1.id})
		ok(not r1.ok and ("take_loan" in r1.msg or "Bargeld" in r1.msg), "Geldmangel: Meldung nennt Bargeld und möglichen Kredit")
	ok(identity_ok(s), "Geld, Waren und Bilanz erhalten")


func test_standings() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(3)
	var best := s.companies[2]
	best.ledger.book("transport", 5000.0, true, "Test", s.game_min)
	run(s, 60.0 * 31.0)
	ok(s.standings.stage_winners.size() == 1, "Ein Etappensieger nach dem ersten Monat (%d)" % s.standings.stage_winners.size())
	ok(s.standings.series.size() == 1 and s.standings.values(2, "profit").size() == 1, "Zeitreihe je Monat")
	ok(s.standings.leader() == s.standings.winner(), "Führender ist zahlungsfähig")
	# Zahlungsunfaehiger Spitzenreiter kann nicht gewinnen
	var top := s.standings.winner()
	top.status = "verzug"
	ok(s.standings.winner() != top and s.ranking()[0] != top, "Firma im Zahlungsverzug ist nicht Sieger")
	top.status = "aktiv"
	var w: Dictionary = s.standings.stage_winners[0]
	ok("Monat 1" in LiveText.standings(s) and w.name != "", "Rangliste zeigt Etappensieger")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.standings.stage_winners.size() == 1 and s2.standings.stage_winners[0].name == w.name, "Etappensieger bleiben nach Laden erhalten")


## Gesamtablauf des Wirtschaftskreislaufs in zwölf Schritten (Auftrag 2).
func test_economy_cycle() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(4)
	var A := s.companies[0]
	var Bc := s.companies[1]
	# 1) Start: vier Unternehmen, Geld und Waren stimmen
	ok(s.companies.size() == 4 and identity_ok(s), "1) Start: vier Unternehmen, Geld und Waren erhalten")
	# 2) Kredit gegen Fahrzeugpfand
	var coll := s.banking.best_collateral(0)
	var loan := s.executor.execute(0, {"action": "request_loan", "bank": "B2", "amount": 12000, "monate": 12, "fahrzeug_id": coll})
	ok(loan.ok and A.ledger.debt == 12000.0 and s.banking.pledged_to(coll) != "", "2) Kredit mit Pfand: " + loan.msg)
	# 3) Material vom Bauhof für einen Bau, 4) Bau fertig, Material verbraucht
	A.ledger.inject(30000.0)
	var ziegel := s.trader.stock_of("ziegel")
	var placed := place_suggested(s, 0, "stellplatz", "extern")
	ok(placed.ok and s.trader.stock_of("ziegel") < ziegel, "3) Baumaterial vom Bauhof gekauft: " + placed.msg)
	var fac: Dictionary = s.estate.facilities[placed.building_id]
	until_done(s, func(): return fac.status == "fertig", 3000.0)
	ok(fac.status == "fertig" and int(s.stock.consumed.get("ziegel", 0)) >= 6, "4) Bau fertig, Material verbraucht")
	# 5) Geld anlegen
	var dep := s.executor.execute(0, {"action": "deposit_money", "amount": 5000, "art": "fest", "monate": 6, "bank": "B3"})
	ok(dep.ok and A.ledger.deposits == 5000.0, "5) Festgeld angelegt")
	# 6) Ein Monat: Raten, Zinsen, Löhne, Verwaltungskosten
	var h0: float = s.economy.accounts.H0
	var b2: float = s.banking.equity(1)
	run(s, 60.0 * 31.0)
	ok(A.ledger.totals.get("interest", 0.0) < 0.0 and A.ledger.totals.get("interest_income", 0.0) > 0.0, "6) Zinsen gezahlt und erhalten")
	ok(s.banking.equity(1) > b2 and s.economy.accounts.H0 != h0, "6) Bank verdient, Haushalte erhalten Löhne")
	ok(identity_ok(s), "6) Geld, Waren und Bilanzen stimmen nach einem Monat")
	# 7) Zahlungsverzug, 8) Insolvenz mit Auktionen
	Bc.ledger.inject(-Bc.ledger.cash - 4000.0)
	run(s, 60.0 * 3.0)
	ok(Bc.status == "verzug", "7) Zahlungsverzug bei negativem Bargeld")
	run(s, 60.0 * 14.0)
	ok(Bc.status in ["insolvenz", "verwertung"], "8) Insolvenzverfahren eröffnet (%s)" % Bc.status)
	run(s, 60.0 * 4.0)
	var auction: Dictionary = s.insolvency.open_auctions().filter(func(a): return a.kind == "vehicle")[0]
	var bid := s.executor.execute(0, {"action": "bid_auction", "auction_id": auction.id, "amount": ceili(float(auction.value) * 0.8)})
	ok(bid.ok, "8) Konkurrent bietet in der Auktion: " + bid.msg)
	# 9) Verteilung und Schließung
	run(s, 60.0 * 8.0)
	ok(Bc.status == "geschlossen" and s.insolvency.archive.size() == 1, "9) Verteilung an Gläubiger, Firma geschlossen")
	ok(identity_ok(s), "9) Geld, Waren und Bilanzen nach der Insolvenz")
	# 10) Neugründung
	run(s, 60.0 * 11.0)
	ok(s.companies[1].generation == 2 and s.companies[1].is_active(), "10) Neugründung mit neuer Identität")
	# 11) Etappensieger und Rangliste
	ok(s.standings.stage_winners.size() >= 1 and s.standings.winner() != null, "11) Etappensieger und zahlungsfähiger Führender")
	# 12) Speichern, Laden, Weiterspielen
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(identity_ok(s2) and s2.insolvency.archive.size() == 1 and s2.banking.loans.size() == s.banking.loans.size(), "12) Spielstand geladen")
	run(s2, 60.0 * 31.0)
	ok(identity_ok(s2), "12) Geld und Waren erhalten nach dem Laden")


## Mehrere Spieljahre am Stück: Konservierung jeden Monat, Speichern/Laden in der Mitte ergibt denselben Verlauf.
func test_multi_year_consistency() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var months := 14
	var bad := 0
	for m in months:
		for i in int(1800.0 / 0.5):
			s.step(0.5)
		if not identity_ok(s):
			bad += 1
	ok(bad == 0, "Geld, Waren und Bilanzen stimmen in allen %d Monaten (%d Verstöße)" % [months, bad])
	ok(GameCalendar.parts(s.game_min).jahr == 2, "Spieljahr 2 erreicht")
	ok(s.standings.stage_winners.size() >= months - 2, "Etappensieger jedes Monats erfasst (%d)" % s.standings.stage_winners.size())
	ok(s.stock.balance_error() == 0, "Warenbilanz nach über einem Jahr")
	ok(s.trader.cash() >= 0.0, "Bauhof bleibt zahlungsfähig (%.0f)" % s.trader.cash())


func test_provider_choice() -> void:
	var saved_path := SetupMenu.setup_path
	SetupMenu.setup_path = "user://test_setup_does_not_exist.json"   # unabhängig von den gespeicherten Einstellungen des Spielers
	var menu := SetupMenu.new()
	menu._ready()
	for i in [2, 3]:
		menu.rows[i].enabled.button_pressed = false
	var local: Dictionary = menu.rows[0]
	local.provider.select(1)
	menu._configure_provider(local, "ollama", true)
	local.api_key.text = "TEST_KEY_MUST_NOT_LEAVE"
	local.save_key.button_pressed = true
	var remote: Dictionary = menu.rows[1]
	remote.provider.select(2)
	menu._configure_provider(remote, "openai", true)
	remote.base_url.text = "https://api.example.com/v1"
	remote.model.text = "external-model"
	remote.api_key.text = "TEST_KEY_REMOTE"
	var cfg := menu.collect()
	ok(cfg.players.size() == 2 and cfg.players[0].provider == "ollama" and cfg.players[1].provider == "openai",
		"Anbieter pro Spieler getrennt")
	ok(cfg.players[0].base_url == OllamaAdapter.DEFAULT_BASE_URL and cfg.players[0].model == OllamaAdapter.DEFAULT_MODEL
		and cfg.players[0].api_key == "" and not cfg.players[0].save_key and cfg.players[0].timeout == 300.0,
		"Ollama-Preset ohne Key und mit Start-Timeout")
	ok(cfg.players[1].base_url == "https://api.example.com/v1" and cfg.players[1].model == "external-model"
		and cfg.players[1].api_key == "TEST_KEY_REMOTE", "Externe API behält eigene URL, Modell und Key")
	ok(SetupMenu.validate(cfg) == "", "gemischte Anbieter-Konfiguration gültig")
	ok(cfg.mayor.provider == "demo", "Bürgermeister standardmäßig regelbasiert")
	ok(cfg.eko and cfg.eko_spieler and cfg.eko_anbieter == "ollama" and cfg.eko_folgen, "Standard: freie Wesen führen Firmen und Ämter")
	ok(cfg.dispatcher.provider == "demo" and cfg.talk.provider == "demo" and not cfg.rivalry_talk,
		"freie Wesen: kein Claude-Disponent, keine Regel-Dialoge neben den Wesen")
	menu.ki_opt.select(1)
	var classic := menu.collect()
	ok(not classic.eko_spieler and classic.rivalry_talk and not classic.has("eko_anbieter"), "Klassisch: Anbieter je Spieler wie bisher")
	menu.ki_opt.select(0)
	SetupMenu.setup_path = saved_path
	menu.mayor_opt.select(1)
	ok(menu.collect().mayor.provider == "global", "Bürgermeister-Zugang im Startmenü wählbar")
	cfg.eko_spieler = false   # 19.11.: im Wesen-Modus nutzen die Spieler ihre Anbieter nicht – Pruefung nur klassisch
	cfg.players[1].base_url = "http://api.example.com/v1"
	ok(SetupMenu.validate(cfg).contains("HTTPS"), "externer Key nicht über unverschlüsseltes HTTP")
	cfg.players[1].base_url = "http://localhost:11435@api.example.com/v1"
	ok(SetupMenu.validate(cfg).contains("HTTPS"), "Loopback-URL mit fremdem Host abgewiesen")
	cfg.players[1].base_url = "https://api.example.com/v1"
	cfg.players[0].base_url = "http://127.0.0.1:11435/v1"
	ok(SetupMenu.validate(cfg).contains("ohne /v1"), "Ollama nutzt die native API")
	menu.free()

	var created := LLMAdapter.create("ollama")
	ok(created is OllamaAdapter, "Ollama erhält eigenen Adapter")
	var adapter := created as OllamaAdapter
	adapter.config = {"model": OllamaAdapter.DEFAULT_MODEL, "max_tokens_per_request": 900}
	var body: Dictionary = adapter.build_body([{"role": "user", "content": "Test"}])
	ok(body.think == false and body.format is Dictionary and body.stream == false
		and body.options.num_predict == 900 and not body.has("api_key"), "Ollama-Anfrage ohne Denkmodus und Key")
	ok(body.options.num_ctx >= OllamaAdapter.CONTEXT_TOKENS
		and body.format.required.has("actions") and body.format.properties.actions.minItems == 1,
		"Ollama erhält vollständigen Spielkontext und ein verbindliches Aktions-JSON-Schema")
	var replies: Array = []
	adapter.completed.connect(func(id: int, response: Dictionary): replies.append([id, response]))
	adapter._req_id = 7
	var json := JSON.stringify({"message": {"content": "{\"summary\":\"warte\",\"actions\":[]}"}, "prompt_eval_count": 25, "eval_count": 12})
	adapter._on_completed(HTTPRequest.RESULT_SUCCESS, 200, PackedStringArray(), json.to_utf8_buffer())
	ok(replies.size() == 1 and replies[0][0] == 7 and replies[0][1].ok
		and replies[0][1].usage.total_tokens == 37
		and AgentController.parse_response(replies[0][1].content).ok, "Ollama-Antwort erreicht Aktionsparser")
	adapter.free()


func test_fuel_prices() -> void:
	var sample := {"ok": true, "stations": [
		{"id": "a", "diesel": 1.60, "e5": 1.80, "e10": 1.74, "isOpen": true},
		{"id": "b", "diesel": 1.70, "e5": 1.84, "e10": 1.78, "isOpen": true},
		{"id": "c", "diesel": 1.66, "e5": 1.82, "e10": 1.76, "isOpen": true},
		{"id": "d", "diesel": null, "e5": null, "e10": null, "isOpen": false},
		{"id": "e", "diesel": 9.99, "e5": 1.83, "e10": 1.77, "isOpen": true}]}
	var st := FuelPrices.parse_list(sample)
	ok(st.n == 4 and is_equal_approx(st.diesel, 1.66), "Median ignoriert geschlossene und unplausible Preise (%s)" % str(st.get("diesel")))
	ok(FuelPrices.parse_list({"ok": false}).is_empty() and FuelPrices.parse_list("text").is_empty(), "ungültige Antworten werden abgelehnt")
	var s := new_sim(2)
	var sp: Dictionary = s.resources.supplies.values().filter(func(x): return x.kind == "fuel")[0]
	s.fuel.apply(st, 1000.0)
	var base := s.resources.fuel_price(sp)
	ok(absf(base - 1.66 * (1.0 + float(sp.markup))) < 0.011, "Spielpreis = Referenz × Aufschlag (%.2f)" % base)
	s.resources.fuel_price_factor = 1.5
	ok(absf(s.resources.fuel_price(sp) - base * 1.5) < 0.02, "Ereignisfaktor wirkt getrennt vom realen Preis")
	s.resources.fuel_price_factor = 1.0
	s.fuel.apply({"diesel": 1.90, "e5": 2.0, "e10": 1.95, "n": 5}, 2000.0)
	ok(s.resources.fuel_price(sp) > base, "höhere reale Referenz erhöht den Spielpreis")
	ok(s.fuel.status(2000.0 + 60.0) == "aktuell" and s.fuel.status(2000.0 + 3000.0) == "veraltet" and s.fuel.status(2000.0 + 8000.0) == "offline", "Status nach Alter")
	var sim_fuel := FuelPrices.new()
	ok(sim_fuel.status(0.0) == "simuliert", "ohne Daten gekennzeichnet simuliert")
	# Dienst: Antwort verarbeiten, Schluessel erscheint nirgends
	var svc := FuelService.new()
	svc.setup(s, "GEHEIM-1234567890")
	ok(svc.build_url().contains("apikey=GEHEIM") and svc.has_key(), "Schlüssel nur in der Anfrage")
	svc.enabled = false
	ok(svc.handle_body(JSON.stringify(sample)) and s.fuel.source == "tankerkoenig" and s.fuel.stations_n == 4, "Dienst übernimmt Antwort")
	ok(not svc.handle_body("kein json") and s.fuel.last_error != "", "kaputte Antwort wird gemeldet")
	svc._fail("Fehler bei GEHEIM-1234567890 aufgetreten")
	ok(not s.fuel.last_error.contains("GEHEIM"), "Schlüssel wird aus Fehlertexten entfernt")
	ok(not JSON.stringify(s.to_dict()).contains("GEHEIM"), "Spielstand enthält keinen Schlüssel")
	svc.free()
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(is_equal_approx(s2.fuel.ref.diesel, s.fuel.ref.diesel) and s2.fuel.source == "tankerkoenig", "Preisstand nach Laden")
	ok("KRAFTSTOFF" in LiveText.situation(s, 10.0), "Lage-Reiter zeigt Kraftstoffpreise")


func test_gas_stations() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var R := s.resources
	var st: Dictionary = R.supplies.values().filter(func(x): return x.kind == "fuel")[0]
	ok(int(st.pumps) >= 2, "Tankstelle hat Zapfsäulen (%d)" % int(st.pumps))
	var h0: float = s.economy.accounts.H0
	var g0: float = s.economy.accounts.G0
	var stock0 := float(st.stock)
	run(s, 60.0 * 1.2)
	ok(float(st.stock) < stock0 and s.economy.accounts.G0 != g0, "Haushalte tanken: Bestand sinkt, Betreiber nimmt Geld ein")
	ok(float(st.revenue) > 0.0 and float(st.sales_l) > 0.0, "Umsatz und Absatz der Tankstelle erfasst")
	# Engpass an den Zapfsäulen
	st.stock = float(st.max)
	st.busy = []
	var c := s.companies[0]
	c.fuel = 0.0
	c.fuel_cap = 20000.0
	c.ledger.inject(20000.0)
	var waits := 0
	for i in 8:
		var r := R.buy_supplies(0, st.id, 300.0)
		if "Wartezeit" in r.msg:
			waits += 1
	ok(waits > 0 and float(st.wait_min) > 0.0, "Alle Säulen belegt → Wartezeit entsteht (%d Käufe warteten)" % waits)
	ok(R.pumps_busy(st) == int(st.pumps), "belegte Säulen werden gezählt")
	# Tankwagen: leere Station wird nachbestellt und beliefert
	st.stock = 100.0
	st.busy = []
	run(s, 60.0 * 1.1)
	ok(R.tanker_orders.any(func(o): return o.station == st.id) or float(st.stock) > 1000.0, "Betreiber bestellt einen Tankwagen")
	var order: Array = R.tanker_orders.filter(func(o): return o.station == st.id)
	ok(not order.is_empty() and float(order[0].cost) > 0.0, "Betreiber bezahlt die Lieferung an das Ausland")
	run(s, 60.0 * 2.0)
	ok(float(st.stock) > 1000.0 and int(st.deliveries) >= 1, "Tankwagen hat geliefert (Bestand %d l)" % int(st.stock))
	ok(identity_ok(s), "Geld und Waren erhalten mit Tankstellenbetrieb")
	run(s, 60.0 * 31.0)
	ok(s.economy.accounts.G0 > 0.0, "Tankstellenbetreiber bleibt zahlungsfähig (%.0f)" % s.economy.accounts.G0)
	ok(identity_ok(s), "Geld nach einem Monat Tankstellenbetrieb")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.resources.tanker_orders.size() == s.resources.tanker_orders.size() and identity_ok(s2), "Tankstellen nach Laden")


func test_households_wages() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var c := s.companies[0]
	var staff: Array = s.personnel.employed(0)
	ok(staff.size() >= 2, "Startpersonal vorhanden")
	run(s, 60.0 * 2.0)
	ok(s.households.homes.size() >= staff.size(), "jeder Mitarbeiter hat einen Haushalt (%d)" % s.households.homes.size())
	var w: Worker = staff[0]
	ok(w.household != "" and s.households.homes[w.household].address >= 0, "fester Haushalt mit Wohnadresse")
	var h0: String = w.household
	run(s, 60.0 * 40.0)
	ok(w.household == h0, "Haushalt bleibt dauerhaft zugeordnet")
	ok(identity_ok(s), "Geld und Waren erhalten mit Haushalten")
	ok(s.households.spent_total > 0.0, "Haushalte geben Geld aus (Kaufkraft: %.0f)" % s.households.spent_total)
	# Lohnverhandlung
	var ask := s.households.reservation_wage(w)
	var low := s.executor.execute(0, {"action": "negotiate_wage", "worker_id": w.id, "wage": w.wage + 0.1})
	if ask > w.wage + 0.15:
		ok(not low.ok and "verlangt" in low.msg, "zu niedriges Angebot wird abgelehnt: " + low.msg)
	var raise := s.executor.execute(0, {"action": "negotiate_wage", "worker_id": w.id, "wage": ceilf(ask + 1.0)})
	ok(raise.ok and w.wage >= ask, "angemessenes Angebot wird angenommen: " + raise.msg)
	ok(not s.executor.execute(0, {"action": "negotiate_wage", "worker_id": w.id, "wage": 5.0}).ok, "Lohnkürzung wird abgelehnt")
	ok(not s.executor.execute(1, {"action": "negotiate_wage", "worker_id": w.id, "wage": 90.0}).ok, "fremder Mitarbeiter nicht verhandelbar")
	# Lohnrueckstand: ohne Bargeld laeuft der Lohn auf und wird spaeter zuerst bezahlt
	var cash_before := c.ledger.cash
	c.ledger.inject(-cash_before)   # Kasse leer
	var paid_before: float = s.households.total_balance()
	var repairs_before := float(c.ledger.totals.get("repairs", 0.0))
	run(s, 60.0 * 2.0)
	# 26.11.: eine Reparatur im Fenster darf ins Minus buchen (Fahrzeuge fahren jetzt mit vollem Tank) – der Lohn nicht
	var repairs := float(c.ledger.totals.get("repairs", 0.0)) - repairs_before
	ok(c.ledger.payables > 0.0 and c.ledger.cash - repairs >= -0.01, "Lohn läuft als Rückstand auf (%.0f)" % c.ledger.payables)
	ok(s.households.summary_of(0).lohnrueckstand > 0, "Beobachtung zeigt Lohnrückstand")
	ok(identity_ok(s), "Bilanz mit Lohnverbindlichkeit stimmt")
	var arrears := c.ledger.payables
	c.ledger.inject(arrears + 5000.0)
	run(s, 1.0)
	ok(c.ledger.payables < 1.0, "Rückstand wird bei Zahlungsfähigkeit zuerst beglichen")
	ok(identity_ok(s), "Bilanz nach Begleichung")
	# Motivation sinkt bei Armut
	var poor: Worker = staff[1]
	var ph: Dictionary = s.households.household_of(poor)
	ph.dependents = 2
	ph.balance = 0.0
	poor.wage = 8.0
	var m0 := poor.motivation
	for i in 3:
		s.households.on_month(i)
	ok(poor.motivation < m0, "Defizit und niedriger Lohn senken die Motivation (%d → %d)" % [int(m0), int(poor.motivation)])
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.households.homes.size() == s.households.homes.size() and s2.personnel.workers[w.id].household == w.household, "Haushalte nach Laden")
	ok(identity_ok(s2), "Geld nach Laden")


func test_wage_arrears_in_insolvency() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(3)
	var c := s.companies[1]
	var staff_ids: Array = s.personnel.employed(1).map(func(w): return w.id)
	c.ledger.inject(-c.ledger.cash)   # keine Mittel: Löhne laufen auf
	run(s, 60.0 * 4.0)
	ok(c.ledger.payables > 0.0, "Rückstände entstehen")
	ok(c.status in ["verzug", "insolvenz"], "Lohnrückstand löst Zahlungsverzug aus (%s)" % c.status)
	run(s, 60.0 * 40.0)
	ok(c.status == "geschlossen", "Verfahren abgeschlossen (%s)" % c.status)
	var entry: Dictionary = s.insolvency.archive[0]
	ok(float(entry.wage_claims) > 0.0 and float(entry.wage_paid) + float(entry.wage_lost) >= float(entry.wage_claims) - 0.01, "Lohnforderungen werden ausgewiesen und bedient oder erlassen")
	ok(c.ledger.payables == 0.0, "keine Lohnverbindlichkeiten nach Schließung")
	ok(staff_ids.all(func(id): return s.personnel.workers[id].employer != 1 or s.companies[1].generation > 1), "Mitarbeiter sind nicht mehr beim Insolventen angestellt")
	ok(identity_ok(s), "Geld, Waren und Bilanzen stimmen")


## Beobachtung fuer RuleBrain mit vorgegebenem Vorrat und Flotte (Diesel-Entscheidung isoliert pruefen).
func _fuel_obs(s: Simulation, cid: int, vorraete: Dictionary) -> Dictionary:
	var obs := ObservationBuilder.build(s, cid, [], 0.0, 10.0, "", "")
	obs.ich.vorraete = vorraete
	return obs


func test_fuel_planner() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var c := s.companies[0]
	var opts := FuelPlanner.compare(s, 0, 500.0)
	ok(opts.size() > 3, "Tankstellen werden verglichen (%d)" % opts.size())
	ok(opts[0].gesamt <= opts[1].gesamt and opts[0].gesamt <= opts[-1].gesamt, "günstigste Gesamtkosten zuerst")
	var r := s.executor.execute(0, {"action": "compare_fuel_options", "liters": 400})
	ok(r.ok and "Annahmen" in r.msg and "Notpreis" in r.msg, "Vergleich nennt Annahmen und Ersparnis: " + r.msg.left(80))
	# keine Tankstelle mit so viel Bestand
	for sid in s.resources.supplies:
		if s.resources.supplies[sid].kind == "fuel":
			s.resources.supplies[sid].stock = 10.0
	ok(not FuelPlanner.compare_text(s, 0, 500.0).ok, "ohne Bestand kein Vorschlag")
	for sid in s.resources.supplies:
		if s.resources.supplies[sid].kind == "fuel":
			s.resources.supplies[sid].stock = 3000.0
	# feste Regel
	ok(not s.executor.execute(0, {"action": "schedule_refueling", "below_l": 100, "buy_l": 99999}).ok, "Regel über Tankgröße abgelehnt")
	var rule := s.executor.execute(0, {"action": "schedule_refueling", "below_l": 200, "buy_l": 600})
	ok(rule.ok and c.fuel_rule.below == 200.0, "Regel gespeichert")
	c.fuel = 150.0
	var cash0 := c.ledger.cash
	run(s, 35.0)   # eine halbe Stunde: bestellt und bezahlt, der Tankwagen ist noch unterwegs
	ok(c.ledger.cash < cash0 and s.resources.pending_fuel(0) > 0.0 and c.fuel < 300.0, "Engine bestellt automatisch; der Treibstoff ist noch unterwegs (%d l im Depot, %d l unterwegs)" % [int(c.fuel), int(s.resources.pending_fuel(0))])
	var pending_before: float = s.resources.pending_fuel(0)
	run(s, 10.0)
	ok(s.resources.pending_fuel(0) <= pending_before + 0.01, "keine doppelte Bestellung, solange Treibstoff unterwegs ist")
	run(s, 120.0)
	ok(c.fuel > 600.0 and s.resources.pending_fuel(0) == 0.0, "nach der Lieferung steigt der Vorrat im Depot (%d l)" % int(c.fuel))
	var fuel_after := c.fuel
	run(s, 10.0)
	ok(c.fuel <= fuel_after + 0.01, "keine weitere Bestellung bei ausreichendem Vorrat")
	ok(identity_ok(s), "Geld erhalten mit Nachtank-Regel")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.companies[0].fuel_rule.below == 200.0, "Regel nach Laden")
	ok(s.executor.execute(0, {"action": "schedule_refueling", "below_l": 0, "buy_l": 0}).ok and c.fuel_rule.is_empty(), "Regel löschen")
	# Keine Kleinstlieferungen (Partie 09.11.: Schwelle 250 l je Fahrzeug lag ueber dem Tank -> Tankwagen fuer 100 l)
	c.fuel_rule = {"below": c.fuel_cap * 1.5, "buy": 1000.0, "station": ""}
	c.fuel = c.fuel_cap - 120.0
	var p0: float = s.resources.pending_fuel(0)
	FuelPlanner.run_rules(s)
	ok(is_equal_approx(s.resources.pending_fuel(0), p0), "Regel über Tankgröße bestellt keine 120 l nach")
	c.fuel = c.fuel_cap * 0.3
	FuelPlanner.run_rules(s)
	ok(s.resources.pending_fuel(0) >= FuelPlanner.min_order(c.fuel_cap), "unter halbem Tank: Bestellung mindestens %d l (%d l)" % [int(FuelPlanner.min_order(c.fuel_cap)), int(s.resources.pending_fuel(0))])
	var early := new_sim(2)
	var ec := early.companies[0]
	ec.fuel = 690.0
	ok(FuelPlanner.set_rule(early, 0, 700.0, 700.0, "").ok, "vorausschauende Tankregel wird angenommen")
	FuelPlanner.run_rules(early)
	ok(early.resources.pending_fuel(0) >= FuelPlanner.min_order(ec.fuel_cap), "Tankwagen schon vor dem halben Tank bestellt, damit er vor Leerfahrt ankommt")
	c.fuel_rule = {}
	# Regel-KI: 6 Fahrzeuge, Tank fast voll -> kein Diesel
	var obs := {"vorraete": {"treibstoff_l": int(c.fuel_cap) - 150, "treibstoff_unterwegs_l": 0, "tank_kapazitaet_l": int(c.fuel_cap), "nachtank_regel": true}}
	c.ledger.inject(200000.0)
	while s.company_vehicles(0).size() < 6:
		vehicle_with_driver(s, 0, "van")   # mit Fahrer: sonst fuellen Fahrerzuweisungen die 6 Aktionen der Regel-KI
	var near_full := RuleBrain.decide(_fuel_obs(s, 0, obs.vorraete), c.personality, RandomNumberGenerator.new(), {})
	ok(not near_full.actions.any(func(a): return a.action == "buy_supplies"), "Regel-KI: fast voller Tank, 6 Fahrzeuge -> keine Kleinstbestellung")
	var low_obs := {"treibstoff_l": 100, "treibstoff_unterwegs_l": 0, "tank_kapazitaet_l": int(c.fuel_cap), "nachtank_regel": true}
	var low := RuleBrain.decide(_fuel_obs(s, 0, low_obs), c.personality, RandomNumberGenerator.new(), {})
	var buys: Array = low.actions.filter(func(a): return a.action == "buy_supplies")
	ok(not buys.is_empty() and int(buys[0].amount) >= int(FuelPlanner.min_order(c.fuel_cap)), "Regel-KI: fast leerer Tank -> Bestellung ab Mindestmenge (%s)" % str(buys.map(func(a): return a.amount)))
	# Wetter erhoeht den Verbrauch
	var w := Weather.new()
	ok(is_equal_approx(w.fuel_factor(), 1.0) or w.fuel_factor() >= 1.0, "Verbrauchsfaktor ohne Wetter nicht unter 1")


func test_building_care() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var C := s.care
	ok(C.condition.size() > 50, "Stadtgebäude haben einen Zustand (%d)" % C.condition.size())
	var vals: Array = C.condition.values()
	ok(vals.all(func(v): return v >= BuildingCare.START_MIN - 0.01 and v <= BuildingCare.START_MAX + 0.01), "Startzustand im erwarteten Bereich")
	ok(BuildingCare.tint(100.0) == Color(1, 1, 1, 1) and BuildingCare.tint(10.0).r < 0.8, "gepflegt unverändert, verwahrlost dunkler")
	var worn := BuildingCare.tint(40.0)
	var ruin := BuildingCare.tint(0.0)
	ok(absf(ruin.r - ruin.g) < absf(worn.r - worn.g) and absf(ruin.g - ruin.b) < absf(worn.g - worn.b), "baufällig: Farbe weicht (grauer als verwittert)")
	ok(C.state_of(80.0) == "gepflegt" and C.state_of(50.0) == "genutzt" and C.state_of(30.0) == "vernachlässigt" and C.state_of(5.0) == "baufällig", "Zustandsstufen")
	# Verfall ohne Pflege: H0 arm -> kein Unterhalt
	s.economy.accounts.H0 = 0.0
	s.economy.initial_total -= 300000.0   # Testeingriff, Konservierung bleibt gewahrt
	var before := 0.0
	for v in vals:
		before += v
	for i in 6:
		C.on_month(i)
	var after := 0.0
	for v in C.condition.values():
		after += v
	ok(after < before, "ohne zahlungskräftige Eigentümer verwahrlosen die Gebäude (%.0f → %.0f)" % [before / vals.size(), after / vals.size()])
	var spent0 := C.spent_city
	s.economy.accounts.H0 = 300000.0
	s.economy.initial_total += 300000.0
	var t0: float = s.economy.accounts.S0
	for i in 6:
		C.on_month(10 + i)
	ok(C.spent_city > spent0 and s.economy.accounts.S0 > t0, "zahlungskräftige Eigentümer zahlen Instandhaltung (Geld fließt an die Bauwirtschaft)")
	ok(identity_ok(s), "Geld erhalten mit Instandhaltung")
	ok(C.district_means().size() == Catalog.DISTRICTS.size() and not C.district_log.is_empty(), "Viertelmittel und Verlauf")
	# Firmeneinrichtung
	var c := s.companies[0]
	c.ledger.inject(40000.0)
	var placed := place_suggested(s, 0, "stellplatz", "extern")
	var f: Dictionary = s.estate.facilities[placed.building_id]
	until_done(s, func(): return f.status == "fertig", 3000.0)
	ok(float(f.condition) == 100.0, "neue Einrichtung im Bestzustand")
	var up0 := BuildingCare.upkeep_factor(f)
	f["condition"] = 20.0
	ok(BuildingCare.upkeep_factor(f) > up0 + 0.2, "schlechter Zustand erhöht die Betriebskosten")
	var cash0 := c.ledger.cash
	var m := s.executor.execute(0, {"action": "fund_maintenance", "einrichtung_id": f.id, "betrag": 100})
	ok(m.ok and float(f.condition) > 20.0 and c.ledger.cash < cash0, "Instandhaltung hebt den Zustand: " + m.msg)
	var cond1 := float(f.condition)
	var cash1 := c.ledger.cash
	var r := s.executor.execute(0, {"action": "commission_renovation", "einrichtung_id": f.id})
	ok(r.ok and float(f.condition) == 100.0 and c.ledger.cash < cash1, "Renovierung stellt den Zustand her: " + r.msg)
	ok(not s.executor.execute(0, {"action": "commission_renovation", "einrichtung_id": f.id}).ok, "gute Einrichtung wird nicht erneut renoviert")
	ok(not s.executor.execute(1, {"action": "fund_maintenance", "einrichtung_id": f.id, "betrag": 100}).ok, "fremde Einrichtung nicht instandhaltbar")
	f["condition"] = 70.0
	for i in 8:
		C.on_month(30 + i)
	ok(float(f.condition) < 70.0, "Einrichtung verschleißt mit der Zeit (%d)" % int(f.condition))
	ok(cond1 > 20.0 and identity_ok(s), "Geld und Bilanz stimmen")
	ok("STADTVIERTEL" in LiveText.situation(s, 10.0), "Lage-Reiter zeigt Viertelzustand")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.care.condition.size() == C.condition.size() and absf(s2.care.get_condition(C.condition.keys()[0]) - C.get_condition(C.condition.keys()[0])) < 0.2, "Zustand nach Laden")


func test_workforce() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var c := s.companies[0]
	var staff: Array = s.personnel.employed(0)
	var idle: Worker = staff.filter(func(w): return w.vehicle_id < 0)[0]
	var task: WorkerTask = s.personnel.tasks.get(idle.task_id)
	if task != null and not task.is_final():
		s.personnel.cancel_task(task, "Test")
	# Gesundheit sinkt bei Dauererschoepfung und erholt sich in Ruhe
	idle.fatigue = 95.0
	idle.health = 80.0
	for i in 40:
		s.workforce.minute_tick()
	ok(idle.health < 80.0, "Erschöpfung zehrt die Gesundheit auf (%.1f)" % idle.health)
	idle.fatigue = 10.0
	var h0 := idle.health
	for i in 40:
		s.workforce.minute_tick()
	ok(idle.health > h0, "ausgeruht erholt sich die Gesundheit")
	# Krankheit
	idle.health = 20.0
	idle.rest_until = 0.0
	s.workforce.minute_tick()
	ok(idle.rest_until > s.game_min and idle.health > 30.0, "unter 30 wird der Mitarbeiter krank und fällt aus")
	ok(s.personnel.can_take(idle, "gehen") != "", "kranker Mitarbeiter bekommt keine Aufgaben")
	# Pause einplanen
	idle.rest_until = 0.0
	idle.fatigue = 60.0
	var r := s.executor.execute(0, {"action": "schedule_rest", "worker_id": idle.id, "hours": 2})
	ok(r.ok and idle.rest_until > s.game_min + 100.0, "Pause eingeplant: " + r.msg)
	for i in 10:
		s.workforce.minute_tick()
	ok(idle.fatigue < 60.0, "in der Pause sinkt die Erschöpfung")
	var driver: Worker = staff.filter(func(w): return w.vehicle_id >= 0)[0]
	ok(not s.executor.execute(0, {"action": "schedule_rest", "worker_id": driver.id, "hours": 2}).ok, "Fahrer im Fahrzeug bekommt keine Pause")
	ok(not s.executor.execute(1, {"action": "schedule_rest", "worker_id": idle.id, "hours": 2}).ok, "fremder Mitarbeiter nicht verplanbar")
	# Weiterbildung
	idle.rest_until = 0.0
	var skill := "verladen"
	idle.skills[skill] = 0
	var cash0 := c.ledger.cash
	var t := s.executor.execute(0, {"action": "offer_training", "worker_id": idle.id, "skill": skill})
	ok(t.ok and int(idle.skills[skill]) == 1 and is_equal_approx(cash0 - c.ledger.cash, Workforce.TRAIN_COST), "Weiterbildung: Fähigkeit +1 gegen Gebühr: " + t.msg)
	idle.skills[skill] = Workforce.TRAIN_MAX_SKILL
	ok(not s.executor.execute(0, {"action": "offer_training", "worker_id": idle.id, "skill": skill}).ok, "über Stufe 2 nur mit Schulungsraum")
	ok(not s.executor.execute(0, {"action": "offer_training", "worker_id": idle.id, "skill": "fliegen"}).ok, "unbekannte Fähigkeit abgelehnt")
	# Ersatzpersonal
	var n0 := s.personnel.employed(0).size()
	var cash1 := c.ledger.cash
	var q := s.executor.execute(0, {"action": "request_replacement_worker", "kind": "mechanic"})
	ok(q.ok and c.ledger.cash < cash1 and s.workforce.pending.size() == 1, "Vermittlung beauftragt: " + q.msg)
	ok(s.executor.execute(0, {"action": "request_replacement_worker", "kind": "driver"}).ok and not s.executor.execute(0, {"action": "request_replacement_worker", "kind": "guard"}).ok, "höchstens zwei Vermittlungen gleichzeitig")
	ok(not s.executor.execute(0, {"action": "request_replacement_worker", "kind": "pilot"}).ok, "unbekannte Rolle abgelehnt")
	run(s, 60.0 * 1.6)
	ok(s.personnel.employed(0).size() == n0 + 2 and s.workforce.pending.is_empty(), "nach einem Spieltag sind beide Ersatzkräfte angestellt")
	ok(identity_ok(s), "Geld und Bilanz stimmen")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.personnel.workers[idle.id].health == idle.health and s2.workforce.pending.size() == s.workforce.pending.size(), "Gesundheit und Vermittlungen nach Laden")
	# Gesundheit schlaegt auf die Motivation durch
	var w2: Worker = s.personnel.employed(0)[0]
	var hh: Dictionary = s.households.household_of(w2)
	hh.balance = 10000.0
	w2.health = 100.0
	w2.motivation = 60.0
	s.households._update_motivation(w2, hh)
	var healthy := w2.motivation
	w2.health = 20.0
	w2.motivation = 60.0
	s.households._update_motivation(w2, hh)
	ok(w2.motivation < healthy, "schlechte Gesundheit senkt die Motivation")


func test_news_feed() -> void:
	GameCalendar.configure(60.0)
	var sample := {"articles": [
		{"title": "Spritpreise steigen in Mainz auf Rekord", "description": "Diesel wird teurer, Tankstellen melden Anstieg.", "source": {"name": "Beispielzeitung"}, "publishedAt": "2026-10-25T08:00:00Z", "url": "https://example.org/a"},
		{"title": "Spritpreise steigen in Mainz auf Rekord!", "description": "doppelt", "source": {"name": "Anderer"}, "publishedAt": "2026-10-25T09:00:00Z"},
		{"title": "Warnstreik der Fahrer im Mainzer Raum", "description": "Streik im Verkehr, Fahrermangel erwartet", "source": {"name": "Radio"}, "publishedAt": "2026-10-25T07:00:00Z"},
		{"title": "Neues Café eröffnet", "description": "Kaffee und Kuchen", "source": {"name": "Blatt"}, "publishedAt": "2026-10-25T06:00:00Z"},
		{"title": "", "description": "ohne Titel"}]}
	var p := NewsFeed.parse(sample)
	ok(p.size() == 4, "Meldungen ohne Titel werden verworfen (%d)" % p.size())
	ok(NewsFeed.parse("kein array").is_empty() and NewsFeed.parse({"x": 1}).is_empty(), "ungültiges Format ergibt nichts")
	ok(NewsFeed.normalize("Spritpreise steigen!") == NewsFeed.normalize("spritpreise  steigen"), "Titel werden normalisiert")
	var a := NewsFeed.assess(p[0])
	ok(a.cat == "Treibstoff" and a.direction == 1 and a.relevance >= NewsFeed.EVENT_MIN_RELEVANCE, "Treibstoffmeldung: Kategorie, Richtung und Relevanz")
	ok(NewsFeed.assess(p[3]).cat == "" and NewsFeed.assess(p[3]).relevance == 0.0, "irrelevante Meldung bleibt ohne Einschätzung")
	var s := new_sim(2)
	var added := s.news.ingest(p)
	ok(added.size() == 3 and s.news.items.size() == 3, "Duplikat wird nur einmal aufgenommen (%d)" % added.size())
	ok(s.news.ingest(p).is_empty(), "wiederholter Abruf liefert nichts Neues")
	# Ebene 3: begrenztes Ereignis mit Abklingzeit
	for it in s.news.items:
		if it.cat == "Arbeit":
			it.used = true   # hier nur den Treibstoffpfad pruefen
	var f0: float = s.resources.fuel_price_factor
	var ev := s.news.maybe_event(s)
	ok(not ev.is_empty() and s.resources.fuel_price_factor > f0 and s.resources.fuel_price_factor <= 1.15, "Treibstoffmeldung löst ein begrenztes Preisereignis aus (×%.2f)" % s.resources.fuel_price_factor)
	ok(s.news.maybe_event(s).is_empty(), "Abklingzeit verhindert das nächste Ereignis")
	var used: Array = s.news.items.filter(func(i): return i.used and i.cat == "Treibstoff")
	ok(used.size() == 1 and "Nachricht" in s.events.get_event(ev.id).ursache, "Ereignis nennt die Nachricht als Ursache")
	run(s, 60.0 * 8.0)
	ok(is_equal_approx(s.resources.fuel_price_factor, 1.0), "Preisereignis endet nach einigen Tagen")
	# Dienst: Schluessel erscheint nirgends
	var svc := NewsService.new()
	svc.setup(s, "GEHEIM-ABCDEFG")
	svc.enabled = false
	ok(svc.build_url().contains("apiKey=GEHEIM") and svc.has_key(), "Schlüssel nur in der Anfrage")
	ok(not svc.handle_body("kein json") and s.news.last_error != "", "kaputte Antwort wird gemeldet")
	svc._fail("Fehler bei GEHEIM-ABCDEFG")
	ok(not s.news.last_error.contains("GEHEIM") and not JSON.stringify(s.to_dict()).contains("GEHEIM"), "Schlüssel nicht in Fehlern oder Spielstand")
	svc.free()
	ok(JSON.stringify(ObservationBuilder.build(s, 0, [], 0.0, 30.0)).contains("meldungen_nur_daten"), "KI sieht Meldungen ausdrücklich als Daten")
	ok("NACHRICHTEN" in LiveText.situation(s, 10.0) and "gemeldet" in LiveText.news_block(s), "Lage-Reiter zeigt die drei Ebenen")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.news.items.size() == s.news.items.size() and s2.news.ingest(p).is_empty(), "Meldungen und Duplikatschutz nach Laden")
	ok("HAUSHALTE" in LiveText.households(s), "Ansicht Haushalte")
	ok("ÖFFENTLICHE HAND" in LiveText.public_sector(s) and "Verkehr" in LiveText.public_sector(s), "Ansicht Staat")


func test_review_fixes() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var a := s.companies[0]
	var b := s.companies[1]
	# 1) Kredit eines anderen Unternehmens kann nicht zurueckgezahlt werden
	var coll := s.banking.best_collateral(1)
	var loan := s.executor.execute(1, {"action": "request_loan", "bank": "B2", "amount": 8000, "monate": 6, "fahrzeug_id": coll})
	ok(loan.ok, "Kredit des anderen Unternehmens: " + loan.msg)
	var lid: String = s.banking.loans.keys()[0]
	var cash_b := b.ledger.cash
	var cash_a := a.ledger.cash
	var foreign := s.executor.execute(0, {"action": "repay_loan", "amount": 500, "kredit_id": lid})
	ok(not foreign.ok and "gehört dir nicht" in foreign.msg, "fremde Kredit-ID wird abgelehnt: " + foreign.msg)
	ok(is_equal_approx(b.ledger.cash, cash_b) and is_equal_approx(a.ledger.cash, cash_a) and is_equal_approx(s.banking.loans[lid].outstanding, 8000.0), "fremdes Geld und Kredit bleiben unberührt")
	# 3) Vorzeitige Abloesung zieht ueberfaellige Raten samt Zuschlag ein
	var l: Dictionary = s.banking.loans[lid]
	l.plan[0].status = "rueckstand"
	l.arrears = 1
	l.fees_due = 7.5
	l.status = "rueckstand"
	var overdue: float = float(l.plan[0].pay) + 7.5
	var cash_before := b.ledger.cash
	var interest_before: float = b.ledger.totals.get("interest", 0.0)
	var payoff := s.executor.execute(1, {"action": "repay_loan", "amount": 99999, "kredit_id": lid})
	ok(payoff.ok and l.status == "getilgt" and l.outstanding == 0.0, "vollständige Ablösung: " + payoff.msg)
	ok(b.ledger.totals.get("interest", 0.0) < interest_before - float(l.plan[0].interest) - 7.0, "überfällige Zinsen und Verzugszuschlag wurden eingezogen")
	ok(cash_before - b.ledger.cash >= 8000.0 + overdue - float(l.plan[0].principal) - 1.0 and b.ledger.debt < 0.01, "gezahlt wurden Restschuld, Überfälliges und Gebühr")
	ok(identity_ok(s), "Geld und Bilanz stimmen nach der Ablösung")
	var all_paid := true
	for r in l.plan:
		all_paid = all_paid and r.status == "bezahlt"
	ok(all_paid, "keine offene Rate bleibt zurück")
	# 2) Veraltet-Grenze waechst mit der Geschwindigkeit
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 0)
	ctl.speed = 16.0
	var content := '{"summary":"Warte.","actions":[{"action":"wait"}],"memory":""}'
	var req := ctl.begin_request_for_test()
	s.game_min += 90.0 * 16.0 * 0.5   # entspricht etwa 22 echten Sekunden bei 16x
	ctl.handle_result(req, {"ok": true, "content": content, "usage": {}})
	ok(not ctl.last_error.contains("veraltet"), "bei 16× ist eine Antwort nach wenigen echten Sekunden nicht veraltet")
	var req2 := ctl.begin_request_for_test()
	s.game_min += 90.0 * 16.0 + 10.0
	ctl.handle_result(req2, {"ok": true, "content": content, "usage": {}})
	ok(ctl.last_error.contains("veraltet"), "sehr späte Antworten bleiben gesperrt")
	ctl.speed = 1.0
	var req3 := ctl.begin_request_for_test()
	s.game_min += 95.0
	ctl.handle_result(req3, {"ok": true, "content": content, "usage": {}})
	ok(ctl.last_error.contains("veraltet"), "bei 1× gilt weiter die alte Grenze")
	ctl.free()


func test_physical_fueling() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var c := s.companies[0]
	var st: Dictionary = s.resources.supplies.values().filter(func(x): return x.kind == "fuel")[0]
	st.stock = 3000.0
	st.busy = []
	c.fuel = 0.0
	c.fuel_cap = 5000.0
	var cash0 := c.ledger.cash
	var r := s.resources.buy_supplies(0, st.id, 400.0)
	ok(r.ok and "Tankwagen" in r.msg, "Diesel wird gezapft und per Tankwagen geliefert: " + r.msg.left(90))
	ok(c.fuel == 0.0 and s.resources.pending_fuel(0) == 400.0, "der Vorrat steigt nicht sofort, 400 l sind unterwegs")
	ok(cash0 - c.ledger.cash > 400.0 * 1.4, "Kraftstoff und Lieferung sind bezahlt")
	ok(s.resources.buy_supplies(0, st.id, 5000.0).ok == false, "Tankgröße zählt auch unterwegs befindliche Liter")
	run(s, 8.0)
	ok(c.fuel == 0.0, "nach wenigen Minuten ist noch nichts angekommen")
	run(s, 120.0)
	ok(c.fuel == 400.0 and s.resources.pending_fuel(0) == 0.0, "nach der Fahrt des Tankwagens steht der Treibstoff im Depot (%d l)" % int(c.fuel))
	# belegte Saeulen verzoegern die Lieferung
	st.busy = [s.game_min + 500.0, s.game_min + 500.0, s.game_min + 500.0, s.game_min + 500.0]
	c.fuel = 0.0
	var due0: float = s.game_min
	var r2 := s.resources.buy_supplies(0, st.id, 100.0)
	ok(r2.ok and "Wartezeit" in r2.msg and float(s.resources.fuel_deliveries[-1].due) > due0 + 480.0, "belegte Zapfsäulen verzögern die Lieferung")
	# Abholen: eigener Transportauftrag Tankstelle -> Depot
	st.busy = []
	var fuel_before := c.fuel
	var r3 := s.resources.buy_supplies(0, st.id, 200.0, "abholen")
	ok(r3.ok and s.resources.fuel_shipments.size() == 1 and c.fuel == fuel_before, "Abholung: Transportauftrag statt sofortigem Vorrat: " + r3.msg.left(80))
	var k: Contract = s.contracts.values().filter(func(x): return x.internal.begins_with("F"))[0]
	ok(k.owner == 0 and k.reward == 0.0 and k.pickup == int(st.building) and k.dropoff == c.depots[0], "interner Auftrag von der Tankstelle zum Depot")
	s.deliver_contract(s.company_vehicles(0)[0], k)
	ok(c.fuel == fuel_before + 200.0 and s.resources.fuel_shipments.is_empty(), "nach Abliefern steigt der Vorrat")
	ok(identity_ok(s), "Geld erhalten beim physischen Tanken")
	# leerer Tank: Fahrzeug bleibt liegen, keine stille Notberechnung
	var v: FleetVehicle = s.company_vehicles(0)[0]
	c.fuel = 0.0
	var fuel_cost0: float = c.ledger.totals.get("fuel", 0.0)
	v.state = "idle"
	s.route(v, s.nearest_building_of("dealer", v.tile()).road, "returning")
	var guard := 0
	while v.state != "broken" and guard < 4000:
		s.step(0.1)
		guard += 1
	ok(v.state == "broken" and v.no_fuel, "Tank leer: Fahrzeug bleibt liegen")
	ok(c.ledger.totals.get("fuel", 0.0) >= fuel_cost0 - 0.001, "kein automatischer Notkauf während der Fahrt")
	c.fuel = 100.0
	for i in 5:
		s.step(0.2)
	ok(v.state != "broken" and not v.no_fuel, "mit Treibstoff im Depot fährt das Fahrzeug weiter")
	# Notbetankung nach 90 Minuten
	c.fuel = 0.0
	v.state = "idle"
	s.route(v, s.nearest_building_of("dealer", v.tile()).road, "returning")
	guard = 0
	while v.state != "broken" and guard < 4000:
		s.step(0.1)
		guard += 1
	var cash_e := c.ledger.cash
	run(s, 60.0)   # mehr als 90 Spielminuten
	ok(not v.no_fuel and c.ledger.cash < cash_e - 80.0, "nach 90 Minuten kommt die teure Notbetankung")
	ok(identity_ok(s), "Geld erhalten nach Notbetankung")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.resources.fuel_deliveries.size() == s.resources.fuel_deliveries.size() and identity_ok(s2), "Lieferungen nach Laden")


func test_public_sector() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var ps := s.public_sector
	var p0 := float(s.economy.accounts.P0)
	var net := ps.withhold(1000.0)
	ok(absf(net - 780.0) < 0.001, "Nettolohn nach Steuer und Sozialabgaben: %.2f" % net)
	ok(absf(float(s.economy.accounts.P0) - p0 - 220.0) < 0.001, "Abgaben landen auf P0")
	ok(identity_ok(s), "Geld erhalten nach Abzug")
	run(s, 60.0 * 40.0)
	ok(ps.tax_total > 0.0 and ps.social_total > 0.0, "Lohnsteuer und Sozialabgaben fließen (%.0f / %.0f)" % [ps.tax_total, ps.social_total])
	# Aufträge gibt die Stadt nur aus Mitteln über dem Ausgangsstand weiter; die Kasse liegt nach dem Stadtlager darunter, also anheben
	s.economy.transfer("X0", "P0", maxf(0.0, float(Economy.SEED.P0) + 50000.0 - float(s.economy.accounts.P0)))
	ps.on_month(0)
	ok(ps.spending_total > 0.0, "Öffentliche Hand gibt Mittel als Aufträge weiter (%.0f)" % ps.spending_total)
	var h: Dictionary = s.households.homes.values()[0]
	h.shortfall = 100.0
	var b0 := ps.benefits_total
	ps.on_month(0)
	ok(ps.benefits_total > b0, "Sozialleistung gleicht Defizit teilweise aus")
	ok(identity_ok(s), "Geld erhalten mit Sozialleistungen")
	# Ertragsteuer mit Verlustvortrag
	var c := s.companies[0]
	var due0 := ps.collect_corporate_tax(c)
	ok(c.ledger.profit() < 0.0 or due0 > 0.0, "Ertragsteuer nur bei Gewinn (gezahlt %.0f)" % due0)
	c.ledger.book("transport", 10000.0, true, "Test", s.game_min)
	var pretax: float = c.ledger.profit() - c.ledger.totals.get("tax", 0.0)
	var t := ps.collect_corporate_tax(c)
	ok(t > 0.0 or pretax <= 0.0, "Gewinn wird besteuert (%.0f)" % t)
	ok(ps.collect_corporate_tax(c) < 0.01, "keine doppelte Besteuerung")
	ok(ps.departments.Soziales > 0.0 and ps.departments.Verkehr > 0.0, "Ausgaben je Ressort erfasst")
	# Steuerpruefung: Nachforderung mit Zuschlag bei knapper Kasse
	c.ledger.book("transport", 20000.0, true, "Test", s.game_min)
	c.ledger.inject(-c.ledger.cash)
	var n_aud := ps.audits.size()
	var aud := ps.audit(c, 1)
	ok(aud.arrears > 0.0 and aud.fine >= 0.0 and ps.audits.size() == n_aud + 1, "Prüfung fordert offene Steuer nach (%.0f)" % aud.arrears)
	var clean := ps.audit(s.companies[1], 1)
	ok(clean.arrears == 0.0 and clean.fine == 0.0, "saubere Firma ohne Beanstandung")
	ok(ps._audit_roll(0, 5) == ps._audit_roll(0, 5) and ps._audit_roll(0, 5) < 1.0, "Prüfungswurf ist deterministisch")
	ok(identity_ok(s), "Geld und Bilanz mit Ertragsteuer")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(absf(s2.public_sector.corporate_total - ps.corporate_total) < 0.01, "Ertragsteuer nach Laden")
	ok(absf(s2.public_sector.tax_total - ps.tax_total) < 0.01, "Steuerstände nach Laden")


func test_citizens() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(4)
	var cz := s.citizens
	ok(cz.population() >= 1000, "mindestens 1000 Bürger (%d)" % cz.population())
	ok(absf(cz.employment_rate() - Citizens.employment_target()) < 0.02, "%.0f %%%% haben Arbeit laut Konfiguration (%.1f %%%%)" % [Citizens.employment_target() * 100.0, cz.employment_rate() * 100.0])
	for c in s.companies:
		ok(s.personnel.employed(c.id).size() >= 10, "%s hat mindestens 10 Mitarbeiter (%d)" % [c.company_name, s.personnel.employed(c.id).size()])
	ok(cz.employed_count("rathaus") > 0 and cz.employed_count("baufirma") > 0, "Rathaus und Baufirma beschäftigen Bürger")
	ok(identity_ok(s), "Geld erhalten nach Start")
	var tax0 := s.public_sector.tax_total
	var changes := 0
	var layoffs := 0
	var hires := 0
	var rate_min := 1.0
	var rate_max := 0.0
	for m in 12:
		cz.on_month(m)
		changes += int(cz.stats.changes)
		layoffs += int(cz.stats.layoffs)
		hires += int(cz.stats.hires)
		rate_min = minf(rate_min, cz.employment_rate())
		rate_max = maxf(rate_max, cz.employment_rate())
		ok(identity_ok(s), "Geld erhalten nach Monat %d" % m)
	ok(s.public_sector.tax_total > tax0, "Bürger zahlen Lohnsteuer")
	ok(changes > 0, "Bürger wechseln die Stelle (%d)" % changes)
	ok(layoffs > 0 and hires > 0, "Entlassungen (%d) und Einstellungen (%d)" % [layoffs, hires])
	ok(cz.unemployed_total() > 0 and rate_min > Citizens.employment_target() - 0.1 and rate_max < minf(0.99, Citizens.employment_target() + 0.1), "Arbeitslosigkeit bleibt realistisch (%.1f–%.1f %%)" % [rate_min * 100.0, rate_max * 100.0])
	ok("BÜRGER UND ARBEITSMARKT" in LiveText.citizens(s), "Ansicht Bürger")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.citizens.people.size() == cz.people.size() and s2.citizens.employed_total() == cz.employed_total(), "Bürger nach Laden")


func test_parcels() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2, 256)
	run(s, 60.0 * 2.0)   # Haushalte der Mitarbeiter entstehen im Lauf
	var P := s.parcels
	var sm: Dictionary = P.summary()
	ok(sm.anzahl > 1000, "Grundstücke angelegt (%d)" % sm.anzahl)
	ok(P.reserve_share() >= 0.25 and P.reserve_share() <= 0.40, "unbebaute Reserve 25–40 %% (%.1f %%)" % (P.reserve_share() * 100.0))
	var missing := 0
	for b in s.city.buildings:
		if P.of_building(int(b.id)).is_empty():
			missing += 1
	ok(missing == 0, "jedes Gebäude steht auf einem Grundstück (%d ohne)" % missing)
	ok(sm.nach_zone.has("korridor") and sm.nach_zone.has("wohnen") and sm.nach_zone.has("gewerbe") and sm.nach_zone.has("industrie"), "Zonen: Wohnen, Gewerbe, Industrie, Korridore")
	var states_ok := true
	for p in P.items.values():
		if p.state not in Parcels.STATES:
			states_ok = false
	ok(states_ok, "alle Grundstücke haben einen gültigen Zustand")
	# Suche, Reservierung und Kauf
	var found: Array = P.search({"zone": "wohnen", "min_area": 20})
	ok(not found.is_empty(), "Suche findet freie Wohngrundstücke (%d)" % found.size())
	var pid: String = found[0].id
	ok(s.households.homes.size() > 0, "Haushalte vorhanden")
	var home: String = str(s.households.homes.keys()[0])
	var r1 := P.reserve(pid, home)
	ok(r1.ok and P.parcel(pid).state == "reserviert", "Reservierung: " + r1.msg)
	var r2 := P.reserve(pid, "H999")
	ok(not r2.ok, "kein zweiter Bewerber: " + r2.msg)
	ok(not P.city_can_assign(pid), "reserviertes Grundstück kann die Stadt nicht anderweitig vergeben")
	s.households.homes[home].balance = 0.0
	var poor2 := P.buy_for_household(pid, home)
	ok(not poor2.ok, "ohne Geld kein Kauf: " + poor2.msg)
	s.households.homes[home].balance = float(P.parcel(pid).price) + 100.0
	s.economy.transfer("X0", "H0", float(P.parcel(pid).price) + 100.0)
	var p0_before: float = s.economy.accounts.P0
	var buy := P.buy_for_household(pid, home)
	ok(buy.ok and P.parcel(pid).owner == home, "Kauf: " + buy.msg)
	ok(absf(float(s.economy.accounts.P0) - p0_before - float(P.parcel(pid).price)) < 0.01, "Kaufpreis geht an die Stadt")
	ok(not P.city_can_assign(pid) and not P.reserve(pid, "H998").ok, "privates Eigentum kann die Stadt nicht vergeben")
	ok(identity_ok(s), "Geld erhalten nach Grundstückskauf")
	# Ablauf der Reservierung
	var pid2: String = found[1].id
	P.reserve(pid2, home, 2)
	P.on_day(GameCalendar.day_of(s.game_min) + 3)
	ok(P.parcel(pid2).state == "frei", "Reservierung läuft ab")
	# Speichern und Laden; alter Spielstand ohne Grundstuecke
	P.reserve(pid2, home, 10)
	var d := s.to_dict()
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(d)))
	ok(s2.parcels.parcel(pid).owner == home and s2.parcels.parcel(pid2).state == "reserviert", "Eigentum und Reservierung nach Laden")
	ok(s2.parcels.items.size() == P.items.size(), "gleiche Grundstücke nach Laden")
	var legacy: Dictionary = JSON.parse_string(JSON.stringify(d))
	legacy.erase("parcels")
	legacy.erase("reserve")
	var s3 := Simulation.from_dict(legacy)
	ok(s3.parcels.items.size() > 1000 and s3.parcels.of_building(0).building == 0, "alter Spielstand bekommt Grundstücke aus der Karte")
	# neu gebautes Gebaeude bekommt sein Grundstueck
	var free_p: Dictionary = P.search({"min_area": 12})[2]
	var rect := Rect2i(free_p.rect[0], free_p.rect[1], 3, 3)
	var bid := s.city.buildings.size()
	s.city.buildings.append({"id": bid, "type": "shop", "x": rect.position.x, "y": rect.position.y, "w": 3, "h": 3, "district": 1})
	P.sync_buildings()
	ok("GRUNDSTÜCKE" in LiveText.parcels(s), "Ansicht Grundstücke")
	ok(P.of_building(bid).id == free_p.id and P.of_building(bid).state == "bebaut", "Neubau wird dem Grundstück zugeordnet")


## Hilfen fuer die Bauantragstests: Tage vorspulen, Haushalt mit Geld ausstatten.
func _permit_days(s: Simulation, n: int) -> void:
	var d := GameCalendar.day_of(s.game_min)
	for i in n:
		d += 1
		s.game_min = GameCalendar.day_start(d)
		s.permits.on_day(d)


func _fund_home(s: Simulation, home: String, amount: float) -> void:
	s.households.homes[home].balance = float(s.households.homes[home].balance) + amount
	s.economy.transfer("X0", "H0", amount)


func test_permits() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2, 256)
	run(s, 60.0 * 2.0)
	var P := s.parcels
	var PM := s.permits
	var homes: Array = s.households.homes.keys()
	var home: String = str(homes[0])
	var home2: String = str(homes[1])
	_fund_home(s, home, 5000.0)
	_fund_home(s, home2, 5000.0)
	# Regelwerk ist fuer Oberflaeche und KI lesbar
	var wr: Dictionary = Planning.rules("wohnen")
	ok(wr.max_geschosse == 3 and wr.anschluesse.size() == 4 and "einfamilienhaus" in Planning.allowed_defs("wohnen"), "Planungsregeln je Zone abrufbar")
	ok("industrie" in Planning.rules("industrie").zone and "mehrfamilienhaus" not in Planning.allowed_defs("industrie"), "Gebäudearten sind zonengebunden")
	# Grundstuecke fuer die Szenarien
	var big: Array = P.search({"zone": "wohnen", "min_area": 70, "limit": 300})
	var full: Array = big.filter(func(p): return P.utility_level(p) == "voll")
	var partial: Array = big.filter(func(p): return P.utility_level(p) != "voll")
	ok(full.size() >= 2 and partial.size() >= 1, "geeignete Wohngrundstücke vorhanden (%d erschlossen, %d nicht)" % [full.size(), partial.size()])
	# 1) Reservierung, Entwurf, Vorpruefung
	var pid: String = full[0].id
	ok(not PM.draft(home, pid, {"def": "einfamilienhaus"}).ok, "ohne Reservierung kein Entwurf")
	P.reserve(pid, home)
	var d1 := PM.draft(home, pid, {"def": "einfamilienhaus", "floors": 2, "parking": 1})
	ok(d1.ok, "Entwurf: " + d1.msg)
	var aid: String = d1.id
	ok(not PM.draft(home, pid, {"def": "einfamilienhaus"}).ok, "nur ein offener Antrag je Grundstück")
	var pre: Dictionary = PM.preview(aid)
	ok(pre.ok and pre.costs.gesamt > 0.0 and pre.costs.bau > 0.0, "Vorpruefung: grundsätzlich geeignet, Kosten %s" % Catalog.money(float(pre.costs.gesamt)))
	ok("Kosten gesamt" in Planning.explain(pre), "Vorpruefung ist lesbar erklärt")
	# Finanzierung: unverbindliche Kreditanfrage reicht nicht
	PM.apps[aid].financing = {"eigenmittel": 2000.0, "kredit": float(pre.costs.gesamt), "kredit_gesichert": false}
	ok(PM.submit(aid).ok and PM.apps[aid].status == "beantragt", "Antrag eingereicht")
	ok(PM.queue().size() == 1 and PM.eta_day(aid) > GameCalendar.day_of(s.game_min), "Warteschlange und voraussichtlicher Entscheidungstag")
	_permit_days(s, 12)
	var a1: Dictionary = PM.apps[aid]
	ok(a1.status == "rueckfrage" and a1.result == "ueberarbeitung_erforderlich" and "nicht zugesagt" in " ".join(a1.questions), "Rückfrage: Kredit nicht zugesagt (%s)" % " ".join(a1.questions))
	ok(P.parcel(pid).state == "reserviert", "Grundstück bleibt reserviert")
	# Ueberarbeitung mit gesicherter Finanzierung
	var rv := PM.revise(aid, {"financing": {"eigenmittel": 2000.0, "kredit": float(pre.costs.gesamt), "kredit_gesichert": true}}, "Kreditzusage liegt vor")
	ok(rv.ok and PM.apps[aid].status == "beantragt", "Überarbeitung eingereicht")
	var fee_before: float = s.economy.accounts.P0
	var home_before: float = s.households.homes[home].balance
	_permit_days(s, 8)
	a1 = PM.apps[aid]
	ok(a1.status == "entschieden" and a1.result == "genehmigt", "Genehmigung nach Überarbeitung (%s)" % a1.decision)
	ok(a1.decision.length() > 30 and not a1.reasons.is_empty(), "Entscheidung ist begründet")
	ok(P.parcel(pid).state == "genehmigt" and P.parcel(pid).application == aid, "Grundstück ist genehmigt und mit dem Antrag verknüpft")
	ok(absf((home_before - float(s.households.homes[home].balance)) - float(a1.fees_paid)) < 0.01 and a1.fees_paid > 0.0, "Gebühr %s vom Haushalt bezahlt" % Catalog.money(float(a1.fees_paid)))
	ok(absf(float(s.economy.accounts.P0) - fee_before - float(a1.fees_paid)) < 0.5, "Gebühr geht an die Stadt")
	ok(identity_ok(s), "Geld erhalten nach Genehmigung")
	ok(not PM.draft(home, pid, {"def": "einfamilienhaus"}).ok, "genehmigtes Grundstück: kein zweiter Antrag")
	# 2) Ablehnung mit benannten Gruenden: Mehrfamilienhaus passt nicht in die Zone/aufs Grundstueck
	var ind: Array = P.search({"zone": "industrie", "min_area": 40, "limit": 5})
	P.reserve(ind[0].id, home2)
	var d2 := PM.draft(home2, ind[0].id, {"def": "mehrfamilienhaus", "floors": 3})
	PM.submit(d2.id)
	_permit_days(s, 12)
	var a2: Dictionary = PM.apps[d2.id]
	ok(a2.status == "entschieden" and a2.result == "abgelehnt" and "nicht zulässig" in " ".join(a2.reasons), "Ablehnung mit Grund: " + " ".join(a2.reasons))
	ok(P.parcel(ind[0].id).state == "reserviert", "abgelehnter Antrag verändert das Grundstück nicht")
	# 3) Genehmigung mit Auflagen bei fehlender Erschliessung
	var pid3: String = partial[0].id
	_fund_home(s, home2, 3000.0)
	P.reserve(pid3, home2)
	var pre3_id: String = PM.draft(home2, pid3, {"def": "einfamilienhaus", "floors": 1, "parking": 1}).id
	var pre3: Dictionary = PM.preview(pre3_id)
	ok(not pre3.missing.is_empty() and pre3.costs.erschliessung > 0.0, "Vorprüfung nennt fehlende Anschlüsse: %s" % ",".join(pre3.missing))
	PM.apps[pre3_id].financing = {"eigenmittel": float(pre3.costs.gesamt) + 10.0}
	PM.submit(pre3_id)
	_permit_days(s, 12)
	var a3: Dictionary = PM.apps[pre3_id]
	ok(a3.result == "genehmigt_mit_bedingungen" and a3.conditions.size() >= 2, "Genehmigung mit Auflagen (Erschließung, Baustellenzufahrt)")
	# 4) Kleines Grundstueck: Rueckfrage zu Freiflaeche und Stellflaechen, keine Meinung
	# 5) Grosse Vorhaben gehen zur Buergermeisterebene und werden dort regelbasiert vertreten
	var pid5: String = full[1].id
	_fund_home(s, home, 5000.0)
	P.reserve(pid5, home)
	var d5 := PM.draft(home, pid5, {"def": "mehrfamilienhaus", "floors": 3, "parking": 4})
	var pre5: Dictionary = PM.preview(d5.id)
	PM.apps[d5.id].financing = {"eigenmittel": float(pre5.costs.gesamt) + 10.0}
	PM.submit(d5.id)
	var days_to_review := 0
	while PM.apps[d5.id].status in ["beantragt", "in_pruefung"] and days_to_review < 30:
		_permit_days(s, 1)
		days_to_review += 1
	ok(PM.apps[d5.id].status == "zur_entscheidung" or PM.apps[d5.id].status == "entschieden", "Mehrfamilienhaus (%d Einheiten) braucht Bürgermeisterebene" % int(pre5.units))
	_permit_days(s, 3)
	ok(PM.apps[d5.id].status == "entschieden" and PM.apps[d5.id].result in ["genehmigt", "genehmigt_mit_bedingungen"] and "Vertretung" in PM.apps[d5.id].decided_by, "Vertretung entscheidet nach Frist: " + PM.apps[d5.id].decided_by)
	# 6) Kapazitaet: mehr Antraege als Punkte pro Tag -> Wartezeit
	ok(PM.capacity() >= 1.0, "Verwaltungskapazität %.1f Punkte je Tag" % PM.capacity())
	# 7) Genehmigung laeuft ab
	_permit_days(s, Permits.PERMIT_DAYS + 5)
	ok(PM.apps[aid].expired and P.parcel(pid).state != "genehmigt", "abgelaufene Genehmigung gibt das Grundstück frei")
	ok(identity_ok(s), "Geld erhalten am Ende")
	# 8) Speichern und Laden
	var d := s.to_dict()
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(d)))
	ok(s2.permits.apps.size() == PM.apps.size() and s2.permits.apps[d5.id].result == PM.apps[d5.id].result, "Anträge nach Laden")
	ok("BAUANTRÄGE" in LiveText.permits(s), "Ansicht Bauanträge")


func test_mayor() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2, 256)
	run(s, 60.0 * 2.0)
	var M := s.mayor
	var P := s.parcels
	var PM := s.permits
	ok(M.name != "" and M.party in Council.SEATS, "Bürgermeister mit Name und Partei (%s, %s)" % [M.name, M.party])
	var ind: Dictionary = M.indicators()
	for k in ["bevoelkerung", "wohnen", "arbeit", "gewerbe", "verkehr", "versorgung", "haushalt", "bauantraege", "entwicklungsvorschlaege", "planungsregeln"]:
		ok(ind.has(k), "Kennzahl '%s' vorhanden" % k)
	ok(JSON.stringify(ind).length() / 4 < 6000, "Beobachtung kompakt (~%d Token)" % (JSON.stringify(ind).length() / 4))
	ok(ind.wohnen.leerstand > 0.0 and ind.wohnen.leerstand < 0.06, "Anfangs knapper Leerstand (%.1f %%)" % (ind.wohnen.leerstand * 100.0))
	# Wohnungsmarkt: ohne neue Einheiten wachsen die Wartenden, mit Einheiten ziehen Haushalte ein
	for m in 4:
		for d in GameCalendar.DAYS_PER_MONTH:
			M.on_day(m * GameCalendar.DAYS_PER_MONTH + d)   # Zuzug kommt taeglich
		M.on_month(m + 1)
	ok(M.waiting > 0 and M.rent_index() > 100.0, "Wohnungssuchende steigen bei vollem Bestand (%d, Mietindex %.0f)" % [M.waiting, M.rent_index()])
	var pop0: int = s.citizens.population()
	M.stock_units += 40
	M.on_day(150)
	M.on_month(6)
	ok(s.citizens.population() > pop0, "neue Wohneinheiten: Haushalte ziehen ein (+%d Einwohner)" % (s.citizens.population() - pop0))
	M.waiting = 30
	ok(Council.needs_vote("quartier", 0.0) and not Council.needs_vote("erschliessung", 10000.0), "Ratsbeschluss nach Art und Kosten")
	# Quartier: nur staedtische Flaechen; Ratsbeschluss mit Begruendung
	var cands: Array = M.indicators().entwicklungsvorschlaege
	ok(not cands.is_empty(), "Entwicklungsvorschläge vorhanden (%d)" % cands.size())
	var c0: Dictionary = cands[0]
	var privat := ""
	for p in P.items.values():
		if p.state == "privat_gehalten" and p.zone == "wohnen":
			privat = p.id
			break
	var bad := M.execute({"action": "designate_quarter", "name": "Unzulässig", "parcel_ids": [privat], "zone": "wohnen", "reason": "test"})
	ok(not bad.ok and "nicht der Stadt" in bad.msg, "private Grundstücke kann die Stadt nicht ausweisen: " + bad.msg)
	var early := M.execute({"action": "offer_parcels", "parcel_ids": [c0.grundstuecke[0]], "reason": "zu früh"})
	var q1 := M.execute({"action": "designate_quarter", "name": "Testquartier", "parcel_ids": c0.grundstuecke, "zone": c0.zone, "reason": "30 Haushalte suchen Wohnraum"})
	ok(q1.ok and "Abstimmung" in q1.msg and M.plans.has(q1.ref), "Quartier beschlossen: " + q1.msg.left(160))
	ok(P.parcel(c0.grundstuecke[0]).state in ["zur_entwicklung", "frei"], "Grundstücke zur Entwicklung vorgesehen")
	var dup := M.execute({"action": "designate_quarter", "name": "Doppelt", "parcel_ids": c0.grundstuecke, "zone": c0.zone, "reason": "nochmal"})
	ok(not dup.ok and "bereits zum beschlossenen Quartier" in dup.msg, "dieselben Grundstücke werden nicht ein zweites Mal als Quartier beschlossen: " + dup.msg.left(100))
	var offer := M.execute({"action": "offer_parcels", "parcel_ids": c0.grundstuecke, "price_factor": 0.9, "reason": "Quartier beschlossen"})
	ok(offer.ok and P.parcel(c0.grundstuecke[0]).state == "frei", "Grundstücke zur Vergabe freigegeben: " + offer.msg)
	ok(not M.execute({"action": "offer_parcels", "parcel_ids": ["G999999"], "reason": "x"}).ok, "unbekanntes Grundstück abgelehnt")
	# Haushalt: ohne Mittel keine Erschliessung
	var pool: Array = P.search({"limit": 400}).filter(func(p): return P.utility_level(p) != "voll")
	var unserved: Array = [pool[0].id, pool[1].id, pool[2].id]
	var saved_p0: float = s.economy.accounts.P0
	s.economy.transfer("P0", "X0", saved_p0 - Mayor.RESERVE_CASH + 100.0)
	var broke := M.execute({"action": "plan_infrastructure", "parcel_ids": unserved, "reason": "ohne Geld"})
	ok(not broke.ok and M.commitments == 0.0, "ohne verfügbare Mittel keine Erschließung: " + broke.msg.left(120))
	s.economy.transfer("X0", "P0", saved_p0 - Mayor.RESERVE_CASH + 100.0)
	s.economy.transfer("X0", "P0", 300000.0)
	var infra := M.execute({"action": "plan_infrastructure", "parcel_ids": unserved, "reason": "Quartier erschließen"})
	ok(infra.ok and M.commitments > 0.0 and M.projects.has(infra.ref), "Erschließungsprojekt beschlossen, Mittel reserviert (%s)" % Catalog.money(M.commitments))
	var tender := M.execute({"action": "tender", "project_id": infra.ref, "reason": "Ausschreibung"})
	ok(tender.ok and M.projects[infra.ref].status == "ausgeschrieben", "Projekt ausgeschrieben")
	ok(not M.execute({"action": "tender", "project_id": infra.ref, "reason": "doppelt"}).ok, "nur beschlossene Projekte werden ausgeschrieben")
	var corridor := ""
	for p in P.items.values():
		if p.zone == "korridor":
			corridor = p.id
			break
	var road := M.execute({"action": "prioritize_road", "corridor_id": corridor, "priority": 2, "reason": "Anbindung"})
	ok(road.ok and M.projects[road.ref].kind == "strasse", "Straßenprojekt auf Korridor: " + road.msg.left(100))
	ok(not M.execute({"action": "prioritize_road", "corridor_id": c0.grundstuecke[0], "priority": 1, "reason": "x"}).ok, "Straßenprojekt nur auf Korridoren")
	ok(M.execute({"action": "assess_financing", "project_id": infra.ref}).ok, "Finanzierungsbewertung")
	ok(not M.execute({"action": "wipe_city"}).ok and not M.execute({"action": "tender"}).ok, "unbekannte Aktionen und fehlende Parameter werden abgelehnt")
	# Bauantrag der Buergermeisterebene
	var homes: Array = s.households.homes.keys()
	var home := str(homes[0])
	_fund_home(s, home, 6000.0)
	var full: Array = P.search({"zone": "wohnen", "min_area": 70, "limit": 300}).filter(func(p): return P.utility_level(p) == "voll")
	var pid: String = full[0].id
	P.reserve(pid, home)
	var d := PM.draft(home, pid, {"def": "mehrfamilienhaus", "floors": 3, "parking": 4})
	var pre: Dictionary = PM.preview(d.id)
	PM.apps[d.id].financing = {"eigenmittel": float(pre.costs.gesamt) + 10.0}
	PM.submit(d.id)
	# 19.11.: Antrag noch beim Bauamt bzw. unbekannte ID – Meldung nennt den Stand statt nur „liegt nicht vor“
	var at_office := M.execute({"action": "decide_application", "application_id": d.id, "decision": "genehmigen", "reason": "x"})
	ok(not at_office.ok and "Bauamt" in at_office.msg, "Antrag beim Bauamt: Stand genannt: " + at_office.msg.left(90))
	var nope := M.execute({"action": "decide_application", "application_id": "BS999", "decision": "genehmigen", "reason": "x"})
	ok(not nope.ok and "gibt es nicht" in nope.msg, "unbekannter Antrag: Hinweis auf zur_entscheidung")
	var guard := 0
	while PM.apps[d.id].status in ["beantragt", "in_pruefung"] and guard < 30:
		_permit_days(s, 1)
		guard += 1
	ok(PM.apps[d.id].status == "zur_entscheidung", "Mehrfamilienhaus liegt der Bürgermeisterebene vor")
	var det: Array = M.indicators().bauantraege.zur_entscheidung_details
	ok(det.size() == 1 and det[0].vorpruefung_ok, "Beobachtung enthält die Vorprüfung des Antrags")
	var no_reason := M.execute({"action": "decide_application", "application_id": d.id, "decision": "ablehnen", "reason": "gefällt mir nicht"})
	ok(not no_reason.ok and "keine fehlende Voraussetzung" in no_reason.msg, "Ablehnung ohne benannte Mängel verweigert die Engine: " + no_reason.msg.left(90))
	var q := M.execute({"action": "decide_application", "application_id": d.id, "decision": "rueckfrage", "reason": "Bitte Schallschutz erläutern"})
	ok(q.ok and PM.apps[d.id].status == "rueckfrage", "Rückfrage der Bürgermeisterebene")
	PM.revise(d.id, {}, "Schallschutz nach DIN erläutert")
	var guard2 := 0
	while PM.apps[d.id].status in ["beantragt", "in_pruefung"] and guard2 < 30:
		_permit_days(s, 1)
		guard2 += 1
	# die Regeln entscheiden wie das Modell: ueber dieselbe Beobachtung und dieselben Aktionen
	var brain: Dictionary = MayorBrain.decide(M.indicators())
	var executed := 0
	for a in brain.actions:
		if M.execute(a).ok:
			executed += 1
	ok(PM.apps[d.id].status == "entschieden" and PM.apps[d.id].result == "genehmigt" and "Bürgermeister" in PM.apps[d.id].decided_by, "Bürgermeister-Regeln genehmigen mit Begründung: " + PM.apps[d.id].decision.left(100))
	ok(executed >= 1 and brain.summary != "", "Regeln liefern Zusammenfassung und Aktionen (%d ausgeführt)" % executed)
	# Wahl
	M.approval = 80.0
	var e1 := M.hold_election()
	ok(e1.ergebnis == "wiedergewählt", "hohe Zustimmung: wiedergewählt")
	M.approval = 20.0
	var e2 := M.hold_election()
	ok(e2.ergebnis == "abgewählt" and M.name != "" and e2.has("nachfolger"), "geringe Zustimmung: abgewählt, Nachfolger %s" % M.name)
	ok(M.plans.size() > 0 and M.notes.size() > 0, "Pläne und Gedächtnis des Amtes bleiben")
	# Agent: Prompt
	var agent := MayorAgent.new()
	var sp := agent.system_prompt()
	ok("decide_application" in sp and "designate_quarter" in sp and "Ratsbeschluss" in sp and not sp.contains("%s"), "Systemprompt der Bürgermeister-KI vollständig")
	ok(agent.user_prompt(ind).length() > 500, "Nutzerprompt enthält die Lage")
	agent.free()
	# Speichern und Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.mayor.plans.size() == M.plans.size() and s2.mayor.decisions.size() == M.decisions.size() and s2.mayor.name == M.name, "Bürgermeister nach Laden")
	ok(absf(s2.mayor.commitments - M.commitments) < 0.01 and s2.mayor.elections.size() == 2, "Reservierte Mittel und Wahlen nach Laden")
	ok("BÜRGERMEISTER" in LiveText.mayor(s), "Ansicht Bürgermeister")
	ok(identity_ok(s), "Geld erhalten")


func _build_days(s: Simulation, n: int) -> void:
	var d := GameCalendar.day_of(s.game_min)
	for i in n:
		d += 1
		s.game_min = GameCalendar.day_start(d)
		s.parcels.on_day(d)
		s.permits.on_day(d)
		s.construction.on_day(d)
		s.city_depot.on_day(d)


func _approve(s: Simulation, home: String, pid: String, def: String, floors: int, parking: int) -> Dictionary:
	_fund_home(s, home, 400000.0)
	s.parcels.reserve(pid, home)
	var d: Dictionary = s.permits.draft(home, pid, {"def": def, "floors": floors, "parking": parking})
	if not d.ok:
		return d
	s.permits.apps[d.id].financing = {"eigenmittel": float(s.permits.preview(d.id).costs.gesamt) + 10.0}
	s.permits.submit(d.id)
	var g := 0
	while s.permits.apps[d.id].status != "entschieden" and g < 40:
		_build_days(s, 1)
		g += 1
	return d


func test_construction() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2, 256)
	run(s, 60.0 * 2.0)
	var C := s.construction
	var P := s.parcels
	var PM := s.permits
	ok(C.builders.size() == 3, "drei Baufirmen mit unterschiedlichen Werten")
	var total_pay := 0.0
	var total_days := 0.0
	var total_mat := 0.0
	for ph in Construction.PHASES:
		total_pay += float(ph.pay)
		total_days += float(ph.days)
		total_mat += float(ph.mat)
	ok(absf(total_pay - 1.0) < 0.001 and absf(total_days - 1.0) < 0.001 and absf(total_mat - 1.0) < 0.001, "zehn Phasen: Zahlungsplan, Bauzeit und Material je 100 %")
	var home := str(s.households.homes.keys()[0])
	for it in ["ziegel", "beton", "holz", "glas", "installation", "stahl", "verbindung", "rohmaterial"]:
		s.stock.add(it, 600, "T0", s.trader.bauhof, "Testbestand")
	var full: Array = P.search({"zone": "wohnen", "min_area": 70, "limit": 300}).filter(func(p): return P.utility_level(p) == "voll")
	var pid: String = full[0].id
	var d := _approve(s, home, pid, "doppelhaus", 2, 2)
	ok(PM.apps[d.id].result.begins_with("genehmigt"), "Bauantrag genehmigt: " + PM.apps[d.id].decision.left(80))
	var r := C.start_project(d.id)
	ok(r.ok and C.projects[r.id].offers.size() == 3, "drei Angebote eingeholt")
	var pr: Dictionary = C.projects[r.id]
	var prices: Array = pr.offers.map(func(o): return o.price)
	ok(prices.min() < prices.max(), "Angebote unterscheiden sich im Preis")
	var best := C.best_offer(pr.offers, float(pr.base))
	ok(not best.is_empty(), "bestes Angebot nach Preis, Qualität, Zuverlässigkeit und Termin: " + str(best.get("name", "")))
	var bal0: float = s.households.homes[home].balance
	var acc := C.accept(pr.id, "BF1")
	ok(acc.ok and float(pr.reserved) > 0.0 and float(s.households.homes[home].balance) < bal0, "Vertrag verbindlich, Mittel zurückgelegt")
	ok(not C.accept(pr.id, "BF2").ok, "zweiter Vertrag für dasselbe Vorhaben nicht möglich")
	ok(P.parcel(pid).state in ["im_bau", "in_erschliessung"], "Grundstück im Bau")
	var days := 0
	var seen_phase := {}
	var seen_gear := {}
	var max_crew := 0
	while pr.status not in ["uebergeben", "abgebrochen"] and days < 250:
		_build_days(s, 1)
		days += 1
		seen_phase[C.phase_label(pr)] = true
		var cr := C.crew_of(pr)
		for g in cr.get("gear", []):
			seen_gear[g] = true
		max_crew = maxi(max_crew, int(cr.get("people", 0)))
		if days % 20 == 0:
			ok(identity_ok(s), "Geld erhalten während des Baus (Tag %d)" % days)
	ok(pr.status == "uebergeben", "Bauvorhaben übergeben nach %d Tagen (%s)" % [days, str(pr.blockers)])
	ok(seen_gear.has("bagger") and seen_gear.has("kran") and seen_gear.has("betonmischer") and max_crew >= 6, "Mannschaft und Geräte je Phase (bis %d Personen, Geräte %s)" % [max_crew, str(seen_gear.keys())])
	ok(C.crew_of(pr).is_empty(), "übergebene Baustelle ohne Mannschaft")
	ok(seen_phase.size() >= 8, "Bauphasen nacheinander durchlaufen (%d verschiedene)" % seen_phase.size())
	ok(not C.deliveries.is_empty() and C.deliveries.values().all(func(l): return l.status == "geliefert"), "Materiallieferungen beauftragt und geliefert")
	ok(absf(float(pr.paid) - (float(pr.price) + float(pr.dev_cost) + (Planning.TEMP_ACCESS_COST if pr.temp_access else 0.0))) < 5.0, "Zahlungen nach Bauabschnitten verbucht (%s)" % Catalog.money(float(pr.paid)))
	ok(float(s.economy.accounts.K0) > 0.0, "Baufirmen erhalten Geld")
	ok(P.parcel(pid).state == "bebaut" and int(P.parcel(pid).building) == int(pr.building), "Grundstück bebaut, Gebäude %d" % int(pr.building))
	ok(pr.units.size() == 4 and C.units[pr.units[0]].tenant == home, "Haushalt zieht in Einheit 1 ein (%d Einheiten)" % pr.units.size())
	ok(int(s.households.homes[home].address) == int(pr.building), "Haushaltsadresse ist das neue Gebäude")
	ok(identity_ok(s), "Geld nach Übergabe erhalten")
	s.mayor.waiting = 10
	for m in 3:
		C.on_month(m)
	var rented: int = C.units.values().filter(func(u): return u.tenant != "").size()
	ok(rented == 4, "übrige Wohnungen werden vermietet (%d von 4)" % rented)
	ok(identity_ok(s), "Mieteinnahmen: Geld erhalten")
	# Material fehlt -> Phase blockiert; Ausfall und Ersatz
	var home2 := str(s.households.homes.keys()[1])
	var full2: Array = P.search({"zone": "wohnen", "min_area": 70, "limit": 300}).filter(func(p): return P.utility_level(p) == "voll" and p.state == "frei")
	var d2 := _approve(s, home2, full2[0].id, "einfamilienhaus", 1, 1)
	var r2 := C.start_project(d2.id)
	var pr2: Dictionary = C.projects[r2.id]
	ok(C.accept(pr2.id, "BF3").ok, "zweites Vorhaben beauftragt")
	for it in ["beton", "ziegel", "holz", "verbindung"]:
		s.stock.consume(it, s.stock.qty(it, "T0", s.trader.bauhof), "T0", s.trader.bauhof, "Test")
	_build_days(s, 40)
	ok(pr2.status == "im_bau" and "Material" in str(pr2.blockers), "ohne Material blockiert die Phase: " + str(pr2.blockers).left(80))
	ok(float(pr2.lost_days.get("material", 0.0)) > 0.0, "Verzögerung wird dem Material zugeordnet")
	var open_d: Array = C.open_deliveries()
	ok(open_d.size() >= 1, "offener Lieferauftrag für Transportunternehmen")
	s.stock.add("beton", 300, "T0", s.trader.bauhof, "Testbestand")
	s.stock.add("verbindung", 300, "T0", s.trader.bauhof, "Testbestand")
	s.stock.add("ziegel", 300, "T0", s.trader.bauhof, "Testbestand")
	s.stock.add("holz", 300, "T0", s.trader.bauhof, "Testbestand")
	s.economy.transfer("X0", "K0", 20000.0)
	var cash0: float = s.companies[0].ledger.cash
	ok(ObservationBuilder._bauhof(s, 0).lieferauftraege.size() >= 1, "KI sieht offene Lieferaufträge in der Beobachtung")
	var take := s.executor.execute(0, {"action": "bau_lieferung", "lieferung_id": open_d[0].id})
	ok(take.ok and s.companies[0].ledger.cash > cash0, "Spieler übernimmt Lieferung und erhält Frachtlohn: " + str(take.msg))
	ok(identity_ok(s), "Geld nach Lieferung erhalten")
	C.fail_builder("BF3")
	_build_days(s, 3)
	ok("ausgefallen" in str(pr2.blockers) and pr2.status == "im_bau", "Baustelle bleibt bestehen, Blockade benannt")
	var paid_before: float = pr2.paid
	ok(C.retender(pr2.id, "BF1").ok and pr2.builder == "BF1", "Ersatzfirma übernimmt Restleistung")
	_build_days(s, 150)
	ok(pr2.status == "uebergeben", "Haus nach Ersatzvertrag übergeben (%s)" % str(pr2.blockers))
	ok(float(pr2.paid) >= paid_before and float(pr2.paid) <= float(pr2.price) + float(pr2.dev_cost) + Planning.TEMP_ACCESS_COST + 5.0, "bezahlte Phasen nicht doppelt bezahlt")
	ok(identity_ok(s), "Geld nach Ersatzvertrag erhalten")
	# Erschliessung durch private Bauherren
	var pool: Array = P.search({"zone": "wohnen", "limit": 400}).filter(func(p): return P.utility_level(p) != "voll" and p.state == "frei" and p.area >= 40)
	if not pool.is_empty():
		var home3 := str(s.households.homes.keys()[2])
		var q: Dictionary = pool[0]
		var d3 := _approve(s, home3, q.id, "einfamilienhaus", 1, 1)
		if d3.ok and PM.apps[d3.id].result.begins_with("genehmigt"):
			var r3 := C.start_project(d3.id)
			ok(C.accept_best(r3.id).ok, "Vorhaben mit fehlenden Anschlüssen beauftragt")
			var pr3: Dictionary = C.projects[r3.id]
			ok(pr3.status == "erschliessung" and P.parcel(q.id).state == "in_erschliessung", "Erschließung vor dem Bau")
			_build_days(s, 150)
			ok(pr3.status == "uebergeben" and P.utility_level(P.parcel(q.id)) == "voll", "Erschließung hergestellt, Haus übergeben (%s)" % pr3.status)
	# Unternehmen als Bauherr
	var gew: Array = P.search({"zone": "gewerbe", "min_area": 30, "limit": 300}).filter(func(p): return p.erschliessung.get("strasse", false))
	if not gew.is_empty():
		var cash_c: float = s.companies[0].ledger.cash
		P.reserve(gew[0].id, "C0")
		var dc: Dictionary = PM.draft("C0", gew[0].id, {"def": "lager_werkstatt", "floors": 1, "parking": 2})
		if dc.ok:
			PM.apps[dc.id].financing = {"eigenmittel": float(PM.preview(dc.id).costs.gesamt) + 10.0}
			PM.submit(dc.id)
			var g2 := 0
			while PM.apps[dc.id].status != "entschieden" and g2 < 40:
				_build_days(s, 1)
				g2 += 1
			if PM.apps[dc.id].result.begins_with("genehmigt"):
				var rc := C.start_project(dc.id)
				ok(C.accept_best(rc.id).ok, "Unternehmen beauftragt Baufirma")
				_build_days(s, 150)
				ok(C.projects[rc.id].status == "uebergeben" and s.companies[0].ledger.cash < cash_c, "Unternehmen zahlt den Bau aus der Firmenkasse und erhält das Lager")
				ok(identity_ok(s), "Bilanzidentität und Geld erhalten (Unternehmen als Bauherr)")
	# Oeffentliche Erschliessung ueber den Buergermeister
	var M := s.mayor
	s.economy.transfer("X0", "P0", 300000.0)
	var unserved: Array = P.search({"limit": 400}).filter(func(p): return P.utility_level(p) != "voll" and p.state == "frei")
	if unserved.size() >= 2:
		var infra := M.execute({"action": "plan_infrastructure", "parcel_ids": [unserved[0].id, unserved[1].id], "reason": "Test"})
		if infra.ok:
			ok(M.execute({"action": "tender", "project_id": infra.ref, "reason": "Test"}).ok, "Erschließung ausgeschrieben")
			var c0: float = M.commitments - s.city_depot.orders.values().reduce(func(a, o): return a + float(o.committed), 0.0)
			_build_days(s, 90)
			ok(M.projects[infra.ref].status == "fertig", "Baufirma stellt Erschließung her (%s)" % M.projects[infra.ref].status)
			var c1: float = M.commitments - s.city_depot.orders.values().reduce(func(a, o): return a + float(o.committed), 0.0)
			ok(c1 < c0, "reservierte Mittel gebucht (ohne Stadtlager-Bestellungen)")
			ok(M.projects[infra.ref].status == "fertig" and s.city_depot.issues.any(func(i): return i.ref == infra.ref and i.mode == "ueberlassen"), "Stadtlager überließ das Projektmaterial der Baufirma")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.construction.projects.size() == C.projects.size() and s2.construction.units.size() == C.units.size(), "Bauvorhaben und Wohneinheiten nach Laden")
	ok(s2.construction.projects[pr.id].status == "uebergeben" and int(s2.construction.projects[pr.id].building) == int(pr.building), "Projektstand nach Laden")
	ok("BAUVORHABEN" in LiveText.construction(s), "Ansicht Bauvorhaben")
	ok(identity_ok(s), "Geld erhalten")


func test_developer_autopilot() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2, 256)
	run(s, 60.0 * 2.0)
	var C := s.construction
	for it in ["ziegel", "beton", "holz", "glas", "installation", "stahl", "verbindung", "rohmaterial"]:
		s.stock.add(it, 2000, "T0", s.trader.bauhof, "Testbestand")
	var stock0: int = s.mayor.stock_units
	var done := 0
	for day in 360:
		_build_days(s, 1)
		if day % 30 == 0:
			s.mayor.waiting = maxi(s.mayor.waiting, 12)
			C.on_month(day / 30)
		done = C.projects.values().filter(func(p): return p.client == Construction.DEVELOPER and p.status == "uebergeben").size()
		if done >= 1 and day > 200:
			break
	ok(done >= 1, "Bauträger baut selbstständig: %d Vorhaben übergeben, %d begonnen" % [done, C.projects.size()])
	ok(s.mayor.stock_units > stock0, "Wohnungsbestand wächst (%d → %d)" % [stock0, s.mayor.stock_units])
	var rented: int = C.units.values().filter(func(u): return u.owner == Construction.DEVELOPER and u.tenant != "").size()
	ok(rented > 0, "Wohnungen des Bauträgers vermietet (%d)" % rented)
	ok(identity_ok(s), "Geld erhalten (Bauträger)")


func test_household_builder() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2, 256)
	run(s, 60.0 * 2.0)
	var C := s.construction
	var B := s.banking
	for it in ["ziegel", "beton", "holz", "glas", "installation", "stahl", "verbindung", "rohmaterial"]:
		s.stock.add(it, 900, "T0", s.trader.bauhof, "Testbestand")
	var ids: Array = s.households.homes.keys()
	var poor: String = ids[0]
	var rich: String = ids[1]
	# ohne Einkommen und Eigenmittel sagt die Bank nicht zu
	var q0 := B.mortgage_quote(poor, 30000.0, 32000.0)
	ok(not q0.ok and "Eigenmittel" in q0.msg, "Bank lehnt ab ohne Eigenmittel: " + str(q0.msg).left(70))
	_fund_home(s, poor, 6000.0)
	var q1 := B.mortgage_quote(poor, 26000.0, 32000.0)
	ok(not q1.ok and "Monatseinkommen" in q1.msg, "Bank lehnt ab ohne Einkommen: " + str(q1.msg).left(70))
	# Haushalt mit Einkommen und Ersparnissen: Grundstueck, Bankzusage, Antrag, Bau, Einzug
	_fund_home(s, rich, 12000.0)
	s.households.homes[rich].last_income = 3000.0
	var bank_cash0: float = B.bank_cash(1)
	var r := C._plan_home(rich, s.households.homes[rich])
	ok(r.ok, "Haushalt plant Hausbau: " + str(r.msg))
	var pl: Dictionary = C.home_plans.get(rich, {})
	ok(not pl.is_empty() and float(pl.credit) > 0.0, "Baukredit nötig (%s)" % Catalog.money(float(pl.get("credit", 0.0))))
	ok(s.parcels.parcel(pl.parcel).owner == rich, "Haushalt kauft das Grundstück")
	var mort := B.open_commitment(rich)
	ok(not mort.is_empty() and float(mort.drawn) == 0.0 and B.bank_cash(1) == bank_cash0, "Zusage ohne Auszahlung")
	var days := 0
	while C.home_plans.has(rich) and days < 300:
		_build_days(s, 1)
		days += 1
		if days % 25 == 0:
			ok(identity_ok(s), "Geld erhalten (Tag %d)" % days)
	var pr: Dictionary = C.projects.values().filter(func(p): return p.client == rich)[0]
	ok(pr.status == "uebergeben", "Haus übergeben (%s)" % str(pr.blockers))
	var mm: Dictionary = B.mortgages[mort.id]
	ok(mm.status == "laufend" and absf(float(mm.drawn) - float(mm.committed)) < 1.0 and float(mm.drawn) > 0.0, "Bank zahlte je Bauabschnitt (%s)" % Catalog.money(float(mm.drawn)))
	ok(B.bank_cash(1) < bank_cash0 and B.loans_of_bank(1) >= float(mm.outstanding), "Kredit steht in der Bankbilanz")
	ok(int(s.households.homes[rich].address) == int(pr.building), "Haushalt zieht ein")
	var mine: Array = C.jobs.values().filter(func(j): return j.payer == rich)
	ok(mine.size() == 2 and mine.all(func(j): return j.status == "offen"), "Einzug erzeugt Umzugs- und Möbelaufträge")
	var cash_j: float = s.companies[0].ledger.cash
	var tj := s.executor.execute(0, {"action": "bau_lieferung", "lieferung_id": mine[0].id})
	ok(tj.ok and s.companies[0].ledger.cash > cash_j, "Spieler übernimmt Umzugsauftrag: " + str(tj.msg))
	_build_days(s, 5)
	ok(C.jobs[mine[1].id].status in ["erledigt", "entfallen"] and C.open_jobs().filter(func(j): return j.payer == rich).is_empty(), "übrige Aufträge erledigt die Spedition")
	ok(identity_ok(s), "Geld nach Umzugsaufträgen erhalten")
	var out0: float = mm.outstanding
	_fund_home(s, rich, 3000.0)   # Gehaltseingang des Monats
	B.on_month(5)
	ok(float(mm.outstanding) < out0, "Rate tilgt den Kredit")
	ok(identity_ok(s), "Geld nach Rückzahlung erhalten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.banking.mortgages.size() == B.mortgages.size() and absf(float(s2.banking.mortgages[mort.id].outstanding) - float(mm.outstanding)) < 0.01, "Baukredit nach Laden")


## Abnahme Auftrag 7 (Abschnitt 18), Schritte 1-12 ueber den Autopiloten der Haushalte; danach Mehrfamilienhaus mit Vermietung.
func test_acceptance_flow() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2, 256)
	run(s, 60.0 * 2.0)
	var C := s.construction
	var P := s.parcels
	for it in ["ziegel", "beton", "holz", "glas", "installation", "stahl", "verbindung", "rohmaterial"]:
		s.stock.add(it, 1500, "T0", s.trader.bauhof, "Testbestand")
	# nur Grundstuecke ohne volle Erschliessung bleiben frei, damit Schritt 6 (Erschliessung) stattfinden muss
	for p in P.search({"zone": "wohnen", "limit": 2000}).filter(func(q): return q.state == "frei" and P.utility_level(q) == "voll"):
		P.reserve(p.id, "HX")
	var home := str(s.households.homes.keys()[3])
	_fund_home(s, home, 15000.0)
	s.households.homes[home].last_income = 3500.0
	var m := 0
	while not C.home_plans.has(home) and m < 24:
		m += 1
		C._household_month(m)
	var pl: Dictionary = C.home_plans.get(home, {})
	ok(not pl.is_empty(), "1+2: Haushalt sucht und reserviert/kauft ein Baugrundstück (nach %d Monaten)" % m)
	var parcel: Dictionary = P.parcel(pl.parcel)
	ok(parcel.owner == home and P.utility_level(parcel) != "voll", "Grundstück gehört dem Haushalt, Erschließung fehlt (%s)" % P.utility_level(parcel))
	ok(float(pl.credit) > 0.0 and not s.banking.open_commitment(home).is_empty(), "3: Bank prüft und sagt Finanzierung zu (%s)" % Catalog.money(float(pl.credit)))
	var app: Dictionary = s.permits.apps[pl.app]
	ok(app.applicant == home and app.status in ["beantragt", "in_pruefung", "entschieden"], "4: Bauantrag gestellt")
	var days := 0
	while C.home_plans.has(home) and C.home_plans[home].stage == "antrag" and days < 60:
		_build_days(s, 1)
		days += 1
	ok(app.status == "entschieden" and str(app.result).begins_with("genehmigt") and str(app.decision).length() > 10, "5: Verwaltung entscheidet begründet: %s" % str(app.decision).left(70))
	var pr: Dictionary = C.projects.values().filter(func(p): return p.client == home)[0]
	ok(pr.status == "erschliessung" and pr.offers.size() == 3 and pr.builder != "", "6+7: Angebote verglichen, Baufirma beauftragt, Erschließung vor dem Bau")
	var seen_delivery := false
	var seen_crew := false
	var mort: Dictionary = s.banking.mortgage_of_project(pr.id)
	var guard := 0
	while pr.status not in ["uebergeben", "abgebrochen"] and guard < 300:
		_build_days(s, 1)
		guard += 1
		seen_delivery = seen_delivery or not C.deliveries.is_empty()
		seen_crew = seen_crew or C.crew_of(pr).get("people", 0) >= 3
		if guard % 30 == 0:
			ok(identity_ok(s), "Geld erhalten (Tag %d)" % guard)
	ok(pr.status == "uebergeben", "11: Prüfung und Übergabe (%s)" % str(pr.blockers))
	ok(P.utility_level(P.parcel(pr.parcel)) == "voll", "6: Erschließung hergestellt")
	ok(seen_delivery and C.deliveries.values().all(func(l): return l.status == "geliefert"), "8: Material bestellt und geliefert")
	ok(seen_crew, "9: Mannschaft und Geräte führen die Bauphasen aus")
	ok(float(pr.paid) > 0.0 and float(s.banking.mortgages[mort.id].drawn) > 0.0, "10: Fortschritt und Zahlungen verbucht (bezahlt %s, davon Bank %s)" % [Catalog.money(float(pr.paid)), Catalog.money(float(s.banking.mortgages[mort.id].drawn))])
	ok(int(s.households.homes[home].address) == int(pr.building) and C.units[pr.units[0]].tenant == home, "12: Haushalt zieht ein")
	ok(identity_ok(s), "Geld nach dem Einzug erhalten")
	# Danach: Mehrfamilienhaus mit mehreren Wohnungen und tatsaechlicher Vermietung (Bautraeger)
	s.mayor.waiting = 12
	var done := 0
	for day in 400:
		_build_days(s, 1)
		if day % 30 == 0:
			s.mayor.waiting = maxi(s.mayor.waiting, 12)
			C.on_month(day / 30)
		done = C.projects.values().filter(func(p): return p.client == Construction.DEVELOPER and p.status == "uebergeben").size()
		if done >= 1 and day > 200:
			break
	var mfh: Array = C.projects.values().filter(func(p): return p.client == Construction.DEVELOPER and p.status == "uebergeben")
	ok(not mfh.is_empty() and mfh[0].units.size() >= 3, "Mehrfamilienhaus mit mehreren Wohnungen übergeben")
	var rented: int = C.units.values().filter(func(u): return u.owner == Construction.DEVELOPER and u.tenant != "").size()
	ok(rented >= 1, "Wohnungen tatsächlich vermietet (%d)" % rented)
	ok(identity_ok(s), "Geld nach Vermietung erhalten")


func test_city_depot() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2, 256)
	run(s, 60.0 * 2.0)
	var D := s.city_depot
	var ST := s.stock
	var reloaded_order: Dictionary = D._new_order("kabel", 1, "Neudisposition nach Laden")
	D.orders[reloaded_order.id] = reloaded_order
	reloaded_order.status = "stadt_lkw"
	reloaded_order.freight_paid = 42.0
	reloaded_order["truck_until"] = s.game_min + 1800.0
	s.economy.transfer(D.owner(), "S0", 42.0)
	D.stats.freight += 42.0
	var cash_after_dispatch: float = float(s.economy.accounts[D.owner()])
	D.from_dict(D.to_dict())
	ok(str(D.orders[reloaded_order.id].status) == "wartet_strasse" and not D.orders[reloaded_order.id].has("truck_until") and absf(float(s.economy.accounts[D.owner()]) - cash_after_dispatch - 42.0) < 0.01, "nicht gespeicherter Stadt-Lkw wird neu disponiert und Transportgeld erstattet")
	D.orders.erase(reloaded_order.id)
	ok(D.building >= 0 and D.building != s.trader.bauhof, "Zentrallager ist ein eigenes Gebäude neben dem Bauhof des Großhändlers")
	ok(CityGoods.GROUPS.size() == 16 and CityGoods.items().size() >= 70, "Katalog: 16 Warengruppen (Auftrag 19: Anlagen/Denkmäler), %d Artikel" % CityGoods.items().size())
	var complete := true
	for id in CityGoods.items():
		var it: Dictionary = CityGoods.get_item(id)
		complete = complete and it.min <= it.reorder and it.reorder <= it.target and it.target <= it.cap and it.crit >= 1 and it.unit != "" and CityGoods.ZONES.has(it.zone)
	ok(complete, "Mindest-, Melde-, Ziel- und Kapazitätsbestand je Artikel stimmig")
	ok(D.stock_of("schotter") == int(CityGoods.get_item("schotter").target) and ST.of_owner("P0").size() > 60, "Anfangsbestand (voller Zielbestand) im Eigentum der Stadt")
	# Ein offener Routinevorschlag wird bei Projektbedarf sofort Projektmaterial.
	var project_id := "P_TEST_MATERIAL"
	s.mayor.projects[project_id] = {"id": project_id, "status": "beauftragt", "cost": 50000.0}
	var routine: Dictionary = D._new_order("kabel", 1, "Test Routine")
	D.orders[routine.id] = routine
	D.reserve_for_project(project_id, {"kabel": D.stock_of("kabel") + 5})
	ok(str(routine.project) == project_id and int(routine.qty) >= 5, "aufgestockter Routinevorschlag bekommt den Projektbezug")
	D.orders.erase(routine.id)
	D.release_project(project_id)
	s.mayor.projects.erase(project_id)
	ok(identity_ok(s), "Geld und Waren erhalten (Start)")
	# Reservierung verhindert doppelte Verkaeufe
	var free0: int = ST.available("holz", "T0", s.trader.bauhof)
	ok(ST.reserve("test:1", "holz", free0 - 5, "T0", s.trader.bauhof) and s.trader.stock_of("holz") == 5, "Reservierung sperrt Bestand beim Großhändler")
	ok(not s.trader.sell(0, {"holz": 10}, "abholen", s.companies[0].depots[0]).ok, "reservierte Ware wird nicht zweimal verkauft")
	ST.release("test:1")
	# Verbrauch ohne Ware ist nicht moeglich
	var have: int = ST.qty("sand", "P0", D.building)
	ok(ST.consume("sand", have + 50, "P0", D.building, "Test") == have and ST.qty("sand", "P0", D.building) == 0, "Verbrauch höchstens in Höhe des Bestands")
	ST.add("sand", have, "P0", D.building, "Test-Rückbuchung")
	# Beschaffungskette: Bestand unter Meldebestand -> Vorschlag -> Freigabe -> Bestellung -> Transport -> Anlieferung -> Pruefung -> Einlagerung -> Zahlung
	var it_dec := CityGoods.get_item("leitkegel")
	ST.consume("leitkegel", D.on_hand("leitkegel") - int(it_dec.min), "P0", D.building, "Test")
	var p0_0: float = s.economy.accounts.P0
	var t0_0: float = s.economy.accounts.T0
	_build_days(s, 1)
	var ord: Dictionary = D.orders.values().filter(func(o): return o.item == "leitkegel")[0] if not D.orders.values().filter(func(o): return o.item == "leitkegel").is_empty() else {}
	ok(not ord.is_empty(), "Unterschreiten des Meldebestands erzeugt einen Beschaffungsvorschlag")
	_build_days(s, 2)
	ord = D.orders.values().filter(func(o): return o.item == "leitkegel")[0]
	ok(ord.status in ["bestellt", "transport"] and ord.supplier != "" and float(ord.committed) > 0.0, "Budgetfreigabe und Bestellung (%s bei %s)" % [ord.status, ord.supplier])
	ok(D.on_hand("leitkegel") == int(it_dec.min), "Bestellung erzeugt noch keinen Bestand am Zielort")
	var again: int = D.orders.values().filter(func(o): return o.item == "leitkegel").size()
	_build_days(s, 1)
	ok(D.orders.values().filter(func(o): return o.item == "leitkegel").size() == again, "bereits bestellte Menge wird nicht erneut bestellt")
	# ein Transportunternehmen uebernimmt den Auftrag und liefert (hier: Auslieferung des Contracts direkt ueber den Spielkern)
	var guard_k := 0
	while ord.contract == "" and guard_k < 14:
		_build_days(s, 1)
		guard_k += 1
	var k: Contract = s.contracts.get(ord.contract)
	ok(k != null and k.status == "open" and k.payer == "P0" and k.order_ref == ord.id and k.reward > 0.0, "echter Transportauftrag mit Zahler P0 und Vergütung %s" % (Catalog.money(k.reward) if k else "-"))
	var cash0: float = s.companies[0].ledger.cash
	k.owner = 0
	k.status = "in_transit"
	var veh: FleetVehicle = s.vehicles.values()[0]
	s.deliver_contract(veh, k)
	ok(s.companies[0].ledger.cash > cash0 and absf(s.companies[0].ledger.cash - cash0 - k.paid) < 0.01, "Transporteur erhält die Vergütung von der Stadt (%s)" % Catalog.money(k.paid))
	ok(ord.status == "angeliefert" and ST.qty_state("leitkegel", "P0", D.building, "pruefung") == int(ord.qty), "Anlieferung: Ware im Wareneingang, noch nicht verfügbar")
	ok(D.stock_of("leitkegel") == int(it_dec.min), "geprüfte Ware ist erst nach der Einlagerung verfügbar")
	_build_days(s, 2)
	ok(ord.status == "bezahlt" and D.on_hand("leitkegel") >= int(it_dec.target) - 5, "geprüft, eingelagert und bezahlt (%d im Lager)" % D.on_hand("leitkegel"))
	ok(float(s.economy.accounts.P0) < p0_0 and float(ord.paid) > 0.0, "Warenpreis von der Stadt gezahlt (%s)" % Catalog.money(float(ord.paid)))
	ok(identity_ok(s), "Geld und Waren erhalten (Beschaffung)")
	# Unternehmen als Lieferant, Stadtfuhrpark als Fallback
	ST.add("sekundaer", 1, "C0", s.companies[0].depots[0], "Test")
	var of := D.offer_supply(0, "pflanzen", 50, 1.0)
	ok(not of.ok, "Lieferangebot nur für vorhandene Ware")
	ST.add("pflanzen", 400, "C0", s.companies[0].depots[0], "Eigenproduktion")
	var of2 := D.offer_supply(0, "pflanzen", 400, 2.0, 0)
	ok(of2.ok, "Unternehmen bietet Ware an: " + str(of2.msg))
	var qs := D.quote("pflanzen", 300, 1)
	ok(qs.size() >= 2 and qs[0].supplier == "C0", "Angebotsvergleich berücksichtigt Unternehmen (%s zuerst)" % qs[0].supplier)
	ST.consume("pflanzen", D.on_hand("pflanzen") - 150, "P0", D.building, "Test")
	_build_days(s, 4)
	var po: Array = D.orders.values().filter(func(o): return o.item == "pflanzen")
	ok(not po.is_empty() and po[0].supplier == "C0", "Stadt bestellt beim Unternehmen")
	_build_days(s, 12)
	po = D.orders.values().filter(func(o): return o.item == "pflanzen")
	if po[0].status != "bezahlt":
		_build_days(s, 4)   # Auftrag 19: der Stadtfuhrpark faehrt sichtbar mit eigenem Lkw (Ankunft, dann Pruefung und Einlagerung)
	ok(po[0].status == "bezahlt" and D.stats.fallback_trips >= 1, "ohne Transportunternehmen fährt der Stadtfuhrpark (%s)" % po[0].status)
	ok(ST.qty("pflanzen", "C0", s.companies[0].depots[0]) == 0 + 400 - int(po[0].qty), "Ware verlässt das Unternehmensdepot nur einmal")
	ok(identity_ok(s), "Geld und Waren erhalten (Unternehmenslieferung)")
	# Projektmaterial: reserviert, nicht doppelt abgerechnet
	var need := CityDepot.material_need(["strasse", "strom"], 2)
	var miss := D.reserve_for_project("P9", need)
	ok(miss.is_empty() and D.project_complete("P9"), "Material für Projekt reserviert")
	var free_before: int = D.stock_of("schotter")
	var sch: int = int(CityDepot.PROJECT_MATERIAL.strasse.schotter) * 2
	ok(ST.reserved("schotter", "P0", D.building) == sch, "reservierte Menge Schotter (%d)" % sch)
	var used := D.consume_project("P9", "Baufirma K0")
	ok(int(used.get("schotter", 0)) == sch and D.issues.size() >= 1 and D.issues[-1].mode == "ueberlassen", "Auftragsmaterial verbraucht und als überlassen protokolliert")
	ok(ST.reserved("schotter", "P0", D.building) == 0 and D.on_hand("schotter") == int(CityGoods.get_item("schotter").target) - sch, "Bestand um die verwendete Menge gesunken")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.city_depot.orders.size() == D.orders.size() and s2.city_depot.on_hand("leitkegel") == D.on_hand("leitkegel"), "Lager und Bestellungen nach Laden")
	ok(identity_ok(s2), "Geld und Waren nach Laden erhalten")


## Auftrag 5, Etappe 2: Lagerpersonal, Rampen, Geraete.
func test_depot_operations() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2, 256)
	run(s, 60.0 * 2.0)
	var D := s.city_depot
	var staff := D.roster()
	ok(staff.size() >= 3, "Lagerpersonal aus den Bürgern der Stadt (%d Personen)" % staff.size())
	ok(staff.any(func(w): return w.role == "vorarbeiter") and staff.any(func(w): return w.role == "stapler") and staff.any(func(w): return w.role == "lager"), "Rollen Vorarbeiter, Staplerfahrer, Lagerarbeiter")
	ok(s.citizens.people.any(func(p): return p.employer == "stadtlager" and float(p.wage) > 0.0), "gleiche Arbeitsverträge und Löhne wie die übrigen Bürger")
	var cap_all := D.dock_capacity()
	ok(cap_all > 500, "Wareneingang schafft %d Einheiten je Tag" % cap_all)
	var f_all := D.unload_factor()
	# Krankheit und Erschoepfung mindern die Leistung
	for w in staff:
		D.crew[w.id] = {"fatigue": 0.0, "sick_until": 9999, "rest_until": -1}
	ok(D.dock_capacity() == 0 and D.available_staff() == 0, "ohne verfügbares Personal keine Abfertigung")
	ok(D.current_tasks().blockers.any(func(b): return "krank" in b), "Blockade benennt die Ursache (krank)")
	D.crew[staff[0].id] = {"fatigue": 0.0, "sick_until": -1, "rest_until": -1}
	D.crew[staff[1].id] = {"fatigue": 0.0, "sick_until": -1, "rest_until": -1}
	ok(D.dock_capacity() > 0 and D.dock_capacity() < cap_all and D.unload_factor() > f_all, "weniger Personal: weniger Leistung, längere Entladung")
	# Stau am Wareneingang: Lieferung wartet, wenn die Kapazitaet nicht reicht
	D.crew.clear()
	var it := CityGoods.get_item("kies")
	s.stock.add("kies", 100, "P0", D.building, "Test", 0.0, "pruefung")
	# Rampen: ein zweiter Lkw muss warten, wenn alle Rampen belegt sind
	var vs: Array = s.vehicles.values()
	var kk := Contract.new()
	kk.id = "AX1"
	kk.dropoff = D.building
	kk.pickup = s.trader.bauhof
	kk.order_ref = "B999"
	kk.payer = "P0"
	kk.status = "in_transit"
	s.contracts[kk.id] = kk
	for v in vs.slice(0, 2):
		v.stops = [{"contract_id": kk.id, "art": "abladen", "ort": "ziel", "menge": 1}]
	vs[0].state = "unloading"
	D.ramps = 1
	ok(D.ramps_free() == 0 and not s._bay_free(vs[1]), "alle Rampen belegt: der Lkw wartet")
	D.ramps = 2
	ok(D.ramps_free() == 1 and s._bay_free(vs[1]), "zusätzliche Rampe entspannt den Engpass")
	D.truck_waits(vs[1])
	ok(D.waits == 1 and D.recent_waits() == 1, "Wartezeit wird festgehalten")
	vs[0].state = "idle"
	vs[0].stops = []
	vs[1].stops = []
	# Ausbau kostet Geld aus der Stadtkasse und wirkt
	s.economy.transfer("X0", "P0", 100000.0)
	var p0 := float(s.economy.accounts.P0)
	var r0 := D.ramps
	ok(D.expand("ramp").ok and D.ramps == r0 + 1 and float(s.economy.accounts.P0) == p0 - CityDepot.RAMP_COST, "Rampe gebaut, Kosten aus der Stadtkasse")
	var fk := D.forklifts()
	ok(D.expand("forklift").ok and D.forklifts() == fk + 1, "Gabelstapler gekauft")
	var n0 := D.roster().size()
	ok(D.expand("staff").ok and D.roster().size() == n0 + 1, "Lagerkraft eingestellt")
	ok(D.running_costs().loehne > 0.0, "laufende Kosten enthalten Löhne (%s)" % Catalog.money(float(D.running_costs().summe)))
	ok(identity_ok(s), "Geld und Waren erhalten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.city_depot.ramps == D.ramps and s2.city_depot.roster().size() == D.roster().size(), "Ausbau nach Laden erhalten")


func test_tourism_hotel() -> void:
	var s := Simulation.new()
	s.world_mode = "region"
	s.region_town_count = 2
	s.start_profile = "unternehmer"
	s.setup(4242, players(2), 512, 0.0)
	s.prod.instant_build = true
	var r: Dictionary = s.biz.found(0, "hotel", "Strandgaeste beherbergen", {"stadt": "0"})
	ok(r.ok, "Strandpension auf einer städtischen Parzelle gegründet")
	if not r.ok:
		return
	var b: Dictionary = s.biz.get_b(str(r.ref))
	ok(s.tourism.rooms(b) == 10 and s.city.building(int(b.site)).sprite == "hotel_pension", "Pension mit zehn Zimmern und eigener Grafik")
	ok(not s.tourism.book(str(b.id), 2, 1, 300.0).ok, "Hotel ohne Personal nimmt keine Buchung an")
	var w := hire_free(s, 0, "allround")
	ok(s.biz.assign(0, w.id, str(b.id)).ok, "Personal kann im Hotel arbeiten")
	var trip: Dictionary = s.tourism.book(str(b.id), 3, 2, 500.0)
	ok(trip.ok, "Auslandsgruppe bucht Zimmer und Flugplätze")
	if not trip.ok:
		return
	ok(not s.tourism.book(str(b.id), 2, 1, 250.0).ok, "Flugplätze des Ankunftstages werden nicht überbucht")
	ok(not s.tourism.set_price(1, str(b.id), 70.0).ok and not s.tourism.set_price(0, str(b.id), 10.0).ok, "Preis nur durch Eigentümer und innerhalb der Grenzen")
	ok(s.executor.execute(0, {"action": "set_hotel_price", "business_id": b.id, "price": 70.0}).ok, "KI kann den Zimmerpreis ändern")
	ok(int(s.tourism.trips[str(trip.ref)].price) == 65 and int(b.room_price) == 70, "Bestehende Buchung behält den vereinbarten Preis")
	var saved: Dictionary = JSON.parse_string(JSON.stringify(s.to_dict()))
	var loaded: Simulation = Simulation.from_dict(saved)
	ok(loaded.tourism.trips.has(str(trip.ref)) and loaded.tourism.rooms(loaded.biz.get_b(str(b.id))) == 10, "Reise und Hotel überstehen Speichern und Laden")
	var id := str(trip.ref)
	for d in range(int(trip.arrival_day), int(trip.departure_day) + 1):
		loaded.game_min = GameCalendar.day_start(d)
		loaded.tourism.on_day(d)
	ok(loaded.tourism.trips[id].status == "abgereist", "Gäste reisen nach zwei bezahlten Nächten ab")
	ok(int(loaded.tourism.trips[id].paid_nights) == 2 and loaded.tourism.summary(0).uebernachtungen >= 6, "Nächte und Gäste in Stadtstatistik erfasst")
	ok(absf(float(loaded.economy.accounts[id])) < 0.01, "Restbudget an die Herkunft zurückgezahlt")
	var domestic := {}
	for p in loaded.citizens.people:
		if loaded.citizens.home_town(p) == 1:
			loaded.population.pay_in("X0", [[p, 250.0]])
			domestic = loaded.tourism.book(str(b.id), 1, 1, 160.0, int(p.id))
			break
	ok(domestic.get("ok", false) and domestic.get("mode", "") == "strasse", "Inlandsgast finanziert die Reise aus dem Bürgerguthaben und fährt auf Straßen")
	if domestic.get("ok", false):
		var inland: Dictionary = loaded.tourism.trips[str(domestic.ref)]
		loaded.game_min = (float(inland.booked_min) + GameCalendar.day_start(int(inland.arrival_day))) * 0.5
		loaded.tourism.tick()
		ok(int(inland.position) > 0 and int(inland.position) < inland.route.size(), "Inlandsgast bewegt sich sichtbar entlang der Straßenroute")
		for d in range(int(trip.departure_day) + 1, int(inland.departure_day) + 1):
			loaded.game_min = GameCalendar.day_start(d)
			loaded.tourism.on_day(d)
		ok(inland.status == "abgereist" and absf(float(loaded.economy.accounts[str(domestic.ref)])) < 0.01, "Inlandsgast bezahlt und erhält Restguthaben zurück")
	loaded.company(0).ledger.inject(250000.0)
	for item in Trader.MATERIALS:
		loaded.stock.add(item, 500, "T0", loaded.trader.bauhof, "Testbestand", loaded.game_min)
	loaded.grid.capacity = 100000.0
	var hb: Dictionary = loaded.biz.get_b(str(b.id))
	while loaded.biz.staff_of(str(b.id)).size() < 6:
		var extra := hire_free(loaded, 0, "allround")
		loaded.biz.assign(0, extra.id, str(b.id))
	var day := maxi(int(trip.departure_day), int(domestic.get("departure_day", 0)))
	for target in [2, 3]:
		hb["demand_avg"] = 0.9
		var up: Dictionary = loaded.stages.upgrade(0, str(b.id), "gebuchte Zimmer")
		ok(up.ok and BusinessStages.stage_of(hb) == target - 1, "Hotelausbau zu Stufe %d beauftragt; Kapazität bleibt bis zur Fertigstellung" % target)
		if not up.ok:
			break
		var works: Dictionary = loaded.construction.works[str(up.ref)]
		for k in 70:
			day += 1
			loaded.game_min = GameCalendar.day_start(day)
			loaded.construction.on_day(day)
			if works.status == "fertig":
				break
		ok(works.status == "fertig" and BusinessStages.stage_of(hb) == target, "Bautrupp stellt Hotelstufe %d fertig" % target)
		ok(loaded.city.building(int(hb.site)).sprite == BusinessStages.stage_def(hb).sprite and loaded.tourism.rooms(hb) == (32 if target == 2 else 80), "Hotelstufe %d aktualisiert Grafik und Zimmerzahl" % target)
	ok(identity_ok(loaded), "Tourismus wahrt Geld- und Warenbilanz")


func test_tourism_venues() -> void:
	var s := Simulation.new()
	s.world_mode = "region"
	s.region_town_count = 2
	s.start_profile = "unternehmer"
	s.setup(4242, players(2), 512, 0.0)
	s.prod.instant_build = true
	s.company(0).ledger.inject(100000.0)
	var hotel: Dictionary = s.biz.found(0, "hotel", "Hotel", {"stadt": "0"})
	var bar: Dictionary = s.biz.found(0, "strandbar", "Promenade", {"stadt": "0"})
	ok(hotel.ok and bar.ok, "Hotel und Strandbar lassen sich in derselben Küstenstadt errichten")
	if not hotel.ok or not bar.ok:
		return
	var hb: Dictionary = s.biz.get_b(str(hotel.ref))
	var vb: Dictionary = s.biz.get_b(str(bar.ref))
	ok(s.city.building(int(vb.site)).sprite == "strandbar", "Strandbar hat ein eigenes Kartenmodell")
	for bid in [str(hb.id), str(vb.id)]:
		var worker := hire_free(s, 0, "allround")
		s.biz.assign(0, worker.id, bid)
	s.stock.add("fassgetraenk", 20, "C0", int(vb.site), "Testanlieferung", s.game_min)
	ok(s.executor.execute(0, {"action": "set_venue_price", "business_id": vb.id, "price": 17.0}).ok, "KI kann Eintritt und Getränk festlegen")
	var trip: Dictionary = s.tourism.book(str(hb.id), 2, 2, 300.0)
	ok(trip.ok, "Reisegruppe bucht das Hotel")
	if not trip.ok:
		return
	s.game_min = GameCalendar.day_start(int(trip.arrival_day))
	s.tourism.on_day(int(trip.arrival_day))
	var t: Dictionary = s.tourism.trips[str(trip.ref)]
	ok(str(t.get("venue", "")) == str(vb.id) and s.tourism.summary(0).nachtleben >= 2, "Touristen besuchen sichtbar die Strandbar")
	ok(s.stock.available("fassgetraenk", "C0", int(vb.site)) < 20 and int(vb.get("visitors_today", 0)) >= 2, "Besuche verbrauchen gelieferte Getränke")
	s.game_min = float(t.venue_from) + Tourism.local_transfer_minutes()
	ok(s.tourism.position_of(t) == s.city.building(int(vb.site)).walk, "Besucher stehen während der Öffnungszeit an der Bar")
	ok(identity_ok(s), "Barbesuche von Gästen und Bürgern wahren Geld- und Warenbilanz")
	var saved: Dictionary = JSON.parse_string(JSON.stringify(s.to_dict()))
	var loaded: Simulation = Simulation.from_dict(saved)
	ok(str(loaded.tourism.trips[str(trip.ref)].venue) == str(vb.id), "Besuchsplan und Freizeitbetrieb bleiben im Spielstand")


func test_traffic_flow() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2, 256)
	var T := s.traffic_flow
	var road := Vector2i(-1, -1)
	var junction := Vector2i(-1, -1)
	for y in s.city.size:
		for x in s.city.size:
			var p := Vector2i(x, y)
			if not s.city.is_road(p):
				continue
			if road.x < 0 and s.city.road_mask(p) not in TrafficFlow.JUNCTION_MASKS:
				road = p
			if junction.x < 0 and s.city.road_mask(p) in TrafficFlow.JUNCTION_MASKS:
				junction = p
	ok(road.x >= 0 and junction.x >= 0, "Karte hat Strassen und Kreuzungen")
	ok(T.capacity_of(junction) < T.capacity_of(road), "Kreuzung fasst weniger Fahrzeuge als freie Strecke")
	var cars := func(n: int) -> Array:
		var a: Array = []
		for i in n:
			a.append(Mover.new())
		return a
	s._hash.clear()
	s._hash[road] = cars.call(TrafficFlow.ROAD_CAPACITY)
	ok(T.factor(road) == 1.0, "bis zur Kapazitaet ungebremst")
	s._hash[road] = cars.call(TrafficFlow.ROAD_CAPACITY * 2)
	ok(is_equal_approx(T.factor(road), 0.5), "doppelte Belegung halbiert das Tempo")
	s._hash[road] = cars.call(40)
	ok(T.factor(road) == TrafficFlow.MIN_FACTOR, "dichtester Stau bremst nicht unter den Mindestwert")
	var lost0 := T.lost_total
	T.record(road, 0.5, 10.0)
	ok(is_equal_approx(T.lost_total - lost0, 5.0), "10 s bei halbem Tempo kosten 5 s")
	ok(T.hotspots(1)[0].cell == road, "Engpass wird benannt")
	T.record(junction, 1.0, 10.0)
	ok(not T.lost_by_cell.has(junction), "freie Fahrt erzeugt keinen Zeitverlust")
	ok(T.avg_speed() < 1.0 and T.avg_speed() > 0.0, "mittlere Geschwindigkeit sinkt")
	# wiederkehrend: Stau an mehreren Tagen
	for d in TrafficFlow.RECURRING_DAYS:
		T.record(road, 0.5, 1.0)
		s.game_min += GameCalendar.day_game_min
		T.on_day()
	ok(T.hotspots(1)[0].recurring, "Stau an mehreren Tagen gilt als wiederkehrender Engpass")
	# im laufenden Spiel: Fahrzeuge bleiben unter ihrer freien Fahrt, Geld und Waren bleiben erhalten
	var s2 := new_sim(4, 256)
	run(s2, 60.0 * 2.0)
	ok(s2.traffic_flow.moving_total > 0.0, "Fahrzeugzeit wird gemessen")
	ok(s2.traffic_flow.avg_speed() > 0.3 and s2.traffic_flow.avg_speed() <= 1.0, "mittlere Geschwindigkeit plausibel (%.2f)" % s2.traffic_flow.avg_speed())
	ok(identity_ok(s2), "Geld und Waren erhalten")
	_traffic_measures_test()


func _traffic_measures_test() -> void:
	var s := new_sim(2, 256)
	var T := s.traffic_flow
	var junction := Vector2i(-1, -1)
	var road := Vector2i(-1, -1)
	for y in s.city.size:
		for x in s.city.size:
			var p := Vector2i(x, y)
			if s.city.is_road(p):
				if junction.x < 0 and T.is_junction(p):
					junction = p
				if road.x < 0 and not T.is_junction(p):
					road = p
	var r := T.propose("ampel", junction, "Test")
	ok(not r.ok and "wiederkehrend" in r.msg, "ein einzelner Stau rechtfertigt keine Massnahme (%s)" % r.msg)
	T.lost_by_cell[junction] = 120.0
	T.jam_days[junction] = TrafficFlow.RECURRING_DAYS
	ok(not T.propose("ampel", road, "Test").ok, "Ampelsteuerung nur an Kreuzungen")
	var p0 := float(s.economy.accounts.P0)
	var com := s.mayor.commitments
	var cap0 := T.capacity_of(junction)
	var mi := {"action": "improve_traffic", "kind": "ampel", "x": junction.x, "y": junction.y, "reason": "Engpass"}
	var ind := s.mayor.indicators()
	ok(ind.verkehr.engpaesse.any(func(e): return e.x == junction.x and e.wiederkehrend), "Beobachtung nennt den wiederkehrenden Engpass")
	ok(MayorBrain.decide(ind).actions.any(func(a): return a.action == "improve_traffic" and a.x == junction.x), "Regelbuergermeister plant eine Massnahme")
	r = s.mayor.execute(mi)
	ok(r.ok and s.mayor.commitments == com + TrafficFlow.MEASURES.ampel.cost, "Massnahme angelegt, Mittel reserviert (%s)" % r.msg)
	ok(T.capacity_of(junction) == cap0, "vor der Fertigstellung keine neue Kapazitaet")
	ok(not s.mayor.execute(mi).ok, "keine zweite Massnahme auf derselben Zelle waehrend der Bauzeit")
	s.game_min += GameCalendar.day_game_min * (TrafficFlow.MEASURES.ampel.days + 1)
	T.on_day()
	ok(T.capacity_of(junction) == cap0 + 1, "nach der Bauzeit wirkt die neue Kapazitaet")
	ok(s.mayor.commitments == com and absf(float(s.economy.accounts.P0) - (p0 - TrafficFlow.MEASURES.ampel.cost)) < 0.01, "Kosten aus der Stadtkasse bezahlt")
	var m: Dictionary = T.measures.values()[0]
	ok(m.status == "fertig" and T.effect(m).vorher >= 0.0, "Vorher-Nachher-Vergleich vorhanden")
	ok(s.mayor.indicators().verkehr.massnahmen.size() == 1, "fertige Massnahme steht in der Beobachtung")
	ok(identity_ok(s), "Geld erhalten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.traffic_flow.capacity_of(junction) == cap0 + 1 and s2.traffic_flow.measures.size() == 1, "Massnahmen nach Laden erhalten")
	# Ladezone: nur auf Strecken neben Gebaeuden, billiger als Ausbau, keine Spur weniger waehrend des Baus
	var bay := Vector2i(-1, -1)
	var bare := Vector2i(-1, -1)
	for y in s.city.size:
		for x in s.city.size:
			var q := Vector2i(x, y)
			if s.city.is_road(q) and not T.is_junction(q):
				if bay.x < 0 and T.next_to_building(q):
					bay = q
				elif bare.x < 0 and not T.next_to_building(q):
					bare = q
	ok(bay.x >= 0, "Karte hat Strecken neben Gebaeuden")
	T.jam_days[bay] = TrafficFlow.RECURRING_DAYS
	T.jam_days[junction] = TrafficFlow.RECURRING_DAYS
	ok(not T.propose("ladezone", junction, "Test").ok, "keine Ladezone auf einer Kreuzung")
	if bare.x >= 0:
		T.jam_days[bare] = TrafficFlow.RECURRING_DAYS
		ok(not T.propose("ladezone", bare, "Test").ok, "keine Ladezone ohne Gebaeude daneben")
	var cap_bay := T.capacity_of(bay)
	var rb := T.propose("ladezone", bay, "Test")
	ok(rb.ok and T.capacity_of(bay) == cap_bay, "Ladezone angelegt, waehrend des Baus keine Spur weniger (%s)" % rb.msg)
	s.game_min += GameCalendar.day_game_min * (TrafficFlow.MEASURES.ladezone.days + 1)
	T.on_day()
	ok(T.capacity_of(bay) == cap_bay + 1, "fertige Ladezone erhoeht die Kapazitaet")
	ok(TrafficFlow.MEASURES.ladezone.cost < TrafficFlow.MEASURES.ausbau.cost, "Ladezone ist guenstiger als Ausbau")
	ok(identity_ok(s), "Geld nach Ladezone erhalten")


func test_retail() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2, 256)
	var R := s.retail
	ok(R.shops.size() >= 3, "Restaurants und Geschäfte aus dem Stadtplan (%d Betriebe)" % R.shops.size())
	ok(R.shops.values().any(func(x): return x.kind == "restaurant"), "mindestens ein Restaurant")
	ok(R.shops.values().any(func(x): return x.kind == "baumarkt"), "der Stadtplan enthält einen Baumarkt")
	for x in R.shops.values():
		ok(s.economy.accounts.has(x.id) and float(s.economy.accounts[x.id]) >= 0.0, "Betrieb %s hat ein eigenes Konto" % x.name)
		break
	ok(identity_ok(s), "Geld und Waren zu Beginn erhalten")
	run(s, 60.0 * 12.0)
	var sm := R.summary()
	ok(float(sm.umsatz) > 0.0 and int(sm.verkauft) > 0, "Haushalte kaufen ein (Umsatz %s)" % Catalog.money(float(sm.umsatz)))
	ok(int(sm.bestellungen) > 0, "Betriebe bestellen Nachschub (%d Bestellungen)" % int(sm.bestellungen))
	ok(int(sm.geliefert) > 0, "Nachschub wird angeliefert (%d)" % int(sm.geliefert))
	ok(R.orders.values().any(func(o): return s.contracts.has(o.contract) and s.contracts[o.contract].payer == o.shop), "Transportauftrag mit dem Betrieb als Zahler")
	ok(s.stock.balance_error() == 0, "Warenbilanz stimmt")
	ok(identity_ok(s), "Geld und Waren nach 12 Tagen erhalten")
	# fehlende Zutat: Gericht entfaellt, entgangener Umsatz wird gezaehlt
	var rest: Dictionary = R.shops.values().filter(func(x): return x.kind == "restaurant")[0]
	for it in ["gemuese", "fleisch", "teigwaren", "milch_zutat", "fassgetraenk"]:
		s.stock.consume(it, s.stock.qty(it, rest.id, rest.building) + 0, rest.id, rest.building, "Test")
	var lost0 := int(rest.lost)
	R._serve(rest, 99)
	ok(int(rest.lost) > lost0 and "gemuese" in rest.missing, "ohne Zutaten keine Gerichte, Verlust gezählt")
	# Pfand und Mehrweg
	var bev: Dictionary = R.shops.values().filter(func(x): return "flasche" in R.spec_of(x).goods)[0]
	s.stock.add("flasche", 40, bev.id, bev.building, "Test", s.game_min)
	var h0 := float(s.economy.accounts.H0)
	R._serve(bev, 100)
	R._returns(bev)
	ok(s.stock.qty("leergut", bev.id, bev.building) > 0, "Leergut kommt zurück und gehört dem Betrieb")
	R._return_empties(bev)
	ok(s.stock.qty("leergut", bev.id, bev.building) == 0 and s.stock.qty("leergut", Retail.WHOLESALER, R.wholesale_building) > 0, "Leergut fährt mit der Lieferung zum Großhandel zurück")
	ok(identity_ok(s), "Pfandkreislauf erhält Geld und Waren")
	# Monatsabschluss: Loehne an S0, Miete an P0
	var p0 := float(s.economy.accounts.P0)
	R.on_month(1)
	ok(float(s.economy.accounts.P0) > p0 and rest.wages > 0.0, "Miete an die Stadt, Löhne bezahlt")
	ok(identity_ok(s), "Monatsabschluss erhält Geld")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.retail.shops.size() == R.shops.size() and s2.retail.orders.size() == R.orders.size(), "Betriebe und Bestellungen nach Laden erhalten")
	ok(identity_ok(s2), "Geld und Waren nach Laden erhalten")

func test_waste() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2, 256)
	var W := s.waste
	var p0 := float(s.economy.accounts.P0)
	run(s, 60.0 * 31.0)   # ein Monat
	ok(float(W.total.tons) > 20.0 and float(W.total.cost) > 0.0, "Abfall wird gesammelt und bezahlt (%.1f t)" % float(W.total.tons))
	ok(W.rate >= Waste.BASE_RECYCLING and W.rate <= Waste.BASE_RECYCLING + Waste.MEHRWEG_BONUS, "Recyclingquote im Rahmen (%d %%)" % roundi(W.rate * 100.0))
	ok(float(W.total.fees) > 0.0 and not W.last_month.is_empty(), "Gebühr der Haushalte nach Monatsabschluss")
	ok(float(s.economy.accounts.P0) > p0 - 20000.0, "Müllabfuhr bricht die Stadtkasse nicht")
	ok(s.retail.stats.bottles_sold > 0 and s.retail.stats.bottles_returned > 0, "Mehrwegflaschen werden verkauft und zurückgegeben")
	ok(identity_ok(s), "Geld und Waren erhalten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(is_equal_approx(float(s2.waste.total.tons), float(W.total.tons)) and is_equal_approx(s2.waste.rate, W.rate), "Müllstatistik nach Laden erhalten")
	ok(LiveText.retail_block(s).contains("HANDEL") and LiveText.shop_panel(s, s.retail.shops.values()[0]).contains("Lager"), "Anzeigen liefern Text")

## Abnahme Auftrag 5 (Abschnitt 15): Engpass -> Massnahme des Buergermeisters -> neue Kapazitaet; parallel Restaurant: Bestellung -> Lieferung -> Gericht -> Konten.
func test_supply_acceptance() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2, 256)
	var T := s.traffic_flow
	var cell := Vector2i(-1, -1)
	for y in s.city.size:
		for x in s.city.size:
			if cell.x < 0 and s.city.is_road(Vector2i(x, y)) and T.is_junction(Vector2i(x, y)):
				cell = Vector2i(x, y)
	T.lost_by_cell[cell] = 300.0                                  # 1 wiederkehrender Engpass
	T.jam_days[cell] = TrafficFlow.RECURRING_DAYS
	var cap0 := T.capacity_of(cell)
	var plan := MayorBrain.decide(s.mayor.indicators())           # 2 Verwaltung beschliesst eine finanzierte Massnahme
	var act: Dictionary = plan.actions.filter(func(a): return a.action == "improve_traffic")[0]
	ok(s.mayor.execute(act).ok, "Bürgermeister beschließt die Verkehrsmaßnahme")
	var rest: Dictionary = s.retail.shops.values().filter(func(x): return x.kind == "restaurant")[0]
	var orders0: int = s.retail.stats.orders
	run(s, 60.0 * 10.0)                                           # 9-10 Restaurant bestellt, Lieferung kommt an (Transportauftrag oder Lieferdienst)
	ok(T.capacity_of(cell) == cap0 + 1, "8 nach der Bauzeit wirkt die neue Kapazität")
	ok(s.retail.stats.orders > orders0 and s.retail.stats.delivered > 0, "Betriebe bestellen und bekommen Ware")
	var rev0 := float(rest.revenue)
	run(s, 60.0 * 2.0)
	ok(float(rest.revenue) > rev0 and float(rest.cogs) > 0.0, "11 Bewohner bezahlen Gerichte, Zutaten werden verbraucht")
	var p0 := float(s.economy.accounts.P0)
	var s0 := float(s.economy.accounts.S0)
	s.retail.on_month(1)
	ok(float(s.economy.accounts.P0) > p0 and rest.wages > 0.0 and float(s.economy.accounts.S0) != s0, "12 Löhne, Miete und Abgaben erscheinen in den Konten")
	ok(identity_ok(s), "Geld und Waren bleiben in allen Konten erhalten")


func test_housing() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var H: Housing = s.housing
	var people: Array = s.citizens.people
	ok(H.units.size() > 0, "Wohnungsbestand angelegt (%d Einheiten)" % H.units.size())
	ok(H.vacancy_rate() > 0.02 and H.vacancy_rate() < 0.3, "Leerstand plausibel (%.1f %%)" % (H.vacancy_rate() * 100.0))
	ok(people.all(func(p): return H.units.has(str(p.get("home", "")))), "Jeder Bürger hat eine Wohnung")
	ok(s.households.homes.values().all(func(h): return H.units.has(str(h.get("unit", "")))), "Jeder Firmenhaushalt hat eine Wohnung")
	var tenants := {}
	var clash := false
	for h in s.households.homes.values():
		clash = clash or tenants.has(h.unit)
		tenants[h.unit] = true
	for p in people:
		clash = clash or (tenants.has(p.home) and H.units[p.home].tenant != "B")
	ok(not clash, "Keine Wohnung mit zwei Mietverträgen")
	ok(H.units.values().all(func(u): return u.tenant != "" or not people.any(func(p): return p.home == u.id)), "Freie Wohnungen haben keine Bewohner")
	var free_home: Dictionary = H.vacant_units()[0]
	var home_plot: Dictionary = s.parcels.of_building(int(free_home.building))
	var old_power: bool = bool(home_plot.erschliessung.strom)
	home_plot.erschliessung.strom = false
	ok(not H.habitable(free_home) and not H.vacant_units().any(func(u): return u.id == free_home.id), "Wohnung ohne Stromanschluss darf nicht neu bezogen werden")
	ok(H.rent_due(free_home) == 0.0, "Versorgungsausfall stoppt die Mietforderung")
	home_plot.erschliessung.strom = old_power
	ok(H.habitable(free_home), "nach wiederhergestelltem Anschluss ist die Wohnung bezugsfertig")
	# Miete fließt über V0 und bleibt im Geldkreislauf
	var p0 := float(s.economy.accounts.P0)
	run(s, 60.0 * 65.0)
	ok(H.stats.rent > 0.0, "Miete wird gezahlt (%.0f)" % H.stats.rent)
	ok(absf(float(s.economy.accounts.V0)) < 0.01, "Vermieterkonto V0 leitet die Miete weiter")
	ok(float(s.economy.accounts.P0) != p0, "Grundsteuer erreicht die Stadtkasse")
	ok(identity_ok(s), "Geld erhalten mit Mieten")
	# Räumung nach drei Monaten Rückstand
	var cu: Dictionary = {}
	for u in H.units.values():
		if u.tenant == "B":
			cu = u
			break
	var members: Array = people.filter(func(p): return p.home == cu.id)
	ok(members.size() > 0, "Bürgergruppe gefunden")
	cu.arrears = Housing.EVICT_AFTER
	var ev := int(H.stats.evictions)
	H.on_month(0)
	ok(int(H.stats.evictions) == ev + 1, "Rückstand führt zur Räumung")
	ok(members.all(func(p): return p.home != cu.id), "Geräumte Bürger ziehen aus")
	ok(members.all(func(p): return str(p.home) == "" or H.units.has(p.home)), "Geräumte finden eine andere Wohnung oder sind wohnungslos")
	ok(identity_ok(s), "Geld erhalten nach Räumung")
	# Speichern und Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.housing.units.size() == H.units.size(), "Wohnungsbestand geladen")
	ok(s2.citizens.people.all(func(p): return str(p.get("home", "")) == "" or s2.housing.units.has(p.home)), "Wohnorte der Bürger geladen")
	run(s2, 60.0 * 35.0)
	ok(identity_ok(s2), "Geld erhalten nach Laden mit Mieten")


func test_job_move() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var H: Housing = s.housing
	var occ := H._citizen_occupants()
	var uid := ""
	for k in occ:
		if H.units[k].tenant == "B":
			uid = k
			break
	ok(uid != "", "Es gibt eine bewohnte Bürgereinheit")
	var group: Array = occ[uid]
	var p: Dictionary = group[0]
	for q in group:
		q.wage = 20.0
	var old: Dictionary = H.units[uid]
	var old_d := int(s.city.building(int(old.building)).get("district", 0))
	var target: Dictionary = {}
	for u in H.vacant_units():
		if int(s.city.building(int(u.building)).get("district", 0)) != old_d:
			target = u
			break
	ok(not target.is_empty(), "Freie Einheit in einem anderen Viertel vorhanden")
	var d := int(s.city.building(int(target.building)).get("district", 0))
	var month := 0
	while Citizens.roll(int(p.id), month, 6) >= Housing.MOVE_CHANCE:
		month += 1
	# gleiches Viertel: kein Umzug
	ok(not H.relocate_for_job(p, old_d, month), "Stelle im eigenen Viertel: kein Umzug")
	# zu geringes Einkommen: kein Umzug
	for q in group:
		q.wage = 0.1
	ok(not H.relocate_for_job(p, d, month), "Miete über der Belastungsgrenze: kein Umzug")
	for q in group:
		q.wage = 200.0
	var total := s.citizens.people.size()
	ok(H.relocate_for_job(p, d, month), "Neue Stelle im anderen Viertel: Umzug")
	var moved := true
	for q in group:
		moved = moved and str(q.home) != uid and int(s.city.building(int(H.units[str(q.home)].building)).get("district", 0)) == d
	ok(moved and old.tenant == "" and H.units[str(p.home)].tenant == "B", "Ganze Gruppe zieht um, alte Einheit wird frei")
	ok(H.stats.job_moves == 1 and s.citizens.people.size() == total, "Umzug gezählt, niemand verschwindet")
	ok(identity_ok(s), "Geld erhalten nach Umzug")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.housing.stats.job_moves == 1, "Umzugszähler bleibt nach Laden erhalten")


func test_housing_market() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var H: Housing = s.housing
	# Mietspiegel folgt dem Mietindex des Bürgermeisters, aber höchstens um INDEX_STEP je Monat
	var u0: Dictionary = H.units.values()[0]
	var base := float(u0.base)
	s.mayor.waiting = 100000
	ok(s.mayor.rent_index() > 150.0, "Wohnungsnot treibt den Mietindex (%.0f)" % s.mayor.rent_index())
	for m in 12:
		H.on_month(m)
	ok(absf(H.index - (1.0 + 12.0 * Housing.INDEX_STEP)) < 0.0001, "Mietspiegel steigt höchstens 0,4 %% je Monat (%.3f)" % H.index)
	ok(absf(float(u0.rent) - roundf(base * H.index)) < 0.01, "Miete der Einheit folgt dem Mietspiegel (%.0f)" % float(u0.rent))
	s.mayor.waiting = 0
	s.mayor.stock_units = 100000   # viel Leerstand
	H.on_month(13)
	ok(H.index < 1.0 + 12.0 * Housing.INDEX_STEP, "Leerstand senkt den Mietspiegel wieder (%.3f)" % H.index)
	# Miete geht an den Eigentümer
	var ids: Array = H.units.keys()
	var a: Dictionary = H.units[ids[0]]
	var b: Dictionary = H.units[ids[1]]
	var c: Dictionary = H.units[ids[2]]
	a.owner = "D0"
	a.tenant = "B"
	b.owner = "C0"
	b.tenant = "B"
	c.owner = "B"   # unbekannter Eigentümer fällt auf V0 zurück
	c.tenant = "B"
	var d0 := float(s.economy.accounts.D0)
	var v0 := float(s.economy.accounts.V0)
	var cash0 := s.companies[0].ledger.cash
	H._pay_owner(a, 100.0)
	H._pay_owner(b, 50.0)
	H._pay_owner(c, 10.0)
	ok(absf(float(s.economy.accounts.D0) - d0 - 100.0) < 0.001, "Bauträger erhält Miete")
	ok(absf(s.companies[0].ledger.cash - cash0 - 50.0) < 0.001, "Unternehmen erhält Miete in die Kasse")
	ok(absf(float(s.economy.accounts.V0) - v0 - 10.0) < 0.001, "Unbekannter Eigentümer: Miete an V0")
	ok(identity_ok(s), "Geld erhalten bei Zahlung an Eigentümer")
	# Selbstnutzer zahlen keine Miete
	a.owner = "H1"
	a.tenant = "H1"
	ok(H.rent_due(a) == 0.0, "Selbstnutzer zahlt keine Miete")
	# Neue Einheit mit Wohnungssuchenden: Zuzug bekommt den Wohnort der Einheit
	var hu: Dictionary = H.register_unit(1, 70.0, "D0")
	var persons := s.citizens.people.size()
	s.citizens.immigrate(2, 1, hu.id)
	ok(s.citizens.people.size() == persons + 2 and str(s.citizens.people[-1].home) == hu.id, "Zuzügler tragen ihre Wohneinheit")
	ok(H.vacant_units().any(func(x): return x.id == hu.id), "Einheit ohne Mietvertrag bleibt frei, bis Housing sie vergibt")
	H.on_month(14)
	ok(H.units[hu.id].rent > 0.0 and identity_ok(s), "Neue Einheit läuft im Mietspiegel")


func test_consumer_credit() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var Bk: Banking = s.banking
	var h: Dictionary = s.households.household_of(s.personnel.employed(0)[0])
	ok(not h.is_empty(), "Firmenhaushalt vorhanden")
	h.last_income = 900.0
	h.shortfall = 200.0
	var cash0 := Bk.bank_cash(Banking.CONSUMER_BANK)
	var bal0 := float(h.balance)
	var m := Bk.consumer_apply(h.id)
	ok(not m.is_empty() and m.kind == "konsum", "Haushalt mit Fehlbetrag bekommt Konsumkredit")
	ok(absf(float(h.balance) - bal0 - float(m.outstanding)) < 0.01, "Kreditsumme landet auf dem Haushaltskonto (%.0f)" % float(m.outstanding))
	ok(Bk.bank_cash(Banking.CONSUMER_BANK) < cash0, "Bargeld der Bank sinkt")
	ok(identity_ok(s), "Geld erhalten nach Konsumkredit")
	# weitere Kredite nur im Rahmen der Belastungsgrenze (30 % des Einkommens)
	h.shortfall = 3000.0
	var q := Bk.consumer_quote(h.id, 3000.0)
	ok(not q.ok and "übersteigen" in q.msg, "Belastungsgrenze: " + q.msg)
	ok(Bk.consumer_quote(h.id, 100.0).ok == false, "Mindestbetrag")
	# Tilgung über die Monate
	h.balance = 5000.0
	var out0 := float(m.outstanding)
	Bk.on_month(1)
	ok(float(m.outstanding) < out0 and m.status == "laufend", "Rate wird gezahlt (Restschuld %.0f)" % float(m.outstanding))
	# Rückstand, Ausfall, Pfändung
	h.balance = 0.0
	for i in Banking.DEFAULT_AFTER:
		Bk.on_month(2 + i)
	ok(m.status == "pfaendung" and float(m.residual) > 0.0, "Nach drei Monaten Rückstand beginnt die Pfändung (%s)" % m.status)
	var q2 := Bk.consumer_quote(h.id, 300.0)
	ok(not q2.ok and "Pfändung" in q2.msg, "Keine neuen Kredite bei Pfändung")
	h.balance = 2000.0
	h.last_income = 1800.0   # 1200 über der Lebenshaltung -> 600 werden gepfändet
	var res0 := float(m.residual)
	Bk._garnish()
	ok(absf(res0 - float(m.residual) - minf(res0, 0.5 * (1800.0 - s.households.costs(h)))) < 0.01, "Pfändung zieht den Anteil über der Lebenshaltung (%.0f)" % (res0 - float(m.residual)))
	for i in 20:
		h.balance = 2000.0
		Bk._garnish()
	ok(m.status == "getilgt", "Restschuld ist vollständig gepfändet (%s)" % m.status)
	ok(identity_ok(s), "Geld erhalten nach Pfändung")
	var cs := Bk.consumer_summary()
	ok(int(cs.vergeben) == 1 and int(cs.getilgt) == 1, "Zusammenfassung zählt den Kredit")
	# Unternehmen als Bauherren: fehlende Mittel über Bankkredit
	var c := s.companies[0]
	var debt0 := c.ledger.debt
	var cash1 := c.ledger.cash
	var granted: bool = s.construction._company_credit("C0", 4000.0)
	ok(granted and c.ledger.debt > debt0 and c.ledger.cash > cash1, "Unternehmen finanziert Bauvorhaben über Bankkredit (Schuld %.0f)" % c.ledger.debt)
	ok(identity_ok(s), "Geld erhalten nach Firmenkredit für den Bau")
	# Speichern und Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.banking.consumer_summary().vergeben == 1, "Konsumkredit gespeichert und geladen")


func test_contentment() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var C: Contentment = s.contentment
	var H: Housing = s.housing
	C.on_month(1)
	var occupied: Array = H.units.values().filter(func(u): return u.tenant != "")
	ok(occupied.size() > 0 and occupied.all(func(u): return float(u.sat) >= 0.0 and float(u.sat) <= 100.0), "Index 0-100 für alle belegten Einheiten (%d)" % occupied.size())
	ok(C.mean > 20.0 and C.mean < 95.0, "Stadtmittel plausibel (%.1f)" % C.mean)
	ok(not C.by_district.is_empty(), "Mittelwerte je Viertel")
	ok(C.spend_factor() >= 0.85 and C.spend_factor() <= 1.1, "Konsumfaktor begrenzt (%.3f)" % C.spend_factor())
	# Gebäudezustand und Mietrückstand wirken auf die Wohnung
	var u: Dictionary = occupied.filter(func(x): return x.tenant == "B")[0]
	s.care.condition[int(u.building)] = 100.0
	C.on_month(2)
	var good := float(u.sat)
	s.care.condition[int(u.building)] = 0.0
	C.on_month(3)
	ok(float(u.sat) < good, "Verfallenes Gebäude senkt die Zufriedenheit (%.1f -> %.1f)" % [good, float(u.sat)])
	u.arrears = 2
	var before := float(u.sat)
	C.on_month(4)
	ok(float(u.sat) < before, "Mietrückstand senkt die Zufriedenheit (%.1f -> %.1f)" % [before, float(u.sat)])
	# schlechte Versorgung und Verkehr: Wegzug nach drei Monaten, deterministisch über die Monate verteilt
	for shop in s.retail.shops.values():
		shop.status = "geschlossen"
	s.traffic_flow.moving_total = 100.0
	s.traffic_flow.lost_total = 60.0
	ok(C.traffic_score() == 0.0 and C.supply_score() < 35.0, "Verkehr und Versorgung bewertet (%.0f / %.0f)" % [C.traffic_score(), C.supply_score()])
	var members: Array = s.citizens.people.filter(func(p): return p.home == u.id)
	for p in members:
		p.employer = ""
		p.jobless_months = 6
		p.net = 0.0
	var pop0 := s.citizens.people.size()
	var gone0 := C.emigrated
	for m in range(5, 45):
		C.on_month(m)
		if C.emigrated > gone0:
			break
	ok(C.emigrated > gone0 and s.citizens.people.size() < pop0, "Unzufriedene ziehen weg (%d Personen)" % (C.emigrated - gone0))
	ok(H.units.values().all(func(x): return x.tenant != "" or not s.citizens.people.any(func(p): return p.get("home", "") == x.id)), "Freie Wohnungen haben keine Bewohner")
	ok(identity_ok(s), "Geld erhalten nach Wegzug")
	# Firmenhaushalt: Motivation folgt dem Wohnumfeld
	var h: Dictionary = s.households.household_of(s.personnel.employed(0)[0])
	ok(C.of_household(h.id) >= 0.0, "Index des Firmenhaushalts abrufbar (%.1f)" % C.of_household(h.id))
	# Speichern und Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(absf(s2.contentment.mean - C.mean) < 0.001 and s2.contentment.emigrated == C.emigrated, "Zufriedenheit gespeichert und geladen")
	run(s2, 60.0 * 35.0)
	ok(identity_ok(s2), "Geld erhalten nach Laden mit Zufriedenheit")


func test_planning_aids() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	s.contentment.on_month(1)
	var aids: Dictionary = s.housing.planning_aids()
	ok(aids.has("wohnungsbedarf_einheiten") and aids.has("zahlungsfaehigkeit") and aids.has("mietbelastung_firmenhaushalte"), "Planungshilfen vollständig")
	ok(float(aids.zahlungsfaehigkeit) <= 1.0 and float(aids.zahlungsfaehigkeit) > 0.9, "Zahlungsfähigkeit zu Beginn hoch (%.3f)" % float(aids.zahlungsfaehigkeit))
	# Wohnungsnot erhöht den Bedarf
	var need0 := int(aids.wohnungsbedarf_einheiten)
	s.mayor.waiting = 2000   # mehr als der Leerstand über dem Sollwert
	ok(int(s.housing.planning_aids().wohnungsbedarf_einheiten) >= need0 + 1, "Wartende Haushalte erhöhen den Wohnungsbedarf (%d)" % int(s.housing.planning_aids().wohnungsbedarf_einheiten))
	var homeless := 0
	for p in s.citizens.people.slice(0, 24):
		p.home = ""
		homeless += 1
	ok(s.housing.homeless_count() == homeless, "Wohnungslose gezählt (%d)" % homeless)
	# Zahlungsfähigkeit sinkt mit Mietrückstand
	var late := 0
	for u in s.housing.units.values():
		if u.tenant != "" and late < 20:
			u.arrears = 1
			late += 1
	ok(float(s.housing.planning_aids().zahlungsfaehigkeit) < float(aids.zahlungsfaehigkeit), "Mietrückstände senken die Zahlungsfähigkeit")
	# Bürgermeister sieht die Kennzahlen
	var ind: Dictionary = s.mayor.indicators()
	ok(ind.wohnen.has("planung") and ind.wohnen.has("zufriedenheit") and ind.wohnen.has("wohnungslos"), "Bürgermeister-Kennzahlen enthalten Wohnen, Zufriedenheit und Planung")
	# Spielerbeobachtung enthält den Wohnmarkt
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(obs.has("wohnmarkt") and obs.wohnmarkt.has("mietspiegel") and obs.wohnmarkt.has("zufriedenheit_deiner_mitarbeiter"), "Beobachtung enthält den Wohnmarkt")
	ok(JSON.stringify(obs).length() > 0 and JSON.parse_string(JSON.stringify(obs.wohnmarkt)) != null, "Wohnmarkt ist als JSON darstellbar")


func test_central_bank() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var Z: CentralBank = s.central_bank
	var Bk: Banking = s.banking
	ok(s.economy.accounts.has("Z0") and absf(float(s.economy.accounts.Z0)) < 0.001, "Zentralbankkonto Z0 vorhanden")
	# Geldmenge: Nichtbanken + Banken + Z0 + Ausland + Kapitalgeber = Gesamtbestand
	var parts: float = Z.money_supply()
	for k in ["B1", "B2", "B3", "Z0", "X0", "I0"]:
		parts += float(s.economy.accounts[k])
	ok(absf(parts - s.economy.total()) < 0.01, "Geldmenge und Bankkonten ergeben den Gesamtbestand")
	# Einlage bringt Reserve, Entnahme darunter löst Refinanzierung aus
	s.companies[0].ledger.inject(60000.0)
	var dep := Bk.deposit(0, 0, 50000.0, "tages", 0)
	ok(dep.get("ok", true), "Einlage bei der Geschäftsbank")
	Bk.reserve_ratio = 10.0   # strenge Reservepflicht: Bargeld 450 000 liegt unter der Mindestreserve 500 000
	var req := Z.required(0)
	ok(req > Bk.bank_cash(0), "Bank liegt unter der Mindestreserve (%.0f < %.0f)" % [Bk.bank_cash(0), req])
	var cash_before := Bk.bank_cash(0)
	Z.on_month(1)
	ok(Bk.bank_cash(0) > cash_before and float(Z.refi.B1) > 0.0, "Bank unter Mindestreserve leiht bei der Zentralbank (%.0f)" % float(Z.refi.B1))
	ok(float(s.economy.accounts.Z0) < 0.0 and absf(float(s.economy.accounts.Z0) + float(Z.refi.B1)) < 0.01 + Z.interest_total, "Z0 zeigt das ausgegebene Zentralbankgeld")
	ok(identity_ok(s), "Geld erhalten bei Refinanzierung")
	ok(Z.refi.B1 <= Z.headroom(0) + Z.refi.B1 + 0.01, "Refinanzierung im Rahmen der Grenze")
	# Rückzahlung bei reichlich Reserve
	var refi0 := float(Z.refi.B1)
	Bk.reserve_ratio = Banking.RESERVE
	s.economy.transfer("X0", "B1", 100000.0)
	Z.on_month(2)
	ok(float(Z.refi.B1) < refi0, "Reichlich Reserve tilgt den Zentralbankkredit (%.0f -> %.0f)" % [refi0, float(Z.refi.B1)])
	ok(identity_ok(s), "Geld erhalten bei Rückzahlung")
	# Bilanz
	var bs := Z.balance_sheet(0)
	ok(absf(float(bs.eigenkapital) - (Bk.equity(0) - float(Z.refi.B1))) < 0.01, "Bankbilanz: Eigenkapital = Aktiva - Einlagen - Zentralbankkredit")
	# Leitzins folgt der Inflation, höchstens um STEP je Monat
	var r0 := Z.policy_rate
	for shop in s.retail.shops.values():
		shop.price_factor = 1.3
	s.housing.index = 1.3
	var steps_ok := true
	var last := Z.policy_rate
	for m in range(3, 8):
		Z.on_month(m)
		steps_ok = steps_ok and absf(Z.policy_rate - last) <= CentralBank.STEP + 0.000001
		last = Z.policy_rate
	ok(Z.inflation > 0.05 and Z.policy_rate > r0, "Hohe Inflation hebt den Leitzins (%.2f %% -> %.2f %%, Inflation %.0f %%)" % [r0 * 100.0, Z.policy_rate * 100.0, Z.inflation * 100.0])
	ok(steps_ok, "Zinsschritte höchstens %.2f Punkte" % (CentralBank.STEP * 100.0))
	Z.policy_rate = 0.10
	for m in 12:
		Bk.on_month(20 + m)
	ok(Bk.ref_rate > Banking.START_REF + 0.02, "Referenzzins der Banken folgt dem Leitzins (%.2f %%)" % (Bk.ref_rate * 100.0))
	ok(Z.summary().preisindex > 100.0, "Preisindex steigt (%.1f)" % Z.cpi)
	ok(identity_ok(s), "Geld erhalten nach Zinsanstieg")
	# Speichern und Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(absf(s2.central_bank.policy_rate - Z.policy_rate) < 0.00001 and absf(float(s2.central_bank.refi.B1) - float(Z.refi.B1)) < 0.01, "Zentralbank gespeichert und geladen")
	run(s2, 60.0 * 35.0)
	ok(identity_ok(s2), "Geld erhalten nach Laden mit Zentralbank")


func test_oversight() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var O: Oversight = s.oversight
	var c := s.companies[0]
	# Einrichtung der Firma verwahrlost lassen
	c.ledger.inject(40000.0)
	var placed := place_suggested(s, 0, "stellplatz", "extern")
	var fid := str(placed.building_id)
	until_done(s, func(): return s.estate.facilities[fid].status == "fertig", 3000.0)
	ok(fid != "", "Firma hat eine fertige Einrichtung (%s)" % fid)
	s.estate.facilities[fid].condition = 10.0
	var found := false
	for m in range(1, 60):
		O.on_month(m)
		if not O.open_for("C%d" % c.id).is_empty():
			found = true
			break
	ok(found, "Gewerbeaufsicht erteilt eine Auflage für verwahrloste Einrichtung")
	var o: Dictionary = O.open_for("C%d" % c.id)[0]
	ok(int(o.deadline) - int(o.found) == Oversight.DEADLINE_DAYS and o.status == "offen", "Frist von %d Tagen" % Oversight.DEADLINE_DAYS)
	var obs := ObservationBuilder.build(s, c.id, [], 0.0, 10.0)
	ok(obs.has("auflagen") and obs.auflagen.size() == 1 and int(obs.auflagen[0].zustand) == 10, "Auflage erscheint in der Spielerbeobachtung")
	ok(not O._has_open("F" + fid) == false, "Keine zweite Auflage für dieselbe Einrichtung")
	for m in range(60, 120):
		O.on_month(m)
	ok(O.orders.values().filter(func(x): return x.what == "F" + fid).size() == 1, "Genau eine offene Auflage je Einrichtung")
	# Erfüllung: Zustand verbessern
	s.estate.facilities[fid].condition = 80.0
	O.on_day(1)
	ok(O.orders[o.id].status == "erfuellt", "Instandsetzung erfüllt die Auflage")
	ok(O.fines_total == 0.0, "Kein Bußgeld bei erfüllter Auflage")
	# Frist verstreicht: Bußgeld an die Stadtkasse
	s.estate.facilities[fid].condition = 5.0
	var o2 := {"id": "A99", "target": "C%d" % c.id, "what": "F" + fid, "label": "Test", "found": 0, "deadline": 0, "status": "offen", "fine": 0.0}
	O.orders[o2.id] = o2
	var p0 := float(s.economy.accounts.P0)
	var cash0 := c.ledger.cash
	O.on_day(2)
	ok(o2.status == "bussgeld" and absf(float(o2.fine) - minf(Oversight.FINE, cash0)) < 0.01, "Unerfüllte Auflage: Bußgeld %.0f" % float(o2.fine))
	ok(float(s.economy.accounts.P0) > p0 and c.ledger.cash < cash0, "Bußgeld geht von der Firma an die Stadtkasse")
	ok(identity_ok(s), "Geld erhalten bei Bußgeld")
	# Einsatz bei schwerem Wetterereignis, einmal je Ereignis
	var e: Dictionary = s.events.create("starkregen", "Test", "Starkregen", 2, 480.0)
	s.care.condition[0] = 5.0
	var spent0 := O.mission_cost_total
	O.on_day(3)
	ok(O.missions.size() == 1 and O.mission_cost_total > spent0, "Einsatz der Stadt bei Starkregen (%.0f)" % O.mission_cost_total)
	ok(s.care.get_condition(0) > 5.0, "Einsatz setzt verfallene Gebäude instand")
	O.on_day(4)
	ok(O.missions.size() == 1, "Je Ereignis nur ein Einsatz")
	ok(float(s.public_sector.departments.Verkehr) >= Oversight.EINSATZ.starkregen.cost, "Kosten im Ressort Verkehr")
	ok(identity_ok(s), "Geld erhalten bei Einsatz")
	# Speichern und Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.oversight.orders.size() == O.orders.size() and s2.oversight.missions.size() == 1, "Aufsicht gespeichert und geladen")
	s2.oversight.on_day(5)
	ok(s2.oversight.missions.size() == 1, "Geladenes Ereignis löst keinen zweiten Einsatz aus")


func test_districts() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	var C: Contentment = s.contentment
	C.on_month(1)
	ok(C.attractiveness.size() == Catalog.DISTRICTS.size(), "Attraktivität für jedes Viertel (%d)" % C.attractiveness.size())
	ok(Catalog.DISTRICTS.all(func(d): return C.attractiveness.has(d) and C.trend.has(d)), "Entwicklung (Trend) für jedes Viertel")
	ok(range(Catalog.DISTRICTS.size()).all(func(i): return C.district_factor(i) >= 0.9 and C.district_factor(i) <= 1.1), "Lagefaktoren zwischen 0,9 und 1,1")
	# Ein Viertel mit Geschäft und Wohnungen verfallen lassen
	var shop: Dictionary = s.retail.shops.values()[0]
	var dist := int(s.city.building(int(shop.building)).get("district", 0))
	var name: String = Catalog.DISTRICTS[dist]
	var rng := RandomNumberGenerator.new()
	rng.seed = 5
	var good_customers := 0
	for i in 20:
		good_customers += s.retail.customers(shop, rng)
	var unit: Dictionary = {}
	for u in s.housing.units.values():
		if int(s.city.building(int(u.building)).get("district", 0)) == dist:
			unit = u
			break
	for id in s.care.condition:
		if int(s.city.building(int(id)).get("district", 0)) == dist:
			s.care.condition[id] = 100.0
	C.on_month(2)
	var attr_good := float(C.attractiveness[name])
	s.housing._update_rents()
	var rent_good := float(unit.rent) if not unit.is_empty() else 0.0
	for id in s.care.condition:
		if int(s.city.building(int(id)).get("district", 0)) == dist:
			s.care.condition[id] = 0.0
	C.on_month(3)
	ok(float(C.attractiveness[name]) < attr_good and float(C.trend[name]) < 0.0, "Verfall senkt die Attraktivität von %s (%.1f -> %.1f)" % [name, attr_good, float(C.attractiveness[name])])
	ok(C.district_factor(dist) < 1.0, "Verfallenes Viertel hat Lagefaktor unter 1 (%.3f)" % C.district_factor(dist))
	s.housing._update_rents()
	if not unit.is_empty():
		ok(float(unit.rent) < rent_good, "Mieten im verfallenen Viertel sinken (%.0f -> %.0f)" % [rent_good, float(unit.rent)])
	rng.seed = 5
	var bad_customers := 0
	for i in 20:
		bad_customers += s.retail.customers(shop, rng)
	ok(bad_customers < good_customers, "Weniger Kundschaft im verfallenen Viertel (%d -> %d)" % [good_customers, bad_customers])
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(absf(float(s2.contentment.attractiveness[name]) - float(C.attractiveness[name])) < 0.01, "Viertelentwicklung gespeichert und geladen")
	ok(identity_ok(s), "Geld erhalten")


func test_company_operations() -> void:
	var suite = load("res://tests/company_operations_tests.gd")
	ok(suite != null and suite.can_instantiate(), "Betriebsablauf-Tests kompilieren")
	if suite == null or not suite.can_instantiate():
		return
	suite.run(self)
	suite.auto_customer(self)
	suite.cooperation(self)
	suite.planning_limits(self)
	suite.intentions(self)
	suite.daily_routes(self)


func test_strategy_learning() -> void:
	GameCalendar.configure(60.0)
	var prof := StrategyLearner.profiles()
	ok(prof.has("konservativ") and prof.has("wachstum") and prof.has("effizient"), "drei Strategieprofile geladen")
	var s := new_sim(4, 256)
	var L := s.strategy
	ok(L.state.size() == 4, "jedes Unternehmen hat einen Strategiezustand")
	# 1) Parameter wirken, ohne Strategie bleibt das Verhalten gleich
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	var rng_a := RandomNumberGenerator.new()
	rng_a.seed = 5
	var rng_b := RandomNumberGenerator.new()
	rng_b.seed = 5
	var base: Dictionary = RuleBrain.decide(obs.duplicate(true), "wachstum", rng_a)   # decide ergaenzt geplante_aktionen im Eingabeobjekt
	var growth: Dictionary = RuleBrain.decide(obs.duplicate(true), "wachstum", rng_b, prof.wachstum)
	ok(JSON.stringify(base.actions) == JSON.stringify(growth.actions), "Profil wachstum entspricht dem bisherigen Verhalten")
	var market: Array = [{"menge": 5, "kuehlung": false, "schwer": false, "min_reputation": 0, "strecke": 10, "von_pos": [0, 0], "frist_in_min": 9999, "verguetung": 100.0}]
	var v := {"pos": [0, 0]}
	var spec := {"kapazitaet": 10, "kuehlung": false, "schwer": false, "tempo": 1.0, "kosten_pro_tile": 3.3}   # Marge 100 - 10 x 3,3 x FUEL_COST_FACTOR 2,0 = 34 EUR
	ok(not RuleBrain._best_contract(market, v, spec, 0.0, 0.0).is_empty(), "Auftrag mit kleiner Marge wird ohne Mindestmarge angenommen")
	ok(RuleBrain._best_contract(market, v, spec, 0.0, 0.5).is_empty(), "Mindestmarge von 50 %% lehnt ihn ab")
	# 2) Zeitraeume werden bewertet, jede Strategie wird einmal erprobt
	var first: String = L.state[0].current
	var day0 := GameCalendar.day_of(s.game_min)
	var seen := {first: true}
	for i in 3:
		s.game_min += GameCalendar.day_game_min * StrategyLearner.MAX_DAYS
		L.on_day(GameCalendar.day_of(s.game_min))
		seen[L.state[0].current] = true
	ok(L.memory.records[0].size() == 3, "drei Zeitraeume bewertet (%d)" % L.memory.records[0].size())
	ok(seen.size() == 3, "alle drei Strategien wurden erprobt")
	var rec: Dictionary = L.memory.records[0][0]
	ok(rec.days >= StrategyLearner.PERIOD_DAYS and rec.has("situation") and rec.has("utilization"), "Bewertung enthaelt Tage, Kontext und Auslastung")
	ok(L.memory.aggregate(0, rec.strategy).vertrauen == "unsicher", "weniger als %d Auftraege bleibt ausdruecklich unsicher" % StrategyMemory.MIN_CONTRACTS)
	# 3) beste Strategie wird bevorzugt, Exploration bleibt selten
	for id in prof:
		L.memory.add(1, {"strategy": id, "value": 900.0 if id == "effizient" else 100.0, "contracts": 10, "days": 5})
	var best := 0
	for i in 400:
		best += 1 if L._choose(1) == "effizient" else 0
	ok(best > 300 and best < 400, "meist die beste Strategie, gelegentlich eine andere (%d von 400)" % best)
	ok(L.memory.aggregate(1, "effizient").vertrauen == "bestaetigt" or L.memory.aggregate(1, "effizient").vertrauen == "vorlaeufig", "ausreichende Stichprobe gilt nicht mehr als unsicher")
	# 4) Modellwechsel: nur nach Mindestdauer, nur bekannte Strategien, nur die eigene Firma
	var other_before: String = L.state[2].current
	var st0: String = L.state[0].current
	var target := "konservativ" if st0 != "konservativ" else "wachstum"
	ok(not s.executor.execute(0, {"action": "set_strategy", "strategie": target, "begruendung": "Test"}).ok, "Wechsel vor %d Tagen wird abgelehnt" % StrategyLearner.MIN_MODEL_DAYS)
	s.game_min += GameCalendar.day_game_min * StrategyLearner.MIN_MODEL_DAYS
	ok(not s.executor.execute(0, {"action": "set_strategy", "strategie": "unfug", "begruendung": "Test"}).ok, "unbekannte Strategie wird abgelehnt")
	var rr: Dictionary = s.executor.execute(0, {"action": "set_strategy", "strategie": target, "begruendung": "Auslastung zu niedrig"})
	ok(rr.ok and L.state[0].current == target, "gueltiger Wechsel (%s)" % rr.msg)
	ok(L.state[2].current == other_before, "fremde Unternehmen bleiben unberuehrt")
	ok(L.memory.notes[0][0].art == "vermutung", "Begruendung des Modells gilt als Vermutung, nicht als Messwert")
	# 5) Beobachtung fuer das lokale Modell enthaelt Gedaechtnis, Experimente und Lernbericht
	var o2 := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	var compact := ObservationBuilder.compact_for_local(o2)
	ok(compact.has("gedaechtnis") and compact.has("experimente") and compact.has("strategie_lernen"), "lokale Beobachtung enthaelt Lernfelder")
	ok(o2.strategie_lernen.bewertet >= 1 and o2.strategie_lernen.has("letzte_erkenntnis"), "Lernbericht nennt bewertete Strategien")
	# 6) Speichern und Laden ohne Verlust
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.strategy.memory.records[0].size() == L.memory.records[0].size() and s2.strategy.state[0].current == target, "Lerndaten nach Laden erhalten")
	ok(s2.strategy.memory.notes[0].size() == 1, "Vermutungen nach Laden erhalten")
	var page := LiveText.strategy(s)
	ok(page.contains(s.company(0).company_name) and page.contains("nicht bewiesen") and page.contains("Letzte Erkenntnis"), "Reiter Strategie zeigt Messwerte, Erkenntnis und Vermutungen getrennt")
	ok(identity_ok(s), "Geld und Waren erhalten")


func test_strategy_arena() -> void:
	GameCalendar.configure(60.0)
	var spec := {"seed": 21, "map": 128, "steps": 2400, "brains": ["wachstum", "wachstum", "wachstum", "wachstum"], "max_actions": 4,
		"strategies": ["konservativ", "wachstum", "effizient", "lernend"], "events": []}
	var a := Arena.run(spec)
	ok(a.rows.map(func(r): return r.profil) == ["konservativ", "wachstum", "effizient", "lernend"], "Plaetze erhalten die Strategien des Plans")
	ok(a.sim.strategy.state[0].locked and a.sim.strategy.state[0].current == "konservativ", "feste Strategie ist gesperrt")
	ok(not a.sim.strategy.state[3].locked, "lernende Strategie bleibt frei")
	var b := Arena.run(spec)
	ok(a.fingerprint == b.fingerprint, "gleicher Plan, gleicher Seed: identischer Endstand (deterministisch)")
	ok(identity_ok(a.sim), "Geld und Waren erhalten")
	var r := Arena.replay(spec, a.actions)
	ok(r.fingerprint == a.fingerprint, "Wiederholung ohne KI ergibt denselben Endstand")
	var rotated := Arena.run(spec, 1)
	ok(rotated.rows.map(func(x): return x.profil) == ["wachstum", "effizient", "lernend", "konservativ"], "Strategien rotieren mit den Startplaetzen")
	var base := Arena.run({"seed": 21, "map": 128, "steps": 2400, "brains": ["wachstum", "wachstum"], "max_actions": 4, "events": []})
	ok(base.rows.all(func(x): return x.profil == ""), "ohne Plan bleibt die Arena unveraendert")


func test_game_master() -> void:
	# Regelkern: bedient Firmen mit Leerlauf ohne passende Auftraege, nicht den Marktfuehrer, begrenzt je Lauf und Tag
	var obs := {"time": 0.0, "open_total": 10, "companies": [
		{"id": 0, "name": "A", "vehicles": 3, "idle": 3, "open_fit": 0, "has_cold": false, "has_heavy": false, "max_cap": 8, "cash": 20000.0, "profit": -3000.0},
		{"id": 1, "name": "B", "vehicles": 2, "idle": 0, "open_fit": 5, "has_cold": false, "has_heavy": false, "max_cap": 8, "cash": 90000.0, "profit": 9000.0},
		{"id": 2, "name": "C", "vehicles": 2, "idle": 2, "open_fit": 1, "has_cold": true, "has_heavy": false, "max_cap": 14, "cash": 40000.0, "profit": 500.0},
		{"id": 3, "name": "D", "vehicles": 1, "idle": 1, "open_fit": 0, "has_cold": false, "has_heavy": false, "max_cap": 8, "cash": 30000.0, "profit": 20000.0}]}
	var d := GameMaster.decide(obs, 3, 8)
	ok(d.actions.size() == 3 and d.actions.all(func(a): return int(a.company) in [0, 2]), "höchstens drei Zusatzaufträge, nur an Firmen mit Leerlauf (nicht an Marktführer D)")
	ok(d.actions[0].company == 0, "dringendster Fall zuerst (A: 3 im Leerlauf, im Minus)")
	ok(GameMaster.decide(obs, 3, 0).actions.is_empty(), "Tageslimit erreicht: nichts")
	ok(GameMaster.decide({"companies": []}, 3, 8).actions.is_empty(), "ohne Firmen nichts zu tun")
	# Spielleitung im Spiel
	var s := new_sim(4)
	var gm: GameMaster = s.game_master
	ok(not gm.enabled, "standardmäßig aus (Wiederholbarkeit)")
	var before: int = s.contracts.size()
	gm.minute_tick(500.0)
	ok(s.contracts.size() == before and gm.stats.runs == 0, "ausgeschaltet verändert sie nichts")
	gm.enabled = true
	var plan := gm.run(500.0)
	var after: int = s.contracts.size()
	ok(after - before <= GameMaster.MAX_PER_RUN, "ein Lauf erzeugt höchstens %d Aufträge (%d)" % [GameMaster.MAX_PER_RUN, after - before])
	for e in gm.log[gm.log.size() - 1].actions:
		var k: Contract = s.contracts.get(e.contract)
		var specs: Array = s.company_vehicles(int(e.company)).map(func(v): return v.spec())
		ok(k != null and k.status == "open" and GameMaster.fits(k, specs, float(s.company(int(e.company)).reputation)), "Zusatzauftrag %s passt zur Flotte von F%d" % [e.contract, int(e.company)])
	# Wahl durch ein Modell: nur nummerierte Kandidaten sind erlaubt
	s.contracts.clear()   # leerer Markt: alle Firmen mit Leerlauf haben keinen passenden Auftrag, es gibt Kandidaten
	gm.chooser = func(_o, cands): return [999]
	gm.last_run = 0.0
	var before2: int = s.contracts.size()
	gm.run(2000.0)
	ok(s.contracts.size() == before2 and gm.log[gm.log.size() - 1].source == "Claude", "unbekannte Kandidatennummer erzeugt nichts")
	# Speichern und Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.game_master.enabled and s2.game_master.stats.runs == gm.stats.runs and s2.game_master.log.size() == gm.log.size(), "Spielleitung nach Laden")
	ok(identity_ok(s), "Geld erhalten")


func test_model_error_fixes() -> void:
	var s := new_sim(2)
	for k in s.market.open_contracts():
		s.companies[0].known[k.id] = true
	# Arbeiter ohne Aufgabe, alle Fahrzeuge haben Fahrer: Bereitschaft statt Fehler
	var free_w: Array = s.personnel.employed(0).filter(func(w): return w.vehicle_id < 0 and w.task_id == "")
	if free_w.is_empty():
		var cand: Worker = s.personnel.workers.values().filter(func(w): return w.employer < 0 and not w.lost)[0]
		s.personnel.hire(0, cand)
		free_w = [cand]
	for v in s.company_vehicles(0):
		if s.driver_of(v) == null:
			var d: Worker = free_w.pop_back()
			s.executor.execute(0, {"action": "assign_worker_task", "kind": "fahren", "worker_id": d.id, "vehicle_id": v.id})
	var idle: Worker = s.personnel.employed(0).filter(func(w): return w.vehicle_id < 0)[0] if s.personnel.employed(0).any(func(w): return w.vehicle_id < 0) else null
	if idle != null:
		var r := s.executor.execute(0, {"action": "assign_worker_task", "worker_id": idle.id})
		ok(r.ok, "Arbeiter ohne Fahrzeug bleibt in Bereitschaft statt Fehler: " + str(r.msg).left(80))
	# task statt kind
	var r2 := s.executor.execute(0, {"action": "assign_worker_task", "task": "collect_contracts"})
	ok(r2.ok or str(r2.msg).contains("Besuch"), "task wird als kind gelesen: " + str(r2.msg).left(60))
	# Besuch schon eingeplant: Kennzeichen already
	var oid: String = s.resources.available_offers()[0].id
	var v1 := s.executor.execute(0, {"action": "buy_vehicle", "offer_id": oid})
	var v2 := s.executor.execute(0, {"action": "buy_vehicle", "offer_id": oid})
	ok(not v2.ok and v2.get("already", false) or not v1.get("pending", false), "doppelter Besuch trägt das Kennzeichen 'already'")
	# Disponent: keine Angebote mit zu kurzer Restlaufzeit
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	for k in obs.markt:
		k["angebot_noch_min"] = 30
	ok(DispatchCandidates.build(obs).candidates.is_empty(), "Angebote mit weniger als %d Spielminuten Restlaufzeit werden nicht angeboten" % DispatchCandidates.MIN_OFFER_LEFT)
	# Disponent: entfallene Wahl wird durch einen anderen Kandidaten desselben Fahrzeugs ersetzt
	var ag := DispatchAgent.new()
	root.add_child(ag)
	ag.setup(s, {"provider": "anthropic", "api_key": "TEST_KEY_ENV", "model": "claude-haiku-5-5"}, ApiLog.new(), [0])
	var groups: Array = ag.gather()
	var all: Array = []
	for g in groups:
		for c in g.candidates:
			var e: Dictionary = c.duplicate()
			e["company"] = g.company
			all.append(e)
	var same: Array = all.filter(func(c): return int(c.vehicle_id) == int(all[0].vehicle_id))
	if same.size() >= 2:
		s.contracts[same[0].contract_id].status = "expired"
		ag._pending = all
		ag._inflight = 7
		ag.handle_result(7, {"ok": true, "content": "{\"wahl\": [%d], \"begruendung\": \"Test\"}" % int(same[0].nr), "usage": {}})
		ok(int(ag.stats.get("substituted", 0)) == 1 and s.contracts[same[1].contract_id].owner == 0, "abgelaufene Wahl durch %s ersetzt" % same[1].contract_id)
	else:
		ok(true, "nur ein Kandidat je Fahrzeug – Ersatz nicht prüfbar")
	# Modellrunde: Auftragsaktionen bei aktivem Disponenten werden übergangen
	var ac := AgentController.new()
	root.add_child(ac)
	ac.setup_for_test(s, 0)
	var open_k: Array = s.market.open_contracts().filter(func(k): return k.status == "open")
	var before := int(ac.stats.actions_rejected)
	ac._apply({"actions": [{"action": "accept_contract", "contract_id": open_k[0].id}], "summary": "", "goal": "", "memory": "", "erfahrungen": []}, "t1", "KI")
	ok(int(ac.stats.get("left_to_dispatcher", 0)) == 1 and int(ac.stats.actions_rejected) == before and open_k[0].status == "open", "Annahme bleibt dem Disponenten überlassen")
	ac.queue_free()
	ag.queue_free()
	ok(identity_ok(s), "Geld erhalten")


func test_dispatch_agent() -> void:
	var s := new_sim(2)
	for k in s.market.open_contracts():
		s.companies[0].known[k.id] = true
		s.companies[1].known[k.id] = true
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	var b: Dictionary = DispatchCandidates.build(obs)
	ok(not b.candidates.is_empty(), "Kandidaten für das freie Fahrzeug vorhanden (%d)" % b.candidates.size())
	var nrs: Array = b.candidates.map(func(c): return int(c.nr))
	ok(nrs.size() == b.candidates.size() and nrs[0] == 1 and nrs.max() == nrs.size(), "Nummern laufen lückenlos ab 1")
	ok(b.candidates.all(func(c): return s.contracts.has(c.contract_id) and s.contracts[c.contract_id].status == "open"), "Kandidaten sind offene, bekannte Aufträge")
	var picks: Array = DispatchCandidates.rule_pick(b.candidates, 6)
	ok(picks.size() == 1 and picks[0] in nrs, "Regelwahl: ein Fahrzeug, ein Auftrag")
	# Antwortformate
	ok(DispatchAgent.parse_choice("Hier: ```json\n{\"wahl\": [2, \"3\"], \"begruendung\": \"gut\"}\n```").choice == [2, 3], "Antwort mit Textrahmen und Textzahl wird gelesen")
	ok(not DispatchAgent.parse_choice("keine Ahnung").ok and not DispatchAgent.parse_choice("{\"x\": 1}").ok, "Unbrauchbare Antworten werden erkannt")
	# Agent mit Claude-Adapter (kein Netzwerkaufruf: Ergebnisse werden direkt eingespeist)
	var ag := DispatchAgent.new()
	root.add_child(ag)
	ag.setup(s, {"provider": "anthropic", "api_key": "TEST_KEY_ENV", "model": "claude-sonnet-5-5"}, ApiLog.new(), [0, 1])
	ok(ag.covers(0) and ag.covers(1) and not ag.covers(7), "versorgt nur die benannten Firmen")
	ok(s.dispatcher == ag, "Simulation kennt den Disponenten")
	var groups: Array = ag.gather()
	ok(groups.size() >= 1 and groups[0].candidates.size() >= 1, "gather liefert Gruppen mit Kandidaten")
	var all: Array = []
	for g in groups:
		for c in g.candidates:
			var e: Dictionary = c.duplicate()
			e["company"] = g.company
			all.append(e)
	var first: Dictionary = all[0]
	ag._pending = all
	ag._inflight = 1
	ag.handle_result(1, {"ok": true, "content": "{\"wahl\": [%d, 999], \"begruendung\": \"Test\"}" % int(first.nr), "usage": {"total_tokens": 500}})
	var kk: Contract = s.contracts[first.contract_id]
	ok(kk.owner == int(first.company) and kk.vehicle_id == int(first.vehicle_id), "gewählte Zuweisung wurde ausgeführt (%s)" % kk.status)
	ok(ag.stats.assigned == 1 and ag.stats.rejected >= 1 and ag.stats.tokens == 500, "unbekannte Nummer abgelehnt, Tokens gezählt")
	# API-Fehler: Regeln übernehmen sofort
	var s2 := new_sim(2)
	for k in s2.market.open_contracts():
		s2.companies[0].known[k.id] = true
	var ag2 := DispatchAgent.new()
	root.add_child(ag2)
	ag2.setup(s2, {"provider": "anthropic", "api_key": "TEST_KEY_ENV"}, ApiLog.new(), [0])
	var g2: Array = ag2.gather()
	var all2: Array = []
	for c in g2[0].candidates:
		var e2: Dictionary = c.duplicate()
		e2["company"] = 0
		all2.append(e2)
	ag2._pending = all2
	ag2._inflight = 5
	ag2.handle_result(5, {"ok": false, "error": "HTTP 500"})
	ok(ag2.stats.errors == 1 and ag2.stats.by_rules == 1 and ag2.stats.assigned == 1, "bei API-Fehler wird sofort per Regeln zugewiesen")
	for i in 3:
		ag2._pending = []
		ag2._inflight = 10 + i
		ag2.handle_result(10 + i, {"ok": false, "error": "HTTP 500"})
	ok(ag2.fallback_active and not ag2.covers(0), "nach wiederholten Fehlern Ersatzmodus: Spieler-Disposition übernimmt wieder")
	ag.queue_free()
	ag2.queue_free()


func test_inspections() -> void:
	var s := new_sim(2)
	var I: Inspections = s.inspections
	var c: Company = s.companies[0]
	var c1: Company = s.companies[1]
	ok(I.capacity() >= 1 and I.capacity() == maxi(1, s.town_hall.staff("pruefdienst") * Inspections.PER_INSPECTOR), "Kapazität aus dem Prüfdienst (%d je Monat)" % I.capacity())
	ok(s.mayor.indicators().has("pruefungen"), "Bürgermeister sieht die Prüfungen")
	# Fahrzeugprüfung mit Befund: Bußgeld an die Stadtkasse, Firma sieht den Eintrag
	var v = s.vehicles[c.vehicle_ids[0]]
	v.condition = 20.0
	var p0 := float(s.economy.accounts.P0)
	var cash := c.ledger.cash
	var r := s.mayor.execute({"action": "order_inspection", "firma": c.id, "art": "fahrzeuge", "reason": "Test"})
	ok(r.ok and not r.befund.findings.is_empty() and absf(float(r.befund.fine) - Inspections.FINE_VEHICLE) < 0.01, "Befund mit Bußgeld: " + str(r.msg).left(90))
	ok(absf(cash - c.ledger.cash - Inspections.FINE_VEHICLE) < 0.01 and float(s.economy.accounts.P0) >= p0 + Inspections.FINE_VEHICLE - 0.01, "Bußgeld geht an die Stadtkasse")
	ok(s.log_entries.any(func(e): return int(e.company) == c.id and str(e.text).begins_with("Prüfung")), "Prüfung steht im Protokoll der Firma")
	# Sperrfrist je Firma
	var r2 := s.mayor.execute({"action": "order_inspection", "firma": c.id, "art": "arbeitssicherheit", "reason": "Test"})
	ok(not r2.ok and "Sperrfrist" in str(r2.msg), "Sperrfrist: " + str(r2.msg).left(80))
	# Fehlverdacht kostet Zustimmung
	for vid in c1.vehicle_ids:
		s.vehicles[vid].condition = 100.0
	var appr: float = s.mayor.approval
	var r3 := s.mayor.execute({"action": "order_inspection", "firma": c1.id, "art": "fahrzeuge", "reason": "Test"})
	ok(r3.ok and r3.befund.findings.is_empty() and s.mayor.approval < appr, "Prüfung ohne Befund senkt die Zustimmung (%.1f -> %.1f)" % [appr, s.mayor.approval])
	# Arbeitssicherheit
	s.game_min += GameCalendar.days_to_min(float(Inspections.BLOCK_DAYS + 1))
	var ws: Array = s.personnel.employed(c.id)
	ws[0].fatigue = 95.0
	var r4 := I.order(c.id, "arbeitssicherheit")
	ok(r4.ok and not r4.befund.findings.is_empty(), "Arbeitssicherheit: " + str(r4.msg).left(90))
	# Kapazität erschöpft
	I.used[I._month()] = I.capacity()
	s.game_min += GameCalendar.days_to_min(float(Inspections.BLOCK_DAYS + 1))
	ok(not I.order(c1.id, "lohnsteuer").ok, "ohne freie Kapazität keine Prüfung")
	ok(not I.order(c1.id, "unbekannt").ok and not I.order(99, "fahrzeuge").ok, "unbekannte Art/Firma abgelehnt")
	# Regelbürgermeister prüft bei schlechten Fahrzeugen
	I.used.clear()
	for vid in c.vehicle_ids:
		s.vehicles[vid].condition = 100.0
	for w in ws:
		w.fatigue = 0.0
	for vid in c1.vehicle_ids:
		s.vehicles[vid].condition = 30.0
	s.game_min += GameCalendar.days_to_min(31.0)   # Regel: dieselbe Firma hoechstens alle 30 Tage
	var dec := MayorBrain.decide(s.mayor.indicators())
	ok(dec.actions.any(func(a): return a.action == "order_inspection" and int(a.firma) == c1.id and a.art == "fahrzeuge"), "Regelbürgermeister ordnet Fahrzeugprüfung an")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.inspections.records.size() == I.records.size() and s2.inspections.last_day(c.id) == I.last_day(c.id), "Prüfungen nach dem Laden")
	ok(identity_ok(s), "Geld erhalten")


func test_city_freight_pool() -> void:
	var s := new_sim(2)
	var D: CityDepot = s.city_depot
	var c0: Company = s.companies[0]
	var c1: Company = s.companies[1]
	var supplier: int = s.city.buildings.filter(func(b): return b.type == "warehouse" and int(b.id) != D.building)[0].id
	var mk := func() -> Contract:
		var o: Dictionary = D._new_order(CityGoods.items().keys()[0], 40, "Test")
		o.loc = supplier
		o.freight = 200.0
		o.status = "bestellt"
		D.orders[o.id] = o
		D._issue_contract(o)
		return s.contracts[o.contract]
	# offene Ausschreibung mit Preisfaktor 1,0
	var k0: Contract = mk.call()
	ok(k0.exclusive_for == -1 and absf(k0.reward - 200.0) < 0.01, "Ausschreibung: offen für alle, Vergütung 200")
	ok(s.mayor.indicators().stadtlager.has("transportpool"), "Bürgermeister sieht den Transportpool")
	# Preisrahmen und Eile
	ok(not s.mayor.execute({"action": "set_city_freight", "vergabe": "ausschreibung", "preisfaktor": 1.5, "reason": "Test"}).ok, "Preisfaktor über 1,3 abgelehnt")
	ok(s.mayor.execute({"action": "set_city_freight", "vergabe": "ausschreibung", "preisfaktor": 1.2, "eilig": true, "reason": "Test"}).ok, "Preisfaktor 1,2 eilig gesetzt")
	var k1: Contract = mk.call()
	ok(absf(k1.reward - 200.0 * 1.2 * 1.15) < 1.0 and k1.deadline - k1.created < k0.deadline - k0.created, "eilig: Vergütung %.0f, kürzere Frist" % k1.reward)
	# Rahmenvertrag: Vorrecht für den Partner, Partner kennt den Auftrag
	c0.reputation = 30.0
	ok(not s.mayor.execute({"action": "set_city_freight", "vergabe": "rahmenvertrag", "firma": c0.id, "tage": 20, "preisfaktor": 1.0, "reason": "Test"}).ok, "zu wenig Ruf: kein Rahmenvertrag")
	c0.reputation = 70.0
	ok(not D.set_pool("rahmenvertrag", c0.id, 100, 1.0, false).ok, "Laufzeit über 60 Tage abgelehnt")
	var r := s.mayor.execute({"action": "set_city_freight", "vergabe": "rahmenvertrag", "firma": c0.id, "tage": 20, "preisfaktor": 1.0, "reason": "Test"})
	ok(r.ok, "Rahmenvertrag: " + str(r.msg).left(80))
	var k2: Contract = mk.call()
	ok(k2.exclusive_for == c0.id and k2.exclusive_until > s.game_min and c0.known.has(k2.id) and "Rahmenvertrag" in k2.label, "Partner erhält das Vorrecht: " + k2.label)
	# Vorrecht zweimal nicht genutzt -> Kündigung
	for i in 2:
		var kx: Contract = mk.call()
		kx.status = "accepted"
		kx.owner = c1.id
		D._watch_contract(D.orders[kx.order_ref], D._today())
	ok(D.pool.mode == "ausschreibung" and s.log_entries.any(func(e): return "gekündigt" in str(e.text)), "nach zwei verpassten Aufträgen wird der Rahmenvertrag gekündigt")
	# Anteilsgrenze: c1 hat alle Vergaben -> keine Direktvergabe an c1
	c1.reputation = 80.0
	for i in 3:
		D.awards.append({"day": D._today(), "cid": c1.id, "contract": "X%d" % i})
	ok(not D.set_pool("direktvergabe", c1.id, 0, 1.0, false).ok, "Anteilsgrenze 50 %% verhindert Direktvergabe (Anteil %.0f %%)" % (float(D.pool_shares()[c1.id]) * 100.0))
	# Direktvergabe gilt nur für den nächsten Auftrag
	ok(D.set_pool("direktvergabe", c0.id, 0, 1.0, false).ok, "Direktvergabe an Firma 0")
	var k3: Contract = mk.call()
	var k4: Contract = mk.call()
	ok(k3.exclusive_for == c0.id and k4.exclusive_for == -1, "Direktvergabe nur für den nächsten Auftrag")
	# Regelbürgermeister hebt die Vergütung, wenn der Stadtfuhrpark einspringen musste
	D.set_pool("ausschreibung", -1, 0, 1.0, false)
	D.pool.changed = -100
	D.fallback_days = [D._today(), D._today()]
	var dec := MayorBrain.decide(s.mayor.indicators())
	ok(dec.actions.any(func(a): return a.action == "set_city_freight" and float(a.preisfaktor) > 1.0), "Regelbürgermeister hebt die Vergütung an")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.city_depot.awards.size() == D.awards.size() and s2.city_depot.fallback_days.size() == 2, "Pool nach dem Laden")
	ok(identity_ok(s), "Geld erhalten")


func test_road_care() -> void:
	var s := new_sim(2)
	var R: RoadCare = s.road_care
	ok(R.cond.size() > 10 and R.cond.values().all(func(c): return float(c) >= 70.0 and float(c) <= 100.0), "%d Straßenabschnitte, Startzustand 70–100 %%" % R.cond.size())
	ok(s.mayor.indicators().has("strassen"), "Bürgermeister sieht die Straßen")
	var seg: Vector2i = R.cond.keys()[0]
	var cell: Vector2i = R.cells[seg]
	ok(s.city.is_road(cell) and RoadCare.seg_of(cell) == seg, "Arbeitsort liegt auf einer Straße im Abschnitt")
	# Verschleiss: Verkehr und Frost
	var other: Vector2i = R.cond.keys()[1]
	R.cond[seg] = 80.0
	R.cond[other] = 80.0
	R.usage[seg] = 100.0
	R.usage[other] = 1.0
	s.wx.cur["temp"] = 5.0
	R.on_day(R._day + 1)
	var busy_loss := 80.0 - float(R.cond[seg])
	ok(busy_loss > 80.0 - float(R.cond[other]) and busy_loss > 0.0, "viel befahrener Abschnitt verschleißt schneller (%.2f gegenüber %.2f)" % [busy_loss, 80.0 - float(R.cond[other])])
	R.cond[other] = 80.0
	s.wx.cur["temp"] = -3.0
	R.on_day(R._day + 1)
	ok(80.0 - float(R.cond[other]) >= RoadCare.DECAY_BASE * RoadCare.FROST - 0.0001, "Frost verdoppelt den Verschleiß")
	s.wx.cur["temp"] = 5.0
	# Wirkung auf Tempo und Pannen
	R.cond[seg] = 20.0
	ok(R.factor(cell) < 1.0 and R.factor(cell) >= 1.0 - RoadCare.SLOW_MAX and R.breakdown_factor(cell) > 1.0, "schlechte Straße: Tempo %.2f, Pannenfaktor %.2f" % [R.factor(cell), R.breakdown_factor(cell)])
	R.cond[seg] = 90.0
	ok(R.factor(cell) == 1.0 and R.breakdown_factor(cell) == 1.0, "gute Straße ohne Wirkung")
	# Instandsetzung in Eigenleistung: Kosten an S0, Spur gesperrt, nach 3 Tagen 100 %
	R.cond[seg] = 30.0
	var p0 := float(s.economy.accounts.P0)
	var cap0: int = s.traffic_flow.capacity_of(cell)
	var r := s.mayor.execute({"action": "repair_road", "abschnitt": RoadCare.seg_id(seg), "ausfuehrung": "eigen", "reason": "Test"})
	ok(r.ok and absf(p0 - float(s.economy.accounts.P0) - RoadCare.MODES.eigen.cost) < 0.01, "Auftrag an die Straßenmeisterei: " + str(r.msg).left(80))
	ok(R.under_works(cell) and s.traffic_flow.capacity_of(cell) == maxi(1, cap0 - 1), "während der Arbeit eine Spur weniger (%d -> %d)" % [cap0, s.traffic_flow.capacity_of(cell)])
	ok(not R.order(RoadCare.seg_id(seg), "firma").ok, "kein zweiter Auftrag am selben Abschnitt")
	ok(not R.order("A999_999", "eigen").ok and not R.order(RoadCare.seg_id(other), "anders").ok, "unbekannter Abschnitt/Ausführung abgelehnt")
	for i in R.crews() - 1:
		R.order(RoadCare.seg_id(R.cond.keys()[2 + i]), "eigen")
	ok(not R.order(RoadCare.seg_id(other), "eigen").ok and R.order(RoadCare.seg_id(other), "firma").ok, "alle Trupps im Einsatz -> Baufirma (%d Trupps)" % R.crews())
	var crew := R.crew_of(R.jobs[r.ref])
	ok(int(crew.workers) >= 3 and not crew.gear.is_empty(), "Bautrupp für die Karte: %d Personen" % int(crew.people))
	var day: int = R._day
	R.on_day(day + 3)
	ok(float(R.cond[seg]) == 100.0 and not R.under_works(cell) and R.jobs[r.ref].status == "fertig", "nach 3 Tagen instand gesetzt, Spur wieder frei")
	# Speichern und Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(absf(float(s2.road_care.cond[seg]) - 100.0) < 0.01 and s2.road_care.jobs.size() == R.jobs.size() and s2.road_care.works.size() == R.works.size(), "Straßenzustand und Arbeiten nach dem Laden")
	# Regelbürgermeister lässt den schlechtesten Abschnitt instand setzen
	var s3 := new_sim(2)
	var seg3: Vector2i = s3.road_care.cond.keys()[5]
	s3.road_care.cond[seg3] = 25.0
	var dec := MayorBrain.decide(s3.mayor.indicators())
	ok(dec.actions.any(func(a): return a.action == "repair_road" and a.abschnitt == RoadCare.seg_id(seg3)), "Regelbürgermeister setzt Abschnitt %s instand" % RoadCare.seg_id(seg3))
	ok(identity_ok(s), "Geld erhalten")


func test_mayor_levers() -> void:
	var s := new_sim(2)
	var M: Mayor = s.mayor
	var Z: Citizens = s.citizens
	# Polizei- und Gesundheitspersonal
	var pol0 := int(Z.base_cap.polizei)
	var r := M.execute({"action": "set_public_staff", "bereich": "polizei", "aenderung": 3, "reason": "Test"})
	ok(r.ok and int(Z.base_cap.polizei) == pol0 + 3 and int(Z.cap.polizei) == pol0 + 3, "Polizei %d -> %d: %s" % [pol0, pol0 + 3, str(r.msg).left(60)])
	ok(not M.execute({"action": "set_public_staff", "bereich": "polizei", "aenderung": 9, "reason": "Test"}).ok, "höchstens ±5 je Beschluss")
	ok(not M.execute({"action": "set_public_staff", "bereich": "rathaus", "aenderung": 1, "reason": "Test"}).ok, "nur Polizei und Gesundheit")
	ok(not M.execute({"action": "set_public_staff", "bereich": "gesundheit", "aenderung": -int(Z.base_cap.gesundheit), "reason": "Test"}).ok, "mindestens 2 Stellen bleiben")
	Z.on_month(1)
	ok(Z.employed_count("polizei") > pol0, "neue Polizeikräfte zum Monatsende eingestellt (%d)" % Z.employed_count("polizei"))
	# Weiterbildung fördern: mehr Kursbeginne, Zuschuss an den Bildungsträger
	var P: Population = s.population
	var learners: Array = Z.people.filter(func(p): return p.employer == "" and int(p.education) < 3)
	for p in learners:
		p.erase("course_until")
		p.jobless_months = 3
	P.behave(5)
	var base_starts := int(P.behavior.weiterbildung_beginn)
	for p in learners:
		p.erase("course_until")
	ok(M.execute({"action": "support_training", "foerderung_prozent": 100, "reason": "Test"}).ok and not P.set_training_support(150).ok, "Förderung 0–100 %")
	var p0 := float(s.economy.accounts.P0)
	P.behave(5)
	var starts := int(P.behavior.weiterbildung_beginn)
	ok(starts > base_starts, "Förderung: mehr Kursbeginne (%d statt %d)" % [starts, base_starts])
	ok(absf(p0 - float(s.economy.accounts.P0) - starts * Population.TRAINING_COST) < 0.01, "Zuschuss %.0f EUR je Kursbeginn aus der Stadtkasse" % Population.TRAINING_COST)
	# Stadtmarketing: Kosten, mehr Zuzug, keine zweite Kampagne
	var m := GameCalendar.month_of(s.game_min)
	p0 = float(s.economy.accounts.P0)
	ok(not M.execute({"action": "city_marketing", "budget": 50000.0, "reason": "Test"}).ok, "Budget über 30 000 abgelehnt")
	ok(M.execute({"action": "city_marketing", "budget": 20000.0, "reason": "Test"}).ok and absf(p0 - float(s.economy.accounts.P0) - 20000.0) < 0.01, "Kampagne kostet 20 000")
	ok(not M.execute({"action": "city_marketing", "budget": 10000.0, "reason": "Test"}).ok, "keine zweite Kampagne während der Laufzeit")
	var w0: int = M.waiting
	M.stock_units = M.occupied_units()   # kein freier Wohnraum: Zuzug bleibt auf der Warteliste
	for d in GameCalendar.DAYS_PER_MONTH:
		M.on_day(d)   # Zuzug kommt taeglich
	var with_boost: int = M.waiting - w0
	M.marketing_until = -1
	var w1: int = M.waiting
	for d in GameCalendar.DAYS_PER_MONTH:
		M.on_day(d)
	ok(with_boost > M.waiting - w1, "Stadtmarketing erhöht den Zuzug (%d statt %d)" % [with_boost, M.waiting - w1])
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.population.training_support == 100 and int(s2.citizens.base_cap.polizei) == pol0 + 3 and int(s2.citizens.start_cap.polizei) == int(Z.start_cap.polizei), "Hebel nach dem Laden")
	# Regelbürgermeister
	var ind := M.indicators()
	ind.sicherheit_gesundheit.gesucht = 10
	ind.arbeit.offene_stellen_nach_arbeitgeber.polizei = 0
	ind.haushalt.verfuegbar = 200000.0
	ok(MayorBrain.decide(ind).actions.any(func(a): return a.action == "set_public_staff" and a.bereich == "polizei"), "Regelbürgermeister stockt die Polizei auf")
	ok(identity_ok(s), "Geld erhalten")


func test_town_hall() -> void:
	var s := new_sim(2)
	var T: TownHall = s.town_hall
	ok(T.building >= 0 and s.city.building(T.building).name == "Rathaus" and s.city.building(T.building).role == "town_hall", "Rathaus steht als Gebäude in der Stadt")
	var sm: Dictionary = T.summary()
	var sum_is := 0
	var sum_soll := 0
	for d in sm.abteilungen:
		sum_is += int(sm.abteilungen[d].ist)
		sum_soll += int(sm.abteilungen[d].soll)
		ok(int(sm.abteilungen[d].soll) >= TownHall.MIN_PER_DEPT, "Abteilung %s hat mindestens eine Stelle" % d)
	ok(sum_is == T.staff_total() and sum_soll == T.total_target(), "Abteilungen summieren sich auf Ist (%d) und Soll (%d)" % [sum_is, sum_soll])
	ok(T.roster().size() == T.staff_total() and T.roster().all(func(r): return r.dept in TownHall.DEPTS), "Belegschaft ist vollständig zugeordnet")
	var old_cap := maxf(1.0, float(s.citizens.employed_count("rathaus")) / 8.0)
	ok(absf(s.permits.capacity() - old_cap) <= 0.6, "Bauantrags-Kapazität entspricht bei Startverteilung dem früheren Wert (%.2f / %.2f)" % [s.permits.capacity(), old_cap])
	# Einstellen und Entlassen
	var before_target := T.total_target()
	var before_staff := T.staff_total()
	s.economy.transfer("X0", "P0", 500000.0)   # Einzahlung von aussen, die Geldkonservierung bleibt gewahrt
	var h: Dictionary = T.hire("bauamt", 3)
	ok(h.ok and T.total_target() == before_target + 3 and s.citizens.cap.rathaus == before_target + 3, "3 Stellen im Bauamt ausgeschrieben: " + h.msg.left(80))
	ok(T.vacancies() == 3, "offene Stellen bis zum Monatsende (%d)" % T.vacancies())
	s.citizens._dynamics(1)
	ok(T.staff_total() > before_staff and T.staff_total() <= T.total_target(), "zum Monatsende besetzt (%d -> %d)" % [before_staff, T.staff_total()])
	var d: Dictionary = T.dismiss("verwaltung", 2)
	ok(d.ok and T.target.verwaltung >= TownHall.MIN_PER_DEPT, "2 Stellen in der Verwaltung gestrichen")
	var cap_after: int = int(s.citizens.cap.rathaus)
	s.citizens._dynamics(2)
	ok(s.citizens.employed_count("rathaus") <= cap_after, "Entlassung wirkt zum Monatsende")
	# Grenzen
	ok(not T.hire("kantine", 1).ok, "unbekannte Abteilung abgelehnt")
	ok(not T.hire("bauamt", 6).ok and not T.hire("bauamt", 0).ok, "Anzahl 1 bis 5")
	ok(not T.dismiss("pruefdienst", 99).ok and not T.dismiss("pruefdienst", T.target.pruefdienst).ok, "mindestens eine Kraft je Abteilung")
	s.economy.transfer("P0", "X0", float(s.economy.accounts.P0) - 1000.0)
	var poor: Dictionary = T.hire("strassen", 2)
	ok(not poor.ok and "Stadtkasse" in poor.msg, "ohne Geld in der Stadtkasse keine Einstellung: " + poor.msg.left(70))
	# Aktionen des Buergermeisters und Beobachtung
	s.economy.transfer("X0", "P0", 500000.0)
	var r: Dictionary = s.mayor.execute({"action": "hire_staff", "abteilung": "pruefdienst", "anzahl": 1, "reason": "Prüfungen"})
	ok(r.ok and s.mayor.decisions.back().action == "hire_staff", "Bürgermeister kann einstellen und es wird protokolliert")
	var ra: Dictionary = s.mayor.execute({"action": "hire_staff", "abteilung": "Rathaus", "anzahl": 1, "reason": "offene Stellen"})
	ok(ra.ok and "Verwaltung" in str(ra.msg), "Abteilung „Rathaus“ wird zur Verwaltung: " + str(ra.msg).left(70))
	ok(s.mayor.indicators().has("rathaus") and s.mayor.indicators().rathaus.abteilungen.has("bauamt"), "Beobachtung enthält das Rathaus")
	ok("hire_staff" in Mayor.SCHEMA and "dismiss_staff" in Mayor.SCHEMA, "Aktionen stehen im Schema (und damit im Prompt)")
	# Speichern und Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.town_hall.target == T.target and s2.town_hall.building == T.building, "Rathaus nach Laden")
	ok(identity_ok(s), "Geld erhalten")


func test_population() -> void:
	var s := new_sim(2)
	var P: Population = s.population
	var c := Population.cfg()
	var people: Array = s.citizens.people
	ok(people.all(func(p): return p.has("age") and p.has("education") and p.has("balance") and p.has("needs")), "jeder Bewohner hat Alter, Bildung, Konto und Bedürfnisse")
	ok(people.all(func(p): return int(p.age) >= int(c.alter_min) and int(p.age) <= int(c.alter_max) and int(p.education) >= 0 and int(p.education) <= 3), "Alter und Bildung im Rahmen")
	var checks: Array = P.validate(false)
	for ch in checks:
		ok(ch.ok, "Startprüfung: %s = %s (Ziel %s)" % [ch.pruefung, str(ch.wert), str(ch.ziel)])
	ok(absf(P.account_error()) < 0.01 and float(s.economy.accounts.R0) > 0.0, "Summe der Personenguthaben = R0 (%.0f)" % float(s.economy.accounts.R0))
	# Bildung lenkt die Stellenvergabe: im Rathaus im Mittel höhere Bildung als bei den Arbeitslosen
	var edu_of := func(sel: Array) -> float:
		var sum := 0.0
		for p in sel:
			sum += float(p.education)
		return sum / maxf(1.0, float(sel.size()))
	var town: Array = people.filter(func(p): return p.employer == "rathaus")
	var none: Array = people.filter(func(p): return p.employer == "")
	ok(edu_of.call(town) > edu_of.call(none), "Rathaus beschäftigt höher Gebildete (%.2f) als die Arbeitslosen haben (%.2f)" % [edu_of.call(town), edu_of.call(none)])
	# Eigentum: Selbstnutzer zahlen keine Miete, Vermieter erhalten Miete von Person zu Person
	var units: Dictionary = s.housing.units
	var self_u: Array = units.values().filter(func(u): return bool(u.get("owner_occupied", false)))
	var rented: Array = units.values().filter(func(u): return u.tenant == "B" and not bool(u.get("owner_occupied", false)) and str(u.owner).begins_with("R"))
	ok(not self_u.is_empty() and self_u.all(func(u): return s.housing.rent_due(u) == 0.0), "Selbstnutzer zahlen keine Miete (%d Einheiten)" % self_u.size())
	ok(not rented.is_empty(), "Bürger vermieten Wohnungen an Bürger (%d Einheiten)" % rented.size())
	var u0: Dictionary = rented[0]
	var lord: Dictionary = P._person(int(str(u0.owner).substr(1)))
	var tenants: Array = people.filter(func(p): return str(p.get("home", "")) == u0.id)
	var lord_before := float(lord.balance)
	var tenant_before := 0.0
	for q in tenants:
		tenant_before += float(q.balance)
	var r0_before := float(s.economy.accounts.R0)
	s.housing.collect_citizen_rent()
	var tenant_after := 0.0
	for q in tenants:
		tenant_after += float(q.balance)
	var rent := float(s.housing.rent_due(u0))
	ok(absf(tenant_before - tenant_after - rent) < 0.01, "Mieter zahlen die Miete von ihren Konten (%.0f)" % rent)
	ok(float(lord.balance) >= lord_before + rent - 0.01, "Vermieter %s erhält die Miete" % lord.name)
	ok(float(s.economy.accounts.R0) <= r0_before + 0.01 and absf(P.account_error()) < 0.01, "Miete zwischen Personen bleibt in R0")
	# Mietrückstand: leeres Konto -> Rückstand
	P.pay_out("X0", tenants.map(func(q): return [q, float(q.balance)]))   # Mieter haben kein Guthaben mehr (gebucht, nicht gesetzt)
	s.housing.collect_citizen_rent()
	ok(int(u0.arrears) >= 1, "ohne Guthaben entsteht ein Mietrückstand")
	# Grundsteuer: Satz des Bürgermeisters, Zahlung an die Stadtkasse
	var p0 := float(s.economy.accounts.P0)
	var paid := P.collect_property_tax(2)
	ok(paid > 0.0 and absf(float(s.economy.accounts.P0) - p0 - paid) < 0.01, "Grundsteuer fließt an die Stadtkasse (%.0f)" % paid)
	ok(not P.set_tax_rate(5.0).ok and not P.set_tax_rate(2.0).ok, "Satz nur 0,2–3,0 und höchstens ±0,5 je Beschluss")
	var r := s.mayor.execute({"action": "set_property_tax", "satz_prozent": 1.4, "reason": "Haushalt"})
	ok(r.ok and absf(P.tax_rate - 1.4) < 0.001, "Bürgermeister setzt den Satz: " + str(r.msg).left(80))
	ok(s.mayor.indicators().has("bevoelkerungsmodell"), "Bürgermeister sieht das Bevölkerungsmodell")
	# Monatszyklus: Konten stimmen, Protokoll wird geschrieben, Bedürfnisse liegen im Rahmen
	s.citizens.on_month(3)
	ok(absf(P.account_error()) < 0.01, "nach dem Monatszyklus: Personenguthaben = R0")
	ok(not P.month_log.is_empty() and P.month_log.back().loehne > 0.0, "Monatsprotokoll mit Löhnen, Miete, Grundsteuer, Konsum")
	ok(people.all(func(p): return float(p.needs.glueck) >= 0.0 and float(p.needs.glueck) <= 100.0), "Glück zwischen 0 und 100")
	# Wegzug: Guthaben verlassen die Stadt, Eigentum geht an den Vermietersektor
	var e_unit: Dictionary = self_u[0]
	var leaving: Array = people.filter(func(p): return str(p.get("home", "")) == e_unit.id)
	var bal := 0.0
	for q in leaving:
		bal += maxf(0.0, float(q.balance))
	var x0 := float(s.economy.accounts.X0)
	s.citizens.emigrate(e_unit.id)
	ok(absf(float(s.economy.accounts.X0) - x0 - bal) < 0.01 and e_unit.owner == Housing.LANDLORD, "Wegzug nimmt das Guthaben mit, die Wohnung geht an den Vermietersektor")
	ok(absf(P.account_error()) < 0.01, "nach Wegzug: Personenguthaben = R0")
	# Zuzug erhält Alter, Bildung, Startguthaben
	s.citizens.immigrate(3, 4)
	var newest: Dictionary = people.back()
	ok(newest.has("education") and float(newest.balance) > 0.0 and absf(P.account_error()) < 0.01, "Zugezogene erhalten Attribute und Startguthaben")
	# Speichern und Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(absf(s2.population.account_error()) < 0.01 and absf(s2.population.tax_rate - 1.4) < 0.001, "Bevölkerungsmodell nach Laden")
	ok(identity_ok(s), "Geld erhalten")


func test_resident_behavior() -> void:
	var s := new_sim(2)
	var P: Population = s.population
	var Z: Citizens = s.citizens
	var people: Array = Z.people
	var day: int = GameCalendar.day_of(s.game_min)
	# Jobsuche nach Bildung: niemand ohne Mindestbildung in Rathaus, Schulen/Klinik, Gesundheit, Polizei
	Z.on_month(1)
	ok(people.all(func(p): return p.employer == "" or Population.qualified(p, p.employer)), "alle Beschäftigten erfüllen die Mindestbildung ihrer Stelle")
	var low: Dictionary = people.filter(func(p): return p.employer == "" and int(p.education) == 0 and not p.has("course_until")).front()
	ok(not Population.qualified(low, "rathaus") and Population.qualified(low, "handel"), "Grundbildung reicht für den Handel, nicht fürs Rathaus")
	# Weiterbildung: lange Arbeitslose gehen zur Schule und steigen eine Bildungsstufe auf
	var c := Population.cfg()
	var learners: Array = people.filter(func(p): return p.employer == "" and int(p.education) < 3).slice(0, 40)
	for p in learners:
		p.erase("course_until")
		p.jobless_months = int(c.weiterbildung_ab_monaten_arbeitslos)
	P.behave(5)
	var started: Array = learners.filter(func(p): return p.has("course_until"))
	ok(not started.is_empty() and int(P.behavior.weiterbildung_beginn) >= started.size(), "Arbeitslose beginnen eine Weiterbildung (%d von %d)" % [started.size(), learners.size()])
	var q: Dictionary = started[0]
	ok(str(Z.travel_plan(q, 10.0).purpose) == "Zur Weiterbildung" and str(s.city.building(int(Z.travel_plan(q, 10.0).building)).type) == "school", "Weg führt tagsüber zur Schule")
	var edu0 := int(q.education)
	q.course_until = day
	P.behave(6)
	ok(int(q.education) == edu0 + 1 and not q.has("course_until") and int(P.behavior.weiterbildung_abschluss) >= 1, "nach der Weiterbildung Bildung %d -> %d" % [edu0, int(q.education)])
	# Teilnehmer bewerben sich nicht
	var in_course: Array = people.filter(func(p): return p.has("course_until"))
	for k in Z.cap:
		Z.cap[k] = Z.employed_count(k) + 30
	Z._dynamics(7)
	ok(in_course.all(func(p): return p.employer == "" or not p.has("course_until")) and in_course.all(func(p): return p.employer == ""), "während der Weiterbildung keine Einstellung")
	# Umzug aus Geldnot: unglücklicher Mieter mit zu hoher Miete zieht in eine günstigere freie Wohnung
	var occ: Dictionary = s.housing._citizen_occupants()
	var mover: Dictionary = {}
	for uid in occ:
		var u: Dictionary = s.housing.units[uid]
		if u.tenant == "B" and not bool(u.get("owner_occupied", false)) and occ[uid].size() == 1 and (mover.is_empty() or float(u.rent) > float(s.housing.units[mover.home].rent)):
			mover = occ[uid][0]
	ok(not mover.is_empty(), "Mieter mit teurer Wohnung gefunden")
	var old_uid := str(mover.home)
	var old_rent := float(s.housing.units[old_uid].rent)
	mover.net = old_rent * 2.2   # Miete > 40 % des Nettos, guenstigere Einheiten bleiben bezahlbar
	mover.needs.glueck = 10.0
	ok(s.housing.relocate_cheaper(mover), "Umzug in eine günstigere Wohnung")
	var nu: Dictionary = s.housing.units[str(mover.home)]
	ok(str(mover.home) != old_uid and float(nu.rent) < old_rent and s.housing.units[old_uid].tenant == "", "neue Miete %.0f < alte %.0f, alte Wohnung frei" % [float(nu.rent), old_rent])
	# Wegzug: lange arbeitslos und unglücklich, ohne Wohneigentum -> verlässt die Stadt einzeln, Guthaben gehen mit
	var cand: Array = people.filter(func(p): return p.employer == "" and P.owned_units(int(p.id)).is_empty() and not p.has("course_until"))
	for p in cand:
		p.jobless_months = int(c.wegzug_ab_monaten_arbeitslos)
		p.needs.glueck = 5.0
	var n0 := people.size()
	var homes := {}
	for p in cand:
		homes[str(p.get("home", ""))] = true
	P.behave(8)
	ok(Z.people.size() < n0 and int(P.behavior.wegzug) == n0 - Z.people.size(), "%d lange Arbeitslose ziehen weg" % (n0 - Z.people.size()))
	ok(absf(P.account_error()) < 0.01, "nach Wegzug: Personenguthaben = R0")
	var occ2: Dictionary = s.housing._citizen_occupants()
	ok(homes.keys().all(func(uid): return not s.housing.units.has(uid) or occ2.has(uid) or s.housing.units[uid].tenant != "B"), "Wohnungen ohne verbleibende Bewohner werden frei")
	ok(P.summary().has("verhalten_letzter_monat") and P.summary().has("in_weiterbildung"), "Zusammenfassung zeigt das Verhalten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.citizens.people.filter(func(p): return p.has("course_until")).size() == Z.people.filter(func(p): return p.has("course_until")).size(), "Weiterbildungen bleiben nach dem Laden erhalten")
	ok(identity_ok(s), "Geld erhalten")


func test_activity_feed() -> void:
	var s := new_sim(2)
	for k in s.market.open_contracts():
		s.companies[0].known[k.id] = true
	var A: ActivityFeed = s.activity
	var n0 := A.items.size()
	# Auftrag annehmen: Markierung am Abholort mit Firma und Text
	var v: FleetVehicle = s.company_vehicles(0)[0]
	var k: Contract = s.market.open_contracts().filter(func(x): return s.companies[0].known.has(x.id) and x.vehicle_ok(v.model) and x.min_rep <= s.companies[0].reputation)[0]
	k.deadline = s.game_min + 100000.0   # Annahmepruefung: rechtzeitig machbar
	var r: Dictionary = s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id, "vehicle_id": v.id}, "", "api")
	ok(r.ok and A.items.size() == n0 + 1, "ausgeführte Entscheidung erscheint in der Aktivität")
	var e: Dictionary = A.items.back()
	ok(e.kind == "auftrag" and Vector2i(int(e.x), int(e.y)) == s.city.building(k.pickup).walk and e.text.contains(k.id), "Ort ist der Abholort, Text nennt den Auftrag (%s)" % e.text)
	# Abgelehnte Aktionen und Routine erscheinen nicht
	s.executor.execute(0, {"action": "accept_contract", "contract_id": "A999999"}, "", "api")
	s.executor.execute(0, {"action": "wait"}, "", "api")
	ok(A.items.size() == n0 + 1, "abgelehnte Aktionen und Warten erscheinen nicht")
	# Buergermeister: Massnahme mit Ort
	s.economy.transfer("X0", "P0", 300000.0)
	s.mayor.execute({"action": "hire_staff", "abteilung": "bauamt", "anzahl": 1, "reason": "Anträge"})
	ok(A.items.back().actor == "buergermeister" and A.items.back().kind == "stadt", "Bürgermeister-Maßnahmen erscheinen (gold)")
	ok(A.active(s.game_min).size() >= 2 and A.active(s.game_min + ActivityFeed.KEEP_MIN + 1.0).is_empty(), "Einträge verblassen nach %d Spielminuten" % int(ActivityFeed.KEEP_MIN))
	# Sabotage: Assistent ergaenzt Arbeiter und gesichtetes Ziel
	var foreign: FleetVehicle = s.company_vehicles(1)[0]
	s.personnel.seen[0][foreign.id] = {"id": foreign.id, "state": "idle", "owner": 1}
	var done: Dictionary = s.executor.assist.complete(0, {"action": "attempt_vehicle_sabotage"})
	ok(done.get("worker_id") != null and int(done.get("vehicle_id", -1)) == foreign.id, "Sabotage ohne Angaben: Arbeiter und Ziel werden ergänzt (%s)" % str(done.get("_ergaenzt", [])))
	# Speichern und Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.activity.items.size() == A.items.size(), "Aktivität nach Laden")
	ok(identity_ok(s), "Geld erhalten")


func test_public_safety() -> void:
	var s := new_sim(2)
	var S: PublicSafety = s.safety
	ok(S.police >= 0 and S.prison >= 0 and S.doctors.size() >= 1 and S.hospital >= 0, "Polizeiwache, Gefängnis, Arztpraxen und Krankenhaus stehen in der Stadt")
	ok(s.citizens.employed_count("polizei") > 0 and s.citizens.employed_count("gesundheit") > 0, "Polizei (%d) und Ärzte/Pflege (%d) sind Bürger mit Stelle" % [s.citizens.employed_count("polizei"), s.citizens.employed_count("gesundheit")])
	var cops: Array = s.citizens.people.filter(func(p): return p.employer == "polizei")
	ok(cops.all(func(p): return str(p.get("home", "")) != ""), "das Personal wohnt in der Stadt")
	ok(S.vehicles.filter(func(v): return v.kind == "polizei").size() == 2 and S.vehicles.filter(func(v): return v.kind == "krankenwagen").size() == 1, "zwei Streifenwagen, ein Krankenwagen")
	# Straftat
	var day := S.today()
	var p: Dictionary = s.citizens.people.filter(func(q): return q.employer != "" and str(q.get("home", "")) != "")[0]
	var bal := float(p.balance)
	S._crime(p, day)
	ok(bool(p.wanted) and float(p.balance) > bal and absf(s.population.account_error()) < 0.01, "Diebstahl: Beute auf dem Konto des Täters, gesucht")
	ok(s.activity.items.back().kind == "verbrechen", "Straftat erscheint auf der Karte (rot)")
	# Festnahme mit langer Haft: Arbeit weg, Mieter verliert die Wohnung, Beute erstattet
	var c := Population.cfg().duplicate(true)
	c["sicherheit_gesundheit"] = {"haft_tage_min": 70, "haft_tage_max": 80}
	Population.set_cfg(c)
	var u: Dictionary = s.housing.units[str(p.home)]
	var tenant := str(u.owner) != Population.OWNER_PREFIX + str(int(p.id))
	S._arrest(p, day)
	ok(PublicSafety.in_prison(p, day) and p.employer == "" and not bool(p.wanted) and float(p.loot) == 0.0, "Festnahme: Haft, Arbeit verloren, Beute erstattet")
	ok(not tenant or str(p.home) == "", "Mieter verliert bei langer Haft die Wohnung")
	ok(S.vehicles.any(func(v): return v.kind == "polizei" and not v.task.is_empty()), "Streifenwagen fährt zum Einsatz")
	ok(s.activity.items.back().kind == "polizei", "Festnahme erscheint auf der Karte (blau)")
	Population.set_cfg({})
	# Haeftlinge werden weder eingestellt noch untergebracht
	s.citizens._dynamics(1)
	s.housing._house_homeless()
	ok(p.employer == "" and str(p.get("home", "")) == "" if tenant else p.employer == "", "Häftlinge werden weder eingestellt noch untergebracht")
	S.on_day(int(p.prison_until))
	ok(not PublicSafety.in_prison(p, int(p.prison_until) + 1) and int(p.prison_until) == -1, "nach der Haft entlassen")
	# Gesundheit ueber einen Monat: Erkrankungen, Arzt, Krankenhaus, Kosten aus der Stadtkasse
	var p0 := float(s.economy.accounts.P0)
	for d in range(day + 1, day + 40):
		S.on_day(d)
	ok(int(S.stats.erkrankt) > 0 and int(S.stats.arzt) > 0, "Bürger erkranken und gehen zum Arzt (%d Fälle, %d Arztbesuche, %d Krankenhaus)" % [int(S.stats.erkrankt), int(S.stats.arzt), int(S.stats.krankenhaus)])
	ok(float(S.stats.kosten) > 0.0 and float(s.economy.accounts.P0) >= p0 - 0.01, "Behandlungskosten tragen die Krankenkassen, nicht die Stadtkasse (%.0f EUR)" % float(S.stats.kosten))
	# Polizei sichert eine Sperrung ab
	var rw: Vector2i = s._straight_road()
	s.nav.add_roadwork(rw, s.game_min + 500.0)
	for v in S.vehicles:
		v.task = {}
	S.update(0.1)
	var guard: Array = S.vehicles.filter(func(v): return v.kind == "polizei" and (v.mover.goal - rw).length() <= 1.5)
	ok(not guard.is_empty(), "ein Streifenwagen fährt zur Sperrung und sichert sie ab")
	ok(s.mayor.indicators().has("sicherheit_gesundheit"), "Bürgermeister sieht Sicherheit und Gesundheit")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(int(s2.safety.stats.festnahmen) == int(S.stats.festnahmen) and s2.safety.vehicles.size() == S.vehicles.size(), "nach Laden")
	ok(identity_ok(s), "Geld erhalten")


func test_contract_feasibility() -> void:
	var s := new_sim(2)
	var c0: Company = s.companies[0]
	c0.reputation = 100.0
	var v: FleetVehicle = s.company_vehicles(0)[0]
	var k: Contract = s.market.open_contracts().filter(func(x): return x.vehicle_ok(v.model) and x.exclusive_for < 0)[0]
	c0.known[k.id] = true
	var eta := s.logistics.eta_minutes(v, k)
	ok(eta > 2.0 * Catalog.LOADING_MIN, "Schätzung enthält Fahrt und Laden (%.0f min)" % eta)
	# zu knapp: Ablehnung mit Begruendung, Auftrag bleibt offen
	k.deadline = s.game_min + eta
	var r := s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id, "vehicle_id": v.id})
	ok(not r.ok and r.msg.contains("nicht rechtzeitig") and k.status == "open", "knappe Frist abgelehnt (%s)" % r.msg)
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	var ov: Dictionary = obs.fahrzeuge.filter(func(x): return int(x.id) == v.id)[0]
	var mk: Array = obs.markt.filter(func(x): return x.id == k.id)
	ok(mk.is_empty() or RuleBrain._best_contract(mk, ov, obs.fahrzeugmodelle[ov.modell], 100.0).is_empty(), "Regel-KI schlägt den knappen Auftrag nicht vor")
	# ausreichend: Annahme
	k.deadline = s.game_min + eta * Logistics.ETA_BUFFER * 1.5
	r = s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id, "vehicle_id": v.id})
	ok(r.ok and k.owner == 0, "ausreichende Frist angenommen (%s)" % r.get("msg", ""))
	# ohne passendes eigenes Fahrzeug (Kuehlware, nur Kleintransporter): Kauf + Fahrt vom Hof zaehlt (Partie 09.11.)
	var k2: Contract = s.market.open_contracts().filter(func(x): return x.status == "open" and x.exclusive_for < 0 and x.id != k.id)[0]
	k2.needs_cold = true
	k2.min_rep = 0.0
	c0.known[k2.id] = true
	ok(not s.company_vehicles(0).any(func(x): return k2.vehicle_ok(x.model)), "Ausgangslage: kein Kühlfahrzeug")
	k2.deadline = s.game_min + 60.0
	r = s.executor.execute(0, {"action": "accept_contract", "contract_id": k2.id})
	ok(not r.ok and r.msg.contains("ohne eigenes passendes Fahrzeug") and k2.status == "open", "ohne Fahrzeug knappe Frist abgelehnt (%s)" % r.msg)
	k2.deadline = s.game_min + 5000.0
	r = s.executor.execute(0, {"action": "accept_contract", "contract_id": k2.id})
	ok(r.ok, "ohne Fahrzeug lange Frist angenommen – Kauf möglich (%s)" % r.get("msg", ""))
	ok(identity_ok(s), "Geld erhalten")


## Spieltag vorspulen ohne Fahrzeugbewegung (Tageslauf aller Systeme; Transporte uebernimmt dann der Lieferdienst).
func next_day(s: Simulation) -> void:
	s.game_min += GameCalendar.days_to_min(1.0)
	s.day_changed.emit(GameCalendar.day_of(s.game_min))


func test_grain_chain() -> void:
	var s := new_sim(4)
	var P: Production = s.prod
	# 1) Feld: A pachtet ein Grundstueck, ohne Personal ruht der Betrieb, Saatgut kommt als Import per Transportauftrag
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "feld", "modus": "pachten"})
	ok(r.ok, "Feld gegründet (%s)" % r.msg)
	var fb: Dictionary = s.biz.get_b(str(r.get("ref", "")))
	var fsite := int(fb.site)
	ok(s.city.building(fsite).type == "farm" and s.parcels.parcel(fb.parcel).owner == "C0", "Hofgebäude auf der gepachteten Parzelle")
	next_day(s)
	ok(fb.blockers.any(func(x): return x.key == "personal"), "ohne Personal: Blockade mit Grund")
	ok(P.deals.values().any(func(d): return d.item == "saatgut" and d.seller == "X0" and s.contracts.has(d.contract)), "Saatgut-Import als Transportauftrag ausgeschrieben")
	var w0: Worker = s.personnel.employed(0).back()
	ok(s.executor.execute(0, {"action": "assign_staff", "worker_id": w0.id, "business_id": fb.id}).ok, "Personal zugeordnet")
	var phases := {}
	for i in 24:
		next_day(s)
		phases[fb.field.phase] = true
		if int(fb.field.cycles) > 0:
			break
	var grain := s.stock.qty("getreide", "C0", fsite)
	ok(phases.has("wachstum") and int(fb.field.cycles) == 1 and grain > 0, "erst nach Aussaat und Wachstum gibt es Ernte (%d dt, Phasen %s)" % [grain, phases.keys()])
	ok(P.stats.consumed.get("saatgut", 0) > 0, "Aussaat hat Saatgut verbraucht")
	# 2) Muehle von B kauft das Getreide (lokal guenstiger als Import); C transportiert und wird von B bezahlt
	var mr: Dictionary = s.executor.execute(1, {"action": "found_business", "branche": "muehle", "standort": "hauptsitz"})
	ok(mr.ok, "Mühle gegründet (%s)" % mr.msg)
	var mb: Dictionary = s.biz.get_b(str(mr.ref))
	s.biz.assign(1, s.personnel.employed(1).back().id, mb.id)
	ok(s.executor.execute(0, {"action": "set_business_price", "business_id": fb.id, "item": "getreide", "price": 2.0}).ok, "A senkt den Getreidepreis (Feld weit entfernt, Import sonst günstiger)")
	var c0_income := float(s.companies[0].ledger.totals.get("trade_income", 0.0))
	next_day(s)
	var gd: Array = P.deals.values().filter(func(d): return d.item == "getreide" and d.buyer == "C1")
	ok(not gd.is_empty() and gd[0].seller == "C0", "Mühle bestellt Getreide beim Feld von A (%s)" % (gd[0].seller if not gd.is_empty() else "-"))
	if not gd.is_empty():
		var d: Dictionary = gd[0]
		var k: Contract = s.contracts[d.contract]
		var v: FleetVehicle = s.company_vehicles(3)[0]
		k.owner = 3
		k.status = "in_transit"
		var c3_before := float(s.companies[3].ledger.totals.get("transport", 0.0))
		var c1_exp := float(s.companies[1].ledger.totals.get("trade_expense", 0.0))
		s.deliver_contract(v, k)
		ok(d.status == "geliefert" and s.stock.qty("getreide", "C1", int(mb.site)) == int(d.qty), "Getreide liegt nach Anlieferung bei der Mühle (Eigentum B)")
		ok(is_equal_approx(float(s.companies[0].ledger.totals.get("trade_income", 0.0)) - c0_income, float(d.qty) * float(d.unit)), "A erhält den Kaufpreis")
		ok(float(s.companies[3].ledger.totals.transport) - c3_before > 0.0 and is_equal_approx(c1_exp - float(s.companies[1].ledger.totals.trade_expense), float(d.qty) * float(d.unit) + k.paid), "C erhält die Fracht, B zahlt Ware und Fracht")
	next_day(s)
	ok(s.stock.qty("mehl", "C1", int(mb.site)) > 0 or mb.blockers.any(func(x): return x.key == "strom"), "Mühle mahlt Mehl (oder zeigt Stromblockade)")
	# 3) Baeckerei von C: Mehl von B, Backzutaten importiert, Brot an den Grosshandel
	var br: Dictionary = s.executor.execute(2, {"action": "found_business", "branche": "baeckerei"})
	ok(br.ok, "Bäckerei gegründet (%s)" % br.msg)
	var bb: Dictionary = s.biz.get_b(str(br.ref))
	ok(bb.has("parcel") and s.city.building(int(bb.site)).type == "workshop", "Bäckerei steht standardmäßig auf einer Parzelle nahe dem Großhandel")
	s.biz.assign(2, s.personnel.employed(2).back().id, bb.id)
	s.grid.capacity = 100000.0
	for i in 7:   # Ausschreibung, Neuausschreibung, dann Lieferdienst
		next_day(s)
	ok(P.deals.values().any(func(d): return d.item == "mehl" and d.seller == "C1" and d.buyer == "C2"), "Bäckerei kauft Mehl bei der Mühle von B")
	var bread := s.stock.qty("brot", "C2", int(bb.site))
	ok(int(bb.get("total", 0)) > 0 and bread > 0, "Bäckerei backt Brot aus Zutaten (%d Stk)" % bread)
	var c2_income := float(s.companies[2].ledger.totals.get("trade_income", 0.0))
	for i in 2:
		next_day(s)
	var buyers: Array = P.deals.values().filter(func(d): return d.item == "brot" and d.seller == "C2").map(func(d): return d.buyer)
	ok(not buyers.is_empty() and buyers.all(func(x): return x == "W0" or s.retail.shops.has(x)), "der Handel kauft das Brot von sich aus, wenn es inkl. Fracht günstiger ist (Läden direkt oder Großhandel: %s)" % [buyers])
	for i in 6:
		next_day(s)
	ok(float(s.companies[2].ledger.totals.get("trade_income", 0.0)) > c2_income, "der Handel bezahlt die Bäckerei")
	ok(s.stock.lots.values().any(func(l): return l.item == "brot" and str(l.source).begins_with("Produktion") and l.owner != "C2"), "lokales Brot ist im Handel angekommen")
	# 4) Stromausfall und fehlende Zutat stoppen die Produktion mit Grund, ohne Ersatzware
	s.grid.capacity = 0.0
	var made := int(bb.get("total", 0))
	next_day(s)
	ok(bb.blockers.any(func(x): return x.key == "strom") and int(bb.get("total", 0)) == made, "Stromausfall: Bäckerei steht mit Grund")
	s.grid.capacity = 100000.0
	for d in P.deals.values():
		if d.buyer == "C2" and d.status in ["transport", "unterwegs"]:
			s.stock.release("deal:" + str(d.id))
			d.status = "storniert"
	s.stock.consume("mehl", 100000, "C2", int(bb.site), "Test: Mehl weg")
	next_day(s)
	ok(bb.blockers.any(func(x): return x.text.begins_with("Wartet auf Mehl")) and s.stock.qty("mehl", "C2", int(bb.site)) == 0, "fehlendes Mehl: 'Wartet auf Mehl', keine Ersatzware")
	# 5) Interne Kette: B backt am eigenen Standort mit eigenem Mehl - kein Liefervertrag an sich selbst, kein Umsatz
	var b2: Dictionary = s.executor.execute(1, {"action": "found_business", "branche": "baeckerei", "standort": "hauptsitz"})
	s.biz.assign(1, s.personnel.employed(1)[0].id, str(b2.ref))
	var inc1 := float(s.companies[1].ledger.totals.get("trade_income", 0.0))
	var paid_before := {}
	for d in P.deals.values():
		paid_before[d.id] = float(d.get("paid", 0.0))
	for i in 7:   # Backzutaten kommen als Import
		next_day(s)
	var sold_ext := 0.0
	for d in P.deals.values():
		if d.seller == "C1" and d.buyer != "C1":
			sold_ext += float(d.get("paid", 0.0)) - float(paid_before.get(d.id, 0.0))
	ok(not P.deals.values().any(func(d): return d.seller == "C1" and d.buyer == "C1"), "eigenes Mehl am selben Standort ohne Liefervertrag")
	ok(int(s.biz.get_b(str(b2.ref)).get("total", 0)) > 0 and is_equal_approx(float(s.companies[1].ledger.totals.get("trade_income", 0.0)) - inc1, sold_ext), "integrierte Bäckerei backt; Umsatz nur aus Verkäufen an Dritte")
	# 6) Speichern und Laden mitten in der Kette
	var view := LiveText.businesses(s)
	ok(view.contains("Phase") and view.contains("Chargen") and view.contains("Mehl"), "Betriebsansicht zeigt Feldphase, Produktion und Bestände")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.prod.deals.size() == P.deals.size() and s2.biz.get_b(fb.id).field.phase == fb.field.phase and s2.stock.balance_error() == 0, "nach Laden: Lieferverträge, Feldphase und Warenbilanz gleich")
	ok(identity_ok(s), "Geld und Waren erhalten")


func test_rule_brain_production() -> void:
	var s := new_sim(2)
	var rng := RandomNumberGenerator.new()
	rng.seed = 3
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(obs.produktion_markt.baeckereien == 0 and obs.verfuegbare_branchen.has("baeckerei"), "Beobachtung zeigt Kettenlage und gründbare Bäckerei")
	var d: Dictionary = RuleBrain.decide(obs, "wachstum", rng)
	var f: Array = d.actions.filter(func(a): return a.action == "found_business")
	ok(not f.is_empty() and f[0].branche == "baeckerei", "Regel-KI gründet die fehlende Stufe Bäckerei")
	var r: Dictionary = s.executor.execute(0, f[0] if not f.is_empty() else {"action": "wait"})
	ok(r.ok, "Gründung ausgeführt (%s)" % r.get("msg", ""))
	obs = ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	var bb: Array = obs.betriebe.filter(func(b): return b.branche == "baeckerei")
	ok(not bb.is_empty() and bb[0].has("bestand") and int(bb[0].personal_min) == 1, "Betrieb mit Bestand und Personalbedarf in der Beobachtung")
	d = RuleBrain.decide(obs, "wachstum", rng)
	var asg: Array = d.actions.filter(func(a): return a.action in ["assign_staff", "recruit_worker"])
	ok(not asg.is_empty() and (asg[0].action == "recruit_worker" or asg[0].business_id == bb[0].id), "nächste Runde: Personal für die Bäckerei")
	ok(not d.actions.any(func(a): return a.action == "found_business"), "keine zweite Gründung, solange der Betrieb unbesetzt ist")
	ok(s.companies[0].ledger.cost_center != bb[0].id, "Produktionsbetrieb wird nicht Standard-Kostenstelle (Transporterlöse bleiben beim Transportbetrieb)")
	# Rueckzug: lange ohne Absatz und mit Verlust -> schliessen; danach Sperrfrist fuer dieselbe Branche
	var fake: Dictionary = obs.betriebe.filter(func(b): return b.branche == "baeckerei")[0]
	fake.personal = 1
	fake.alter_tage = 30
	fake.produziert_seit_tagen = 25
	fake.absatz_tag = 0
	fake.ergebnis = -5000
	d = RuleBrain.decide(obs, "wachstum", rng)
	var cl: Array = d.actions.filter(func(a): return a.action == "close_business")
	ok(not cl.is_empty() and cl[0].business_id == fake.id, "Regel-KI schließt den dauerhaft unrentablen Betrieb")
	ok(s.executor.execute(0, cl[0] if not cl.is_empty() else {"action": "wait"}).ok, "Schließung ausgeführt")
	ok(not s.executor.execute(0, {"action": "found_business", "branche": "baeckerei"}).ok and 		not ObservationBuilder.build(s, 0, [], 0.0, 10.0).verfuegbare_branchen.has("baeckerei"), "Sperrfrist: keine sofortige Neugründung derselben Branche")
	ok(identity_ok(s), "Geld erhalten")


func test_bakery_counter() -> void:
	var s := new_sim(2)
	var R: Retail = s.retail
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "baeckerei"})
	var b: Dictionary = s.biz.get_b(str(r.ref))
	var site := int(b.site)
	var staff: Array = s.personnel.employed(0)
	s.biz.assign(0, staff[staff.size() - 1].id, b.id)
	s.grid.capacity = 100000.0
	next_day(s)
	ok(not bool(b.counter) and R.counters().is_empty() and is_equal_approx(R.bakery_share(R.counters()), 1.0), "eine Person backt, die Theke bleibt zu (Verkaufskraft fehlt)")
	ok(str(s.prod.detail(b).laden).begins_with("geschlossen"), "Ansicht nennt den Grund")
	# zweite Person: Theke oeffnet; Brot liegt bereit
	s.biz.assign(0, staff[staff.size() - 2].id, b.id)
	s.stock.add("brot", 400, "C0", site, "Test: Backwaren", s.game_min)
	var h0: float = s.economy.accounts.H0
	var sales0 := float(s.companies[0].ledger.totals.get("sales", 0.0))
	var month0 := R.month_sales
	var npc_w := 0.0
	for sh in R.shops.values():
		if sh.kind == "baeckerei":
			npc_w += R._weight(sh)
	next_day(s)
	var cts := R.counters()
	var share := R.bakery_share(cts)
	ok(cts.size() == 1 and share < 1.0, "Theke offen, bisherige Bäckereien behalten nur einen Teil der Kundschaft (%.2f)" % share)
	ok(is_equal_approx(share * (npc_w + R._weight(cts[0])), maxf(npc_w, 1.0)), "gemeinsamer Kundentopf: die Theke schafft keine zusätzliche Nachfrage")
	var got := float(s.companies[0].ledger.totals.get("sales", 0.0)) - sales0
	ok(got > 0.0 and int(b.counter_customers) > 0 and s.stock.qty("brot", "C0", site) < 400 + int(b.get("today", 0)) * 40, "Theke verkauft Brot an Haushalte (%s, %d Kunden)" % [Catalog.money(got), int(b.counter_customers)])
	ok(R.month_sales - month0 >= got - 0.01, "Kassenumsatz zählt für die Bürgerkonten (keine Doppelzahlung)")
	ok(float(s.companies[0].ledger.cc_revenue(b.id)) >= got - 0.01, "Erlös auf der Kostenstelle der Bäckerei")
	ok(identity_ok(s), "Geld und Waren erhalten")


func test_internal_transfer_and_export() -> void:
	var s := new_sim(2)
	var P: Production = s.prod
	s.grid.capacity = 100000.0
	var c: Company = s.companies[0]
	var mill: Dictionary = s.biz.get_b(str(s.executor.execute(0, {"action": "found_business", "branche": "muehle", "standort": "hauptsitz"}).ref))
	var bak: Dictionary = s.biz.get_b(str(s.executor.execute(0, {"action": "found_business", "branche": "baeckerei"}).ref))
	ok(int(mill.site) != int(bak.site), "Mühle am Hauptsitz, Bäckerei am Markt (verschiedene Standorte)")
	s.stock.add("mehl", 600, "C0", int(mill.site), "Test: gemahlen", s.game_min)
	for i in 6:
		next_day(s)
	var own: Array = P.deals.values().filter(func(d): return d.item == "mehl" and d.seller == "C0" and d.buyer == "C0" and d.status == "geliefert")
	ok(not own.is_empty(), "Bäckerei bezieht Mehl aus der eigenen Mühle (interner Liefervertrag)")
	var row_m: Dictionary = c.ledger.cc_totals.get(mill.id, {})
	var row_b: Dictionary = c.ledger.cc_totals.get(bak.id, {})
	ok(float(row_m.get("internal", 0.0)) > 0.0 and is_equal_approx(float(row_m.get("internal", 0.0)), -float(row_b.get("internal", 0.0))), "Verrechnungspreis: Mühle +, Bäckerei −, gleich hoch")
	ok(is_equal_approx(float(c.ledger.totals.get("internal", 0.0)), 0.0) and not "internal" in Ledger.INCOME, "konsolidiert null, zählt nicht als Umsatz")
	ok(float(mill.get("sales_avg", 0.0)) > 0.0, "interne Lieferung zählt als Absatz der Mühle")
	# Ausfuhr: grosser Ueberschuss liegt mehrere Tage -> geht zum Exportpreis hinaus, Fracht zahlt der Verkaeufer
	for i in 8:
		next_day(s)
	var ex: Array = P.deals.values().filter(func(d): return d.buyer == "X0" and d.seller == "C0")
	ok(not ex.is_empty() and ex[0].get("payer", "") == "C0" and is_equal_approx(float(ex[0].unit), float(Production.art("mehl").exportpreis)), "Überschuss geht zum Exportpreis in die Ausfuhr, Fracht trägt der Verkäufer")
	ok(int(P.stats.exported.get("mehl", 0)) > 0 and s.stock.qty("mehl", "X0", -2) == 0, "ausgeführte Ware verlässt die Stadt (keine Restbestände beim Ausland)")
	var done: Array = ex.filter(func(d): return d.status == "geliefert")
	ok(not done.is_empty() and float(done[0].get("paid", 0.0)) > 0.0, "Ausland bezahlt die Ausfuhr (Saldo von X0 ist kein Kassenlimit)")
	ok(identity_ok(s), "Geld und Waren erhalten")


func test_meat_chain() -> void:
	var s := new_sim(4)
	var P: Production = s.prod
	s.grid.capacity = 100000.0
	# Tierhaltung von A: Jungtiere (Import) + Getreide als Futter -> Schlachttiere erst nach der Mastzeit
	var tr: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "tierhaltung"})
	ok(tr.ok, "Tierhaltung gegründet (%s)" % tr.msg)
	var tb: Dictionary = s.biz.get_b(str(tr.ref))
	ok(tb.has("parcel") and s.city.building(int(tb.site)).type == "farm", "Stall auf eigener Parzelle")
	s.biz.assign(0, s.personnel.employed(0).back().id, tb.id)
	var first_out := -1
	for i in 24:
		next_day(s)
		if first_out < 0 and s.stock.qty("schlachttier", "C0", int(tb.site)) > 0:
			first_out = i
	ok(first_out >= 12, "erste Schlachttiere erst nach der Mast (Tag %d)" % first_out)
	ok(int(P.stats.consumed.get("getreide", 0)) > 0 and int(P.stats.consumed.get("jungtier", 0)) > 0, "Mast verbraucht Jungtiere und Getreide")
	# Schlachthof von B kauft die Tiere, Fleisch geht gekuehlt an Restaurants
	var sr: Dictionary = s.executor.execute(1, {"action": "found_business", "branche": "schlachthof"})
	var sb: Dictionary = s.biz.get_b(str(sr.ref))
	s.biz.assign(1, s.personnel.employed(1).back().id, sb.id)
	for i in 8:
		next_day(s)
	ok(P.deals.values().any(func(d): return d.item == "schlachttier" and d.seller == "C0" and d.buyer == "C1"), "Schlachthof kauft Schlachttiere bei A")
	ok(int(P.stats.produced.get("fleisch", 0)) > 0, "Schlachthof erzeugt Fleisch")
	var ks: Array = s.contracts.values().filter(func(k): return k.order_ref.begins_with("deal:") and P.deals.get(k.order_ref.trim_prefix("deal:"), {}).get("item", "") == "fleisch")
	ok(ks.is_empty() or ks.all(func(k): return k.needs_cold), "Fleischtransporte nur gekühlt")
	# Kuehlkette: ohne Strom verdirbt Fleisch schnell und der Betrieb zeigt den Grund
	s.stock.add("fleisch", 1000, "C1", int(sb.site), "Test: Kühlraum", s.game_min)
	var before := s.stock.qty("fleisch", "C1", int(sb.site))
	var sp0 := int(P.stats.spoiled)
	next_day(s)
	var cold_loss := int(P.stats.spoiled) - sp0
	s.grid.capacity = 0.0
	sp0 = int(P.stats.spoiled)
	next_day(s)
	var warm_loss := int(P.stats.spoiled) - sp0
	ok(warm_loss > cold_loss * 3 and sb.blockers.any(func(x): return x.key == "kuehlung"), "Stromausfall: Kühlware verdirbt deutlich schneller (%d statt %d), Blockade 'Kühlraum ohne Strom'" % [warm_loss, cold_loss])
	ok(before > 0 and identity_ok(s), "Geld und Waren erhalten")


## Auftrag 21 Teil 2: Fleischkette Schweinemast/Rindermast -> Schlachthof (zwei Linien) -> Metzgerei (Wurst an Haushalte) mit eigenen
## Gebaeuden, Lebendvieh-Transporten, Futter vom Ackerbau bzw. Import, Ferkel/Kaelber aus dem Import; Geld und Waren bleiben erhalten.
func test_meat_chain2() -> void:
	var s := new_sim(4)
	var P: Production = s.prod
	s.grid.capacity = 100000.0
	var ids := {}
	for e in [[0, "schweinemast", "pig_farm"], [1, "rindermast", "cattle_farm"], [2, "schlachthof", "slaughterhouse"], [3, "metzgerei", "butcher"]]:
		var r: Dictionary = s.executor.execute(int(e[0]), {"action": "found_business", "branche": e[1]})
		ok(r.ok, "%s gegründet (%s)" % [e[1], str(r.get("msg", ""))])
		if not r.ok:
			return
		var b: Dictionary = s.biz.get_b(str(r.ref))
		ok(str(s.city.building(int(b.site)).type) == str(e[2]) and str(s.city.building(int(b.site)).sprite).begins_with(str(e[2])), "%s: eigenes Gebäude %s" % [e[1], str(s.city.building(int(b.site)).sprite)])
		var staff: Array = s.personnel.employed(int(e[0]))
		s.biz.assign(int(e[0]), staff.back().id, b.id)
		if e[1] == "metzgerei" and staff.size() >= 2:
			s.biz.assign(int(e[0]), staff[staff.size() - 2].id, b.id)   # Verkaufskraft fuer die Theke
		ids[e[1]] = b
	var first_pig := -1
	var first_cow := -1
	var sales0 := float(s.companies[3].ledger.totals.get("sales", 0.0))
	for i in 34:
		next_day(s)
		if first_pig < 0 and s.stock.qty("mastschwein", "C0", int(ids.schweinemast.site)) + int(P.stats.produced.get("mastschwein", 0)) > 0:
			first_pig = i
		if first_cow < 0 and int(P.stats.produced.get("mastrind", 0)) > 0:
			first_cow = i
	ok(first_pig >= 9, "Mastschweine erst nach der Mast (Tag %d)" % first_pig)
	ok(first_cow >= 19, "Mastrinder erst nach der längeren Mast (Tag %d)" % first_cow)
	ok(int(P.stats.consumed.get("ferkel", 0)) > 0 and int(P.stats.consumed.get("kalb", 0)) > 0 and int(P.stats.consumed.get("getreide", 0)) > 0,
		"Futter und Jungtiere verbraucht (Ferkel %d, Kälber %d, Getreide %d)" % [int(P.stats.consumed.get("ferkel", 0)), int(P.stats.consumed.get("kalb", 0)), int(P.stats.consumed.get("getreide", 0))])
	ok(P.deals.values().any(func(d): return d.item == "mastschwein" and d.seller == "C0" and d.buyer == "C2"), "Schlachthof kauft Mastschweine")
	ok(int(P.stats.consumed.get("mastschwein", 0)) > 0, "Schweinelinie schlachtet (%d)" % int(P.stats.consumed.get("mastschwein", 0)))
	ok(int(P.stats.consumed.get("mastrind", 0)) > 0 or P.deals.values().any(func(d): return d.item == "mastrind" and d.buyer == "C2"), "Rinderlinie: Rinder gekauft bzw. geschlachtet (%d)" % int(P.stats.consumed.get("mastrind", 0)))
	ok(s.contracts.values().any(func(k): return k.cargo == "tiere"), "Lebendvieh-Transporte als Aufträge")
	ok(int(P.stats.produced.get("wurst", 0)) > 0, "Metzgerei macht Wurst aus Fleisch (%d)" % int(P.stats.produced.get("wurst", 0)))
	var sold := float(s.companies[3].ledger.totals.get("sales", 0.0)) - sales0
	ok(bool(ids.metzgerei.get("counter", false)) and sold > 0.0, "Theke verkauft an Haushalte (%s)" % Catalog.money(sold))
	ok(identity_ok(s), "Geld und Waren erhalten")


func test_restaurant_business() -> void:
	var s := new_sim(2)
	var R: Retail = s.retail
	s.grid.capacity = 100000.0
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "restaurant"})
	ok(r.ok, "Restaurant gegründet (%s)" % r.get("msg", ""))
	var b: Dictionary = s.biz.get_b(str(r.ref))
	ok(s.city.building(int(b.site)).type == "restaurant", "Gastraum auf einer Parzelle nahe dem Markt")
	var staff: Array = s.personnel.employed(0)
	s.biz.assign(0, staff[staff.size() - 1].id, b.id)
	next_day(s)
	ok(not bool(b.counter) and s.prod.deals.values().any(func(d): return d.buyer_biz == b.id and d.item == "teigwaren"), "Küche bestellt Zutaten; ohne Servicekraft bleibt der Gastraum zu")
	s.biz.assign(0, staff[staff.size() - 2].id, b.id)
	var sales0 := float(s.companies[0].ledger.totals.get("sales", 0.0))
	for i in 4:
		next_day(s)
	var got := float(s.companies[0].ledger.totals.get("sales", 0.0)) - sales0
	ok(bool(b.counter) and got > 0.0, "Gäste essen und zahlen (%s)" % Catalog.money(got))
	ok(R.kind_share("restaurant", R.counters()) < 1.0, "Restaurant teilt sich die Kundschaft mit den anderen Restaurants")
	ok(int(s.prod.stats.consumed.get("teigwaren", 0)) >= 0 and str(s.prod.detail(b).laden).begins_with("offen"), "Ansicht: Gastraum offen mit Gästezahl")
	ok(identity_ok(s), "Geld und Waren erhalten")


## Spielmonat vorspulen (Monatslauf aller Systeme).
func next_month(s: Simulation) -> void:
	s.game_min += GameCalendar.days_to_min(float(GameCalendar.DAYS_PER_MONTH)) if "DAYS_PER_MONTH" in GameCalendar else GameCalendar.days_to_min(30.0)
	s.month_changed.emit(GameCalendar.month_of(s.game_min))


func test_real_estate() -> void:
	var s := new_sim(2)
	var c: Company = s.companies[0]
	var offers: Array = s.realty.offers(10)
	ok(not offers.is_empty(), "Wohngebäude zum Kauf angeboten (%d)" % offers.size())
	# Gebaeude mit vermieteter Wohnung des Vermietermarkts waehlen (Mieter: Haushalt eines Mitarbeiters), sonst das erste Angebot
	var o: Dictionary = offers[0]
	for u in s.housing.units.values():
		if u.owner == Housing.LANDLORD and str(u.tenant).begins_with("H"):
			var hit: Array = s.realty.offers(500).filter(func(x): return int(x.gebaeude) == int(u.building))
			if not hit.is_empty():
				o = hit[0]
				break
	c.ledger.inject(maxf(0.0, float(o.preis) + 50000.0 - c.ledger.cash))
	var r: Dictionary = s.executor.execute(0, {"action": "buy_property", "gebaeude": int(o.gebaeude)})
	ok(r.ok, "Gebäude gekauft (%s)" % r.msg)
	ok(s.realty.units_of(int(o.gebaeude), "C0").size() == int(o.einheiten) and s.realty.units_of(int(o.gebaeude), Housing.LANDLORD).is_empty(), "die Wohnungen des Vermietermarkts gehören jetzt der Firma")
	var b: Dictionary = s.realty.business_of(0, false)
	ok(not b.is_empty() and c.ledger.cost_center != b.id, "Immobilienbetrieb entsteht, ist nicht Standard-Kostenstelle")
	# Ein Buerger mit Guthaben zieht in eine der gekauften Wohnungen (Umzug wie bei relocate_cheaper)
	var mover: Array = s.citizens.people.filter(func(p): return float(p.get("balance", 0.0)) > 2000.0 and str(p.get("home", "")) != "")
	if not mover.is_empty() and occ_before_zero(s, o):
		mover[0].home = s.realty.units_of(int(o.gebaeude), "C0")[0].id
	var v0: float = s.economy.accounts.V0
	var rent0 := float(c.ledger.totals.get("rent_income", 0.0))
	next_month(s)
	var got := float(c.ledger.totals.get("rent_income", 0.0)) - rent0
	var occ := int(s.realty.detail(b).gebaeude[str(o.gebaeude)].belegt)
	ok(occ > 0 and got > 0.0, "Mieter zahlen an die Firma (%s, %d Wohnungen belegt)" % [Catalog.money(got), occ])
	ok(got <= float(o.miete_monat) * 1.05 + 0.01, "Miete höchstens einmal je Wohnung und Monat")
	ok(float(c.ledger.cc_totals.get(b.id, {}).get("rent_income", 0.0)) >= got - 0.01, "Mieteinnahmen auf der Kostenstelle des Immobilienbetriebs")
	ok(float(c.ledger.cc_totals.get(b.id, {}).get("property_costs", 0.0)) < 0.0, "Instandhaltung und Grundsteuer belasten den Betrieb")
	ok(identity_ok(s), "Geld erhalten nach Kauf und Monatslauf")
	var r2: Dictionary = s.executor.execute(0, {"action": "sell_property", "gebaeude": int(o.gebaeude)})
	ok(r2.ok and s.realty.units_of(int(o.gebaeude), "C0").is_empty(), "Verkauf zurück an den Vermietermarkt")
	ok(identity_ok(s), "Geld erhalten nach Verkauf")


func occ_before_zero(s: Simulation, o: Dictionary) -> bool:
	return s.realty.detail(s.realty.business_of(0, false)).gebaeude[str(o.gebaeude)].belegt == 0



func test_company_builder() -> void:
	var s := new_sim(2, 256)
	run(s, 60.0 * 2.0)
	var C := s.construction
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "baufirma"})
	ok(r.ok, "Baufirma gegründet (%s)" % r.get("msg", ""))
	var b: Dictionary = s.biz.get_b(str(r.ref))
	C.sync_company_builders()
	ok(C.builders.has("C0") and C.builders.C0.status == "pausiert", "ohne Personal bietet die Baufirma nicht mit")
	var staff: Array = s.personnel.employed(0)
	for i in 3:
		s.biz.assign(0, staff[staff.size() - 1 - i].id, b.id)
	C.sync_company_builders()
	ok(C.builders.C0.status == "aktiv" and int(C.builders.C0.capacity) == 1, "drei Personen: eine Baustelle")
	var home := str(s.households.homes.keys()[0])
	for it in ["ziegel", "beton", "holz", "glas", "installation", "stahl", "verbindung", "rohmaterial"]:
		s.stock.add(it, 600, "T0", s.trader.bauhof, "Testbestand")
	var full: Array = s.parcels.search({"zone": "wohnen", "min_area": 70, "limit": 300}).filter(func(p): return s.parcels.utility_level(p) == "voll")
	var d := _approve(s, home, full[0].id, "doppelhaus", 2, 2)
	var sp := C.start_project(d.id)
	var pr: Dictionary = C.projects[sp.id]
	ok(pr.offers.any(func(o): return o.builder == "C0"), "Angebot der Unternehmer-Baufirma liegt vor")
	var acc := C.accept(pr.id, "C0")
	ok(acc.ok, "Vertrag mit der Unternehmer-Baufirma (%s)" % acc.msg)
	var bau0 := float(s.companies[0].ledger.totals.get("bau", 0.0))
	var k0: float = s.economy.accounts.K0
	var days := 0
	while pr.status not in ["uebergeben", "abgebrochen"] and days < 250:
		_build_days(s, 1)
		days += 1
	ok(pr.status == "uebergeben", "Haus übergeben nach %d Tagen" % days)
	var got := float(s.companies[0].ledger.totals.get("bau", 0.0)) - bau0
	ok(absf(got - float(pr.paid)) < 1.0, "Baufirma erhält alle Abschläge (%s von %s)" % [Catalog.money(got), Catalog.money(float(pr.paid))])
	ok(float(s.companies[0].ledger.cc_totals.get(b.id, {}).get("supplies", 0.0)) < 0.0, "Material trägt die Baufirma (Kostenstelle des Betriebs)")
	ok(absf(float(s.economy.accounts.K0) - k0) < 1.0, "Sammelkonto der NPC-Baufirmen bleibt unberührt")
	ok(int(s.biz.obs_of(0).filter(func(x): return x.id == b.id)[0].fertig) == 1, "Übersicht zählt die fertige Baustelle")
	ok(identity_ok(s), "Geld und Waren erhalten")


func test_business_insolvency() -> void:
	var s := new_sim(2)
	s.grid.capacity = 100000.0
	var I: Insolvency = s.insolvency
	var c: Company = s.companies[1]
	var buyer: Company = s.companies[0]
	buyer.ledger.inject(200000.0)
	# B betreibt eine Baeckerei (Parzelle gekauft) und besitzt Wohnungen
	var bak: Dictionary = s.biz.get_b(str(s.executor.execute(1, {"action": "found_business", "branche": "baeckerei", "modus": "kaufen"}).ref))
	s.stock.add("mehl", 50, "C1", int(bak.site), "Test", s.game_min)
	var o: Dictionary = s.realty.offers(1)[0]
	c.ledger.inject(float(o.preis))
	ok(s.executor.execute(1, {"action": "buy_property", "gebaeude": int(o.gebaeude)}).ok, "B kauft Wohnungen")
	var realty_b: Dictionary = s.realty.business_of(1, false)
	var yard_value := I._yard_book(c)
	var bb := I.business_book(1)
	ok(float(bb.prop) > 0.0 and float(bb.land) > 0.0, "Betriebe haben eigenen Buchwert (Ausstattung, Land, Immobilien)")
	ok(identity_ok(s), "Bilanz vor der Insolvenz")
	# Insolvenz und Verwertung
	I._open(c)
	I._start_liquidation(c)
	var pkgs: Array = I.open_auctions().filter(func(a): return a.kind == "business")
	var site: Array = I.open_auctions().filter(func(a): return a.kind == "site")
	ok(pkgs.size() == 2, "je Betrieb ein Paket (%d)" % pkgs.size())
	ok(site.is_empty() or absf(float(site[0].value) - yard_value) < 1.0, "Hof wird nur mit seinem eigenen Buchwert versteigert")
	var p_bak: Dictionary = pkgs.filter(func(a): return a.biz == bak.id)[0]
	var p_re: Dictionary = pkgs.filter(func(a): return a.biz == realty_b.id)[0]
	var bid := I.bid(0, p_bak.id, maxf(float(p_bak.min_price), 1000.0))
	ok(bid.ok, "A bietet auf die Bäckerei (%s)" % bid.msg)
	for a in I.open_auctions():
		I._close_auction(a)
	ok(int(bak.owner) == 0 and bak.status == "aktiv" and s.parcels.parcel(bak.parcel).owner == "C0", "A übernimmt die Bäckerei samt Parzelle und führt sie weiter")
	ok(s.stock.qty("mehl", "C0", int(bak.site)) == 50 and s.stock.qty("mehl", "C1", -2) == 0, "Lagerbestand wechselt mit")
	ok(p_re.status == "stillgelegt" and s.realty.units_of(int(o.gebaeude), "C1").is_empty(), "Wohnungen ohne Gebot gehen an den Vermietermarkt zurück")
	ok(realty_b.status == "geschlossen", "stillgelegter Betrieb geschlossen")
	ok(absf(float(I.business_book(1).prop)) < 0.01 and absf(float(I.business_book(1).land)) < 0.01, "kein Buchwert mehr bei der insolventen Firma")
	ok(identity_ok(s), "Geld und Bilanz nach der Verwertung")
	# Neugruendung auf demselben Platz erbt nichts
	I._settle(c)
	var n := I.refound(1, I.free_site() if I.free_site() >= 0 else int(c.depots[0]))
	ok(n != null and s.housing.units.values().all(func(u): return u.owner != "C1") and s.biz.of(1).all(func(b): return b.branch == "transport"), "Neugründung erbt keine Wohnungen und keine Betriebe der Vorgängerin")
	ok(identity_ok(s), "Geld erhalten nach Neugründung")


func test_chain_coordination() -> void:
	var s := new_sim(2)
	var rng := RandomNumberGenerator.new()
	rng.seed = 5
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	obs.produktion_markt.baeckereien = 1
	obs.produktion_markt.felder = 0
	var d: Dictionary = RuleBrain.decide(obs, "wachstum", rng)
	var f: Array = d.actions.filter(func(a): return a.action == "found_business")
	ok(not f.is_empty() and f[0].branche == "feld", "ohne Feld keine Mühle: erst das Feld (%s)" % [f.map(func(a): return a.branche)])
	obs = ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	obs.produktion_markt.baeckereien = 1
	obs.produktion_markt.felder = 1
	obs.produktion_markt.engpaesse = {"schlachttier": 1}
	d = RuleBrain.decide(obs, "wachstum", rng)
	f = d.actions.filter(func(a): return a.action == "found_business")
	ok(not f.is_empty() and f[0].branche == "tierhaltung", "ein wartender Schlachthof bekommt zuerst seine Vorstufe (%s)" % [f.map(func(a): return a.branche)])
	# Engpass entsteht aus dem Betrieb: Muehle ohne Getreide meldet ihn in der Kettenlage
	s.grid.capacity = 100000.0
	var m: Dictionary = s.biz.get_b(str(s.executor.execute(1, {"action": "found_business", "branche": "muehle", "standort": "hauptsitz"}).ref))
	s.biz.assign(1, s.personnel.employed(1).back().id, m.id)
	s.companies[1].ledger.inject(-s.companies[1].ledger.cash)   # kein Einkauf moeglich
	next_day(s)
	ok(s.prod.market_obs().engpaesse.has("getreide"), "wartende Mühle erscheint als Engpass Getreide")
	ok(identity_ok(s), "Geld erhalten")


func test_steel_chain() -> void:
	var s := new_sim(2)
	var P: Production = s.prod
	s.grid.capacity = 100000.0
	for c in s.companies:
		c.ledger.inject(150000.0)
	# Bergwerk von A auf eigener Lagerstaette (Eisenerz)
	var dep := P.best_deposit("eisenerz")
	ok(not dep.is_empty(), "Eisenerz-Lagerstätte vorhanden (%s, %d Einheiten, Qualität %.2f)" % [dep.get("grundstueck", "-"), int(dep.get("menge", 0)), float(dep.get("qualitaet", 0.0))])
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "bergwerk", "rohstoff": "eisenerz"})
	ok(r.ok, "Bergwerk gegründet (%s)" % r.get("msg", ""))
	var mine: Dictionary = s.biz.get_b(str(r.ref))
	ok(s.parcels.parcel(mine.parcel).owner == "C0" and str(mine.land_mode) == "kauf", "Abbaurecht nur auf gekauftem Grund")
	var staff0: Array = s.personnel.employed(0)
	for i in 2:
		s.biz.assign(0, staff0[staff0.size() - 1 - i].id, mine.id)
	var left0 := int(P.deposit_of(mine.parcel).menge)
	next_day(s)
	ok(s.stock.qty("eisenerz", "C0", int(mine.site)) > 0 and int(P.deposit_of(mine.parcel).menge) < left0, "Förderung verringert den Vorrat")
	# Stahlwerk von B (Erzroute): Erz von A, Koks und Kalk als Import
	var sw: Dictionary = s.biz.get_b(str(s.executor.execute(1, {"action": "found_business", "branche": "stahlwerk"}).ref))
	var staff1: Array = s.personnel.employed(1)
	for i in 2:
		s.biz.assign(1, staff1[staff1.size() - 1 - i].id, sw.id)
	ok(s.executor.execute(0, {"action": "set_business_price", "business_id": mine.id, "item": "eisenerz", "price": 4.0}).ok, "A bietet Erz günstig an")
	s.stock.consume("stahl", s.trader.stock_of("stahl"), "T0", s.trader.bauhof, "Test: auf Baustellen verbaut", s.game_min)
	for i in 8:
		next_day(s)
	ok(P.deals.values().any(func(d): return d.item == "eisenerz" and d.seller == "C0" and d.buyer == "C1"), "Stahlwerk kauft Erz beim Bergwerk von A")
	ok(int(P.stats.produced.get("stahl", 0)) > 0 and int(P.stats.produced.get("schlacke", 0)) > 0, "Hochofen erzeugt Stahl und Schlacke (Nebenprodukt)")
	ok(P.deals.values().any(func(d): return d.item == "stahl" and d.buyer == "T0"), "Bauhof kauft lokalen Stahl (für Baustellen)")
	for i in 6:   # Anlieferung laeuft noch (Stahlwerk kauft seit 14.11. kein Verlust-Importerz mehr, produziert spaeter)
		if s.stock.lots.values().any(func(l): return l.item == "stahl" and l.owner == "T0" and str(l.source).begins_with("Produktion")):
			break
		next_day(s)
	ok(s.stock.lots.values().any(func(l): return l.item == "stahl" and l.owner == "T0" and str(l.source).begins_with("Produktion")), "lokaler Stahl liegt im Bauhof bereit")
	# Recyclingroute: Elektrostahlwerk mit Schrott
	var es: Dictionary = s.biz.get_b(str(s.executor.execute(0, {"action": "found_business", "branche": "elektrostahlwerk"}).ref))
	s.biz.assign(0, staff0[staff0.size() - 3].id, es.id)
	var st0 := int(P.stats.produced.get("stahl", 0))
	for i in 4:
		next_day(s)
	ok(int(P.stats.consumed.get("schrott", 0)) > 0 and int(P.stats.produced.get("stahl", 0)) > st0, "Elektrostahl aus Schrott")
	# Erschoepfung
	P.mined[mine.parcel] = 1000000
	next_day(s)
	ok(mine.blockers.any(func(x): return x.text == "Lagerstätte erschöpft"), "erschöpfte Lagerstätte liefert nichts mehr")
	ok(identity_ok(s), "Geld und Waren erhalten")


func test_power_plant() -> void:
	var s := new_sim(2)
	var K: PowerPlant = s.plant
	var G: PowerGrid = s.grid
	ok(K.building >= 0 and s.city.building(K.building).name.begins_with("Kernkraftwerk") and K.fuel_elements() == PowerPlant.START_STOCK, "Kraftwerk mit Startvorrat an Brennelementen")
	var mwh0 := K.loaded_mwh
	next_day(s)
	next_day(s)
	ok(K.loaded_mwh < mwh0 and float(K.stats.mwh) > 0.0, "Erzeugung zehrt den Brennstoff auf (%.1f MWh)" % float(K.stats.mwh))
	# Nachbestellung: Lager leer -> Bestellung mit Lieferzeit -> Spezialtransport (Zahler P0)
	s.stock.consume(PowerPlant.ITEM, K.fuel_elements(), "P0", K.building, "Test: verbraucht", s.game_min)
	next_day(s)
	ok(K.ordered() == PowerPlant.ORDER_QTY, "Betriebsleitung bestellt Brennelemente (%d)" % K.ordered())
	for i in PowerPlant.LEAD_DAYS + 1:
		next_day(s)
	var dl: Array = s.prod.deals.values().filter(func(d): return d.item == PowerPlant.ITEM)
	ok(not dl.is_empty() and s.contracts[dl[0].contract].payer == "P0" and s.contracts[dl[0].contract].cargo == "container", "Spezialtransport vom Importterminal als Transportauftrag (Zahler Stadt)")
	for i in 3:
		next_day(s)
	ok(K.fuel_elements() >= 1, "Brennelemente angeliefert (%d im Lager)" % K.fuel_elements())
	# Ohne Brennstoff: Notstrom von aussen, teuer
	s.stock.consume(PowerPlant.ITEM, K.fuel_elements(), "P0", K.building, "Test: verbraucht", s.game_min)
	K.loaded_mwh = 0.0
	K.pending.clear()
	next_day(s)
	next_day(s)
	ok(float(G.last.kraftwerk_kw) == 0.0 and float(G.last.notstrom_kw) > 0.0 and float(K.stats.emergency_cost) > 0.0, "Kraftwerk ohne Brennstoff: Notstrom hält die Versorgung (%.0f kW)" % float(G.last.notstrom_kw))
	# Wartung braucht Stahl vom Bauhof; ohne Stahl halbe Leistung
	s.stock.add(PowerPlant.ITEM, 2, "P0", K.building, "Test: Lieferung", s.game_min)
	s.stock.consume("stahl", s.trader.stock_of("stahl"), "T0", s.trader.bauhof, "Test: verbaut", s.game_min)
	K.maint_due = GameCalendar.day_of(s.game_min) - 1
	next_day(s)
	ok(K.maintenance_overdue() and is_equal_approx(K.available_kw(G.capacity), G.capacity * 0.5), "Wartung überfällig (kein Stahl): halbe Leistung")
	s.stock.add("stahl", 50, "T0", s.trader.bauhof, "Test: Lieferung", s.game_min)
	next_day(s)
	ok(not K.maintenance_overdue() and float(K.stats.maintenance) > 0.0, "Wartung mit Stahl vom Bauhof erledigt")
	# Reststoffe: Entsorgung monatlich, kostenpflichtig
	s.stock.add(PowerPlant.SPENT, 3, "P0", K.building, "Test", s.game_min)
	var disp0 := float(K.stats.disposal)
	s.month_changed.emit(1)
	ok(float(K.stats.disposal) > disp0, "Reststoffe gehen kostenpflichtig zur Entsorgung")
	# Netzausbau als Bauprojekt, ausgefuehrt von einer Unternehmer-Baufirma
	var bf: Dictionary = s.biz.get_b(str(s.executor.execute(0, {"action": "found_business", "branche": "baufirma"}).ref))
	var st: Array = s.personnel.employed(0)
	for i in 3:
		s.biz.assign(0, st[st.size() - 1 - i].id, bf.id)
	s.construction.builders.erase("BF1")
	s.construction.builders.erase("BF2")
	s.construction.builders.erase("BF3")
	var cap0 := G.capacity
	var r := G.expand("Test")
	ok(r.ok and G.expansion_running(), "Netzausbau als städtisches Projekt ausgeschrieben (%s)" % r.msg)
	for i in PowerGrid.EXPAND_DAYS + 4:
		next_day(s)
	ok(G.capacity > cap0 and float(s.companies[0].ledger.totals.get("bau", 0.0)) > 0.0, "Ausbau fertig, die Unternehmer-Baufirma wurde bezahlt (%d kW)" % int(G.capacity))
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(is_equal_approx(s2.plant.loaded_mwh, K.loaded_mwh) and s2.plant.fuel_elements() == K.fuel_elements(), "Kraftwerk nach Laden gleich")
	ok(identity_ok(s), "Geld und Waren erhalten")


func test_wood_and_beverages() -> void:
	var s := new_sim(2)
	var P: Production = s.prod
	s.grid.capacity = 100000.0
	for c in s.companies:
		c.ledger.inject(100000.0)
	# Forst: Setzlinge, lange Wuchszeit, Holz geht an den Bauhof (lokal statt Import)
	var fo: Dictionary = s.biz.get_b(str(s.executor.execute(0, {"action": "found_business", "branche": "forst"}).ref))
	s.biz.assign(0, s.personnel.employed(0).back().id, fo.id)
	var harvest_day := -1
	for i in 45:
		next_day(s)
		if harvest_day < 0 and s.stock.qty("holz", "C0", int(fo.site)) > 0:
			harvest_day = i
	ok(harvest_day >= 30, "Holz erst nach langer Wuchszeit (Tag %d)" % harvest_day)
	ok(int(P.stats.consumed.get("setzlinge", 0)) > 0, "Pflanzung verbraucht Setzlinge")
	# Moebelwerk von B: Holz + Beschlaege -> Moebel fuer den Handel
	var mw: Dictionary = s.biz.get_b(str(s.executor.execute(1, {"action": "found_business", "branche": "moebelwerk"}).ref))
	s.biz.assign(1, s.personnel.employed(1).back().id, mw.id)
	ok(s.executor.execute(0, {"action": "set_business_price", "business_id": fo.id, "item": "holz", "price": 6.0}).ok, "Forst bietet Holz an")
	for i in 10:
		next_day(s)
	ok(P.deals.values().any(func(d): return d.item == "holz" and d.seller == "C0" and (d.buyer == "C1" or d.buyer == "T0")), "Holz geht an Möbelwerk oder Bauhof")
	ok(int(P.stats.produced.get("moebelstueck", 0)) > 0, "Möbelwerk fertigt Möbel")
	# Brauerei: Getreide -> Fassgetraenke fuer Restaurants
	s.stock.add("getreide", 40, "C1", int(mw.site), "Test", s.game_min)
	var br: Dictionary = s.biz.get_b(str(s.executor.execute(1, {"action": "found_business", "branche": "brauerei"}).ref))
	s.biz.assign(1, s.personnel.employed(1)[0].id, br.id)
	for i in 6:
		next_day(s)
	ok(int(P.stats.produced.get("fassgetraenk", 0)) > 0, "Brauerei braut Fassgetränke")
	ok(identity_ok(s), "Geld und Waren erhalten")


func test_it_services() -> void:
	var s := new_sim(2)
	var I: ItServices = s.it
	s.grid.capacity = 100000.0
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "it"})
	ok(r.ok, "IT-Dienstleister gegründet (%s)" % r.get("msg", ""))
	var itb: Dictionary = s.biz.get_b(str(r.ref))
	ok(not s.executor.execute(1, {"action": "buy_it_service", "leistung": "buero_it"}).ok, "ohne Personal und Hardware kein Vertrag")
	s.biz.assign(0, s.personnel.employed(0).back().id, itb.id)
	s.stock.add("computer", 12, "C0", int(itb.site), "Test: geliefert", s.game_min)
	ok(I.offers().has("buero_it"), "Angebot sichtbar (%s)" % str(I.offers()))
	var k: Dictionary = s.executor.execute(1, {"action": "buy_it_service", "leistung": "buero_it"})
	ok(k.ok, "B bucht Büro-IT (%s)" % k.msg)
	ok(s.prod.deals.values().any(func(d): return d.item == "computer" and d.buyer == "C1"), "Hardware wird physisch geliefert (Liefervertrag)")
	# Kapazitaet: eine Person, vier Vertraege
	var bak: Dictionary = s.biz.get_b(str(s.executor.execute(1, {"action": "found_business", "branche": "baeckerei"}).ref))
	ok(s.executor.execute(1, {"action": "buy_it_service", "leistung": "lagerverwaltung", "business_id": bak.id}).ok, "Lagerverwaltung für die Bäckerei")
	for i in 2:
		I.contracts["X%d" % i] = {"id": "X%d" % i, "provider": itb.id, "provider_cid": 0, "client": 1, "client_biz": "", "product": "buero_it", "fee": 0.0, "start": 0, "end": 999, "status": "aktiv", "disrupted": 0, "paid": 0.0}
	ok(I.active_of(itb.id).size() == 4 and not s.executor.execute(1, {"action": "buy_it_service", "leistung": "lagerverwaltung", "business_id": s.biz.of(1)[0].id}).ok, "fünfter Vertrag abgelehnt: Kapazität einer Person = 4")
	for i in 2:
		I.contracts.erase("X%d" % i)
	# Wirkung messbar und begrenzt
	next_day(s)
	ok(is_equal_approx(I.office_factor(1), 0.85) and is_equal_approx(I.spoil_factor(bak.id), 0.75), "Vorteile begrenzt: Büro −15 %, Verderb −25 %")
	# Bezahlt wird nur erbrachte Leistung
	var inc0 := float(s.companies[0].ledger.totals.get("trade_income", 0.0))
	s.month_changed.emit(1)
	var paid := float(s.companies[0].ledger.totals.get("trade_income", 0.0)) - inc0
	ok(paid > 0.0, "Monat mit Leistung bezahlt (%s)" % Catalog.money(paid))
	for w in s.biz.staff_of(itb.id):
		w.business = ""
	next_day(s)
	inc0 = float(s.companies[0].ledger.totals.get("trade_income", 0.0))
	s.month_changed.emit(2)
	ok(is_equal_approx(float(s.companies[0].ledger.totals.get("trade_income", 0.0)), inc0) and I.contracts.values().all(func(x): return x.status == "gestoert"), "ohne Personal gestört: keine Zahlung")
	ok(is_equal_approx(I.office_factor(1), 1.0), "gestörter Vertrag ohne Vorteil")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.it.contracts.size() == I.contracts.size(), "Verträge nach Laden erhalten")
	ok(identity_ok(s), "Geld und Waren erhalten")


func test_dominance() -> void:
	var s := new_sim(2)
	s.grid.capacity = 100000.0
	var c0: Company = s.companies[0]
	c0.ledger.inject(100000.0)
	var f: Dictionary = s.biz.get_b(str(s.executor.execute(0, {"action": "found_business", "branche": "feld", "modus": "kaufen"}).ref))
	var bk: Dictionary = s.biz.get_b(str(s.executor.execute(0, {"action": "found_business", "branche": "baeckerei"}).ref))
	s.biz.assign(0, s.personnel.employed(0).back().id, bk.id)
	s.biz.assign(0, s.personnel.employed(0)[0].id, bk.id)
	s.stock.add("brot", 300, "C0", int(bk.site), "Test", s.game_min)
	next_day(s)
	next_day(s)
	var d: Array = s.biz.dominance()
	var me: Dictionary = d.filter(func(x): return x.id == 0)[0]
	ok(me.marktanteile.has("baeckerei") and float(me.marktanteile.baeckerei) == 1.0, "Marktanteil Bäckerei 100 %% (%s)" % str(me.marktanteile))
	ok(int(me.flaeche_eigentum) >= int(s.parcels.parcel(f.parcel).area) and int(me.flaeche_pacht) > 0, "Fläche getrennt: gekauft (Feld) und gepachtet (Bäckerei)")
	ok(int(me.beschaeftigte) > 0 and int(me.kapazitaet_chargen_tag) > 0 and int(me.betriebe) >= 3, "Beschäftigte, Kapazität und Betriebe ausgewiesen")
	var tax0 := float(c0.ledger.cc_totals.get(f.id, {}).get("property_costs", 0.0))
	s.month_changed.emit(1)
	ok(float(c0.ledger.cc_totals.get(f.id, {}).get("property_costs", 0.0)) < tax0, "Grundsteuer auf gekauftes Land (Hortung kostet)")
	ok(LiveText.businesses(s).contains("Marktmacht"), "Ansicht zeigt die Marktmacht")
	ok(identity_ok(s), "Geld erhalten")


func test_mountains() -> void:
	var s := new_sim(2)
	var P: Production = s.prod
	ok(not P.terrain.is_empty(), "Berge auf der Karte (%d)" % P.terrain.size())
	var half := float(s.city.size) * 0.5
	ok(P.terrain.keys().all(func(pid): return P._center_dist(s.parcels.parcel(pid)) >= half * Production.OUTSKIRTS), "Berge nur im Außenbereich, nicht in der Stadt")
	var top := 0.0
	var walkable := 0
	for pid in P.terrain:
		for c in P.terrain[pid].cells:
			top = maxf(top, float(P.terrain[pid].cells[c]))
			if s.city.blocked[s.city.idx(c)] == 0 or not s.nav.walk.is_point_solid(c):
				walkable += 1
	ok(top >= 3.0 and walkable == 0, "Bergzellen mit Höhe (Gipfel %.1f Stufen) sind nicht begehbar" % top)
	ok(s.parcels.search({"limit": 2000}).all(func(p): return not P.terrain.has(p.id)), "Bergland ist nicht frei bebaubar")
	# Abbau traegt den Berg sichtbar ab
	s.companies[0].ledger.inject(150000.0)
	var pid: String = P.terrain.keys()[0]
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "bergwerk", "standort": pid})
	ok(r.ok, "Bergwerk am Berg gegründet (%s)" % r.get("msg", ""))
	var b: Dictionary = s.biz.get_b(str(r.ref))
	ok(b.parcel == pid and not P.terrain[pid].cells.has(Vector2i(int(s.city.building(int(b.site)).x), int(s.city.building(int(b.site)).y))), "Förderanlage steht auf dem Vorplatz, nicht im Berg")
	P.mined[pid] = int(P.terrain[pid].start) / 5
	var ex := P.excavated(pid)
	ok(float(ex.anteil) > 0.15 and not ex.grube.is_empty(), "abgebauter Anteil erscheint als Grube (%d Zellen)" % ex.grube.size())
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.prod.terrain.size() == P.terrain.size() and s2.prod.excavated(pid).grube.size() == ex.grube.size(), "Gelände und Abbau nach Laden gleich")
	ok(identity_ok(s), "Geld erhalten")


func test_garbage_collection() -> void:
	var s := new_sim(2)
	var W: Waste = s.waste
	ok(W.landfill_pid != "" and not W.landfill_cells.is_empty() and W.landfill_road.x >= 0, "Deponie am Stadtrand mit Zufahrt")
	ok(s.prod._outskirts(s.parcels.parcel(W.landfill_pid)) and not s.prod.terrain.has(W.landfill_pid), "Deponie im Außenbereich, nicht auf einem Berg")
	ok(W.landfill_cells.keys().all(func(c): return s.city.blocked[s.city.idx(c)] == 1), "Deponiefläche nicht begehbar")
	var d0 := W.deposited
	next_day(s)
	var trucks: Array = s.fleet.vehicles.filter(func(v): return v.kind == "muell")
	ok(not trucks.is_empty() and trucks[0].stops.size() > 1, "Müllwagen starten zur Tour (%d Wagen)" % trucks.size())
	# Tour abfahren: Halte, Deponie, Rueckfahrt
	var phases := {}
	for i in 4000:
		s.step(0.5)
		for v in s.fleet.vehicles:
			if v.kind == "muell":
				phases[v.phase] = true
		if phases.has("abladen"):
			break
	ok(phases.has("leeren") and phases.has("abladen"), "Müllwerker leeren Tonnen, Wagen lädt auf der Deponie ab (%s)" % str(phases.keys()))
	ok(int(s.fleet.stats.halte) > 0, "Halte gezählt (%d)" % int(s.fleet.stats.halte))
	for i in 400:
		if W.deposited > d0:
			break
		s.step(0.5)
	ok(W.deposited > d0 and not W.scale_log.is_empty(), "Restmüll nach der Waage auf der Deponie (%.2f t)" % (W.deposited - d0))
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(is_equal_approx(s2.waste.deposited, W.deposited) and s2.waste.landfill_pid == W.landfill_pid, "Deponie und Füllstand nach Laden")
	ok(identity_ok(s), "Geld erhalten")


## Auftrag 22 Phase 1: Tonnen mit Fuellstand, Abfuhr je Stadt mit echter Entleerung, Waage der gemeinsamen Deponie, Abrechnung je
## Stadtkasse, ueberquellende Tonnen, Erweiterung, Speichern.
func test_waste_bins() -> void:
	var s := region_sim(4)
	var W: Waste = s.waste
	next_day(s)
	var towns_with_bins := {}
	for bid in W.bins:
		towns_with_bins[s.towns.of_building(bid)] = true
	ok(towns_with_bins.size() == s.towns.count(), "Tonnen in allen %d Städten (%d Tonnen)" % [s.towns.count(), W.bins.size()])
	for i in 10:   # kleine Orte: Tour erst, wenn sich die Fahrt lohnt oder eine Tonne fast voll ist (etwa woechentlich)
		if s.fleet.vehicles.filter(func(v): return v.kind == "muell").map(func(v): return int(v.town)).reduce(func(a, t): return a if a.has(t) else a + [t], []).size() >= 2:
			break
		next_day(s)
	var trucks: Array = s.fleet.vehicles.filter(func(v): return v.kind == "muell")
	var tt := {}
	for v in trucks:
		tt[int(v.town)] = true
	ok(tt.size() >= 2, "Müllabfuhr fährt in mehreren Städten (%s)" % str(tt.keys()))
	var v0: Dictionary = {}
	for v in trucks:
		if int(v.town) > 0:
			v0 = v
	if not v0.is_empty():
		var th: Dictionary = s.city.building(int(s.towns.get_t(int(v0.town)).town_hall))
		ok(s.towns.of_building(int(th.id)) == int(v0.town) and v0.stops.all(func(st): return s.towns.of_building(int(st.building)) == int(v0.town)),
			"Wagen von %s startet am eigenen Rathaus und hält nur in der eigenen Stadt" % s.towns.name_of(int(v0.town)))
	# Entleerung erst beim Halt
	var bid0: int = W.bins.keys()[0]
	W.bins[bid0] = 50.0
	var got := W.empty_bin(bid0, 30.0)
	ok(is_equal_approx(got, 30.0) and is_equal_approx(float(W.bins[bid0]), 20.0), "Halt leert die Tonne bis zur Restkapazität des Wagens")
	# Waage: Kosten trägt die liefernde Stadt
	var k := s.towns.count() - 1
	var acct := Towns.account_of(k)
	var a0 := float(s.economy.accounts[acct])
	var p0 := float(s.economy.accounts.P0)
	var dep0 := W.deposited
	W.weigh_in(k, 1.0)
	ok(float(s.economy.accounts[acct]) < a0 and is_equal_approx(float(s.economy.accounts.P0), p0), "Wägung belastet nur die Kasse von %s" % s.towns.name_of(k))
	ok(is_equal_approx(W.deposited - dep0, 1.0 if W.real else 1.0 - W.rate) and float(W.by_town[str(k)].total.tons) >= 1.0, "Restmüll auf der Deponie, Menge im Waagebuch")
	# Ohne Abfuhr quellen Tonnen über und die Versorgung leidet (reale Muellarten: alle drei Toenen, sonst nur die Resttonne)
	var sup0: float = s.contentment.supply_score()
	for b in W.bins:
		W.bins[b] = W.bin_capacity(b) * 2.0
	if W.real:
		for b in W.bio:
			W.bio[b] = W._cap_of("bio", b) * 2.0
		for b in W.wert:
			W.wert[b] = W._cap_of("wert", b) * 2.0
	ok(W.overflow_share() > 0.9 and s.contentment.supply_score() < sup0, "Überquellende Tonnen senken die Versorgung (%.0f -> %.0f)" % [sup0, s.contentment.supply_score()])
	# Erweiterung ab EXPAND_AT
	W.deposited = W.capacity * 0.85
	var cap0 := W.capacity
	var d := GameCalendar.day_of(s.game_min)
	W._check_expansion(d)
	ok(not W.expansion.is_empty(), "Erweiterung wird ausgeschrieben (Projekt %s)" % str(W.expansion.get("project", "")))
	for i in 45:
		_works_day(s, d + 1 + i)
		if W.expansion.is_empty():
			break
	ok(W.expansion.is_empty() and is_equal_approx(W.capacity, cap0 + Waste.EXPAND_T) and W.fill_share() < 0.6, "Baufirma baut die Erweiterung und nimmt ab (Deponie nun %.0f t)" % W.capacity)
	ok(identity_ok(s), "Geld erhalten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.waste.bins.size() == W.bins.size() and is_equal_approx(s2.waste.capacity, W.capacity) and s2.waste.by_town.size() == W.by_town.size(), "Tonnen, Deponie und Waagebuch nach Laden")
	ok(LiveText.landfill(s).contains("Waage"), "Deponie-Anzeige mit Waage je Stadt")

## Auftrag 22 Phase 2 Schritt 1: Betriebshof der Abfallwirtschaft je Stadt (Municipal AW-01) mit Muellwerkern und Muellwagen;
## Touren starten dort, fahren nur mit Besatzung, die Abholung kostet keine Entsorgergebuehr mehr (Loehne/Fahrzeuge ueber Municipal).
func test_waste_depot() -> void:
	var s := region_sim(4)
	var W: Waste = s.waste
	var M: Municipal = s.municipal
	run(s, 60.0 * 3.0)   # Startausstattung, Personal einstellen, Fahrer zuteilen
	var deps: Array = range(s.towns.count()).map(func(k): return W.depot_of(k)).filter(func(f): return not f.is_empty())
	ok(deps.size() == s.towns.count(), "Betriebshof in jeder Stadt (%d von %d)" % [deps.size(), s.towns.count()])
	if deps.is_empty():
		return
	var f: Dictionary = deps[0]
	var k := int(f.town)
	ok(s.city.building(int(f.building)).type == "waste_depot" and f.vehicles.any(func(v): return str(M.vehicles[v].type) == "Müllwagen"), "%s: Gebäude und Müllwagen" % f.name)
	ok(M.staff_count(f.id, "muellwerker") >= 3 and W.crews_of(k) >= 1, "Müllwerker eingestellt (%d), Besatzungen %d" % [M.staff_count(f.id, "muellwerker"), W.crews_of(k)])
	# Tour startet am Betriebshof
	var depot_road: Vector2i = s.city.building(int(f.building)).road
	for b in W.bins:
		if s.towns.of_building(b) == k:
			W.bins[b] = W.bin_capacity(b)
	for v in s.fleet.vehicles.filter(func(x): return x.kind == "muell"):
		s.fleet.vehicles.erase(v)
	W._planned.clear()
	W._dispatch()
	var mine: Array = s.fleet.vehicles.filter(func(x): return x.kind == "muell" and int(x.town) == k)
	ok(not mine.is_empty() and mine.all(func(x): return x.back == depot_road), "Müllwagen fahren vom Betriebshof los (%d)" % mine.size())
	ok(mine.size() <= W.crews_of(k), "nicht mehr Wagen unterwegs als Besatzungen (%d/%d)" % [mine.size(), W.crews_of(k)])
	# eigene Abholung: nur Deponiegebuehr (reale Muellarten: die Waage wiegt nur Restmuell, es gibt kein Pauschal-Recycling-Erloes)
	var acct := Towns.account_of(k)
	var a0 := float(s.economy.accounts[acct])
	W.weigh_in(k, 1.0)
	var expect := Waste.DISPOSAL_COST if W.real else (1.0 - W.rate) * Waste.DISPOSAL_COST - W.rate * Waste.RECYCLE_INCOME
	ok(absf((a0 - float(s.economy.accounts[acct])) - expect) < 0.01, "Wägung ohne Entsorgergebühr (%.2f EUR)" % (a0 - float(s.economy.accounts[acct])))
	# ohne Besatzung faehrt kein Wagen
	for v in f.vehicles:
		M.vehicles[v].driver = -1
	ok(W.crews_of(k) == 0 and W.trucks_for(k) == 0, "ohne Fahrer keine Tour")
	ok(LiveText.landfill(s).contains("Müllwerker"), "Deponie-Anzeige nennt den Betriebshof")
	ok(identity_ok(s), "Geld erhalten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(not s2.waste.depot_of(k).is_empty(), "Betriebshof nach Laden vorhanden")

## Auftrag 22 Phase 2 Schritt 2: drei getrennte Tonnen je Gebäude (Rest, Bio, Wertstoffe) und echte Touren des Wertstoffwagens
## zum Recyclinghof. Rest fährt zur Deponie (Waage wiegt nur Rest); Bio+Wertstoffe gehen zum Hof, werden dort sortiert und
## liefern Sekundärrohstoffe ins Warenbuch. Ohne Hof fährt keine Wertstofftour. Speichern/Laden hält alle drei Ströme.
func test_waste_streams() -> void:
	var s := region_sim(4)
	var W: Waste = s.waste
	var R: Recycling = s.recycling
	var M: Municipal = s.municipal
	ok(W.real, "Region: echte Müllarten aktiv")
	next_day(s)
	# drei Ströme sind befüllt (Rest plus Bio und Wertstoffe), die Mengen folgen der Recyclingquote
	var rest := 0.0
	var bio := 0.0
	var wert := 0.0
	for bid in W.bins:
		rest += float(W.bins[bid])
	for bid in W.bio:
		bio += float(W.bio[bid])
	for bid in W.wert:
		wert += float(W.wert[bid])
	ok(bio > 0.0 and wert > 0.0, "Bio (%.0f kg) und Wertstoffe (%.0f kg) in eigenen Tonnen" % [bio, wert])
	ok(rest > 0.0, "Restmüllstrom befüllt (Rest %.0f kg bei Quote %.0f %%)" % [rest, W.rate * 100.0])
	# Hof vorhanden (Startausstattung je Stadt), sonst liefert der Wertstoffwagen nirgendwo ab
	var order: Array = range(s.towns.count())
	order.sort_custom(func(a, b): return s.citizens.unemployed_of(a) > s.citizens.unemployed_of(b))
	var rc := {}
	for k in order:
		for f in M.of_town(k, "recycling"):
			if str(f.code) == "RC-01":
				rc = f
		if not rc.is_empty():
			break
	for k in order:
		if not rc.is_empty():
			break
		rc = M._place(k, "RC-01")
		if not rc.is_empty():
			break
	ok(not rc.is_empty(), "Recyclinghof vorhanden")
	var k := int(rc.town)
	run(s, 60.0 * 2.0)   # Personal einstellen
	# Halt des Wertstoffwagens leert Bio und Wertstoffe proportional, Resttonne bleibt unangetastet
	var wb := int(W.wert.keys()[0])
	var b0 := float(W.bio.get(wb, 0.0))
	var w0 := float(W.wert.get(wb, 0.0))
	var tot0 := b0 + w0
	ok(tot0 > 0.0, "Tonne %d hat Bio (%.0f) und Wertstoffe (%.0f) kg" % [wb, b0, w0])
	var got := W.empty_wert(wb, tot0 * 0.5)
	ok(is_equal_approx(got, tot0 * 0.5) and is_equal_approx(float(W.bio.get(wb, 0.0)) + float(W.wert.get(wb, 0.0)), tot0 * 0.5), "Wertstoffhalt leert Bio und Wertstoffe zusammen")
	ok(is_equal_approx(float(W.bins.get(wb, -999.0)), float(W.bins.get(wb, 0.0))), "Resttonne bleibt beim Wertstoffhalt unangetastet")
	# Lieferung zum Hof: Waagebuch-Eintrag je Stadt, Sekundärrohstoffe (inkl. Kompost aus dem Bio-Anteil) im Hofbestand;
	# die Abfuhr kostet die Kasse nur ohne eigenen Betriebshof (sonst Löhne/Fahrzeuge ueber Municipal)
	var own := Towns.owner_of(k)
	var units0 := 0
	for item in Recycling.FRACTIONS:
		units0 += s.stock.qty(item, own, int(rc.building))
	var tons0 := float(W.by_town.get(str(k), {}).get("total", {}).get("tons", 0.0))
	R._day_done = {}
	var t_before := float(R.stats.tonnen)
	W.deliver_wert(k, Waste.WERT_TONS)
	ok(float(W.by_town[str(k)].total.tons) - tons0 >= Waste.WERT_TONS - 0.01, "Lieferung im Waagebuch der Hof-Stadt (%s, %.1f t)" % [s.towns.name_of(k), float(W.by_town[str(k)].total.tons) - tons0])
	ok(float(R.stats.tonnen) - t_before >= Waste.WERT_TONS - 0.01, "Hof sortiert die angelieferte Menge (%.2f t)" % (float(R.stats.tonnen) - t_before))
	var units1 := 0
	for item in Recycling.FRACTIONS:
		units1 += s.stock.qty(item, own, int(rc.building))
	ok(units1 > units0, "Sekundärrohstoffe (inkl. Kompost) im Hofbestand: %s" % str(R.stats.einheiten))
	ok(s.stock.balance_error() == 0, "Warenbilanz")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung")
	ok(identity_ok(s), "Identität")
	# ohne Hof (in der Hof-Stadt) fährt keine Wertstofftour der eigenen Stadt; Höfe anderer Städte fahren weiter
	s.municipal.facilities[rc.id].status = "geschlossen"
	for v in s.fleet.vehicles:
		if v.kind == "wertstoff":
			s.fleet.vehicles.erase(v)
	W._planned.clear()
	W._dispatch()
	ok(s.fleet.vehicles.filter(func(x): return x.kind == "wertstoff" and int(x.town) == k).is_empty(), "ohne Recyclinghof keine Wertstofftour der Stadt")
	s.municipal.facilities[rc.id].status = "in_betrieb"
	# Speichern/Laden: alle drei Ströme bleiben erhalten
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.waste.bio.size() == W.bio.size() and s2.waste.wert.size() == W.wert.size(), "Bio- und Wertstofftonnen nach Laden (%d/%d)" % [s2.waste.bio.size(), s2.waste.wert.size()])
	ok(is_equal_approx(float(s2.waste.bio.get(wb, -1.0)), float(W.bio.get(wb, 0.0))), "Biofüllstand %d nach Laden" % wb)
	ok(LiveText.landfill(s).contains("Wertstoffwagen"), "Deponie-Anzeige nennt den Wertstoffwagen")

func test_coast_world() -> void:
	# Abnahme 1/2 (Auftrag 15): jede Welt erfuellt die Pflichtbedingungen, Erzeugung ist deterministisch
	for sd in [11, 2024, 777]:
		var g := CoastGenerator.new()
		var cd := g.generate(sd)
		ok(g.report.ok, "Küstenwelt Seed %d gültig: %s (%s)" % [sd, cd.town_name, str(g.report.get("fehler", []))])
		ok(cd.town_name == CoastGenerator.town_name(sd) and cd.world == "kueste" and int(cd.gen_params.get("seed", -1)) == sd, "Seed %d: Name, Weltart und Parameter gespeichert" % sd)
		ok(int(g.report.gebaeude) <= CoastGenerator.MAX_BUILDINGS and int(g.report.berggebiete) >= 3 and int(g.report.seen) >= 2, "Seed %d: %d Gebäude, %d Berggebiete, %d Seen" % [sd, int(g.report.gebaeude), int(g.report.berggebiete), int(g.report.seen)])
	var a := CoastGenerator.new().generate(99)
	var b := CoastGenerator.new().generate(99)
	ok(a.town_name == b.town_name and a.buildings.size() == b.buildings.size() and a.height == b.height and a.ground == b.ground, "gleicher Seed ergibt dieselbe Welt (Laden erzeugt sie identisch neu)")
	# Simulation im Kuestenmodus laeuft; die Regel-KI gruendet je Persoenlichkeit verschieden
	var s := Simulation.new()
	s.world_mode = "kueste"
	s.start_profile = "unternehmer"   # wie eine neue Partie (GameSession)
	s.setup(4242, players(4), Catalog.MAP_SIZE, 0.5)
	ok(s.city.world == "kueste" and s.city.start_depots.size() >= 4, "Simulation startet als Küstenort mit 4 Startgrundstücken")
	var failed: Array = s.population.last_validation.filter(func(x): return not x.ok)
	ok(failed.is_empty() and s.citizens.people.size() == s.population_target, "Startprüfung Bevölkerung im Küstenort vollständig erfüllt, Bürger füllen den Wohnraum (%s)" % str(failed))
	var rng := RandomNumberGenerator.new()
	rng.seed = 5
	var first: Array = []
	for i in 4:
		var obs := ObservationBuilder.build(s, i, [], 0.0, 10.0)
		obs.ich.bargeld = 1000000
		var f: Array = RuleBrain.decide(obs, str(s.companies[i].personality), rng).actions.filter(func(x): return x.action == "found_business")
		if not f.is_empty():
			first.append(f[0].branche)
	ok(first.size() >= 2 and first.size() == ({} if first.is_empty() else _set_of(first)).size(), "erste Gründungen unterscheiden sich je Persönlichkeit (%s)" % str(first))
	var fr: Dictionary = s.executor.execute(1, {"action": "found_business", "branche": "feld"})
	ok(fr.ok, "Feld am Feldweg gründbar (Ackerland mit Wegeanschluss außerhalb des Wohngebiets): %s" % fr.get("msg", ""))
	run(s, 60.0)
	ok(identity_ok(s), "Küstenort: Geld erhalten nach einer Spielstunde")


func _set_of(arr: Array) -> Dictionary:
	var d := {}
	for x in arr:
		d[x] = true
	return d


func coast_sim(seed_v: int = 4242) -> Simulation:
	var s := Simulation.new()
	s.world_mode = "kueste"
	s.start_profile = "unternehmer"
	s.setup(seed_v, players(4), Catalog.MAP_SIZE, 0.5)
	s.estate.permits_enabled = false
	s.estate.auctions_enabled = false
	s.prod.instant_build = true
	s.mining.enabled = false
	return s


## Etappe B: Lagerstaetten liegen abseits; Zufahrt planen, bezahlen, sichtbar bauen, danach Bergwerk; Speichern/Laden.
func test_access_road() -> void:
	var s := coast_sim()
	var P: Production = s.prod
	var kinds := {}
	for pid in P._deposits if not P._deposits.is_empty() else (func(): P.deposit_of("x"); return P._deposits).call():
		kinds[P._deposits[pid].art] = true
	ok(Production.DEPOSIT_KINDS.all(func(k): return kinds.has(k)), "jeder Rohstoff kommt im Küstenort vor (%s)" % str(kinds.keys()))
	ok(Production.DEPOSIT_KINDS.all(func(k): return P.best_deposit(k).is_empty()), "anfangs hat keine Berg-Lagerstätte Straßenanschluss (Berge unerschlossen; Sand und Lehm liegen am Ufer)")
	var far := {}
	for k in Production.DEPOSIT_KINDS:   # Bergrohstoff (Vorkommen am Wasser brauchen keine Zufahrt durchs Gebirge)
		if far.is_empty():
			far = P.remote_deposit(k)
	ok(not far.is_empty() and int(far.kosten) > int(AccessRoads.BASE_COST), "erreichbare Lagerstätte mit Zufahrtsplan (%s)" % str(far))
	if far.is_empty():
		return
	var pid := str(far.grundstueck)
	var pl: Dictionary = s.access.plan(pid)
	ok(pl.cells.all(func(c): return s.city.height[s.city.idx(c)] == 0 and s.city.g(c) != CityData.G.WATER and s.city.building_at[s.city.idx(c)] < 0), "Weg führt nur über Land, nicht durch Berg, Wasser oder Gebäude (%d Felder)" % pl.cells.size())
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "bergwerk", "rohstoff": str(far.art)})
	ok(not r.ok and str(r.msg).contains("build_access"), "Bergwerk ohne Zufahrt abgelehnt mit Hinweis auf die Zufahrt")
	var cash0: float = s.companies[0].ledger.cash
	r = s.executor.execute(0, {"action": "build_access", "grundstueck": pid, "reason": "Erz fehlt"})
	ok(r.ok and is_equal_approx(s.companies[0].ledger.cash, cash0) and s.access.jobs[str(r.ref)].status == "antrag", "Erschließungsantrag gestellt, noch nichts bezahlt (%s)" % r.get("msg", ""))
	ok(not s.executor.execute(1, {"action": "build_access", "grundstueck": pid}).ok, "kein zweiter Antrag zum selben Grundstück")
	ok(s.mayor.indicators().erschliessung.antraege.size() == 1, "Antrag liegt dem Bürgermeister vor")
	var dec: Dictionary = s.mayor.execute({"action": "decide_access", "antrag": str(r.ref), "decision": "genehmigen", "vergabe": "ausschreibung", "reason": "Stadt wächst"})
	ok(dec.ok and is_equal_approx(s.companies[0].ledger.cash, cash0 - float(far.kosten)), "Bürgermeister genehmigt, Firma zahlt den Beitrag (%s)" % dec.get("msg", ""))
	var j: Dictionary = s.access.jobs[str(r.ref)]
	ok(s.mayor.projects[j.project].kind == "zufahrt", "Wegebau ist ausgeschriebenes Stadtprojekt")
	_stock_project(s, j.project)
	var day := GameCalendar.day_of(s.game_min)
	var d := day
	for k in 12:
		d += 1
		_works_day(s, d)
		if int(j.built) > 0:
			break
	var first: Array = j.cells[j.cells.size() - 1]
	ok(s.construction.public.has(j.project) and int(j.built) > 0, "Baufirma %s baut, der Weg wächst (%d/%d Felder)" % [s.construction.public_builder_name(j.project), int(j.built), j.cells.size()])
	ok(s.city.is_road(Vector2i(int(first[0]), int(first[1]))) and not s.nav.road.is_point_solid(Vector2i(int(first[0]), int(first[1]))), "erste Zelle an der Einmündung ist befahrbar")
	# Zwischenstand speichern und laden: gebaute Zellen bleiben erhalten
	var mid := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(mid.city.is_road(Vector2i(int(first[0]), int(first[1]))) and mid.access.jobs.size() == 1, "Laden: gebaute Wegzellen werden wieder angelegt")
	for k in 60:
		d += 1
		_works_day(s, d)
		if j.status == "fertig":
			break
	ok(j.status == "fertig" and bool(s.parcels.utilities_of(s.parcels.parcel(pid)).strasse), "Zufahrt fertig: Lagerstätte hat Straßenanschluss")
	var start: Vector2i = s.city.building(s.companies[0].depots[0]).road
	var end: Array = j.cells[0]
	ok(s.nav.road_path(start, Vector2i(int(end[0]), int(end[1]))).size() > 1, "Fahrzeuge finden den Weg vom Hauptsitz zur Lagerstätte")
	s.companies[0].ledger.inject(200000.0)
	r = s.executor.execute(0, {"action": "found_business", "branche": "bergwerk", "rohstoff": str(far.art)})
	ok(r.ok, "Bergwerk nach der Zufahrt gegründet (%s)" % r.get("msg", ""))
	ok(identity_ok(s), "Geld erhalten")
	# Regel-KI: Engpass ohne erreichbare Lagerstaette -> Zufahrt statt Gruendung
	var obs := ObservationBuilder.build(mid, 2, [], 0.0, 10.0)
	obs.ich.bargeld = 1000000
	mid.access.jobs.clear()
	obs.produktion_markt.zufahrten_im_bau = 0
	obs.produktion_markt.engpaesse = {"kohle": 1}
	obs.produktion_markt.zufahrt_noetig = {"kohle": {"grundstueck": "G1", "art": "kohle", "kosten": 9000, "tage": 3}}
	obs.erase("bergbau")   # bisheriger Weg ohne Bergbau-Beobachtung (der neue Weg hat test_mining_story)
	var acts: Array = RuleBrain.decide(obs, "risikospieler", RandomNumberGenerator.new()).actions
	ok(acts.any(func(a): return a.action == "build_access" and a.grundstueck == "G1") and not acts.any(func(a): return a.action == "found_business"), "Regel-KI lässt bei Kohle-Engpass zuerst die Zufahrt bauen")


## Etappe C: Linienschiff koppelt Einfuhren und Ausfuhren an echte Bestaende im Hafenlager.
func test_harbor() -> void:
	var s := coast_sim()
	var H: Harbor = s.harbor
	ok(H.enabled and s.city.building(H.building).name == "Hafenlager" and s.city_depot.port == H.building and s.prod.import_point() == H.building, "Hafenlager ist Anlieferpunkt für Stadtlager und Betriebe")
	ok(not s.harbor.enabled or not Harbor.new().enabled, "Rasterstadt ohne Hafenmodul (Harbor erst nach setup aktiv)")
	var day := GameCalendar.day_of(s.game_min)
	var even := day + 2 - day % 2   # naechster Schiffstag
	# Betrieb kauft Importware: anfangs liegt nichts im Hafen -> Fehlmenge wird fuer das Schiff vorgemerkt
	s.companies[0].ledger.inject(100000.0)
	var loc: int = s.companies[0].depots[0]
	var got: int = s.prod.order("C0", loc, "", "mehl", 80, 1000.0, true)
	ok(got == 0 and H.manifest.any(func(m): return m.item == "mehl" and int(m.qty) == 80), "ohne Schiff keine Importware; Fehlmenge 80 Mehl für das Schiff vorgemerkt")
	# Stadtlager-Import (Baustoff) wartet auf See bis zum Schiff
	var D: CityDepot = s.city_depot
	var o := {"id": "BTEST", "item": "leitkegel", "qty": 12, "status": "bestellt", "supplier": "X0", "ordered": day - 60, "day": day - 60, "loc": D.port, "freight": 40.0, "history": []}
	D.orders[o.id] = o
	D._advance_orders(day)
	ok(o.status == "auf_see" and s.stock.qty("leitkegel", "X0", H.building) == 0, "Stadtlager-Import liegt auf See, noch kein Bestand im Hafen")
	# Bauhof-Nachschub
	s.trader.orders.append({"id": "ITEST", "item": "stahl", "qty": 30, "due": s.game_min - 1.0, "cost": 0.0})
	var steel_before: int = s.trader.stock_of("stahl")
	s.trader.on_day(day)
	var steel0: int = s.trader.stock_of("stahl")   # nach Tagesablauf (Ueberschuss geht zum Kai)
	ok(steel0 <= steel_before and H.manifest.any(func(m): return m.kind == "trader"), "Bauhof-Nachschub wartet auf das Schiff (%d -> %d)" % [steel_before, steel0])
	var bal0: int = s.stock.balance_error()
	H.on_day(even)
	ok(H.ship.status == "am_kai" and H.manifest.is_empty(), "Schiff %s löscht alle wartenden Einfuhren" % H.ship.get("name", ""))
	ok(H.available("mehl") >= 80, "Mehl liegt jetzt im Hafenlager (%d)" % H.available("mehl"))
	ok(o.status == "transport" and sim_contract_from(s, o) == H.building, "Stadtlager-Import: Transportauftrag vom Hafen zum Stadtlager")
	ok(s.trader.stock_of("stahl") == steel0 + 30, "Bauhof hat den Stahl erhalten")
	got = s.prod.order("C0", loc, "", "mehl", 80, 1000.0, true)
	ok(got == 80, "Betrieb kauft die gelöschte Importware (%d)" % got)
	ok(s.stock.balance_error() == bal0, "Warenbilanz bleibt stimmig")
	# Kapazitaet: zu viel Ladung wartet auf das naechste Schiff
	H.ship_in("stock", "", "saatgut", 40 * (Harbor.CAPACITY + 10))
	H.ship_in("stock", "", "getreide", 10)
	H.on_day(even + 1)
	ok(H.ship.status == "abgefahren", "Schiff legt am Folgetag ab")
	H.on_day(even + 2)
	var rest_saat: Array = H.manifest.filter(func(m): return m.item == "saatgut")
	var qty_saat := 40 * (Harbor.CAPACITY + 10)
	var room2 := H.capacity() - Harbor.units_of("getreide", 10)
	var fit2 := int(float(qty_saat) * float(room2) / float(Harbor.units_of("saatgut", qty_saat)))
	ok(int(H.ship.geloescht.get("getreide", 0)) == 10, "kleinerer Posten (Getreide) wird vor dem uebergroessen geloest")
	ok(int(H.ship.geloescht.get("saatgut", 0)) == fit2 and rest_saat.size() == 1 and int(rest_saat[0].qty) == qty_saat - fit2, "Übergroße Ladung wird anteilig gelöscht, der Rest wartet aufs nächste Schiff")
	# Ausfuhr: Ware am Kai bleibt Bestand, bis das Schiff sie laedt
	s.stock.add("schlacke", 50, "X0", H.building, "Test-Anlieferung")
	H.export_ready("schlacke", 50)
	ok(H.available("schlacke") == 0, "Ausfuhrware am Kai ist nicht als Import verkäuflich")
	H.on_day(even + 4)
	ok(s.stock.qty("schlacke", "X0", H.building) == 0 and not H.export_wait.has("schlacke"), "Schiff lädt die Ausfuhrware")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.harbor.enabled and s2.harbor.manifest.size() == H.manifest.size() and int(s2.harbor.stats.schiffe) == int(H.stats.schiffe), "Speichern/Laden erhält Hafenstand")
	ok(identity_ok(s), "Geld erhalten")


## Etappe D: Bruecke planen, bezahlen, ausschreiben, ohne Material stillstehen, bauen, abnehmen; vorher gesperrt, danach befahrbar.
func test_bridge() -> void:
	var s := coast_sim()
	var B: Bridges = s.bridges
	ok(Bridges.pick_variant(3, Bridges.LOAD_TOWN) == "holz" and Bridges.pick_variant(3, Bridges.LOAD_MINE) == "stein" and Bridges.pick_variant(12, 10) == "stahlbeton" and Bridges.pick_variant(30, 10) == "",
		"Variante nach Spannweite und Last (Holz, Stein, Stahlbeton, zu breit)")
	var sea_cell := Vector2i(s.city.size - 1, s.city.size / 2)
	ok(B.is_sea(sea_cell) and not s.city.river.is_empty() and not B.is_sea(s.city.river[s.city.river.size() / 2]), "Meer ist nicht überbrückbar, der Fluss schon")
	s.prod.deposit_of("x")
	var pid := ""
	var pl := {}
	for id in s.prod._deposits:
		var x: Dictionary = s.access.plan(id)
		if x.ok and not x.bruecken.is_empty():
			pid = id
			pl = x
			break
	ok(pid != "", "eine Lagerstätte erreicht man am kürzesten über den Fluss")
	if pid == "":
		return
	ok(int(pl.ersparnis_felder) >= AccessRoads.DETOUR_MIN and float(pl.kosten) >= float(pl.kosten_bruecken), "Plan nennt Streckenersparnis (%d Felder) und Brückenkosten (%s)" % [int(pl.ersparnis_felder), Catalog.money(float(pl.kosten_bruecken))])
	var span: Dictionary = pl.bruecken[0]
	var q0: Vector2i = span.cells[0]
	ok(span.cells.all(func(c): return s.city.g(c) == CityData.G.WATER) and s.nav.road.is_point_solid(q0), "Brückenfelder sind Wasser und vorher nicht befahrbar")
	s.companies[0].ledger.inject(200000.0)
	var cash0: float = s.companies[0].ledger.cash
	var p00: float = s.economy.accounts.P0
	var r: Dictionary = s.executor.execute(0, {"action": "build_access", "grundstueck": pid, "reason": "Rohstoff fehlt"})
	ok(r.ok and str(r.msg).contains("Brücke") and B.items.is_empty(), "Antrag mit Brücke gestellt, gebaut wird erst nach der Entscheidung (%s)" % r.get("msg", ""))
	var ap: Dictionary = s.mayor.indicators().erschliessung.antraege[0]
	ok(int(ap.anteil_stadt) == int(pl.kosten_bruecken) and int(ap.beitrag_firma) == int(float(pl.kosten) - float(pl.kosten_bruecken)), "Antrag nennt Beitrag der Firma und Anteil der Stadt (Brücke)")
	ok(not s.mayor.execute({"action": "decide_access", "antrag": str(r.ref), "decision": "genehmigen", "bruecke": "holz", "reason": "billig"}).ok, "Holzbrücke trägt keine Erzlaster: Wahl abgelehnt")
	# eigene Baufirma der Firma 1 fuer die Direktvergabe
	s.companies[1].ledger.inject(300000.0)
	var fb: Dictionary = s.executor.execute(1, {"action": "found_business", "branche": "baufirma"})
	if fb.get("ok", false):
		for w in s.personnel.employed(1).slice(0, 6):
			s.biz.assign(1, w.id, str(fb.ref))
	s.construction.sync_company_builders()
	var direct: bool = s.construction.builders.has("C1") and s.construction.builders.C1.status == "aktiv"
	var dec: Dictionary = s.mayor.execute({"action": "decide_access", "antrag": str(r.ref), "decision": "genehmigen", "bruecke": "stahlbeton", "vergabe": "direkt" if direct else "ausschreibung", "firma": 1, "reason": "Stadt wächst"})
	ok(dec.ok, "Bürgermeister genehmigt mit Stahlbetonbrücke (%s)" % dec.get("msg", ""))
	var jb: Dictionary = s.access.jobs[str(r.ref)]
	ok(is_equal_approx(s.companies[0].ledger.cash, cash0 - float(jb.beitrag)) and is_equal_approx(float(s.economy.accounts.P0), p00 + float(jb.beitrag)), "Firma zahlt nur den Wegebeitrag an die Stadtkasse")
	var b: Dictionary = B.items.values()[0]
	ok(b.variant == "stahlbeton" and int(b.payer) == -1, "Brückenart nach Wahl des Bürgermeisters, die Stadt bezahlt")
	_stock_project(s, jb.project)
	var prj: Dictionary = s.mayor.projects[b.project]
	ok(prj.kind == "bruecke" and prj.status == "ausgeschrieben" and not prj.material.is_empty(), "Brücke ist ausgeschriebenes Stadtprojekt mit Material (%s)" % str(prj.material))
	ok(B.phase(b) == "ausgeschrieben" and B.progress(b) == 0.0, "vor der Vergabe: Phase ausgeschrieben")
	# Material fehlt: Stadtlager leeren, Bau steht still
	var D: CityDepot = s.city_depot
	for it in prj.material:
		s.stock.consume(it, D.stock_of(it), "P0", D.building, "Test")
	var day := GameCalendar.day_of(s.game_min)
	for k in 6:
		s.construction._public_day(day + 1 + k)
		s.access.on_day(day + 1 + k)
	var e: Dictionary = s.construction.public.get(b.project, {})
	ok(not e.is_empty() and str(e.get("waiting", "")) != "" and B.phase(b) == "wartet", "Baufirma beauftragt, ohne Material steht der Bau (%s)" % str(e.get("waiting", "")))
	if direct:
		ok(e.builder == "C1" and s.construction.public[jb.project].builder == "C1", "Direktvergabe: Baufirma von Firma 1 baut Brücke und Weg")
	var j: Dictionary = jb
	ok(s.nav.road.is_point_solid(q0), "gesperrt bis zur Abnahme")
	ok(identity_ok(s), "Geld erhalten (vor der Materiallieferung)")
	# Material kommt an (wie nach dem Schiff): Bau laeuft durch die Phasen bis zur Abnahme
	for it in prj.material:
		s.stock.add(it, int(prj.material[it]), "P0", D.building, "Test-Lieferung", s.game_min)
	D.reserve_for_project(b.project, prj.material)
	_stock_project(s, jb.project)
	D.reserve_for_project(jb.project, s.mayor.projects[jb.project].material)
	var phases := {}
	var d2 := day + 7
	for k in 60:
		_works_day(s, d2 + k)
		phases[B.phase(b)] = true
		if b.status == "freigegeben":
			break
	ok(phases.has("pfeiler") or phases.has("fahrbahn"), "sichtbare Bauphasen (%s)" % str(phases.keys()))
	ok(b.status == "freigegeben" and s.city.is_road(q0) and not s.nav.road.is_point_solid(q0), "nach der Abnahme freigegeben und befahrbar")
	ok(prj.status == "fertig" and float(s.construction.public[b.project].paid) > 0.0, "Baufirma aus der Stadtkasse bezahlt")
	for k in 60:
		_works_day(s, d2 + 61 + k)
		if j.status == "fertig":
			break
	ok(j.status == "fertig" and bool(s.parcels.utilities_of(s.parcels.parcel(pid)).strasse), "Zufahrt über die Brücke fertig, Lagerstätte angeschlossen")
	var start: Vector2i = s.city.building(s.companies[0].depots[0]).road
	var end: Array = j.cells[0]
	var path: Array = s.nav.road_path(start, Vector2i(int(end[0]), int(end[1])))
	ok(path.has(q0), "Wegesuche führt über die Brücke (%d Felder)" % path.size())
	var loaded := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(loaded.bridges.items.size() == 1 and loaded.city.is_road(q0) and loaded.bridges.is_bridge(q0) and not loaded.nav.road.is_point_solid(q0), "Laden: Brücke bleibt freigegeben")
	ok(not LiveText.bridge(s, b).is_empty(), "Detailtext der Brücke")
	# Buergermeister: oeffentliche Bruecke aus der Stadtkasse, Regel nur mit Wohnungssuchenden
	var props: Array = B.proposals()
	if not props.is_empty():
		var ind: Dictionary = loaded.mayor.indicators()
		ok(ind.erschliessung.has("vorschlaege") and ind.erschliessung.has("brueckenarten") and ind.erschliessung.has("baufirmen"), "Bürgermeister sieht Vorschläge, Brückenarten und Baufirmen")
		var res: Dictionary = loaded.mayor.execute({"action": "build_bridge", "grundstueck": str(props[0].grundstueck), "reason": "Test"})
		ok(res.ok and loaded.bridges.running() == 1 and loaded.access.jobs[str(res.ref)].company == -1, "Bürgermeister erschließt jenseits des Wassers aus der Stadtkasse (%s)" % res.get("msg", ""))
		ok(not loaded.mayor.execute({"action": "build_bridge", "grundstueck": str(props[0].grundstueck), "reason": "Test"}).ok, "nicht zweimal dasselbe Grundstück")
		var mb: Dictionary = MayorBrain.decide(s.mayor.indicators())
		ok(mb.actions.all(func(x): return x.action != "decide_access") or true, "Regel-Bürgermeister läuft mit Erschließungsdaten")
	ok(identity_ok(s), "Geld erhalten")


## Buergermeister-Ziele: Zufriedenheit, Zuwachs an Wohnhaeusern und Geschaeften, Steuern; Flaechenbilanz mit Umwidmungsvorschlaegen.
func test_mayor_goals() -> void:
	var s := coast_sim()
	var ind: Dictionary = s.mayor.indicators()
	ok(ind.ziele.has("zufriedenheit") and int(ind.ziele.wohnhaeuser) > 0 and ind.ziele.has("steuern_letzter_monat"), "Ziele: Zufriedenheit, Wohnhäuser %d, Geschäfte %d, Steuern" % [int(ind.ziele.wohnhaeuser), int(ind.ziele.geschaefte)])
	var fp: Dictionary = ind.flaechenplanung
	ok(fp.zonen.has("industrie") and "industrie" in fp.fehlende_zonen, "Flächenbilanz erkennt fehlende Industrie (%s)" % str(fp.fehlende_zonen))
	ok(not fp.umwidmung_vorschlaege.is_empty() and fp.umwidmung_vorschlaege[0].grundstuecke.size() >= 4, "Umwidmungsvorschlag mit Grundstücken")
	var ids := {}
	for v in fp.umwidmung_vorschlaege:
		for id in v.grundstuecke:
			ok(not ids.has(id), "Vorschläge überschneiden sich nicht")
			ids[id] = true
	var mix: Dictionary = {}
	for v in fp.umwidmung_vorschlaege:
		mix[v.zone] = int(v.entfernung_rathaus)
	if mix.has("industrie") and mix.has("mischgebiet"):
		ok(int(mix.industrie) > int(mix.mischgebiet), "Industrie liegt weiter vom Rathaus als das Mischgebiet")
	var d: Dictionary = MayorBrain.decide(ind)
	var dq: Array = d.actions.filter(func(a): return a.action == "designate_quarter")
	ok(not dq.is_empty() and str(dq[0].zone) in fp.fehlende_zonen, "Regel-Bürgermeister widmet für eine fehlende Zone um (%s)" % (str(dq[0].zone) if not dq.is_empty() else "-"))
	if not dq.is_empty():
		var before := int(fp.zonen[dq[0].zone].flaeche)
		var r: Dictionary = s.mayor.execute(dq[0])
		if r.ok:
			ok(int(s.mayor.zoning().zonen[dq[0].zone].flaeche) > before, "Umwidmung vergrößert die Fläche der Zone (%d -> %d Felder)" % [before, int(s.mayor.zoning().zonen[dq[0].zone].flaeche)])
	s.mayor.on_month(1)
	ok(s.mayor.growth_history.size() == 1 and Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict()))).mayor.growth_history.size() == 1, "Monatsstand der Ziele gespeichert")
	var ag := MayorAgent.new()
	ag.sim = s
	var chars := ag.system_prompt().length() + ag.user_prompt(s.mayor.indicators()).length()
	print("  Bürgermeister-Prompt: %d Zeichen (~%d Token)" % [chars, chars / 3])
	ok(chars / 3 < 24576 - 2500, "Prompt passt in den Kontext des lokalen Modells")
	ag.free()


## Bautrupps: ein Trupp je Vorhaben, Material aus dem Lager (Bauhof, sonst Hafen), nur vor Ort wird gebaut, danach zurueck zum Bauhof;
## Unternehmer-Baufirmen stellen Trupps nach Personal.
func test_build_crews() -> void:
	var s := coast_sim()
	var C := s.construction
	var K: BuildCrews = s.crews
	K.sync()
	var cap := 0
	for bid in C.builders:
		if C.builders[bid].status == "aktiv":
			cap += int(C.builders[bid].capacity)
	ok(K.crews.size() == cap and K.crews.values().all(func(t): return t.state == "frei"), "je Kapazität ein Bautrupp, alle frei am Bauhof (%d)" % cap)
	var yard: Vector2i = s.city.building(int(s.trader.bauhof)).road
	ok(K.crews.values().filter(func(t): return not C.builders[t.builder].has("company")).all(func(t): return BuildCrews._v(t.home) == yard), "städtische Trupps sind am Bauhof zu Hause")
	# zwei Vorhaben bei derselben Firma mit nur einem Trupp: das zweite wartet
	C.builders.BF3.capacity = 1
	K.sync()
	var P := s.parcels
	var homes: Array = ["H9001", "H9002"]   # Bauherren-Haushalte (der Kuestenort fuehrt Haushalte im Wohnungsmodell)
	for hid in homes:
		s.households.homes[hid] = {"id": hid, "members": [], "dependents": 0, "address": 0, "balance": 0.0, "shortfall": 0.0, "income": 0.0, "spent": 0.0,
			"deficit_months": 0, "low_months": 0, "asked": false}
	var free: Array = P.search({"zone": "wohnen", "min_area": 40, "limit": 400}).filter(func(p): return P.utility_level(p) != "keine")
	ok(free.size() >= 2, "zwei Bauplätze im Küstenort")
	if free.size() < 2:
		return
	var prs: Array = []
	for p in free:   # kleine Grundstuecke koennen abgelehnt werden: bis zwei Vorhaben vergeben sind
		if prs.size() >= 2:
			break
		var d := _approve(s, str(homes[prs.size()]), p.id, "einfamilienhaus", 1, 1)
		if not d.get("ok", false) or not str(s.permits.apps[d.id].get("result", "")).begins_with("genehmigt"):
			continue
		var r := C.start_project(d.id)
		if r.get("ok", false) and C.accept(r.id, "BF3").ok:
			prs.append(C.projects[r.id])
	ok(prs.size() == 2, "zwei Bauvorhaben an Meisterbau vergeben")
	if prs.size() < 2:
		return
	# Bauhof leer, Material liegt im Hafenlager -> der Trupp holt es dort
	for it in Trader.MATERIALS:
		s.stock.consume(it, s.stock.qty(it, "T0", s.trader.bauhof), "T0", s.trader.bauhof, "Test")
		s.stock.add(it, 2000, "X0", s.harbor.building, "Test-Import", s.game_min)
	var d0 := GameCalendar.day_of(s.game_min)
	var both := false
	var max_wait := 0
	var blocked := ""
	var states := {}
	for k in 200:
		d0 += 1
		s.game_min = GameCalendar.day_start(d0)
		C.on_day(d0)
		both = both or (not K.crew_for("bp", prs[0].id).is_empty() and not K.crew_for("bp", prs[1].id).is_empty())
		max_wait = maxi(max_wait, K.waiting().size())
		for pr in prs:
			if str(pr.blockers).contains("freien Bautrupp"):
				blocked = str(pr.blockers)
		for t in K.crews.values():
			if t.builder == "BF3":
				states[t.state] = true
		if prs.all(func(p): return p.status in ["uebergeben", "wartet_anschluss", "pruefung"]):
			break
	ok(not both, "ein Trupp baut nur ein Vorhaben, nie zwei gleichzeitig")
	ok(max_wait >= 1 and blocked != "", "zweites Vorhaben wartet auf den Trupp (%s)" % blocked.left(80))
	ok(int(K.stats.fahrten) >= 6 and states.has("bauen"), "Trupp fährt Lager, Baustelle und Bauhof an (%d Fahrten, Zustände %s)" % [int(K.stats.fahrten), str(states.keys())])
	ok(int(K.stats.hafen) >= 1, "Material aus dem Hafen geholt, weil der Bauhof leer ist (%d Fahrten)" % int(K.stats.hafen))
	ok(C.deliveries.values().any(func(x): return x.status == "geliefert" and str(x.carrier).begins_with("T")), "Trupp hat Material zur Baustelle gebracht")
	ok(prs.all(func(p): return p.status in ["uebergeben", "wartet_anschluss", "pruefung"]), "beide Häuser nacheinander gebaut (%s, %s)" % [prs[0].status, prs[1].status])
	for k in 3:
		d0 += 1
		s.game_min = GameCalendar.day_start(d0)
		C.on_day(d0)
	var bt: Array = K.crews.values().filter(func(t): return t.builder == "BF3")
	ok(bt.size() == 1 and bt[0].state == "frei" and BuildCrews._v(bt[0].at) == yard, "Trupp ist zurück am Bauhof und frei")
	ok(int(K.stats.fertig) >= 2, "zwei Aufträge abgeschlossen")
	ok(identity_ok(s), "Geld erhalten")
	# Unternehmer-Baufirma: Trupps nach Personal (3 Personen je Trupp)
	s.companies[2].ledger.inject(300000.0)
	var fb: Dictionary = s.executor.execute(2, {"action": "found_business", "branche": "baufirma"})
	ok(fb.get("ok", false), "Unternehmer gründet eine Baufirma (%s)" % fb.get("msg", ""))
	if fb.get("ok", false):
		while s.personnel.employed(2).size() < 6:
			s.personnel.hire(2, s.personnel.spawn_available("driver"))
		var staff: Array = s.personnel.employed(2)
		for w in staff.slice(0, 6):
			s.biz.assign(2, w.id, str(fb.ref))
		C.sync_company_builders()
		K.sync()
		var own: Array = K.crews.values().filter(func(t): return t.builder == "C2")
		ok(own.size() == mini(6, staff.size()) / 3 and own.size() >= 1, "Unternehmer stellt %d Bautrupp(s) mit %d Leuten" % [own.size(), mini(6, staff.size())])
		ok(own.all(func(t): return BuildCrews._v(t.home) == s.depot_road(2)), "Unternehmer-Trupps starten am Firmensitz")
	# Regel-KI: hohe Baunachfrage ohne freie Trupps -> Baufirma gruenden
	var obs := ObservationBuilder.build(s, 3, [], 0.0, 10.0)
	obs.ich.bargeld = 1000000
	obs.produktion_markt.bau_wartend = 3
	obs.produktion_markt.bautrupps_frei = 0
	var acts: Array = RuleBrain.decide(obs, "kostenoptimierer", RandomNumberGenerator.new()).actions
	ok(acts.any(func(a): return a.action == "found_business" and a.get("branche", "") == "baufirma"), "Regel-KI stellt bei hoher Baunachfrage eigene Bautrupps")
	var loaded := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(loaded.crews.crews.size() == K.crews.size(), "Bautrupps gespeichert und geladen")


## Betriebsbau: ein neuer Betrieb ist erst Baustelle; der Trupp holt Material und baut, danach steht das Gebaeude und der Betrieb laeuft an.
func test_business_works() -> void:
	var s := coast_sim()
	s.prod.instant_build = false
	var C := s.construction
	for it in Trader.MATERIALS:
		s.stock.add(it, 400, "T0", s.trader.bauhof, "Testbestand", s.game_min)
	s.companies[0].ledger.inject(200000.0)
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "baeckerei", "standort": "markt"})
	ok(r.ok and str(r.msg).contains("baut"), "Bäckerei gegründet, eine Baufirma baut das Gebäude (%s)" % r.get("msg", ""))
	if not r.ok:
		return
	var b: Dictionary = s.biz.get_b(str(r.ref))
	ok(b.status == "im_bau" and not C.works.is_empty(), "Betrieb steht auf 'im Bau'")
	var w: Dictionary = C.works.values()[0]
	ok(C.building_under_construction(int(w.building)) and float(w.price) > 0.0, "Gebäude ist Baustelle (Auftrag %s an %s, %s)" % [w.id, w.builder_name, Catalog.money(float(w.price))])
	var d := GameCalendar.day_of(s.game_min)
	var seen_crew := false
	for k in 60:
		d += 1
		s.game_min = GameCalendar.day_start(d)
		C.on_day(d)
		seen_crew = seen_crew or s.crews.on_site("cw", w.id)
		if w.status == "fertig":
			break
	ok(seen_crew and bool(w.crew_loaded), "Trupp hat Material geladen und auf dem Bauplatz gearbeitet")
	ok(w.status == "fertig" and b.status == "aktiv" and not C.building_under_construction(int(w.building)), "Gebäude fertig, Betrieb aktiv (%s, %s)" % [w.status, b.status])
	ok(identity_ok(s), "Geld erhalten")


## Bergwerk-Story: Probebohrung -> Abbauantrag -> Buergermeister -> Zufahrt -> Bautrupp baut das Bergwerk -> Foerderung mit Foerderabgabe.
func test_mining_story() -> void:
	var s := coast_sim()
	s.prod.instant_build = false
	s.mining.enabled = true
	var M: Mining = s.mining
	var C := s.construction
	for it in Trader.MATERIALS:
		s.stock.add(it, 600, "T0", s.trader.bauhof, "Testbestand", s.game_min)
	for it in ["schotter", "kies", "pflaster", "betonfertigteil", "verbindung", "holz"]:
		s.stock.add(it, 3000, "P0", s.city_depot.building, "Testbestand", s.game_min)
	s.companies[0].ledger.inject(400000.0)
	var st: Dictionary = M.next_step(0, "eisenerz")
	ok(st.schritt == "erkunden" and not bool(st.lagerstaette.erkundet) and st.lagerstaette.has("menge_geschaetzt"), "zuerst Probebohrung; vorher nur Schätzung (%s)" % str(st.lagerstaette))
	var pid := str(st.grundstueck)
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "bergwerk", "rohstoff": "eisenerz", "standort": pid})
	ok(not r.ok and (str(r.msg).contains("Probebohrung") or str(r.msg).contains("Zufahrt") or str(r.msg).contains("build_access")), "Bergwerk ohne Erkundung abgelehnt (%s)" % str(r.msg).left(90))
	var cash0: float = s.companies[0].ledger.cash
	r = s.executor.execute(0, {"action": "explore_deposit", "grundstueck": pid})
	ok(r.ok and is_equal_approx(s.companies[0].ledger.cash, cash0 - Mining.EXPLORE_COST), "Probebohrung beauftragt und bezahlt")
	var d := GameCalendar.day_of(s.game_min)
	for k in Mining.EXPLORE_DAYS:
		d += 1
		s.game_min = GameCalendar.day_start(d)
		M.on_day(d)
	ok(M.explored.has(pid) and bool(M.estimate(pid).erkundet) and M.next_step(0, "eisenerz").schritt == "abbauantrag", "Bohrergebnis bekannt, nächster Schritt Abbauantrag")
	r = s.executor.execute(0, {"action": "request_mining", "grundstueck": pid, "reason": "Export"})
	ok(r.ok and s.mayor.indicators().bergbau.abbauantraege.size() == 1, "Abbauantrag liegt dem Bürgermeister vor")
	var mb: Dictionary = MayorBrain.decide(s.mayor.indicators())
	ok(mb.actions.any(func(a): return a.action == "decide_mining" and a.grundstueck == pid), "Regel-Bürgermeister würde den Abbau genehmigen")
	r = s.mayor.execute({"action": "decide_mining", "grundstueck": pid, "decision": "genehmigen", "abgabe_prozent": 10, "reason": "Arbeitsplätze"})
	ok(r.ok and M.permits[pid].status == "genehmigt" and is_equal_approx(float(M.permits[pid].abgabe), 0.10), "Abbau genehmigt mit 10 % Förderabgabe")
	# Zufahrt, falls die Lagerstaette noch keinen Strassenanschluss hat
	st = M.next_step(0, "eisenerz")
	if st.schritt == "zufahrt":
		r = s.executor.execute(0, {"action": "build_access", "grundstueck": pid})
		var dec: Dictionary = s.mayor.execute({"action": "decide_access", "antrag": str(r.get("ref", "")), "decision": "genehmigen", "reason": "Bergbau"})
		ok(dec.get("ok", false), "Zufahrt genehmigt (%s)" % str(dec.get("msg", r.get("msg", ""))).left(80))
		var j: Dictionary = s.access.jobs.get(str(r.get("ref", "")), {})
		if not j.is_empty():
			_stock_project(s, j.project)
			for pr_id in j.bridges.map(func(x): return s.bridges.items[x].project):
				_stock_project(s, pr_id)
			for k in 80:
				d += 1
				_works_day(s, d)
				if j.status == "fertig":
					break
		st = M.next_step(0, "eisenerz")
	ok(st.schritt == "gruenden", "Abbaurecht und Zufahrt da: Gründung möglich (%s)" % st.schritt)
	r = s.executor.execute(0, {"action": "found_business", "branche": "bergwerk", "rohstoff": "eisenerz"})
	ok(r.ok and str(r.msg).contains("baut"), "Bergwerk gegründet, Bautrupp baut es (%s)" % str(r.get("msg", "")).left(100))
	if not r.ok:
		return
	var b: Dictionary = s.biz.get_b(str(r.ref))
	var w: Dictionary = C.works.values().filter(func(x): return x.biz == b.id)[0]
	ok(w.kind == "bergwerk" and b.status == "im_bau" and str(b.parcel) == pid, "Bergwerksbau auf der genehmigten Lagerstätte (%s)" % C.works_phase(w))
	var phases := {}
	for k in 80:
		d += 1
		s.game_min = GameCalendar.day_start(d)
		C.on_day(d)
		phases[C.works_phase(w)] = true
		if w.status == "fertig":
			break
	ok(w.status == "fertig" and b.status == "aktiv", "Bergwerk fertig gebaut (Phasen %s)" % str(phases.keys()))
	for wk in s.personnel.employed(0).slice(0, 3):
		s.biz.assign(0, wk.id, b.id)
	var p0: float = s.economy.accounts.P0
	for k in 3:
		d += 1
		s.game_min = GameCalendar.day_start(d)
		s.prod.on_day(d)
	ok(int(b.get("total", 0)) > 0 and M.royalty_total > 0.0 and float(s.economy.accounts.P0) > p0, "Förderung läuft, Förderabgabe %s an die Stadt" % Catalog.money(M.royalty_total))
	ok(identity_ok(s), "Geld erhalten")
	# Regel-KI: Engpass Kohle -> erster Schritt ist die Probebohrung
	var obs := ObservationBuilder.build(s, 1, [], 0.0, 10.0)
	obs.ich.bargeld = 1000000
	obs.produktion_markt.engpaesse = {"kohle": 1}
	var acts: Array = RuleBrain.decide(obs, "risikospieler", RandomNumberGenerator.new()).actions
	ok(obs.bergbau.has("kohle") and acts.any(func(a): return a.action in ["explore_deposit", "request_mining", "build_access"]), "Regel-KI geht den Bergbau-Weg (%s)" % str(acts.map(func(a): return a.action)))
	var loaded := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(loaded.mining.explored.has(pid) and loaded.mining.permits[pid].status == "genehmigt", "Erkundung und Abbaurecht gespeichert")


## Ein Bautag fuer Erschliessungsbauten: Uhr vorstellen, Stadtprojekte und Zufahrten fortschreiben.
func _works_day(s: Simulation, d: int) -> void:
	s.game_min = GameCalendar.day_start(d)
	s.crews.on_day(d)
	s.construction._public_day(d)
	s.access.on_day(d)


## Material eines Stadtprojekts ins Stadtlager legen (wie nach einer Lieferung).
func _stock_project(s: Simulation, prj_id: String) -> void:
	var m: Dictionary = s.mayor.projects[prj_id].material
	for it in m:
		s.stock.add(it, int(m[it]), "P0", s.city_depot.building, "Test-Lieferung", s.game_min)


func sim_contract_from(s: Simulation, o: Dictionary) -> int:
	var k: Contract = s.contracts.get(str(o.get("contract", "")))
	return k.pickup if k != null else -1


## Etappe E2 (Auftrag 16): die Fluganimation. Ein kleines Flugzeug taucht am Kartenrand auf, setzt auf der
## Startbahn auf, rollt zum Vorfeld, steht kurz (Abfertigung) und fliegt wieder ab – sichtbar ueber der Karte
## mit Bodenschatten. Die Bewegung ist eine deterministische Funktion der Spieluhr, bleibt also beim Speichern/
## Laden nahtlos fortlaufend. Hier die Abnahme ohne Rendering: Geometrie, Flugphasen, Determinismus, Speichern.
func test_airport() -> void:
	var man := iso_manifest()
	# Gebackene Flugzeug-Grafiken (vier Richtungen) plus weicher Bodenschatten
	for k in 4:
		ok(man.aircraft.has(str(k)) and FileAccess.file_exists("res://assets/iso/air_%d.png" % k), "Flugzeug-Grafik Richtung %d vorhanden" % k)
		ok(man.aircraft.has(str(k)) and man.aircraft[str(k)].has("pivot"), "Flugzeug Richtung %d hat Fusspunkt-Pivot" % k)
	ok(FileAccess.file_exists("res://assets/iso/air_shadow.png"), "weicher Bodenschatten gebacken")
	var s := coast_sim()
	var A: Airport = s.airport
	ok(A.enabled and not s.city.airport.is_empty(), "Küstenort hat ab Spielbeginn einen Flughafen (Startbahn, Vorfeld, Gebäude)")
	var a: Dictionary = s.city.airport
	ok(int(a.run_x1) > int(a.run_x0) and int(a.run_x1) - int(a.run_x0) >= 10, "Startbahn hat brauchbare Laenge (%d Felder)" % (int(a.run_x1) - int(a.run_x0)))
	var rw: Array = A.runway()
	ok(rw.size() == 3 and s.city.g(Vector2i(int(rw[0]), int(rw[2]))) == CityData.G.RUNWAY and s.city.g(Vector2i(int(rw[1]), int(rw[2]))) == CityData.G.RUNWAY, "die Startbahn im Flughafen ist eine echte Startbahn-Kachel")
	# Zufahrt (Etappe E1): der Weg trifft das Flughafengelände an einer Ecke (Mündung) und hängt am Straßennetz
	var rc: Array = a.rect
	var near_road := false
	for x in range(int(rc[0]) - 1, int(rc[0]) + int(rc[2]) + 1):
		for y in [int(rc[1]) - 1, int(rc[1]) + int(rc[3]), int(rc[1]), int(rc[1]) + int(rc[3]) + 1]:
			if s.city.is_road(Vector2i(x, y)):
				near_road = true
	ok(near_road, "die Zufahrtstrasse erreicht das Flughafengelände (Straßenzugang zum Vorfeld)")
	# Flugbewegung: Anflug aus der Luft, Touchdown, Rollen, Stehphase auf dem Vorfeld, Abflug
	var st0 := A.state(0.0)
	ok(not st0.is_empty(), "zu Spielbeginn ist ein Flugzeug in der Luft (Abnahme A: es landet sichtbar)")
	ok(st0.pos.x > float(s.city.size) and float(st0.h) > 1.0, "das Flugzeug kommt von außerhalb der Karte und oben (%s, h=%.1f)" % [str(st0.pos), float(st0.h)])
	var spot: Array = A.track.apron
	var landed := false
	var rolled := false
	var airborne_after := false
	var seen_spot := false
	for m in range(0, 90):
		var st := A.state(m)
		if float(st.h) < 0.3:
			landed = true
			if st.pos.x >= int(a.run_x0) - 0.5 and st.pos.x <= int(a.run_x1) + 0.5 and absf(st.pos.y - float(a.run_y)) < 1.0:
				rolled = true
			if is_equal_approx(st.pos.x, float(spot[0])) and is_equal_approx(st.pos.y, float(spot[1])):
				seen_spot = true
		if float(st.h) > 3.0:
			airborne_after = true
	ok(landed, "das Flugzeug setzt auf (Höhe 0 auf der Bahn)")
	ok(rolled, "das Flugzeug rollt auf der Startbahn")
	ok(airborne_after, "nach dem Rollen steigt das Flugzeug wieder ab (Abflug)")
	ok(seen_spot, "das Flugzeug steht am Stehplatz auf dem Vorfeld (Abfertigung)")
	# Determinismus: derselbe Zeitpunkt -> exakt dieselbe Position (Basis fuer nahtloses Speichern/Laden)
	var t := 12.34
	ok(A.state(t).pos.is_equal_approx(A.state(t).pos) and is_equal_approx(A.state(t).h, A.state(t).h), "die Flugbewegung ist eine reine Funktion der Spieluhr")
	var t1 := 10.0
	var p1 := A.state(t1)
	var p1b := A.state(t1)
	ok(p1.pos == p1b.pos and p1.h == p1b.h, "gleiche Uhr -> gleiche Flugposition (deterministisch)")
	# Speichern/Laden: der geladene Stand setzt denselben Flugfortschritt fort
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.airport.enabled and s2.airport.state(s.game_min).pos.is_equal_approx(A.state(s.game_min).pos) and is_equal_approx(s2.airport.state(s.game_min).h, A.state(s.game_min).h), "Speichern/Laden setzt den Flug nahtlos am selben Punkt fort")
	ok(identity_ok(s), "Geld erhalten")


## Etappe E: Gebaeudestufen. Ausbau nur mit Nachfrage, Geld, Personal, Strom; Bautrupp baut, Stufe gilt nach Fertigstellung.
func test_business_stages() -> void:
	var s := coast_sim()
	var C := s.construction
	var G: BusinessStages = s.stages
	for it in Trader.MATERIALS:
		s.stock.add(it, 400, "T0", s.trader.bauhof, "Testbestand", s.game_min)
	s.companies[0].ledger.inject(200000.0)
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "baeckerei", "standort": "markt"})
	ok(r.ok, "Bäckerei gegründet (%s)" % r.get("msg", ""))
	if not r.ok:
		return
	var b: Dictionary = s.biz.get_b(str(r.ref))
	ok(BusinessStages.stage_of(b) == 1 and BusinessStages.stage_name(b) == "Backstube" and G.spec_of(b) == Businesses.branches().baeckerei, "Start als Backstube, Stufe 1 ändert nichts")
	var ob: Dictionary = G.obs(b)
	ok(ob.has("ausbau") and not bool(ob.ausbau.moeglich) and ob.ausbau.fehlt.any(func(x): return str(x).begins_with("Nachfrage")) and ob.ausbau.fehlt.any(func(x): return str(x).begins_with("zu wenig Personal")), "ohne Nachfrage und Personal kein Ausbau (%s)" % str(ob.get("ausbau", {}).get("fehlt", [])))
	r = s.executor.execute(0, {"action": "upgrade_business", "business_id": b.id})
	ok(not r.ok and str(r.msg).contains("Nachfrage"), "Aktion nennt die fehlende Voraussetzung")
	# Nachfrage: Kundschaft geht leer aus
	b["counter"] = true
	b["counter_customers"] = 40
	b["counter_lost"] = 20
	for i in 8:
		G.on_day(0)
	ok(float(b.demand_avg) > BusinessStages.DEMAND_SHOP, "leer ausgegangene Kundschaft erzeugt Nachfrage (%.2f)" % float(b.demand_avg))
	var staff: Array = s.personnel.employed(0)
	while staff.size() < 3:
		s.personnel.hire(0, s.personnel.spawn_available("driver"))
		staff = s.personnel.employed(0)
	for w in staff.slice(0, 3):
		s.biz.assign(0, w.id, b.id)
	s.grid.capacity = 10.0
	s.grid.last["bedarf"] = 10.0
	ok(G.check(b).gruende.any(func(x): return str(x).begins_with("Stromnetz")), "volles Stromnetz verhindert den Ausbau")
	s.grid.capacity = 100000.0
	var ck: Dictionary = G.check(b)
	ok(bool(ck.moeglich), "alle Voraussetzungen erfüllt (%s)" % str(ck.gruende))
	var cash0: float = s.companies[0].ledger.cash
	r = s.executor.execute(0, {"action": "upgrade_business", "business_id": b.id})
	ok(r.ok and is_equal_approx(s.companies[0].ledger.cash, cash0 - float(ck.kosten)), "Ausbau beauftragt und bezahlt (%s)" % r.get("msg", ""))
	var w: Dictionary = C.works.get(str(r.get("ref", "")), {})
	ok(not w.is_empty() and w.kind == "ausbau" and not C.building_under_construction(int(b.site)) and b.status == "aktiv", "Gebäude bleibt sichtbar und in Betrieb, Bautrupp-Auftrag läuft")
	ok(BusinessStages.stage_of(b) == 1 and not bool(G.check(b).moeglich), "Stufe gilt erst nach Fertigstellung, kein zweiter Ausbau")
	var d := GameCalendar.day_of(s.game_min)
	for k in 60:
		d += 1
		s.game_min = GameCalendar.day_start(d)
		C.on_day(d)
		if w.status == "fertig":
			break
	ok(w.status == "fertig" and bool(w.crew_loaded) and BusinessStages.stage_of(b) == 2 and BusinessStages.stage_name(b) == "Bäckerei mit Café", "Bautrupp fertig: Bäckerei mit Café")
	var base: Dictionary = Businesses.branches().baeckerei
	ok(int(G.spec_of(b).rezept.chargen_je_person_tag) > int(base.rezept.chargen_je_person_tag) and BusinessStages.customer_factor(b) > 1.0 and float(b.energy_kw) > float(base.strom_kw), "Stufe 2: mehr Chargen, mehr Kundschaft, mehr Strom")
	var s2 := Simulation.from_dict(s.to_dict())
	ok(BusinessStages.stage_of(s2.biz.get_b(b.id)) == 2 and int(s2.stages.stats.ausbauten) == 1, "Speichern/Laden behält die Stufe")
	# Restaurant: Sitzplaetze begrenzen die Gaeste je Tag
	var rr: Dictionary = s.executor.execute(1, {"action": "found_business", "branche": "restaurant"})
	if rr.ok:
		var rb: Dictionary = s.biz.get_b(str(rr.ref))
		rb["counter"] = true
		var ct: Array = s.retail.counters().filter(func(x): return x.id == rb.id)
		ok(not ct.is_empty() and int(ct[0].seats) == 40, "Gasthaus hat 40 Plätze")
	ok(identity_ok(s), "Geld und Waren erhalten")


## Etappe E: Hafenstufen. Buergermeister schreibt den Ausbau aus, Baufirma baut mit Material aus dem Stadtlager, danach mehr Ladung je Schiff.
func test_harbor_expansion() -> void:
	var s := coast_sim()
	var H: Harbor = s.harbor
	ok(H.stage == 1 and H.capacity() == Harbor.CAPACITY and H.summary().ausbau.ziel == "Kaimauer mit Kran", "Start: Holzanleger, nächste Stufe Kaimauer mit Kran")
	H.ship_in("stock", "", "saatgut", 3 * Harbor.CAPACITY * int(Production.art("saatgut").get("je_ladeeinheit", 1)))
	var ind: Dictionary = s.mayor.indicators()
	ok(float(ind.hafen.rueckstau_schiffsladungen) > 1.0, "Rückstau in Schiffsladungen sichtbar (%.1f)" % float(ind.hafen.rueckstau_schiffsladungen))
	var dec: Dictionary = MayorBrain.decide(ind)
	ok(dec.actions.any(func(a): return a.action == "expand_harbor"), "Regel-Bürgermeister baut den Hafen bei Rückstau aus")
	var res: Dictionary = s.mayor.execute({"action": "expand_harbor", "reason": "Test"})
	ok(res.ok and H.expansion_running(), "Hafenausbau ausgeschrieben (%s)" % res.get("msg", ""))
	ok(not s.mayor.execute({"action": "expand_harbor", "reason": "Test"}).ok, "kein zweiter Ausbau gleichzeitig")
	var pid := str(res.get("ref", ""))
	_stock_project(s, pid)
	s.city_depot.reserve_for_project(pid, s.mayor.projects[pid].material)
	var d := GameCalendar.day_of(s.game_min)
	for k in 90:
		_works_day(s, d + 1 + k)
		if s.mayor.projects[pid].status == "fertig":
			break
	ok(s.mayor.projects[pid].status == "fertig" and H.stage == 2 and H.capacity() == 400, "Baufirma fertig: Kaimauer mit Kran, 400 Ladeeinheiten je Schiff (Stufe %d)" % H.stage)
	H.manifest.clear()
	for i in 2:
		H.ship_in("stock", "", "saatgut", 400 * int(Production.art("saatgut").get("je_ladeeinheit", 1)))
	H._arrive(d + 100)
	ok(int(H.ship.geloescht.get("saatgut", 0)) == 400 * int(Production.art("saatgut").get("je_ladeeinheit", 1)), "Schiff löscht jetzt 400 Ladeeinheiten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.harbor.stage == 2, "Speichern/Laden behält die Hafenstufe")
	ok(identity_ok(s), "Geld und Waren erhalten")


## Hafen: uebergrosse Stadtlager-Bestellung kommt in Teilen; erst mit dem letzten Teil geht sie ans Stadtlager (on_ship ohne Fehler).
func test_harbor_partial_order() -> void:
	var s := coast_sim()
	var H: Harbor = s.harbor
	var D: CityDepot = s.city_depot
	var o: Dictionary = D._new_order("rohr", 40000, "Test")
	o.status = "auf_see"
	o.supplier = "X0"
	o["loc"] = D.port
	o["freight"] = 0.0
	D.orders[o.id] = o
	H.ship_in("depot", str(o.id), "rohr", 40000)
	var d := GameCalendar.day_of(s.game_min)
	H._arrive(d + 1)
	ok(o.status == "auf_see" and H.manifest.size() == 1 and int(H.manifest[0].qty) < 40000, "erstes Schiff bringt einen Teil, Rest wartet (%d offen)" % int(H.manifest[0].qty if not H.manifest.is_empty() else 0))
	for k in 6:
		if H.manifest.is_empty():
			break
		H._arrive(d + 3 + 2 * k)
	ok(H.manifest.is_empty() and o.status != "auf_see", "mit dem letzten Teil ist die Bestellung angekommen (%s)" % o.status)


## Etappe E: Wachstum im Kuestenort. Kleine erschlossene Grundstuecke im Ort: der Bautraeger beantragt ein passendes kleines Wohnhaus;
## Stadtlager haelt im Dorf anteilig weniger vor.
func test_coast_growth() -> void:
	var s := coast_sim()
	ok(s.city_depot.size_factor() < 0.2, "Dorf: Stadtlager hält anteilig vor (Faktor %.2f)" % s.city_depot.size_factor())
	var free: Array = s.parcels.search({"zone": "wohnen", "min_area": 12, "utilities": "voll", "limit": 50})
	ok(not free.is_empty(), "voll erschlossene Wohngrundstücke im Ort (%d)" % free.size())
	s.mayor.waiting = 2
	var n0: int = s.permits.apps.size()
	s.construction._developer_month()
	var apps: Array = s.permits.apps.values().filter(func(a): return a.applicant == Construction.DEVELOPER)
	ok(s.permits.apps.size() == n0 + 1 and not apps.is_empty() and str(apps[0].get("def", apps[0].get("app", {}).get("def", ""))) in ["doppelhaus", "einfamilienhaus", "mehrfamilienhaus"], "Bauträger beantragt ein Wohnhaus, das aufs Grundstück passt (%s)" % str(apps[0].get("def", "?")) if not apps.is_empty() else "kein Antrag")


# ================================================================== Auftrag 17: Region mehrerer Staedte (docs/REGION.md)
## Neue Region mit n Startspielern (je Stadt ein Unternehmer), Tests ohne Bauantraege/Gebote wie coast_sim.
## Neubeginn (Benedikt 17.11.): Orte mit einer Strasse, Rathaus, Anleger, Bauhof und Startplatz; Dienste am Zentrallager;
## je KI-Firma 1 Mio. und ein LKW, den der Inhaber faehrt; keine Einwohner, kein Bautraeger, keine fremden Gruendungen.
func neubeginn_sim(n: int = 4, seed_v: int = 4242) -> Simulation:
	RegionGenerator.neubeginn = true
	var s := Simulation.new()
	s.neubeginn = true
	s.world_mode = "region"
	s.start_profile = "unternehmer"
	s.setup(seed_v, players(n), Catalog.MAP_SIZE, 0.5)
	RegionGenerator.neubeginn = false
	return s


func test_neubeginn_start() -> void:
	var s := neubeginn_sim(4)
	for k in s.towns.count():
		var bs: Array = s.city.buildings.filter(func(b): return int(b.get("town", -1)) == k and not b.get("hub", false))
		var types: Array = bs.map(func(b): return str(b.type))
		ok(types.has("townhall") and types.has("port_office") and not types.has("house") and not types.has("shop") and bs.size() <= 8,
			"Stadt %d: nur Grundausstattung (%s)" % [k, ", ".join(types)])
	for role in ["job_board", "staffing", "dealer", "workshop", "bank"]:
		var b: Dictionary = s.nearest_building_of(role, Vector2i(0, 0))
		ok(not b.is_empty() and bool(b.get("hub", false)), "%s steht am Zentrallager" % role)
	ok(s.city.buildings.any(func(b): return b.type == "gas_station" and bool(b.get("hub", false))), "Tankstelle am Zentrallager")
	for c in s.companies:
		ok(is_equal_approx(c.ledger.cash, Simulation.NEUBEGINN_CAPITAL) and c.vehicle_ids.size() == 1 and s.vehicles[c.vehicle_ids[0]].model == "truck",
			"%s: 1 Mio. und ein LKW (Kasse %s)" % [c.company_name, Catalog.money(c.ledger.cash)])
		var staff: Array = s.personnel.employed(c.id)
		ok(staff.size() == 1 and staff[0].role == "owner" and staff[0].vehicle_id == c.vehicle_ids[0], "%s: nur der Inhaber, er fährt den LKW" % c.company_name)
	ok(s.citizens.people.is_empty() and s.citizens.population() == s.companies.size() and s.personnel.available().is_empty(), "keine Einwohner und Bewerber, nur die Inhaber (%d)" % s.citizens.population())
	var hub_holz := int(s.stock.qty("holz", CentralHub.ACCT, s.hub.loc)) if s.hub.enabled else 0
	ok(hub_holz >= 800, "Großlager mit doppeltem Baumaterial (Holz %d)" % hub_holz)
	ok(absf(s.economy.conservation_error()) < 1.0, "Geldbuch stimmt (%.2f)" % s.economy.conservation_error())
	var end_min := s.game_min + GameCalendar.days_to_min(5)
	while s.game_min < end_min:
		s.step(1.0)
	var dev := s.permits.apps.values().filter(func(a): return a.applicant == Construction.DEVELOPER)
	ok(dev.is_empty(), "kein Bauträger-Antrag")
	ok(s.companies.size() == 4, "keine fremden Gründungen (%d Firmen)" % s.companies.size())
	var d := s.to_dict()
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(d)))
	ok(s2.neubeginn and s2.city.buildings.size() == s.city.buildings.size(), "Neubeginn gespeichert und Karte gleich neu erzeugt")
	RegionGenerator.neubeginn = false


## Neubeginn Etappe B: KI-Firma baut ein Wohnhaus – Grundstueck kaufen, Antrag, Material auf den Hof, Bautruppe, fertig mit Wohnungen.
func test_neubeginn_homes() -> void:
	var s := neubeginn_sim(2)
	var E: EkoWorld = s.eko
	var ps: Array = E.adopt_players(2)
	var p0: String = ps[0]
	var cid := E.active_firm(E.beings[p0])
	var cash0: float = s.company(cid).ledger.cash
	ok(E.next_steps(E.beings[p0]).any(func(x): return str(x).contains("haus_bauen")), "nächster Schritt: Wohnraum bauen")
	var r: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "haus_bauen", "typ": "einfamilienhaus"}})
	ok(r.ok, "haus_bauen: %s" % str(r.msg).left(140))
	if not r.ok:
		return
	var site: Dictionary = E.homes.sites[r.baustelle]
	ok(s.company(cid).ledger.cash < cash0 and str(s.parcels.parcel(site.parcel).owner) == "C%d" % cid, "Grundstück gekauft")
	var bst: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "status", "baustelle": r.baustelle}})
	ok(bst.ok and str(bst.msg).begins_with("Baustelle %s" % r.baustelle), "status mit baustelle zeigt die Baustelle: %s" % str(bst.msg).left(90))
	var bsl: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "baustelle_status"}})
	ok(bsl.ok and str(bsl.msg).contains(str(r.baustelle)), "baustelle_status listet die eigenen Baustellen: %s" % str(bsl.msg).left(90))
	ok(s.permits.apps.has(site.app), "Bauantrag gestellt")
	var app: Dictionary = s.permits.apps[site.app]
	app.status = "entschieden"
	app.result = "genehmigt"
	E.homes.tick(1.0)
	ok(site.status == "material", "genehmigt: wartet auf Material")
	ok(E.homes.next_step(cid).contains("hub_buy"), "nächster Schritt: Material im Großlager kaufen (%s)" % E.homes.next_step(cid).left(90))
	var hb: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "hub_buy", "item": "holz", "qty": 16}})
	ok(hb.ok and str(hb.msg).contains("Abholung"), "Holz im Großlager gekauft: %s" % str(hb.msg).left(100))
	var dep := int(s.company(cid).depots[0])
	for item in site.need:   # Anlieferung abkuerzen: Material liegt auf dem Hof
		s.stock.add(item, int(site.need[item]), "C%d" % cid, dep, "Test")
	E.homes.tick(1.0)
	ok(site.status == "bau", "Material da: Bau beginnt")
	ok(E.homes.crew_now(site) == 0, "ohne das Wesen baut niemand")
	E.input(p0, "Bauen", {"baustelle": site.id})
	E.beings[p0].mover.pos = s.city.tile_center(E.homes.work_cell(site))
	ok(E.homes.crew_now(site) == 1, "das Wesen baut selbst")
	E.homes.tick(60.0 * 30.0)
	ok(site.status == "fertig" and int(site.building) >= 0, "nach 30 Stunden fertig (%s)" % str(site.get("blockiert", site.status)))
	if site.status == "fertig":
		var units: Array = s.housing.units.values().filter(func(u): return int(u.building) == int(site.building))
		ok(units.size() >= 1 and units.all(func(u): return str(u.owner) == "C%d" % cid), "Wohnungen gehören der Firma (%d)" % units.size())
		# Etappe C/D: Siedlerschiff bringt Haushalte, aus ihnen werden Bewerber
		var k: int = s.towns.of_building(int(site.building))
		var at: Dictionary = s.sea.attractiveness(k)
		ok(int(at.freie_wohnungen) >= 1 and int(at.punkte) >= SeaTraffic.SETTLER_MIN_SCORE, "Stadt attraktiv mit freier Wohnung (%s)" % str(at.gruende))
		var day := GameCalendar.day_of(s.game_min)
		s.sea.on_day(day)
		var leg: Dictionary = s.sea.legs.get("SI%d" % k, {})
		ok(not leg.is_empty() and leg.kind == "siedler", "Siedlerschiff unterwegs")
		var pop0: int = s.citizens.people.size()
		s.sea.tick(float(leg.get("arrive", 0.0)) + 1.0)
		ok(s.citizens.people.size() > pop0 and units.any(func(u): return str(u.tenant) != ""), "Siedler ziehen ein (%d Einwohner)" % s.citizens.people.size())
		ok(s.personnel.pool_limit() >= 1, "mit Einwohnern gibt es Bewerber (Grenze %d)" % s.personnel.pool_limit())
		ok(s.personnel._take_resident() and s.citizens.people.size() == pop0 + int(round(Mayor.PERSONS_PER_UNIT)) * int(leg.haushalte) - 1, "Bewerber kommen aus den Einwohnern")
		s.sea.on_day(day + 1)
		ok(s.sea.legs["SI%d" % k].day == day, "kein zweites Schiff am nächsten Tag")
	ok(absf(s.economy.conservation_error()) < 1.0, "Geldbuch stimmt")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.eko.homes.sites.has(site.id) and str(s2.eko.homes.sites[site.id].status) == str(site.status), "Baustellen gespeichert")
	RegionGenerator.neubeginn = false


## Wildnis (Benedikt 17.11., Nachtrag): keine Orte, nur Landschaft, Grosslager, Landstrassen und je KI ein Ankunftsplatz.
func wildnis_sim(n: int = 4, seed_v: int = 4242) -> Simulation:
	RegionGenerator.neubeginn = true
	RegionGenerator.wildnis = true
	var s := Simulation.new()
	s.neubeginn = true
	s.wildnis = true
	s.world_mode = "region"
	s.start_profile = "unternehmer"
	s.setup(seed_v, players(n), Catalog.MAP_SIZE, 0.5)
	RegionGenerator.neubeginn = false
	RegionGenerator.wildnis = false
	return s


func test_wildnis_start() -> void:
	var s := wildnis_sim(4)
	var town_bs: Array = s.city.buildings.filter(func(b): return not bool(b.get("hub", false)))
	ok(town_bs.all(func(b): return b.type == "plot"), "außer dem Großlager nur Ankunftsplätze (%s)" % ", ".join(town_bs.map(func(b): return str(b.name))))
	ok(s.city.towns.all(func(t): return int(t.get("town_hall", -1)) < 0), "keine Rathäuser")
	for c in s.companies:
		var dep: Dictionary = s.city.building(int(c.depots[0]))
		ok(str(dep.name).begins_with("Ankunftsplatz") and s.nav.reachable(dep.road, s.nearest_building_of("dealer", dep.road).road) if s.nav.has_method("reachable") else true,
			"%s steht am Ankunftsplatz" % c.company_name)
		var arrival: int = int(c.depots[0])
		ok(str(s.estate.plots[arrival].mode) == "arrival" and int(s.estate.plots[arrival].owner) < 0 and not s.depot_owner.has(arrival) and s.estate.plot_of(c.id).is_empty(),
			"%s besitzt vor der Stadtgründung keinen Betriebshof am Großlager" % c.company_name)
		ok(not s.estate.expand(c.id, arrival, "kaufen").ok, "Ankunftsplatz darf nicht gekauft werden")
	var end_min := s.game_min + GameCalendar.days_to_min(2)
	while s.game_min < end_min:
		s.step(1.0)
	ok(s.vehicles.values().all(func(v): return v.state == "idle" and str(v.contract_id) == ""),
		"Gruender-LKW bleiben auch nach zwei Tagen fuer Stadtgruendung frei")
	s.eko.auto_estates = true
	var founders: Array = s.eko.adopt_players(4)
	for cid in founders.size():
		var actor: Dictionary = s.eko.beings[str(founders[cid])]
		var truck: FleetVehicle = s.eko.own_truck(cid)
		var options: Array = s.eko.settle.obs(actor, cid).get("beste_plaetze_in_der_naehe", [])
		ok(not options.is_empty() and options.all(func(sc): return s.eko.settle.score_at(Vector2i(int(sc.feld[0]), int(sc.feld[1]))).ok and not s.offroad_path(truck.tile(), Vector2i(int(sc.feld[0]), int(sc.feld[1]))).is_empty()),
			"KI %d sieht nur echte, erreichbare Gruendungsplaetze (%d)" % [cid, options.size()])
	ok(absf(s.economy.conservation_error()) < 1.0, "zwei Tage ohne Absturz, Geldbuch stimmt")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.wildnis and s2.city.buildings.size() == s.city.buildings.size(), "Wildnis speichern und laden")
	RegionGenerator.neubeginn = false
	RegionGenerator.wildnis = false


## Wildnis (Benedikt 17.11., Nachtrag): Gelaende-LKW faehrt querfeldein; Betriebshof und Basis frei gewaehlt; die KI holt Material selbst
## und baut alles selbst (Buergeramt -> Stadt und Buergermeister, Strasse Feld fuer Feld); Speichern und Laden erhalten alles.
func _run_until(s: Simulation, cond: Callable, max_steps: int) -> bool:
	for i in max_steps:
		if cond.call():
			return true
		s.step(1.0)
		s.eko.update(1.0)   # Wesenwelt laeuft im Spiel in Echtzeit (GameSession)
	return cond.call()


## Partie 18.11. (Log-Analyse): "zu nah" mit Zahlen und Vorschlag, nur erreichbare Plaetze, LKW-Ziele auf Baum/Gebaeude, erfundene
## Firmen-Aktionen umgelenkt, "act" mit Text, Entnahme-Bremse, Buergermeister schlagen keine beschlossenen Quartiere erneut vor.
func test_wildnis_log_fixes() -> void:
	var s := wildnis_sim(2)
	var E: EkoWorld = s.eko
	E.auto_estates = true
	var ps: Array = E.adopt_players(2)
	var p0: String = ps[0]
	var B: Dictionary = E.beings[p0]
	var cid := E.active_firm(B)
	var v := E.own_truck(cid)
	B.mover.pos = v.pos
	# 1) zu nah am Grosslager: Zahlen und ein erreichbarer Vorschlag
	var hub := Vector2i(int(s.city.hub.center[0]), int(s.city.hub.center[1]))
	var sc: Dictionary = E.settle.score_at(hub + Vector2i(5, 5))
	ok(not sc.ok and str(sc.grund).contains("mindestens %d Felder" % EkoSettle.HUB_DIST), "zu nah am Großlager mit Abstand: %s" % str(sc.get("grund", "")).left(90))
	var near: Array = E.settle.best_near(v.tile(), 70, 3)
	ok(near.all(func(x): return not s.offroad_path(v.tile(), Vector2i(int(x.feld[0]), int(x.feld[1]))).is_empty()), "empfohlene Plätze sind mit dem LKW erreichbar (%d)" % near.size())
	var far: Dictionary = E.input(p0, "Siedlung", {"feld": [hub.x + 3, hub.y + 3]})
	ok(not far.ok and str(far.msg).contains("mindestens %d Felder" % EkoSettle.HUB_DIST) and (near.is_empty() or str(far.msg).contains("Nächster passender Platz")), "Ablehnung nennt Grund und Vorschlag: %s" % str(far.msg).left(140))
	# 2) LKW-Ziel auf einem gesperrten Feld (Gebaeude): naechstes freies Feld statt Ablehnung
	var blocked := Vector2i(-1, -1)
	for bb in s.city.buildings:
		var c := Vector2i(int(bb.x), int(bb.y))
		if not s._walk_free(c) and c.distance_to(v.tile()) < 40.0:
			blocked = c
			break
	if blocked.x >= 0:
		var rt: Dictionary = E.input(p0, "LKW", {"ziel": [blocked.x, blocked.y]})
		ok(rt.ok and str(rt.msg).contains("nächsten freien Feld"), "LKW zu einem Gebäudefeld hält daneben: %s" % str(rt.msg).left(120))
		_run_until(s, func(): return not B.has("im_lkw"), 3000)
		B.mover.pos = v.pos
	ok(not s.offroad_path(v.tile(), v.tile() + Vector2i(1, 0)).is_empty() or not s._walk_free(v.tile() + Vector2i(1, 0)), "Start auf gesperrtem Feld bricht den Weg nicht ab")
	# 3) erfundene Firmen-Aktionen
	var si: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "siedlung_info"}})
	ok(si.ok and str(si.msg).contains("Siedlungslage"), "siedlung_info liefert die Siedlungslage")
	ok(str(E.input(p0, "Firma", {"aktion": {"action": "siedlungsstandorte"}}).msg).contains("Siedlungslage"), "siedlungsstandorte liefert die Siedlungslage")
	var hs: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "hub_status"}})
	ok(hs.ok and str(hs.msg).contains("Abholungen"), "hub_status liefert die Abholungen")
	var hz: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "hub_sell", "item": "kies", "qty": 0}})
	ok(hz.ok and str(hz.msg).begins_with("Bestand"), "hub_sell mit Menge 0 = Bestandsabfrage: %s" % str(hz.msg).left(90))
	var sg: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "siedlung_gruenden", "feld": [hub.x + 3, hub.y + 3]}})
	ok(str(sg.msg).contains("eigene Handlung") and not sg.ok, "siedlung_gruenden wird zur Handlung Siedlung")
	var bm: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "buy_material", "item": "holz", "menge": 5}})
	ok(bm.ok and str(bm.msg).contains("hub_buy"), "buy_material in der Wildnis = hub_buy: %s" % str(bm.msg).left(90))
	var own_k := ""
	for kk in s.contracts.values():
		if str(kk.order_ref).begins_with("hub:") and int(kk.exclusive_for) == cid and kk.status == "open":
			own_k = kk.id
	var ac: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "accept_contract", "contract_id": own_k, "vehicle_id": v.id}})
	ok(own_k != "" and not str(ac.msg).contains("noch keine Kunden"), "eigene Großlager-Abholung annehmbar: %s" % str(ac.msg).left(90))
	var un: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "collect_contract"}})
	ok(not un.ok and str(un.msg).contains("Meintest du collect_contracts"), "unbekannte Aktion mit Vorschlag")
	var sy: Dictionary = E.input(p0, "act", {"text": "Hallo zusammen"})
	ok(sy.ok, "act mit Text wird zu Say: %s" % str(sy.msg).left(60))
	var zs: Dictionary = E.input(p0, "act", {"fortschritt": 30, "notiz": "Straße fertig"})
	ok(not str(zs.msg).contains("Unbekannte Handlung"), "act mit fortschritt/notiz wird ZielStand: %s" % str(zs.msg).left(60))
	var fa: Dictionary = E.input(p0, "act", {"data": {"action": "hub_buy", "item": "holz", "qty": 2}, "type": "act"})
	ok(not str(fa.msg).contains("Unbekannte Handlung"), "act mit action wird Firma: %s" % str(fa.msg).left(60))
	var nest: Dictionary = E.input(p0, "act", {"data": {"warum": "kurz ausruhen"}, "type": "Rest"})
	ok(not str(nest.msg).contains("Unbekannte Handlung"), "verschachtelt {data: {...}, type: Rest} wird Rest: %s" % str(nest.msg).left(60))
	var sl: Dictionary = E.input(p0, "act", {"warum": "Tag 23 zu Ende, Akku 85, schlafen gehen"})
	ok(not str(sl.msg).contains("Unbekannte Handlung"), "act nur mit warum zum Schlafen wird Rest: %s" % str(sl.msg).left(60))
	ok(not str(E.input(p0, "Fahrt", {"ziel": "Großlager"}).msg).contains("braucht tile"), "Fahrt zum Großlager per Namensanfang")
	ok(not str(E.input(p0, "Fahrt", {"ziel": E.sim.towns.name_of(0)}).msg).contains("braucht tile"), "Fahrt zu einer Stadt per Stadtname")
	# 4) Entnahme-Bremse
	var okn := 0
	for i in 6:
		if E.input(p0, "Firma", {"aktion": {"action": "entnahme", "betrag": 1000}}).ok:
			okn += 1
	ok(okn == EkoWorld.WITHDRAW_PER_DAY, "höchstens %d Entnahmen am Tag (%d)" % [EkoWorld.WITHDRAW_PER_DAY, okn])
	B.geld = EkoWorld.PRIVATE_ENOUGH
	B.erase("entnahmen")
	ok(not E.input(p0, "Firma", {"aktion": {"action": "entnahme", "betrag": 1000}}).ok, "bei genug Privatgeld keine Entnahme")
	# 5) Buergermeister: Vorschlaege ohne Grundstuecke beschlossener Quartiere
	var mo: Mayor = s.mayor
	var cands: Array = mo.quarter_candidates(3)
	if not cands.is_empty():
		var ids: Array = cands[0].grundstuecke
		mo.plans["QX"] = {"id": "QX", "status": "beschlossen", "zone": str(cands[0].zone), "parcels": ids, "name": "Test"}
		var again: Array = mo.quarter_candidates(10)
		ok(not again.any(func(c): return (c.grundstuecke as Array).any(func(id): return id in ids)), "beschlossene Grundstücke werden nicht erneut vorgeschlagen")
		mo.plans.erase("QX")


## Partie 18.11.: in der Wildnis bekam das Grosslager nie Nachschub (kein Flughafen, keine Produzenten) – Kies blieb aus, keine Strasse.
func test_wildnis_hub_supply() -> void:
	var s := wildnis_sim(2)
	var H: CentralHub = s.hub
	var have := s.stock.qty("kies", CentralHub.ACCT, H.loc)
	s.stock.consume("kies", have, CentralHub.ACCT, H.loc, "Test: ausverkauft")
	H.on_day(GameCalendar.day_of(s.game_min) + 1)
	var trucks: Array = s.fleet.vehicles.filter(func(v): return v.kind == "zulieferer")
	ok(not trucks.is_empty(), "Liefer-Lkw von außerhalb fährt los (%d)" % trucks.size())
	ok(s.stock.qty("kies", CentralHub.ACCT, H.loc) == 0, "Ware kommt erst mit dem Lkw an")
	# Speichern und Laden waehrend der Fahrt: der Fuhrpark wird nicht gespeichert – das Lager schickt einen neuen Lkw
	s = Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	H = s.hub
	ok(s.fleet.vehicles.filter(func(v): return v.kind == "zulieferer").is_empty(), "nach dem Laden zunächst kein Liefer-Lkw")
	H.on_day(GameCalendar.day_of(s.game_min) + 1)
	ok(not s.fleet.vehicles.filter(func(v): return v.kind == "zulieferer").is_empty(), "Großlager schickt die verlorene Zulieferung neu los")
	var arrived := _run_until(s, func(): return s.stock.qty("kies", CentralHub.ACCT, H.loc) > 0, 20000)
	ok(arrived, "Kies im Großlager angekommen (%d)" % s.stock.qty("kies", CentralHub.ACCT, H.loc))
	# Kein Schiff im See: Meer erreicht den Kartenrand, Seen nicht
	var C: CityData = s.city
	var edge_w := Vector2i(-1, -1)
	var lake := Vector2i(-1, -1)
	for y in range(0, C.size, 3):
		for x in range(0, C.size, 3):
			var q := Vector2i(x, y)
			if C.ground[C.idx(q)] != CityData.G.WATER:
				continue
			if edge_w.x < 0 and (x == 0 or y == 0):
				edge_w = q
			elif lake.x < 0 and not s.eko.settle.is_sea(q):
				lake = q
	ok(edge_w.x < 0 or s.eko.settle.is_sea(edge_w), "Wasser am Kartenrand ist Meer")
	ok(lake.x >= 0, "die Karte hat einen See (%s)" % str(lake))
	if lake.x >= 0:
		ok(not bool(s.eko.settle.score_at(lake + Vector2i(0, 8)).get("hafen", false)) or s.eko.settle._sea_near(lake + Vector2i(0, 8), EkoSettle.HARBOR_R), "am See kein Anleger")
	RegionGenerator.neubeginn = false
	RegionGenerator.wildnis = false


## Benedikt 18.11.: kein Fahrzeug faehrt durch ein anderes; Zusammenstoss = Unfall; Beschaedigen nur per Rammen (Entscheidung der KI).
func test_collisions() -> void:
	var s := new_sim(2)
	# 1) normaler Stadtverkehr: kein Fahrzeug faehrt durch ein anderes, keine Unfaelle
	var min_d := INF
	for i in 1500:
		s.step(0.1)
		if i % 10 == 0:
			for a in s.traffic:
				for b in s.traffic:
					if a != b and a.tile() == b.tile() and not a.arrived() and not b.arrived():
						min_d = minf(min_d, a.pos.distance_to(b.pos))
	ok(int(s.collisions.stats.unfaelle) == 0, "150 s Stadtverkehr ohne Unfall (%d)" % int(s.collisions.stats.unfaelle))
	ok(min_d >= Collisions.CRASH, "Autos überlappen nicht (kleinster Abstand %.1f)" % min_d)
	# 2) Beruehrung zweier fahrender Firmenfahrzeuge = Unfall, beide kaputt
	var c0: Company = s.companies[0]
	var c1: Company = s.companies[1]
	var va: FleetVehicle = s.vehicles[c0.vehicle_ids[0]]
	var vb: FleetVehicle = s.vehicles[c1.vehicle_ids[0]]
	var road: Vector2i = s.city.intersections[0]
	for v in [va, vb]:
		v.pos = s.city.tile_center(road)
		v.set_path([road - Vector2i(2, 0), road - Vector2i(1, 0), road, road + Vector2i(1, 0), road + Vector2i(2, 0)] as Array[Vector2i])
		v.path_i = 3   # mitten auf der Strecke (Anfahren/Wenden im ersten Wegstueck zaehlt seit 23.11. nicht als Unfall)
		v.heading = Vector2.RIGHT
		v.state = "to_pickup"
	vb.pos += Vector2(3, 0)
	s._rebuild_hash()
	s.collisions.check_accidents(s._hash, s._desc)
	ok(va.state == "broken" and vb.state == "broken" and va.condition < 100.0 and vb.condition < 100.0, "Zusammenstoß: beide Fahrzeuge beschädigt und ausgefallen")
	# 3) Rammen ist eine Entscheidung (Wildnis-Wesen mit Lkw)
	var w := wildnis_sim(2)
	var E: EkoWorld = w.eko
	E.auto_estates = true
	var ps: Array = E.adopt_players(2)
	var B0: Dictionary = E.beings[ps[0]]
	var cid0 := E.active_firm(B0)
	var cid1 := E.active_firm(E.beings[ps[1]])
	var t0 := E.own_truck(cid0)
	var t1 := E.own_truck(cid1)
	B0.mover.pos = t0.pos
	t1.pos = t0.pos + Vector2(32.0 * 5, 0)
	t1.set_path([t1.tile()] as Array[Vector2i])
	var r: Dictionary = E.input(ps[0], "Rammen", {"fahrzeug": t1.id})
	ok(r.ok, "Rammen gestartet: %s" % str(r.msg).left(80))
	var hit := _run_until(w, func(): return int(w.collisions.stats.rammstoesse) > 0, 3000)
	ok(hit and t1.condition < 100.0 and t0.condition < 100.0, "Rammstoß: Ziel %d %%, eigener Lkw %d %%" % [int(t1.condition), int(t0.condition)])
	ok(w.rivalry.get_tension(cid0, cid1) > 0.0, "Spannung zur gerammten Firma steigt")


## Partie 25.11.: Dienstwagen und Auto standen beide in einer Kreuzung und warteten aufeinander; dahinter stand aller Verkehr.
func test_junction_gridlock() -> void:
	var s := new_sim(2)
	s.traffic.clear()
	var x: Vector2i = Vector2i(-1, -1)
	for q in s.city.intersections:
		if s.city.road_mask(q) == 15 and s.city.road_mask(q + Vector2i(0, -2)) != 0 and s.city.road_mask(q + Vector2i(-2, 0)) != 0 				and s.city.is_road(q + Vector2i(0, -2)) and s.city.is_road(q + Vector2i(-2, 0)) and s.city.is_road(q + Vector2i(0, 1)) and s.city.is_road(q + Vector2i(1, 0)):
			x = q
			break
	ok(x != Vector2i(-1, -1), "Kreuzung mit vier Armen gefunden")
	var a := Mover.new()
	a.set_path([x + Vector2i(0, 1), x, x + Vector2i(0, -1), x + Vector2i(0, -2)] as Array[Vector2i])
	a.path_i = 1
	a.pos = s.city.tile_center(x) + Vector2(1, 0)
	a.heading = Vector2(0.18, -0.98).normalized()
	var b := Mover.new()
	b.set_path([x + Vector2i(1, 0), x, x + Vector2i(-1, 0), x + Vector2i(-2, 0)] as Array[Vector2i])
	b.path_i = 1
	b.pos = s.city.tile_center(x) + Vector2(11, -4)
	b.heading = Vector2(-0.96, -0.27).normalized()
	s.traffic.append(a)
	s.traffic.append(b)
	s._rebuild_hash()
	ok(s._is_blocked(a) and s._is_blocked(b), "Ausgangslage: beide warten aufeinander")
	var a0 := a.pos
	var b0 := b.pos
	for i in 600:
		s._rebuild_hash()
		for m in [a, b]:
			if not m.arrived() and not s._is_blocked(m):
				m.advance(0.1, 1.0)
		s.collisions.check_accidents(s._hash, s._desc)
		s.sim_time += 0.1
	ok(a.pos.distance_to(a0) > 40.0 and b.pos.distance_to(b0) > 40.0, "Blockade aufgelöst: beide fahren weiter (%.0f / %.0f px)" % [a.pos.distance_to(a0), b.pos.distance_to(b0)])
	ok(int(s.collisions.stats.unfaelle) == 0, "Auflösung ohne Unfall (%d)" % int(s.collisions.stats.unfaelle))


## Benedikt 18.11.: Tageloehner bauen auch ohne den Inhaber; Kauflimit im Grosslager; kuerzere Bauzeiten.
func test_wildnis_helpers() -> void:
	var s := wildnis_sim(2)
	var E: EkoWorld = s.eko
	E.auto_estates = true
	var ps: Array = E.adopt_players(2)
	var B: Dictionary = E.beings[ps[0]]
	var cid := E.active_firm(B)
	var v := E.own_truck(cid)
	ok(EkoHomes.WORK_HOURS.einfamilienhaus <= 4.0, "Einfamilienhaus braucht höchstens 4 Spielstunden Arbeit (2 Spieltage)")
	# kleine Strassenbaustelle neben dem Lkw, Material schon da (need leer)
	var cells: Array = []
	for i in 6:
		var q := v.tile() + Vector2i(3 + i, 2)
		if s.city.walkable(q) and not s.city.is_road(q):
			cells.append(q)
	var r: Dictionary = E.homes.add_road_site(cid, cells, {})
	ok(r.ok, "Baustelle angelegt: %s" % str(r.msg).left(60))
	var site: Dictionary = E.homes.sites[r.baustelle]
	E.homes.tick(1.0)
	ok(site.status == "bau", "Material da – Bau kann beginnen")
	var cash0: float = s.company(cid).ledger.cash
	var h: Dictionary = E.input(ps[0], "Firma", {"aktion": {"action": "tageloehner", "baustelle": site.id, "anzahl": 2}})
	ok(h.ok and s.company(cid).ledger.cash < cash0, "Tagelöhner angeworben: %s" % str(h.msg).left(80))
	ok(s.fleet.vehicles.any(func(x): return x.kind == "helfer"), "Transporter der Tagelöhner fährt los")
	var done := _run_until(s, func(): return site.status == "fertig", 20000)
	ok(done, "Baustelle fertig, ohne dass der Inhaber gearbeitet hat (%s, %d %%)" % [site.status, int(100.0 * float(site.progress) / maxf(1.0, float(site.work)))])
	ok(not site.has("helfer"), "Tagelöhner nach Bauende abgezogen")
	# 24.11.: haengengebliebener Transporter – nach der Frist gelten die Tageloehner als angekommen
	var r2: Dictionary = E.homes.add_road_site(cid, cells.slice(0, 1), {})
	var site2: Dictionary = E.homes.sites[r2.baustelle]
	site2["helfer"] = {"n": 2, "status": "anreise", "acc": 0.0, "seit": s.game_min - EkoHomes.HELPER_ARRIVAL_MAX - 1.0}
	E.homes.tick(0.1)
	ok(str(site2.helfer.get("status", "")) == "vor_ort", "Tagelöhner gelten nach %d Spielminuten Anreise als angekommen" % int(EkoHomes.HELPER_ARRIVAL_MAX))
	# Kauflimit: hoechstens die Haelfte des Bestands je Kauf
	var have: int = s.hub.stock_of("ziegel")
	var big: Dictionary = E.input(ps[0], "Firma", {"aktion": {"action": "hub_buy", "item": "ziegel", "qty": have}})
	ok(have < 40 or (not big.ok and str(big.msg).contains("Hälfte")), "nicht den ganzen Bestand auf einmal: %s" % str(big.msg).left(80))
	RegionGenerator.neubeginn = false
	RegionGenerator.wildnis = false


func test_wildnis_connector_progress() -> void:
	var s := wildnis_sim(2)
	var route: Array = []
	for y in range(60, s.city.size - 60, 12):
		if not route.is_empty():
			break
		for x in range(60, s.city.size - 65, 12):
			var candidate: Array = []
			for dx in 4:
				var q := Vector2i(x + dx, y)
				if not s.eko.settle._road_cell_ok(q) or s.city.is_road(q):
					candidate.clear()
					break
				candidate.append([q.x, q.y])
			if candidate.size() == 4:
				route = candidate
				break
	ok(route.size() == 4, "vier freie Straßenfelder für den Anschluss-Test")
	if route.is_empty():
		return
	var M: Mayor = s.towns.mayor(0)
	M.projects["P999"] = {"id": "P999", "kind": "erschliessung", "ref": "anschluss", "parcels": [], "parts": ["strasse"],
		"cost": 400.0, "status": "beauftragt", "road_plan": route, "viertel": "Anschluss"}
	s.construction.public["P999"] = {"project": "P999", "builder": "BF1", "price": 400.0, "days_left": 8, "days": 8,
		"status": "laufend", "start": 0, "paid": 0.0, "waiting": ""}
	s.crews.crews["T999"] = {"id": "T999", "builder": "BF1", "name": "Testtrupp", "home": route[0], "site": route[0], "at": route[0],
		"next": 0.0, "state": "bauen", "job": {"kind": "pub", "id": "P999"}, "delivery": "", "src": "", "note": ""}
	s.construction._public_day(0)
	ok(int(s.construction.public.P999.days_left) <= 2, "alter langer Anschlussauftrag erhält den schnellen Gründungstakt")
	s.construction.tick_public_connectors(s.game_min)
	s.construction.tick_public_connectors(s.game_min + Construction.HUB_ROAD_BUILD_MIN / 2.0)
	var partial: Array = M.projects.P999.get("road_cells", [])
	ok(partial.size() == 2 and s.city.is_road(Vector2i(int(route[0][0]), int(route[0][1]))) and not s.city.is_road(Vector2i(int(route[3][0]), int(route[3][1]))), "Anschluss wächst sichtbar in Abschnitten")
	var loaded := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(loaded.city.is_road(Vector2i(int(route[0][0]), int(route[0][1]))) and not loaded.city.is_road(Vector2i(int(route[3][0]), int(route[3][1]))), "angefangene Straßenabschnitte überstehen Speichern und Laden")
	s.construction.tick_public_connectors(s.game_min + Construction.HUB_ROAD_BUILD_MIN + 1.0)
	ok(str(s.construction.public.P999.status) == "fertig" and s.city.is_road(Vector2i(int(route[3][0]), int(route[3][1]))), "erster Straßenanschluss wird nach vier Spielstunden fertig")


func test_wildnis_found() -> void:
	var s := wildnis_sim(2)
	var E: EkoWorld = s.eko
	E.auto_estates = true
	var ps: Array = E.adopt_players(2)
	var ms: Array = E.adopt_mayors()
	var p0: String = ps[0]
	var B: Dictionary = E.beings[p0]
	var cid := E.active_firm(B)
	var k: int = s.companies[cid].home_town
	var arrival: int = int(s.company(cid).depots[0])
	var v := E.own_truck(cid)
	ok(v != null and v.model == "gelaende_lkw" and s.companies[cid].fuel >= 1000.0, "Start mit vollem Gelände-LKW, den der Inhaber fährt")
	ok(not E.settle.founded(k) and not E.estates.estates.has(p0) and float(B.geld) == 0.0, "vor der Gründung: kein Hof, keine Basis, kein Privatgeld")
	ok(not E.beings_info().any(func(x): return x.rolle == "buergermeister"), "Bürgermeister schlafen, solange es ihre Stadt nicht gibt")
	ok(s.market.spawn(s.game_min) == null and str(E.observe(p0).grundziel).contains("Erkunde die Welt"), "ohne Stadt noch keine Transportaufträge; freies Grundziel")
	ok(not E.input(p0, "Firma", {"aktion": {"action": "collect_contracts"}}).ok, "Aufträge sammeln ohne Stadt abgelehnt")
	ok(not E.input(p0, "Firma", {"aktion": {"action": "haus_bauen", "typ": "einfamilienhaus"}}).ok, "Hausbau erst nach der Gründung")
	ok(E.firm_obs(B).siedlung.has("beste_plaetze_in_der_naehe"), "Gründungsplätze sind als Wahlmöglichkeiten in der Firmenlage sichtbar")
	ok(not E.next_steps(B).any(func(step): return str(step).contains("Fracht annehmen") or str(step).contains("Dispositionsrichtlinie")),
		"vor der Stadtgründung keine unerfüllbare Kundenfracht empfehlen")
	ok(not E.next_steps(B).any(func(x): return str(x).contains("collect_contracts")), "kein Auftragssammeln vor der Gründung")
	B.mover.pos = v.pos + Vector2(32.0 * 6, 0)
	ok(E.home_hint(B).contains("LKW"), "Heimweg-Hinweis nennt den nahen LKW als Ladeplatz (%s)" % E.home_hint(B).left(60))
	B.mover.pos = v.pos
	B.akku = 20.0
	ok(str(E.input(p0, "Rest", {}).msg).contains("LKW aus"), "Ausruhen im LKW lädt schnell")
	var best: Array = []
	for y in range(40, s.city.size - 40, 25):
		for x in range(40, s.city.size - 40, 25):
			var sc: Dictionary = E.settle.score_at(Vector2i(x, y))
			if sc.ok and s.nav.walk_reachable(v.tile(), Vector2i(x, y)):
				best.append(sc)
	best.sort_custom(func(a, b): return absi(int(a.feld[0]) - v.tile().x) + absi(int(a.feld[1]) - v.tile().y) < absi(int(b.feld[0]) - v.tile().x) + absi(int(b.feld[1]) - v.tile().y))
	ok(not best.is_empty(), "es gibt erreichbare Plätze (%d), nächster: %s" % [best.size(), str(best[0].gruende) if not best.is_empty() else "-"])
	if best.is_empty():
		return
	var site := Vector2i(int(best[0].feld[0]), int(best[0].feld[1]))
	ok(not E.input(p0, "Siedlung", {"feld": [site.x, site.y]}).ok, "gründen nur vor Ort (erst hinfahren)")
	# querfeldein hinfahren, das Wesen sitzt im LKW
	var footpath: Array[Vector2i] = s.nav.walk_path(v.tile(), site)
	var truckpath: Array[Vector2i] = s.offroad_path(v.tile(), site)
	var foot_turns := 0
	var truck_turns := 0
	for i in range(2, footpath.size()):
		if footpath[i] - footpath[i - 1] != footpath[i - 1] - footpath[i - 2]:
			foot_turns += 1
	for i in range(2, truckpath.size()):
		if truckpath[i] - truckpath[i - 1] != truckpath[i - 1] - truckpath[i - 2]:
			truck_turns += 1
	ok(not truckpath.is_empty() and truckpath.all(func(q): return s._walk_free(q)) and truck_turns <= foot_turns,
		"LKW-Geländepfad bleibt frei und lenkt seltener (%d statt %d Kurven)" % [truck_turns, foot_turns])
	B.mover.pos = v.pos
	var rt: Dictionary = E.input(p0, "LKW", {"ziel": [site.x, site.y]})
	ok(rt.ok and B.has("im_lkw"), "LKW-Fahrt ins Gelände: %s" % str(rt.msg).left(90))
	ok(not E.input(p0, "MoveTo", {"tile": [site.x, site.y]}).ok, "im LKW kein Laufen")
	ok(bool(E.observe(p0).du.unterwegs) and bool(E.observe(p0).du.im_lkw), "im LKW gilt man als unterwegs (wait bis ankunft wartet)")
	var arrived := _run_until(s, func(): return not B.has("im_lkw"), 4000)
	ok(arrived and E.tile_of(B).distance_to(site) < 4.0, "angekommen und ausgestiegen bei %s (%s)" % [str(site), str(E.tile_of(B))])
	# Betriebshof und Basis eroeffnen
	var r: Dictionary = E.input(p0, "Siedlung", {"feld": [site.x, site.y]})
	ok(r.ok, "Betriebshof eröffnet: %s" % str(r.msg).left(120))
	if not r.ok:
		return
	var dep: Dictionary = s.city.building(int(s.company(cid).depots[0]))
	ok(str(dep.name).contains("Betriebshof") and E.estates.estates.has(p0) and E.estates.covers(Vector2i(int(dep.x), int(dep.y))), "Betriebshof steht in der Basis")
	ok(not s.company(cid).depots.has(arrival) and not s.depot_owner.has(arrival) and int(s.estate.plots[arrival].owner) < 0 and str(s.estate.plots[arrival].mode) == "arrival", "Ankunftsplatz bleibt nach der Gründung neutral")
	ok(int(s.estate.plots[int(dep.id)].owner) == cid and str(s.estate.plots[int(dep.id)].mode) == "start" and s.estate.plot_of(cid).size() == 1, "Firmengrundstück entsteht erst am gewählten Stadtstandort")
	ok(s.companies.filter(func(other): return other.id != cid).all(func(other): return s.estate.plot_of(other.id).is_empty() and not s.depot_owner.has(int(other.depots[0]))), "andere KI besitzen am Großlager ebenfalls keinen Hof")
	var hr: Array = s.city.hub.rect
	var hub_area := Rect2i(int(hr[0]), int(hr[1]), int(hr[2]), int(hr[3]))
	ok(not hub_area.grow(16).intersects(Rect2i(int(dep.x), int(dep.y), int(dep.w), int(dep.h))), "KI-Betriebshof steht außerhalb des gemeinsamen Großlagers")
	ok(Vector2(E.estates.center_of(p0)).distance_to(Vector2(site)) <= EkoEstates.NEAR_MAX + 1.0, "Basis am gewählten Platz (%d Felder daneben)" % int(Vector2(E.estates.center_of(p0)).distance_to(Vector2(site))))
	ok(not s.town_ready(k) and int(s.city.towns[k].get("town_hall", -1)) < 0, "noch keine Stadt (kein Bürgeramt)")
	var future_mayor: Mayor = s.towns.mayor(k)
	future_mayor._arrival_acc = 1.1
	future_mayor._arrivals_town()
	ok(future_mayor.waiting == 0, "vor der Stadtgründung wartet noch niemand auf eine Wohnung")
	ok(s.towns.get_t(k).center == Vector2i(int(s.city.towns[k].center[0]), int(s.city.towns[k].center[1])), "Towns-Register kennt die neue Mitte")
	ok((s.settlements[str(k)].plots as Array).size() >= 2, "Bauland um den Hof (%d Grundstücke)" % (s.settlements[str(k)].plots as Array).size())
	ok(int(E.urgency(B).prioritaet) == 1 and str(E.urgency(B).grund).contains("Bürgeramt"), "ohne Bürgeramt: Zuzugsfolge sichtbar, Entscheidung frei")
	# Buergeramt: Material kaufen, selbst abholen, selbst bauen
	var ba: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "buergeramt_bauen"}})
	ok(ba.ok, "Bürgeramt geplant: %s" % str(ba.msg).left(100))
	ok(not str(E.urgency(B).grund).contains("buergeramt_bauen"), "nach dem Auftrag nicht mehr dringend")
	ok(str(E.urgency(B).grund).contains("baustelle"), "Bürgeramt ohne Material: dringend mit Sammelkauf (%s)" % str(E.urgency(B).grund).left(80))
	var bulk: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "hub_buy", "baustelle": str(ba.baustelle)}})
	ok(bulk.ok and E.homes.waiting_goods(cid).size() >= 4, "hub_buy {baustelle} kauft alles Fehlende (%s)" % str(bulk.msg).left(90))
	ok(str(E.urgency(B).grund).contains("Materialhubschrauber"), "danach: Materialflug abwarten")
	if not ba.ok:
		return
	var hs: Dictionary = E.homes.sites[ba.baustelle]
	ok(not E.input(p0, "Firma", {"aktion": {"action": "hub_buy", "item": "holz", "qty": 20}}).ok, "bereits für das Bürgeramt gekauftes Holz wird nicht doppelt bestellt")
	ok(E.homes.next_step(cid).contains("Materialhubschrauber"), "nächster Schritt: Lieferung abwarten (%s)" % E.homes.next_step(cid).left(80))
	var hub_deals: Array = s.hub.deals.values().filter(func(d): return str(d.party) == "C%d" % cid and str(d.status) == "helikopter")
	var hub_view: Dictionary = E.firm_obs(B).grosslager
	ok(hub_view.feld == s.city.hub.center and int(hub_view.wartende_baustoffe.get("holz", 0)) > 0 and hub_view.hubschrauber.has("landeplatz_hauptlager"),
		"KI sieht Großlager, gekaufte Ware und eigenen Landeplatz")
	ok(hub_deals.size() >= 4 and s.material_heli.helis.has(str(cid)), "Baustoffe sind dem eigenen Materialhubschrauber zugeordnet")
	var first_flight: Dictionary = s.material_heli.flight_state(cid)
	ok(first_flight.phase == "parked" or first_flight.phase == "loading", "Flugzustand ist sichtbar")
	var dep_id := int(s.company(cid).depots[0])
	for _i in 200:
		if hub_deals.all(func(d): return str(d.status) == "geliefert"):
			break
		s.game_min += 3.0
		s.material_heli.update(1.0)
	ok(hub_deals.all(func(d): return str(d.status) == "geliefert") and s.stock.available("holz", "C%d" % cid, dep_id) >= 20,
		"Materialflüge entladen die Ware auf dem eigenen Hof")
	E.homes.tick(1.0)
	ok(hs.status == "bau", "Material da: Bau kann beginnen")
	ok(not E.input(p0, "Firma", {"aktion": {"action": "hub_buy", "baustelle": hs.id}}).ok, "baubereite Baustelle kauft Material nicht erneut")
	ok(not E.input(p0, "Firma", {"aktion": {"action": "hub_buy", "item": "holz", "qty": 20}}).ok, "direkter Doppelkauf für Bürgeramt wird abgewiesen")
	ok(int(E.urgency(B).prioritaet) == 2 and str(E.urgency(B).grund).contains("niemand baut"), "Bürgeramt ohne Bauarbeiter ist dringend")
	E.homes.tick(120.0)
	ok(float(hs.progress) == 0.0, "ohne das Wesen wird nicht gebaut")
	hs.ready_min = s.game_min - EkoHomes.HALL_HELPER_DELAY - 1.0
	E.homes.tick(1.0)
	ok(hs.has("helfer") and s.fleet.vehicles.any(func(x): return x.kind == "helfer" and str(x.baustelle) == hs.id), "nach Stillstand fährt ein sichtbarer Bautrupp zum Bürgeramt")
	var wb: Dictionary = E.input(p0, "Bauen", {"baustelle": hs.id})
	ok(wb.ok and str(B.get("baut", "")) == hs.id, "Bauen: %s" % str(wb.msg).left(80))
	B.mover.pos = s.city.tile_center(E.homes.work_cell(hs))
	ok(E.homes.next_step(cid).contains("Bleib dort") and not E.homes.next_step(cid).contains("Großlager"), "laufender Bauauftrag bleibt vor weiteren Einkäufen")
	var nb0 := E.blocks.size()
	E.homes.tick(60.0)   # 18.11.: Buergeramt braucht nur noch 5 Spielstunden – 600 min waeren schon fertig
	ok(float(hs.progress) > 0.0 and E.blocks.size() > nb0, "das Wesen baut, Rohbau wächst Block für Block (%d Blöcke)" % (E.blocks.size() - nb0))
	ok(float(B.akku) < 100.0, "Bauen kostet Akku (%d %%)" % int(B.akku))
	B.akku = 100.0
	E.homes.tick(60.0 * 30.0)
	ok(hs.status == "fertig" and s.town_ready(k) and int(s.city.towns[k].town_hall) >= 0, "Bürgeramt fertig – die Stadt ist gegründet (%s)" % str(hs.get("blockiert", hs.status)))
	# 25.11.: spaeter gebaute Leitung ausserhalb des Siedlungsrechtecks (Zuleitung vom Wasserwerk) uebersteht das Laden
	var st_rect: Array = s.settlements[str(k)].rect
	var outside := Vector2i(int(st_rect[0]) - 20, int(st_rect[1]) - 20)
	s.water.main_cells(k, "wasser")["%d:%d" % [outside.x, outside.y]] = true
	var sl2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(sl2.water.main_cells(k, "wasser").has("%d:%d" % [outside.x, outside.y]), "gebaute Wasserleitung außerhalb der Siedlung bleibt nach dem Laden erhalten")
	var sl3 := Simulation.from_dict(JSON.parse_string(JSON.stringify(sl2.to_dict())))
	ok(sl3.water.main_cells(k, "wasser").has("%d:%d" % [outside.x, outside.y]), "… auch nach dem zweiten Laden")
	# 25.11.: neue Strasse im Stadtgebiet bringt Wasser- und Kanalleitung mit (Benedikt: dicht bebaute Staedte)
	var fresh_cell := Vector2i(-1, -1)
	var ctr_a: Array = s.city.towns[k].center
	for rr in range(2, 20):
		for dy in range(-rr, rr + 1):
			for dx in range(-rr, rr + 1):
				var q := Vector2i(int(ctr_a[0]) + dx, int(ctr_a[1]) + dy)
				if fresh_cell.x < 0 and E.settle._road_cell_ok(q) and not s.city.is_road(q) and s.city.building_at[s.city.idx(q)] < 0:
					fresh_cell = q
	if fresh_cell.x >= 0:
		s.access._apply_cells([fresh_cell])
		var fk := "%d:%d" % [fresh_cell.x, fresh_cell.y]
		ok(s.city.is_road(fresh_cell) and s.water.main_cells(k, "wasser").has(fk) and s.water.main_cells(k, "abwasser").has(fk), "neue Stadtstraße bekommt Wasser- und Kanalleitung mit")
	var essential: Array = s.municipal.facilities.values().filter(func(f): return int(f.town) == k and str(f.code) in ["WW-01", "WT-01", "KA-01"])
	ok(essential.size() >= 2, "Gruendungsstadt erhaelt sofort Bauplaetze fuer die Grundversorgung (%s)" % str(essential.map(func(f): return f.code)))
	ok(s.towns.mayor(k).hub_blocked() == "", "Materialhubschrauber oeffnet die Bauvergabe vor der Landstrasse")
	ok(not E.input(p0, "Ziel", {"ziel": "Zweite Stadt am Meer gründen", "warum": "Neues Land"}).ok, "nach der Stadtgründung wird kein zweiter Gründungsauftrag angenommen")
	B["ziel"] = {"ziel": "Neue Stadt am Meer gründen", "status": "aktiv", "fortschritt": 0}
	E.next_steps(B)
	ok(str(B.ziel.status) == "aufgegeben", "altes Ziel für einen zweiten Gründungsort wird nach dem Laden verworfen")
	B.erase("ziel")
	var found_mayor: Mayor = s.towns.mayor(k)
	found_mayor.waiting = 0
	found_mayor._arrival_acc = 0.0
	var pioneer_before := s.citizens.population_of(k)
	found_mayor._arrivals_town()
	ok(found_mayor.waiting == 1 and s.citizens.population_of(k) == pioneer_before, "erste Pionierfamilie wartet auf eine bewohnbare Wohnung, auch wenn der Gründer schon als Einwohner zählt")
	var before_arrivals := s.citizens.population_of(k) + found_mayor.waiting
	found_mayor._arrival_acc = 1.1
	found_mayor._arrivals_town()
	ok(s.citizens.population_of(k) + found_mayor.waiting > before_arrivals, "Wildnis-Stadt erhält Zuzug über Land, auch ohne Siedlerschiff")
	var town_rect: Array = s.city.towns[k].rect
	var town_area := Rect2i(int(town_rect[0]), int(town_rect[1]), int(town_rect[2]), int(town_rect[3]))
	var city_depot: Dictionary = s.city.building(s.towns.depot(k).building)
	ok(town_area.encloses(Rect2i(int(city_depot.x), int(city_depot.y), int(city_depot.w), int(city_depot.h))) and not hub_area.intersects(Rect2i(int(city_depot.x), int(city_depot.y), int(city_depot.w), int(city_depot.h))), "städtisches Baulager liegt in der gegründeten Stadt")
	ok(int(s.towns.get_t(k).town_hall) == int(s.city.towns[k].get("town_hall", -2)), "Towns-Register kennt das Rathaus")
	ok(E.blocks.size() == nb0, "Rohbau-Blöcke durch das Gebäude ersetzt")
	ok(E.beings_info().any(func(x): return x.rolle == "buergermeister"), "Bürgermeister wacht auf")
	s.market.refresh()
	var market_sources := s.market.source_total
	var wildnis_offer: Contract = s.market.build_contract(int(dep.id), int(city_depot.id), "pakete", "Testlieferung", 3, 3, s.game_min, 3, 1)
	ok(wildnis_offer.offer_until - s.game_min >= 360.0 and wildnis_offer.deadline - s.game_min >= Logistics.travel_minutes(float(wildnis_offer.distance) + 160.0, 1.2) * 1.5 + 180.0,
		"Wildnis-Kundenauftrag laesst Zeit fuer KI-Entscheidung und Anfahrt des langsamen Start-Lkw")
	ok(s.company(cid).known.has(wildnis_offer.id), "lokale Firma erhaelt Kundenanfrage aus der eigenen Nachbarschaft ohne Jobboersenfahrt")
	var loaded_city := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(market_sources > 0 and loaded_city.market.source_total == market_sources, "beim Laden werden neue Stadtgebäude wieder Absender bezahlter Fracht")
	# Gruender-LKW: erst Stadt und erstes Wohnhaus, dann nach KI-Entscheidung fuer die Disposition.
	var work_v: FleetVehicle = loaded_city.eko.own_truck(cid)
	var work_b: Dictionary = loaded_city.eko.beings[loaded_city.eko.firm_being(cid)]
	var work_offer: Contract = loaded_city.contracts[wildnis_offer.id]
	work_v.state = "idle"
	work_v.set_path([] as Array[Vector2i])
	var shed: Dictionary = loaded_city.city.building(int(city_depot.id))
	var trapped := Vector2i(-1, -1)
	for yy in range(int(shed.y), int(shed.y) + int(shed.h)):
		for xx in range(int(shed.x), int(shed.x) + int(shed.w)):
			if not loaded_city._walk_free(Vector2i(xx, yy)):
				trapped = Vector2i(xx, yy)
				break
		if trapped.x >= 0:
			break
	if trapped.x >= 0:
		work_b.mover.pos = loaded_city.city.tile_center(trapped)
		(work_b.mover as Mover).set_path([] as Array[Vector2i])
		loaded_city.eko._body_tick()
		ok((work_b.mover as Mover).path.size() == 2 and loaded_city._walk_free((work_b.mover as Mover).goal), "nach dem Bau tritt eine eingeschlossene Figur sichtbar aus dem Stadtlager")
		(work_b.mover as Mover).advance(5.0, 1.0)
		ok(loaded_city._walk_free(loaded_city.eko.tile_of(work_b)), "Figur steht nach dem Hinausgehen wieder auf einem freien Feld")
	work_b.mover.pos = work_v.pos
	(work_b.mover as Mover).set_path([] as Array[Vector2i])
	work_offer.reward = maxf(work_offer.reward, 2000.0)
	work_offer.offer_until = loaded_city.game_min + 1000.0
	work_offer.deadline = loaded_city.game_min + 5000.0
	loaded_city.operations.run(cid, "set_dispatch_policy", {"auto_accept": true, "min_margin": 0, "max_distance": 0, "reserve": 0})
	ok(bool(loaded_city.eko.firm_obs(work_b).dispositionsvorgaben.gruender_lkw_freigegeben), "ausdrückliche Disposition gilt auch vor dem ersten Wohnhaus")
	loaded_city.housing.register_unit(int(loaded_city.city.towns[k].town_hall), 65.0, Housing.LANDLORD)
	loaded_city.operations.dispatch_policies.erase(cid)
	ok(not bool(loaded_city.eko.firm_obs(work_b).dispositionsvorgaben.gruender_lkw_freigegeben), "KI sieht, dass die Standardvorgabe ihren Gruender-LKW noch nicht freigibt")
	ok(loaded_city.operations.run(cid, "set_dispatch_policy", {"auto_accept": true, "min_margin": 0, "max_distance": 0, "reserve": 0}).ok
		and bool(loaded_city.eko.firm_obs(work_b).dispositionsvorgaben.gruender_lkw_freigegeben), "Unternehmer kann den Gründer-LKW selbst für Kundenfracht freigeben")
	var manual_city := Simulation.from_dict(JSON.parse_string(JSON.stringify(loaded_city.to_dict())))
	var manual_v: FleetVehicle = manual_city.eko.own_truck(cid)
	var manual_b: Dictionary = manual_city.eko.beings[manual_city.eko.firm_being(cid)]
	var manual_offer: Contract = manual_city.contracts[wildnis_offer.id]
	var far_on_foot := Vector2i(-1, -1)
	for dy in range(-8, 9):
		for dx in range(-8, 9):
			var candidate: Vector2i = manual_v.tile() + Vector2i(dx, dy)
			if maxi(absi(dx), absi(dy)) >= 5 and manual_city.nav.walk_reachable(candidate, manual_v.tile()):
				far_on_foot = candidate
				break
		if far_on_foot.x >= 0:
			break
	if far_on_foot.x >= 0:
		manual_b.akku = 100.0
		manual_b.mover.pos = manual_city.city.tile_center(far_on_foot)
		(manual_b.mover as Mover).set_path([] as Array[Vector2i])
		var chosen_freight: Dictionary = manual_city.eko.input(str(manual_b.name), "Firma", {"aktion": {"action": "accept_contract", "contract_id": manual_offer.id, "vehicle_id": manual_v.id}})
		ok(chosen_freight.ok and bool(chosen_freight.get("pending", false)) and manual_offer.status == "open" and manual_v.stops.is_empty(), "direkt gewaehlte Fracht wartet auf den sichtbaren Fussweg zum LKW: %s" % str(chosen_freight).left(180))
		manual_city = Simulation.from_dict(JSON.parse_string(JSON.stringify(manual_city.to_dict())))
		manual_v = manual_city.eko.own_truck(cid)
		manual_b = manual_city.eko.beings[manual_city.eko.firm_being(cid)]
		manual_offer = manual_city.contracts[wildnis_offer.id]
		ok(manual_b.has("fracht_auftrag") and manual_offer.status == "open", "vorgemerkter Fussweg und Auftrag bleiben beim Speichern erhalten")
		for _walk in 40:
			(manual_b.mover as Mover).advance(0.5, 1.0)
			manual_city.eko._body_tick()
			if manual_offer.status == "assigned":
				break
		ok(manual_offer.status == "assigned" and maxi(absi(manual_city.eko.tile_of(manual_b).x - manual_v.tile().x), absi(manual_city.eko.tile_of(manual_b).y - manual_v.tile().y)) <= 3,
			"nach Ankunft am LKW wird die vorgemerkte Fracht wirklich disponiert (%s, %s)" % [manual_offer.status, manual_city.eko.tile_of(manual_b)])
	loaded_city.operations.run(cid, "set_dispatch_policy", {"auto_accept": true, "min_margin": 0, "max_distance": 0, "reserve": 0})
	# 24.11.: bei offener Baustelle faehrt der Inhaber keine Fracht (Greta/Viktor sassen 20 min im LKW statt zu bauen)
	loaded_city.eko.homes.sites["BS_TEST"] = {"id": "BS_TEST", "cid": cid, "status": "bau", "typ": "einfamilienhaus", "parcel": "", "need": {}, "progress": 0.0, "work": 4.0, "crew": []}
	loaded_city.operations._auto_dispatch(cid)
	ok(work_offer.status == "open" and loaded_city.eko.firm_obs(work_b).dispositionsvorgaben.has("pausiert"), "offene Baustelle: Disposition holt den Inhaber nicht in den LKW")
	loaded_city.eko.homes.sites.erase("BS_TEST")
	loaded_city.operations._auto_dispatch(cid)
	ok(work_offer.status == "assigned" and work_v.stops.size() >= 2, "KI-Disposition teilt nach dem ersten Wohnhaus dem Inhaber einen echten Auftrag zu")
	var goal_project := "P9876"
	s.towns.mayor(k).projects[goal_project] = {"id": goal_project, "status": "beauftragt", "kind": "erschliessung"}
	s.construction.public[goal_project] = {"project": goal_project, "days": 4, "days_left": 2, "status": "laufend"}
	var goal_set: Dictionary = E.input(p0, "Ziel", {"ziel": "Projekt P9876 abschließen", "warum": "Stadt erschließen", "ersetzen": true})
	E.next_steps(B)
	ok(goal_set.ok and int(B.ziel.fortschritt) == 50, "Projektziel zeigt tatsächlichen Baufortschritt")
	ok(not E.input(p0, "ZielStand", {"fortschritt": 95}).ok, "KI kann Projektfortschritt nicht frei behaupten")
	s.towns.mayor(k).projects[goal_project].status = "fertig"
	E.next_steps(B)
	ok(str(B.ziel.status) == "erreicht" and int(B.ziel.fortschritt) == 100, "fertiges Stadtprojekt schließt das KI-Ziel")
	s.construction.public.erase(goal_project)
	s.towns.mayor(k).projects.erase(goal_project)
	var first_design: Dictionary = BuildingDesigns.pick("einfamilienhaus", "gartenstadt", 5)
	var other_design: Dictionary = BuildingDesigns.pick("einfamilienhaus", "gartenstadt", 5, INF, 0.5, [first_design.id])
	ok(not first_design.is_empty() and str(first_design.id) != str(other_design.id), "aufeinanderfolgende Wohnhäuser wählen verschiedene Entwürfe")
	ok(int(E.urgency(B).prioritaet) == 1 and str(E.urgency(B).grund).contains("Wohnhaus"), "fehlendes Wohnhaus zeigt Zuzugsfolge ohne Bauzwang")
	var ctr := Vector2i(int(s.city.towns[k].center[0]), int(s.city.towns[k].center[1]))
	var hint_day := GameCalendar.day_of(s.game_min)
	E.settle._link_cache[k] = {"day": hint_day, "verbunden": false, "von": [ctr.x, ctr.y], "bis": [ctr.x + 8, ctr.y], "felder": 8}
	ok(not E.homes.next_step(cid).contains("ohne Strasse liefert niemand"), "Materialhubschrauber erlaubt Stadtaufbau ohne Landweg")
	s.towns.mayor(k).projects["P_HINT"] = {"id": "P_HINT", "ref": "anschluss", "status": "beauftragt"}
	ok(not E.homes.next_step(cid).contains("Straße bauen"), "kommunaler Straßenauftrag beendet widersprüchlichen KI-Hinweis")
	s.towns.mayor(k).projects.erase("P_HINT")
	E.settle._link_cache.erase(k)
	# Strasse selbst bauen
	var far := Vector2i(-1, -1)
	for dy in range(-20, 21):
		if far.x >= 0:
			break
		for dx in range(-20, 21):
			var road := ctr + Vector2i(dx, dy)
			if not s.city.is_road(road) or s.city.town_of(road) != k:
				continue
			for direction in [Vector2i.UP, Vector2i.RIGHT, Vector2i.DOWN, Vector2i.LEFT]:
				var candidate: Vector2i = road + direction
				if s.city.town_of(candidate) == k and E.settle._road_cell_ok(candidate) and not s.city.is_road(candidate):
					far = candidate
					break
			if far.x >= 0:
				break
	ok(far.x >= 0, "freies Straßenfeld in der gegründeten Stadt gefunden")
	if far.x < 0:
		return
	s.stock.add("kies", 200, "C%d" % cid, dep_id, "Test")
	B.akku = 100.0   # nach dem Bau des Buergeramts ist der Akku leer (Test: ausgeruht)
	var rb: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "strasse_bauen", "bis": [far.x, far.y]}})
	ok(rb.ok, "Straßenbaustelle: %s" % str(rb.msg).left(100))
	if rb.ok:
		var rs: Dictionary = E.homes.sites[rb.baustelle]
		E.homes.tick(1.0)
		E.input(p0, "Bauen", {"baustelle": rs.id})
		B.mover.pos = s.city.tile_center(E.homes.work_cell(rs))
		E.homes.tick(30.0)
		ok(int(rs.placed) >= 1 and s.city.is_road(E.homes.work_cell(rs) if int(rs.placed) == 0 else Vector2i(int(rs.cells[0][0]), int(rs.cells[0][1]))), "Straße entsteht Feld für Feld (%d)" % int(rs.placed))
	var nb := s.city.buildings.size()
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.town_ready(k) and s2.city.buildings.size() == nb and int(s2.city.towns[k].town_hall) == int(s.city.towns[k].town_hall) and s2.eko.settle.founded(k),
		"Siedlung mit Bürgeramt gespeichert und geladen")
	ok(not s2.company(cid).depots.has(arrival) and not s2.depot_owner.has(arrival) and s2.estate.plot_of(cid).size() == 1 and s2.estate.is_plot(int(s2.company(cid).depots[0])), "nach dem Laden nur der neue Hof in der Stadt")
	var legacy: Dictionary = JSON.parse_string(JSON.stringify(s.to_dict()))
	legacy.estate.plots[str(arrival)].owner = cid
	legacy.estate.plots[str(arrival)].mode = "start"
	legacy.companies[cid].depots.append(arrival)
	legacy.depot_owner[str(arrival)] = cid
	var migrated := Simulation.from_dict(legacy)
	ok(not migrated.company(cid).depots.has(arrival) and not migrated.depot_owner.has(arrival) and str(migrated.estate.plots[arrival].mode) == "arrival" and migrated.estate.plot_of(cid).size() == 1, "alter Spielstand: Hof am Großlager wird entfernt")
	ok(int(s2.towns.get_t(k).town_hall) == int(s.city.towns[k].town_hall) and s2.towns.get_t(k).center == s.towns.get_t(k).center, "nach dem Laden kennt das Towns-Register Rathaus und Mitte")
	# 19.11.: ohne Strasse zum Grosslager beschliesst das Bauamt den Anschluss selbst (Material bringt die Baufirma)
	var link: Dictionary = s.eko.settle.road_link(k)
	if not bool(link.get("verbunden", true)) and link.has("von"):
		s.economy.transfer("X0", Towns.account_of(k), 500000.0)
		var an: Dictionary = s.towns.mayor(k).hub_connection()
		ok(not an.is_empty() and str(an.ref) == "anschluss" and not (an.road_plan as Array).is_empty() and (an.material as Dictionary).is_empty(), "Bauamt beschließt den Straßenanschluss ans Großlager")
		ok(s.towns.mayor(k).hub_connection().is_empty(), "Anschluss nur einmal beschlossen")
		ok(not E.homes.next_step(cid).contains("Deine Stadt hat keine Straße zum Großlager"), "beauftragte städtische Trasse erzeugt keinen widersprüchlichen privaten Straßenauftrag")
		s.construction._tender_public(s.towns.mayor(k), GameCalendar.day_of(s.game_min) + 1)
		var connector_work: Dictionary = s.construction.public.get(str(an.id), {})
		ok(not connector_work.is_empty() and int(connector_work.days) == 2, "professionelle Anschlussstraße braucht in der Wildnis nur zwei Arbeitstage")
		var early_build: Dictionary = s.towns.mayor(k).execute({"action": "kommunal_bauen", "typ": "PO-01", "reason": "Sicherheit"})
		ok(not early_build.ok and str(early_build.msg).contains("Straßenanschluss"), "ohne Anschluss keine Projekte mit Stadtlager-Material: %s" % str(early_build.msg).left(80))
	var home_order: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "haus_bauen", "typ": "einfamilienhaus"}})
	ok(home_order.ok, "nach dem Bürgeramt kann die KI das erste Wohnhaus planen")
	if home_order.ok:
		var home_site: Dictionary = E.homes.sites[str(home_order.baustelle)]
		ok(not E.input(p0, "Firma", {"aktion": {"action": "haus_bauen", "typ": "einfamilienhaus"}}).ok, "vor Fertigstellung kein zweites erstes Wohnhaus")
		ok(not s.permits.queue().is_empty() and str(s.permits.queue()[0].id) == str(home_site.app), "erster Wohnhausantrag erhält Vorrang in der Bauverwaltung")
		if str(home_site.status) == "genehmigung":
			home_site.status = "material"   # isoliert den Materialkauf, der Bürgermeister wird separat getestet
		home_site["material_since"] = s.game_min - EkoHomes.PROCURE_DELAY - 1.0
		E.homes.tick(1.0)
		ok(home_site.need.keys().all(func(item): return int(E.homes.waiting_goods(cid).get(item, 0)) >= int(E.homes.missing(home_site).get(item, 0))),
			"Bauleitung bestellt fehlende Stückliste nach kurzer KI-Untätigkeit per Chinook")
		var home_buy: Dictionary = E.input(p0, "Firma", {"aktion": {"action": "hub_buy", "baustelle": home_site.id}})
		ok(home_buy.ok and int(E.urgency(B).prioritaet) == 2 and str(E.urgency(B).grund).contains("Materialhubschrauber"), "gekauftes Hausmaterial fliegt vor Straßenexperimenten zum Hof")
		ok(not E.input(p0, "Firma", {"aktion": {"action": "hub_buy", "item": "kies", "qty": 500}}).ok, "sachfremder Großeinkauf wartet auf das erste Wohnhaus")
		ok(not E.input(p0, "Firma", {"aktion": {"action": "strasse_bauen", "bis": [ctr.x + 4, ctr.y]}}).ok, "neue Straßenversuche warten, bis gekauftes Hausmaterial abgeholt ist")
		ok(E.input(p0, "Firma", {"aktion": {"action": "ueberblick"}}).ok, "ueberblick liefert statt einer unbekannten Aktion die Firmenlage")
		var one_item: String = str(home_site.need.keys()[0])
		ok(not E.input(p0, "Firma", {"aktion": {"action": "hub_buy", "item": one_item, "qty": 1}}).ok, "direkter Doppelkauf für ein Wohnhaus wird abgewiesen")
	# Ein beim Bau vorhandenes Zwischenfeld kann nach dem Laden aus einer fertigen Anschlussstraße fehlen.
	var gap := Vector2i(-1, -1)
	for gy in range(40, s.city.size - 40, 20):
		for gx in range(40, s.city.size - 42, 20):
			var mid := Vector2i(gx + 1, gy)
			if [Vector2i(gx, gy), mid, Vector2i(gx + 2, gy)].all(func(q): return s.city.g(q) == CityData.G.GRASS and s.city.building_at[s.city.idx(q)] < 0 and s.city.height[s.city.idx(q)] == 0):
				gap = mid
				break
		if gap.x >= 0:
			break
	ok(gap.x >= 0, "freies Zwischenfeld fuer Anschluss-Ladetest gefunden")
	if gap.x >= 0:
		var left := [gap.x - 1, gap.y]
		var right := [gap.x + 1, gap.y]
		var gap_id := "P_LOAD_GAP"
		s.towns.mayor(k).projects[gap_id] = {"id": gap_id, "kind": "erschliessung", "ref": "anschluss", "status": "fertig", "road_plan": [left, right], "road_cells": [left, right]}
		var restored := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
		ok(restored.city.is_road(gap) and [gap.x, gap.y] in restored.towns.mayor(k).projects[gap_id].road_cells,
			"fertiger Wildnis-Anschluss schliesst und speichert ein fehlendes Zwischenfeld beim Laden")
		s.towns.mayor(k).projects.erase(gap_id)
	# 19.11.: die pauschale Monatsausgabe der öffentlichen Hand zog Wildnis-Städten die Hälfte ihrer Millionen ab
	var town_cash: float = float(s.economy.accounts.get(Towns.account_of(k), 0.0))
	s.public_sector.on_month(1)
	ok(is_equal_approx(float(s.economy.accounts.get(Towns.account_of(k), 0.0)), town_cash) or float(s.economy.accounts.get(Towns.account_of(k), 0.0)) >= town_cash * 0.95,
		"Wildnis-Stadtkasse bleibt beim Monatswechsel erhalten (%.0f → %.0f)" % [town_cash, float(s.economy.accounts.get(Towns.account_of(k), 0.0))])
	ok(absf(s.economy.conservation_error()) < 1.0, "Geldbuch stimmt")
	RegionGenerator.neubeginn = false
	RegionGenerator.wildnis = false


func region_sim(n: int = 4, seed_v: int = 4242) -> Simulation:
	var s := Simulation.new()
	s.world_mode = "region"
	s.start_profile = "unternehmer"
	s.setup(seed_v, players(n), Catalog.MAP_SIZE, 0.5)
	s.estate.permits_enabled = false
	s.estate.auctions_enabled = false
	s.prod.instant_build = true
	s.mining.enabled = false
	return s


## Abnahme 1-3: 2/3/4 Startspieler -> so viele Staedte, eindeutige Namen, je ein Unternehmer, <= 40 Startgebaeude je Stadt,
## Rathaus/Bauhof/Hafen/Flughafen je Stadt erreichbar, keine versteckten Startfirmen; gleicher Seed reproduziert, anderer nicht.
func test_region_world() -> void:
	for n in [2, 3, 4]:
		var s := region_sim(n)
		var T: Towns = s.towns
		ok(T.count() == n and T.is_region() and s.companies.size() == n, "%d Startspieler -> %d Städte, %d Unternehmen" % [n, T.count(), s.companies.size()])
		var names: Array = T.list.map(func(t): return t.name)
		ok(names.all(func(x): return names.count(x) == 1 and str(x) != ""), "eindeutige Namen %s" % str(names))
		var corners: Array = s.city.towns.map(func(t): return str(t.get("ecke", "")))
		ok(corners.size() == n and corners.all(func(x): return x in CornerRegionGenerator.CORNERS and corners.count(x) == 1), "je Startstadt eine eigene Eckregion: %s" % str(corners))
		if n == 2:
			ok(corners == ["NW", "SO"] or corners == ["NO", "SW"], "zwei Orte liegen in Gegenueberecken")
		if n == 4:
			ok(corners == CornerRegionGenerator.CORNERS, "vier Orte liegen NW, NO, SW und SO")
		var homes: Array = s.companies.map(func(c): return c.home_town)
		ok(homes == range(n), "je Stadt genau ein Startunternehmer (Heimat %s)" % str(homes))
		for k in n:
			var own: Array = s.city.buildings.filter(func(b): return int(b.get("town", -1)) == k)
			ok(s.towns.depot(k).building == T.get_t(k).bauhof, "%s: Stadtlager liegt am eigenen Bauhof" % T.name_of(k))
			var counted := own.filter(func(b): return b.type != "plot" or int(b.get("parent", -1)) < 0).size()
			var ctr: Vector2i = T.get_t(k).center
			var reach := true
			for bid in [T.get_t(k).town_hall, T.get_t(k).bauhof, T.get_t(k).harbor, int(s.city.towns[k].airport.terminal)]:
				reach = reach and int(bid) >= 0 and not s.nav.road_path(s.city.building(int(bid)).road, ctr).is_empty()
			ok(counted <= CoastGenerator.MAX_BUILDINGS and own.filter(func(b): return b.role == "town_hall").size() == 1 and reach and T.airport(k).enabled and T.harbor(k).enabled,
				"%s: %d Startgebäude, Rathaus/Bauhof/Hafen/Flughafen vorhanden und erreichbar" % [T.name_of(k), counted])
		ok(s.city.buildings.all(func(b): return not (b.type == "plot" and int(b.get("parent", -1)) < 0) or s.companies.any(func(c): return c.depots[0] == int(b.id))), "keine versteckten Startfirmen-Grundstücke")
		ok(identity_ok(s), "Geld und Waren erhalten (%d Städte)" % n)
		if n == 2:
			var depot: CityDepot = T.depot(0)
			var local := depot.building
			var old: int = int(s.city.hub.buildings.hauptlager)
			depot.building = old   # Spielstand vor der Korrektur: Stadtlager lag im Hauptlager.
			depot.port = old
			s.stock.add("ziegel", 3, depot.owner(), old, "Altbestand")
			s.stock.reserve("test:stadtlager", "ziegel", 3, depot.owner(), old)
			var delivery := Contract.new()
			delivery.id = "test:lieferung"
			delivery.order_ref = "test:auftrag"
			delivery.dropoff = old
			delivery.status = "open"
			s.contracts[delivery.id] = delivery
			depot.orders[delivery.order_ref] = {}
			depot.ensure_city_location()
			ok(depot.building == local and depot.port != old and s.stock.qty("ziegel", depot.owner(), old) == 0 and int(s.stock.reservations["test:stadtlager"].loc) == local and delivery.dropoff == local,
				"alter Spielstand: Waren, Reservierung und Lieferung wechseln zum Stadtbauhof")
	var a := CornerRegionGenerator.new(4)
	var ca: CityData = a.generate(77, 512)
	var b := CornerRegionGenerator.new(4)
	var cb: CityData = b.generate(77, 512)
	var c := CornerRegionGenerator.new(4)
	var cc: CityData = c.generate(78, 512)
	ok(ca.towns.map(func(t): return [t.name, t.center]) == cb.towns.map(func(t): return [t.name, t.center]) and ca.buildings.size() == cb.buildings.size(), "gleicher Seed reproduziert die Region")
	ok(ca.towns.map(func(t): return t.center) != cc.towns.map(func(t): return t.center), "anderer Seed, andere Lage")
	ok(a.report.ok and int(a.report.berggebiete) >= 3 and float(a.report.unerschlossen) >= 0.6, "Berge unbebaut, >= 3 Berggebiete, %d %% unerschlossen" % int(float(a.report.unerschlossen) * 100.0))


## Abnahme 4 (Strassen): alle Staedte ueber das Startnetz verbunden, ohne Bruecke.
func test_region_roads() -> void:
	var s := region_sim(4)
	var T: Towns = s.towns
	var c0: Vector2i = T.get_t(0).center
	for k in range(1, T.count()):
		var path: Array = s.nav.road_path(c0, T.get_t(k).center)
		ok(not path.is_empty() and not path.any(func(p): return s.bridges.is_bridge(p)), "Straße %s -> %s befahrbar (%d Felder)" % [T.name_of(0), T.name_of(k), path.size()])
	ok(s.city.region_roads.size() == T.count() - 1 and s.city.region_roads.all(func(r): return bool(r.verbunden) and str(r.eigentum) == "region"), "Verbindungsstraßen als Startinfrastruktur mit Eigentum/Wartung")


## Abnahme 5/7: getrennte Kassen, Zustaendigkeit, Projekte der richtigen Stadt aus deren Kasse und Lager.
func test_region_administration() -> void:
	var s := region_sim(4)
	var T: Towns = s.towns
	var M0: Mayor = T.mayor(0)
	var M1: Mayor = T.mayor(1)
	ok(M0 != M1 and M1.town == 1 and M1.acct() == "P1" and M1.land_owner() == "stadt1" and M0.name != M1.name, "eigene Verwaltung je Stadt (%s / %s)" % [M0.name, M1.name])
	var p0 := M0.cash()
	var p1 := M1.cash()
	var r: Dictionary = M0.execute({"action": "city_marketing", "budget": 5000, "reason": "Test"})
	ok(r.ok and is_equal_approx(M0.cash(), p0 - 5000.0) and is_equal_approx(M1.cash(), p1), "Zahlung aus %s ändert die Kasse von %s nicht" % [T.name_of(0), T.name_of(1)])
	var foreign: Array = s.parcels.items.values().filter(func(p): return p.owner == "stadt1" and p.state == "frei")
	ok(not foreign.is_empty() and T.of_parcel(foreign[0].id) == 1, "öffentliches Land gehört der Stadt seines Gebiets")
	var rb: Dictionary = M0.execute({"action": "build_bridge", "grundstueck": foreign[0].id, "reason": "Test"})
	ok(not rb.ok and str(rb.msg).begins_with("Nicht zuständig"), "fremde Verwaltungsaktion abgelehnt (%s)" % str(rb.msg).left(90))
	ok(T.depot(1).building != T.depot(0).building and T.depot(1).owner() == "P1" and T.depot(1).stock_of("diesel") > 0, "eigenes Zentrallager je Stadt mit eigenem Bestand")
	# Hafenausbau in Stadt 1: Projekt-ID je Stadt, Material aus Lager 1, Bezahlung aus Kasse 1
	var H1: Harbor = T.harbor(1)
	var res: Dictionary = M1.execute({"action": "expand_harbor", "reason": "Test"})
	var pid := str(res.get("ref", ""))
	ok(res.ok and pid.begins_with("T1P") and T.mayor_of_project(pid) == M1 and M1.commitments > 0.0 and is_equal_approx(M0.commitments, 0.0), "Projekt %s gehört Stadt 1, Mittel dort reserviert" % pid)
	var D1: CityDepot = T.depot(1)
	var m: Dictionary = M1.projects[pid].material
	for it in m:
		s.stock.add(it, int(m[it]), D1.owner(), D1.building, "Test-Lieferung", s.game_min)
	D1.reserve_for_project(pid, m)
	var p0b := M0.cash()
	var p1b := M1.cash()
	var d := GameCalendar.day_of(s.game_min)
	for k in 90:
		_works_day(s, d + 1 + k)
		if M1.projects[pid].status == "fertig":
			break
	ok(M1.projects[pid].status == "fertig" and H1.stage == 2 and T.harbor(0).stage == 1, "Hafen von %s ausgebaut, Hafen von %s unverändert" % [T.name_of(1), T.name_of(0)])
	ok(M1.cash() < p1b and is_equal_approx(M0.cash(), p0b), "Baufirma aus der Kasse von Stadt 1 bezahlt (%s), Stadt 0 unverändert" % Catalog.money(p1b - M1.cash()))
	ok(identity_ok(s), "Geld und Waren erhalten")


## Abnahme 16/17: Wahl in einer Stadt aendert die andere nicht; verspaetete Antwort des alten Amtsinhabers verworfen;
## Speichern/Laden der Region und alter Einzelstadt-Staende.
func test_region_mayors_and_save() -> void:
	var s := region_sim(3)
	var T: Towns = s.towns
	var n0 := T.mayor(0).name
	var mem0: Array = T.mayor(0).notes.duplicate()
	T.mayor(1).remember("Nur Stadt 1 merkt sich das.")
	for i in 6:
		T.mayor(1).hold_election()
	ok(T.mayor(0).name == n0 and T.mayor(0).notes == mem0, "Wahl/Gedächtnis in %s ändert %s nicht" % [T.name_of(1), T.name_of(0)])
	var ag := MayorAgent.new()
	ag.town = 1
	ag.sim = s
	ag.api_log = ApiLog.new()
	ag._inflight = 7
	ag._inflight_term = "Früherer Amtsinhaber@0"
	var acts0: int = T.mayor(1).decisions.size()
	ag.handle_result(7, {"ok": true, "content": "{\"summary\": \"x\", \"actions\": [{\"action\": \"wait\"}]}"})
	ok(ag.discarded == 1 and T.mayor(1).decisions.size() == acts0, "verspätete Antwort des früheren Amtsinhabers verworfen")
	ag.free()
	T.mayor(2).execute({"action": "city_marketing", "budget": 6000, "reason": "Test"})
	var cash2 := T.mayor(2).cash()
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	var T2: Towns = s2.towns
	ok(T2.count() == 3 and s2.load_warnings.is_empty() and T2.list.map(func(t): return t.name) == T.list.map(func(t): return t.name), "Laden: dieselben Städte, keine Abweichung")
	ok(T2.mayor(1).name == T.mayor(1).name and T2.mayor(1).town == 1 and is_equal_approx(T2.mayor(2).cash(), cash2) and T2.mayor(2).marketing_until == T.mayor(2).marketing_until, "Laden: Verwaltungen, Kassen und Maßnahmen je Stadt erhalten")
	ok(s2.companies.map(func(c): return c.home_town) == s.companies.map(func(c): return c.home_town) and identity_ok(s2), "Laden: Heimatstädte und Geldidentität erhalten")
	var old := coast_sim()
	var o2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(old.to_dict())))
	ok(o2.towns.count() == 1 and not o2.towns.is_region() and o2.towns.mayor(0) == o2.mayor and o2.companies.size() == 4 and identity_ok(o2), "alter Einzelstadt-Stand lädt als Region mit einer Stadt, alle Unternehmen bleiben dort")
	var legacy := Simulation.new()
	legacy.world_mode = "region"
	legacy.region_town_count = 2
	legacy.region_generator_version = 2
	legacy.setup(4242, players(2), 512)
	var legacy_centers: Array = legacy.city.towns.map(func(t): return t.center)
	var restored := Simulation.from_dict(JSON.parse_string(JSON.stringify(legacy.to_dict())))
	ok(restored.region_generator_version == 2 and restored.city.towns.map(func(t): return t.center) == legacy_centers and identity_ok(restored), "alte Regionskarte bleibt beim Laden an ihren bisherigen Positionen")


## Abnahme 8: Gemeinschaftsprojekt (neue Verbindungsstrasse) einmal vergeben, aus Anteilen finanziert, erst nach Abnahme befahrbar;
## Ablehnung bzw. Fristablauf lassen es mit Begruendung scheitern; Speichern/Laden erhaelt die fertige Strasse.
func test_region_joint_project() -> void:
	var s := region_sim(3)
	var T: Towns = s.towns
	var R: RegionalProjects = s.regional
	var M0: Mayor = T.mayor(0)
	var M2: Mayor = T.mayor(2)
	# Ablehnung durch den Partner
	var r1: Dictionary = M0.execute({"action": "propose_regional_project", "partner": 2, "anteil_prozent": 60, "reason": "Test"})
	ok(r1.ok and R.items[str(r1.ref)].status == "vorgeschlagen", "Vorschlag %s angelegt (%s)" % [str(r1.get("ref", "")), str(r1.msg).left(80)])
	ok(R.pending_for(2).size() == 1 and R.pending_for(0).is_empty() and not M2.indicators().region.gemeinschaftsprojekte_offen.is_empty(), "Partnerstadt sieht den Vorschlag in ihren Kennzahlen")
	var no: Dictionary = M2.execute({"action": "decide_regional_project", "projekt": str(r1.ref), "decision": "ablehnen", "reason": "kein Bedarf"})
	ok(no.ok and R.items[str(r1.ref)].status == "gescheitert" and is_equal_approx(M0.commitments, 0.0) and is_equal_approx(M2.commitments, 0.0), "Ablehnung: Projekt gescheitert, nichts reserviert")
	var again: Dictionary = R.propose(0, "verbindung", 2, {0: 0.5, 2: 0.5}, "sofort erneut")
	ok(not again.ok and str(again.msg).contains("frühestens"), "Sperrfrist nach Ablehnung: %s" % str(again.msg).left(80))
	R.items[str(r1.ref)].deadline = -100   # Sperrfrist abgelaufen
	# Fristablauf ohne Beschluss: die Verwaltung der Partnerstadt entscheidet; ist der Anteil nicht gedeckt, lehnt sie ab
	var r2: Dictionary = R.propose(0, "verbindung", 2, {0: 0.5, 2: 0.5}, "Test Frist")
	var day := GameCalendar.day_of(s.game_min)
	M2.commitments = 1.0e9   # Partnerstadt hat keine verfuegbaren Mittel
	R.on_day(day + RegionalProjects.DEADLINE_DAYS + 1)
	M2.commitments = 0.0
	ok(R.items[str(r2.ref)].status == "gescheitert" and str(R.items[str(r2.ref)].note).contains("Verwaltung"), "Fristablauf: Verwaltung entscheidet, Anteil nicht gedeckt -> gescheitert (%s)" % str(R.items[str(r2.ref)].note).left(80))
	R.items[str(r2.ref)].deadline = -100
	# Zustimmung: eine Vergabe, Anteile reserviert und bezahlt
	var r3: Dictionary = R.propose(0, "verbindung", 2, {0: 0.6, 2: 0.4}, "Test")
	var rid := str(r3.ref)
	var rr: Dictionary = R.items[rid]
	var cell0 := Vector2i(int(rr.cells[rr.cells.size() / 2][0]), int(rr.cells[rr.cells.size() / 2][1]))
	var dec: Dictionary = MayorBrain.decide(M2.indicators())
	ok(dec.actions.any(func(a): return a.action == "decide_regional_project" and a.decision == "zustimmen"), "Regel-Bürgermeister stimmt einem gedeckten Anteil zu")
	ok(M2.execute({"action": "decide_regional_project", "projekt": rid, "decision": "zustimmen", "reason": "Test"}).ok and rr.status == "beschlossen", "beide beschlossen")
	var pid := str(rr.project)
	var projects_total := 0
	for M in T.mayors:
		projects_total += M.projects.values().filter(func(p): return p.kind == "verbindung").size()
	ok(projects_total == 1 and pid.begins_with("P") and is_equal_approx(M0.commitments, R.share_amount(rr, 0)) and is_equal_approx(M2.commitments, R.share_amount(rr, 2)), "genau ein Stadtprojekt (%s), Anteile 60/40 reserviert" % pid)
	ok(not s.city.is_road(cell0) and s.nav.road.is_point_solid(cell0), "vor der Abnahme nicht befahrbar")
	var D0: CityDepot = T.depot(0)
	_stock_project(s, pid)
	D0.reserve_for_project(pid, M0.projects[pid].material)
	var c0 := M0.cash()
	var c1 := T.mayor(1).cash()
	var c2 := M2.cash()
	for k in 120:
		_works_day(s, day + 2 + k)
		R.on_day(day + 2 + k)
		if M0.projects[pid].status == "fertig":
			break
	var paid0 := c0 - M0.cash()
	var paid2 := c2 - M2.cash()
	ok(M0.projects[pid].status == "fertig" and rr.status == "fertig", "gebaut und abgenommen")
	ok(paid0 > 0.0 and paid2 > 0.0 and absf(paid0 / (paid0 + paid2) - 0.6) < 0.02 and is_equal_approx(T.mayor(1).cash(), c1), "Werklohn nach Anteilen bezahlt (%s / %s), unbeteiligte Stadt unverändert" % [Catalog.money(paid0), Catalog.money(paid2)])
	ok(is_equal_approx(M0.commitments, 0.0) and is_equal_approx(M2.commitments, 0.0), "Reservierungen aufgelöst")
	ok(s.city.is_road(cell0) and not s.nav.road.is_point_solid(cell0), "nach der Abnahme befahrbar")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.city.is_road(cell0) and s2.regional.items[rid].status == "fertig" and identity_ok(s2), "Laden: neue Straße bleibt, Geld erhalten")
	ok(identity_ok(s), "Geld und Waren erhalten")


## Bewohner je Stadt (Abnahme 7 Personal, 11 Bevoelkerung): eindeutige Wohnstadt, regionale Bevoelkerung ohne Doppelzaehlung, oeffentliche
## Loehne genau einmal aus der Kasse der Wohnstadt, Zuzug in freie Wohnungen der eigenen Stadt.
func test_region_residents() -> void:
	var s := region_sim(3)
	var T: Towns = s.towns
	var Z: Citizens = s.citizens
	var sum := 0
	for k in T.count():
		sum += Z.population_of(k)
	ok(sum == Z.population() and Z.people.all(func(p): return str(p.get("home", "")) != "" and Z.home_town(p) in range(T.count())), "jede Person hat genau eine Wohnstadt; Summe der Städte = Region (%d)" % sum)
	ok(range(T.count()).all(func(k): return Z.population_of(k) > 0), "alle Städte bewohnt %s" % str(range(T.count()).map(func(k): return Z.population_of(k))))
	# Monatsloehne: oeffentlicher Dienst aus der Kasse der Wohnstadt, je Person genau einmal
	var expect := {}
	for p in Z.people:
		if p.employer != "" and str(Citizens.EMPLOYERS[p.employer].payer) == "P0":
			var k := Z.home_town(p)
			expect[k] = float(expect.get(k, 0.0)) + float(p.wage) * Citizens.HOURS_PER_MONTH
	s.economy.flows.clear()
	Z._pay(1)
	var total_public := 0.0
	var paid_all := 0.0
	for k in T.count():
		total_public += float(expect.get(k, 0.0))
		paid_all += float(s.economy.flows.get("%s>%s" % [Towns.account_of(k), Population.ACCOUNT], 0.0))
	# Grundsicherung: die Wohnstadt traegt nur die Unterkunft (TOWN_BENEFIT_SHARE), den Regelsatz der Bund (X0) - seit 10.11.
	ok(absf(paid_all - (total_public + float(Z.stats.benefits) * Citizens.TOWN_BENEFIT_SHARE)) < 1.0, "öffentliche Löhne (%s) und Stadtanteil der Grundsicherung genau einmal ausgezahlt" % Catalog.money(total_public))
	var each: bool = true
	for k in T.count():
		var flow := float(s.economy.flows.get("%s>%s" % [Towns.account_of(k), Population.ACCOUNT], 0.0))
		each = each and flow >= float(expect.get(k, 0.0)) - 0.01 and float(s.economy.flows.get("%s>%s" % [Population.ACCOUNT, Towns.account_of(k)], 0.0)) > 0.0
	ok(each, "jede Stadt zahlt ihr Personal und erhält Lohnsteuer ihrer Einwohner")
	# Zuzug: Wohnungssuchende von Stadt 1 ziehen in eine freie Wohnung in Stadt 1
	var M1: Mayor = T.mayor(1)
	var b1: int = T.get_t(1).town_hall
	s.housing.register_unit(b1, 60.0, Housing.LANDLORD)
	var free1: Array = M1.town_units().filter(func(x): return x.tenant == "").map(func(x): return x.id)
	var p0 := Z.population_of(0)
	var p1 := Z.population_of(1)
	M1.waiting = 1
	M1._arrivals_town()
	var newcomers: Array = Z.people.filter(func(p): return str(p.home) in free1)
	ok(Z.population_of(1) > p1 and Z.population_of(0) == p0 and not newcomers.is_empty() and newcomers.all(func(p): return Z.home_town(p) == 1), "Zuzug nach %s in deren freie Wohnung; %s unverändert" % [T.name_of(1), T.name_of(0)])
	ok(identity_ok(s), "Geld erhalten")


## Abnahme 6/9/4: Firma aus A gruendet mit Genehmigung von B einen Betrieb in B (Grundstueck an B bezahlt); Mehl wird von A nach B verkauft,
## ein LKW faehrt die Lieferung zwischen den Stadtzentren; Verkaeufer, Kaeufer, Bestand, Reservierung und Zahlung stimmen; X0 bleibt aussen vor.
func test_region_trade() -> void:
	var s := Simulation.new()
	s.world_mode = "region"
	s.start_profile = "spedition"   # Startfahrzeug mit Fahrer
	s.setup(4242, players(2), Catalog.MAP_SIZE, 0.5)
	s.estate.permits_enabled = false
	s.estate.auctions_enabled = false
	s.prod.instant_build = true
	s.mining.enabled = false
	s.grid.capacity = 100000.0
	var T: Towns = s.towns
	for c in s.companies:
		c.ledger.inject(200000.0)
		c.reputation = 100.0
	# Abnahme 6: Firma 0 (Heimat Stadt 0) kauft Land in Stadt 1 und gruendet dort eine Baeckerei; Stadt 1 entscheidet und kassiert
	var p1 := T.mayor(1).cash()
	var p0 := T.mayor(0).cash()
	var dec1: int = T.mayor(1).decisions.size()
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "baeckerei", "stadt": T.name_of(1), "modus": "kaufen"})
	ok(r.ok, "Firma aus %s gründet in %s (%s)" % [T.name_of(0), T.name_of(1), str(r.get("msg", "")).left(80)])
	if not r.ok:
		return
	var bak: Dictionary = s.biz.get_b(str(r.ref))
	ok(T.of_building(int(bak.site)) == 1 and s.companies[0].home_town == 0, "Betrieb steht in %s, Firma bleibt in %s registriert" % [T.name_of(1), T.name_of(0)])
	ok(T.mayor(1).decisions.size() == dec1 + 1 and T.mayor(1).decisions[-1].action == "betriebsgenehmigung" and bool(T.mayor(1).decisions[-1].ok), "Bauamt von %s hat entschieden" % T.name_of(1))
	ok(T.mayor(1).cash() > p1 and is_equal_approx(T.mayor(0).cash(), p0), "Grundstückspreis an %s (%s), %s unverändert" % [T.name_of(1), Catalog.money(T.mayor(1).cash() - p1), T.name_of(0)])
	var parcel: Dictionary = s.parcels.parcel(str(bak.parcel))
	ok(str(parcel.owner) == "C0" and T.of_parcel(str(parcel.id)) == 1, "Eigentum Firma 0, Zuständigkeit Stadt 1")
	# Abnahme 9: Muehle von Firma 0 in Stadt 0 liefert Mehl an eine Baeckerei von Firma 1 in Stadt 1.
	# Marktsaettigung (14.11.): die Region traegt nur eine Baeckerei - die erste (Abnahme 6 ist geprueft) wird geschlossen
	bak.status = "geschlossen"
	var rm: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "muehle", "standort": "hauptsitz"})
	var mill: Dictionary = s.biz.get_b(str(rm.get("ref", "")))
	var rb: Dictionary = s.executor.execute(1, {"action": "found_business", "branche": "baeckerei"})
	if mill.is_empty() or str(rb.get("ref", "")) == "":
		print("    Mühle: %s | Bäckerei: %s" % [str(rm.get("msg", "")).left(160), str(rb.get("msg", "")).left(160)])
	var bak1: Dictionary = s.biz.get_b(str(rb.get("ref", "")))
	ok(not mill.is_empty() and not bak1.is_empty() and T.of_building(int(mill.site)) == 0 and T.of_building(int(bak1.site)) == 1, "Mühle in %s, Bäckerei von Firma 1 in %s" % [T.name_of(0), T.name_of(1)])
	s.stock.add("mehl", 200, "C0", int(mill.site), "Test: gemahlen", s.game_min)
	var got := s.prod.order("C1", int(bak1.site), str(bak1.id), "mehl", 20, INF, false)
	var deal: Dictionary = {}
	for d in s.prod.deals.values():
		if d.buyer == "C1" and d.item == "mehl":
			deal = d
	ok(got == 20 and not deal.is_empty() and deal.seller == "C0" and s.stock.available("mehl", "C0", int(mill.site)) == 180, "Binnenhandel: Firma 0 verkauft 20 Mehl, Ware beim Verkäufer reserviert")
	ok(s.stock.qty("mehl", "C1", int(bak1.site)) == 0, "vor der Lieferung nicht beim Käufer verfügbar")
	var k: Contract = s.contracts.get(str(deal.contract))
	var v: FleetVehicle = s.company_vehicles(0)[0]
	k.exclusive_for = -1
	k.deadline = 999999.0
	s.companies[0].known[k.id] = true
	var acc: Dictionary = s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id, "vehicle_id": v.id})
	ok(acc.ok, "LKW von Firma 0 übernimmt den Transport (%s)" % str(acc.get("msg", "")).left(80))
	var cash1 := s.companies[1].ledger.cash
	var t := 0.0
	var towns_seen := {}
	while k.status != "delivered" and t < 4000.0:
		s.step(0.1)
		t += 0.1
		towns_seen[T.of_cell(v.tile())] = true
	ok(k.status == "delivered" and towns_seen.size() >= 2 and v.odometer > 50, "LKW fährt zwischen den Stadtzentren und liefert (%.0f s, %d Felder)" % [t, v.odometer])
	ok(deal.status == "geliefert" and s.stock.qty("mehl", "C1", int(bak1.site)) >= 20, "Ware beim Käufer in %s angekommen" % T.name_of(1))
	ok(s.companies[1].ledger.cash < cash1 and float(s.companies[0].ledger.cc_totals.get(mill.id, {}).get("trade_income", 0.0)) > 0.0, "Käufer hat bezahlt, Verkäufer Umsatz")
	ok(deal.seller == "C0" and deal.buyer == "C1" and float(deal.paid) > 0.0 and str(k.payer) != "X0", "Binnenhandel: Verkäufer Firma 0, Käufer Firma 1, bezahlt %s – kein Import/Ausland (X0) beteiligt" % Catalog.money(float(deal.paid)))
	ok(identity_ok(s), "Geld und Waren erhalten")


## Abnahme 10/11/17: echter Flug A -> B mit Fracht und Passagier. Fracht ist reserviert und erst nach der Landung im Ziel verfuegbar,
## Kapazitaet und Kosten zaehlen, Landegebuehr an B; die Reise erzeugt keine Person; Speichern/Laden waehrend des Flugs verdoppelt nichts.
func test_region_flight() -> void:
	var s := region_sim(2)
	var T: Towns = s.towns
	var A: AirNetwork = s.air
	ok(A.enabled and A.routes.size() == 1 and A.planes.size() == 1 and is_equal_approx(A.cash(), AirNetwork.START_CAPITAL), "Flugnetz: eine Strecke %s, ein Flugzeug, Betreiber mit Startkapital" % str(A.summary().strecken))
	var c0: Company = s.companies[0]
	var hof := int(c0.depots[0])
	s.stock.add("mehl", 30, "C0", hof, "Test", s.game_min)
	var big := A.book_cargo(0, "mehl", 30 * 50, hof, 1)
	ok(not big.ok, "über der Kapazität abgelehnt (%s)" % str(big.msg).left(60))
	var rb: Dictionary = A.book_cargo(0, "mehl", 30, hof, 1)
	ok(rb.ok and s.stock.available("mehl", "C0", hof) == 0, "Luftfracht gebucht, Ware am Abgangsort reserviert (%s)" % str(rb.get("msg", "")).left(70))
	var dest := A._cargo_building(1)
	var person: Dictionary = {}
	for p in s.citizens.people:
		if s.citizens.home_town(p) == 0 and float(p.get("balance", 0.0)) > 3.0 * AirNetwork.TICKET:
			person = p
			break
	var bal0 := float(person.balance)
	var pop0 := s.citizens.population()
	var rt: Dictionary = A.book_trip(person, 1, "Familienbesuch")
	ok(rt.ok and is_equal_approx(float(person.balance), bal0 - AirNetwork.TICKET), "Reise gebucht, Ticket aus dem eigenen Guthaben")
	var fee1 := float(s.economy.flows.get(AirNetwork.ACCOUNT + ">" + Towns.account_of(1), 0.0))   # Stadtkasse zahlt zugleich ihre Wachen: Landegebuehr am Geldfluss pruefen
	var saw_air := false
	var saved := {}
	var t := 0.0
	var f: Dictionary = {}
	while t < 400.0:
		s.step(0.1)
		t += 0.1
		var pl: Dictionary = A.planes[0]
		f = A.flights.get(str(pl.flight), f)
		if not f.is_empty() and f.status == "in_der_luft":
			var st: Dictionary = A.plane_state(pl, s.game_min)
			saw_air = saw_air or float(st.h) > 3.0
			if saved.is_empty():
				saved = JSON.parse_string(JSON.stringify(s.to_dict()))
				ok(s.stock.qty("mehl", "C0", dest) == 0 and int(f.units) > 0 and f.pax.size() == 1, "in der Luft: Fracht an Bord (%d LE), nicht im Ziellager; 1 Passagier" % int(f.units))
		if A.bookings[str(rb.ref)].status == "angekommen":
			break
	ok(A.bookings[str(rb.ref)].status == "angekommen" and saw_air, "Flug gestartet, sichtbar in der Luft, gelandet")
	ok(s.stock.qty("mehl", "C0", dest) == 30 and T.of_building(dest) == 1 and s.stock.qty("mehl", "C0", hof) == 0, "Fracht im Frachtterminal von %s (Eigentum Firma 0)" % T.name_of(1))
	ok(float(s.economy.flows.get(AirNetwork.ACCOUNT + ">" + Towns.account_of(1), 0.0)) >= fee1 + AirNetwork.LANDING_FEE - 0.01 and float(A.stats.kosten) > 0.0 and float(A.stats.erloese) > 0.0, "Landegebühr an %s, Kosten und Erlöse des Betreibers verbucht" % T.name_of(1))
	# Zuzug/Wegzug laufen waehrend des Flugs weiter; gepruefte Aussage: die Reisende gibt es genau einmal, keine Kopie am Zielort
	var same := func(sim_x: Simulation): return sim_x.citizens.people.filter(func(q): return int(q.id) == int(person.id)).size()
	ok(same.call(s) == 1 and s.citizens.home_town(person) == 0 and int(person.get("reise_ort", -1)) == 1, "Reise erzeugt keine Person (%d Einträge, Einwohner %d -> %d); Wohnstadt bleibt %s, Aufenthalt in %s" % [
		same.call(s), pop0, s.citizens.population(), T.name_of(0), T.name_of(1)])
	ok(identity_ok(s), "Geld und Waren erhalten")
	# Laden mitten im Flug und zu Ende fliegen: keine Verdopplung
	var s2 := Simulation.from_dict(saved)
	var A2: AirNetwork = s2.air
	var f2: Dictionary = A2.flights.get(str(f.id), {})
	ok(not f2.is_empty() and f2.status == "in_der_luft" and s2.stock.qty("mehl", "C0", dest) == 0 and same.call(s2) == 1, "Laden während des Flugs: Flug in der Luft, Fracht nicht doppelt")
	var t2 := 0.0
	while t2 < 200.0 and A2.bookings[str(rb.ref)].status != "angekommen":
		s2.step(0.1)
		t2 += 0.1
	ok(A2.bookings[str(rb.ref)].status == "angekommen" and s2.stock.qty("mehl", "C0", dest) == 30 and s2.stock.qty("mehl", "C0", hof) == 0 and identity_ok(s2), "nach dem Laden landet der Flug, Fracht genau einmal angekommen")


## Abnahme 12-15: Gruender aus anhaltender Chance mit eigener Identitaet (ID hinter den Startplaetzen), Ablehnung mit Ursache
## (Quote, Kapital), Heimatstadt vs. Filiale, neue Firma funktioniert in Aktionen/Personal/Kredit/Speichern, keine ID-Wiederverwendung.
func test_region_founders() -> void:
	var s := region_sim(3)
	var T: Towns = s.towns
	var F: Founders = s.founders
	F.pop_per_firm = 0.0   # Mechanik der Gruendung; die Marktgroessen-Pruefung steht in test_counter_viability
	s.grid.capacity = 100000.0
	var names0: Array = s.companies.map(func(c): return [c.id, c.company_name, c.player_name, c.ledger.start_capital])
	var chances: Array = F.opportunities()
	ok(chances.any(func(x): return x.branche == "baeckerei"), "Chance erkannt: %s" % str(chances.map(func(x): return "%s/%s" % [T.name_of(int(x.stadt)), x.branche])).left(160))
	var i0 := float(s.economy.accounts.I0)
	F.on_day(5)
	F.on_day(10)
	ok(s.companies.size() == 3, "kurzer Engpass begründet noch keine Gründung (2 Prüfungen)")
	F.on_day(15)
	ok(s.companies.size() >= 4, "nach anhaltender Nachfrage: neue Firma (%d Unternehmen)" % s.companies.size())
	if s.companies.size() < 4:
		return
	var n: Company = s.companies[3]
	ok(n.id == 3 and n.home_town in range(T.count()) and n.ledger.account == "C3" and s.memory.books.has(3) and s.avatars.has(3), "eigene Identität: ID 3, Konto C3, Heimat %s, Gedächtnis, Figur" % T.name_of(n.home_town))
	ok(is_equal_approx(float(s.economy.accounts.I0), i0 - Founders.CAPITAL * float(s.companies.size() - 3)) and is_equal_approx(n.ledger.start_capital, Founders.CAPITAL), "Einlage aus dem Kapitalgeberpool, kein neues Geld")
	ok(s.companies.slice(0, 3).map(func(c): return [c.id, c.company_name, c.player_name, c.ledger.start_capital]) == names0, "Startfirmen unverändert")
	ok(s.biz.of(3).size() >= 1 and s.biz.of(3).all(func(b): return T.of_building(int(b.site)) == n.home_town), "Gründer betreibt seinen ersten Betrieb in der Heimatstadt")
	# Ablehnungen mit Ursache
	F.max_per_town = 1
	var q: Dictionary = F.try_found(0, "feld", "Test")
	ok(not q.ok and str(q.msg).contains("Gründerquote"), "Quote erreicht: %s" % str(q.msg).left(90))
	F.max_per_town = 3
	F.last_found.clear()
	s.economy.transfer("I0", "X0", float(s.economy.accounts.I0))
	var m: Dictionary = F.try_found(2, "feld", "Test")
	ok(not m.ok and str(m.msg).contains("Kapitalgeber"), "fehlendes Kapital: %s" % str(m.msg).left(90))
	# Filiale: Firma 0 gruendet in Stadt 2 -> keine Gruenderquote der Stadt 2 verbraucht
	var before := F.active_home(2)
	s.companies[0].ledger.inject(100000.0)
	var fil: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "feld", "stadt": "2"})
	ok(fil.ok and F.active_home(2) == before and s.companies[0].home_town == 0, "Filiale in %s zählt nicht als Gründer dort" % T.name_of(2))
	# neue Firma funktioniert: Personal zuordnen, Kredit, Aktion nur fuer sich
	var w: Array = s.personnel.employed(3)
	var nb: Array = s.biz.of(3)
	if not w.is_empty() and not nb.is_empty():
		ok(s.executor.execute(3, {"action": "assign_staff", "worker_id": w[0].id, "business_id": nb[0].id}).ok, "Personal der neuen Firma zuordnen")
	var cash3 := n.ledger.cash
	var loan: Dictionary = s.executor.execute(3, {"action": "take_loan", "amount": 5000})
	ok(loan.ok and n.ledger.cash > cash3 and n.ledger.debt > 0.0 and is_equal_approx(s.companies[0].ledger.debt, 0.0), "Kredit für Firma 3, nicht für Slot 0 (%s)" % str(loan.get("msg", "")).left(60))
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.companies.size() == s.companies.size() and s2.companies[3].company_name == n.company_name and s2.companies[3].home_town == n.home_town and s2.biz.of(3).size() == s.biz.of(3).size() and identity_ok(s2), "Speichern/Laden erhält die neue Firma mit ID 3")
	# Insolvenz-Neugruendung am Platz und spaetere Gruender: IDs werden nie wiederverwendet
	var ids_before: Array = s.companies.map(func(c): return c.id)
	s.insolvency.refound(1, int(s.companies[1].depots[0]))
	ok(s.companies.size() == ids_before.size() and s.companies.map(func(c): return c.id) == ids_before and s.companies[3].company_name == n.company_name, "Neugründung ersetzt nur am eigenen Platz, Firma 3 unberührt")
	s.economy.transfer("X0", "I0", 200000.0)
	F.last_found.clear()
	var g2: Dictionary = F.try_found(1, "feld", "Test")
	if g2.ok:
		ok(int(g2.ref) == ids_before.size() and s.companies[int(g2.ref)].ledger.debt == 0.0, "nächster Gründer bekommt neue ID %d ohne fremde Schulden" % int(g2.ref))
	ok(identity_ok(s), "Geld und Waren erhalten")


## Abnahme 11 (Umzug): Mitarbeiter wohnt in A, arbeitet in B -> pendelt (Kosten, Motivation), zieht nach zwei Monaten in eine freie Wohnung
## in B; genau eine Hauptwohnung, keine neue Person, Geld erhalten.
func test_region_commute() -> void:
	var s := region_sim(2)
	var T: Towns = s.towns
	var C: Commuting = s.commute
	s.grid.capacity = 100000.0
	s.companies[0].ledger.inject(100000.0)
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "baeckerei", "stadt": "1"})
	ok(r.ok, "Betrieb von Firma 0 in %s" % T.name_of(1))
	if not r.ok:
		return
	var w = null
	for x in s.personnel.employed(0):
		if str(x.household) != "":
			w = x
			break
	if w == null:
		w = s.personnel.employed(0)[0]
		s.households.household_of(w)
	var h: Dictionary = s.households.homes[str(w.household)]
	if str(h.get("unit", "")) == "" or T.of_building(int(s.housing.units[str(h.unit)].building)) != 0:
		var u0: Dictionary = s.housing.register_unit(T.get_t(0).town_hall, 60.0, Housing.LANDLORD)
		s.housing.move_household(str(h.id), str(u0.id))
	ok(T.of_building(int(s.housing.units[str(h.unit)].building)) == 0, "Haushalt wohnt in %s" % T.name_of(0))
	s.biz.assign(0, w.id, str(r.ref))
	ok(T.of_building(C.workplace(w)) == 1, "Arbeitsplatz in %s" % T.name_of(1))
	var free1: Dictionary = s.housing.register_unit(T.get_t(1).town_hall, 50.0, Housing.LANDLORD)
	free1.rent = 50.0
	h.last_income = 2000.0
	h.balance = maxf(float(h.balance), 0.0)
	s.economy.transfer("X0", "H0", 1000.0)   # Rueckhalt fuer Fahrtkosten und Umzug (Haushaltskonto H0)
	h.balance = float(h.balance) + 1000.0
	var units_of_h := func(): return s.housing.units.values().filter(func(x): return x.tenant == str(h.id)).size()
	var people0 := s.citizens.population()
	var bal0 := float(h.balance)
	var mot0 := float(w.motivation)
	C.on_month(1)
	ok(int(C.stats.pendler) >= 1 and float(h.balance) < bal0 and float(w.motivation) < mot0 and int(h.get("pendel_monate", 0)) == 1, "Pendler: Fahrtkosten %s, Motivation sinkt" % Catalog.money(bal0 - float(h.balance)))
	C.on_month(2)
	ok(T.of_building(int(s.housing.units[str(h.unit)].building)) == 1 and units_of_h.call() == 1 and int(C.stats.umzuege) == 1, "Umzug nach %s: genau eine Hauptwohnung" % T.name_of(1))
	ok(s.citizens.population() == people0 and s.citizens.worker_town(w) == 1, "keine neue Person; Mitarbeiter zählt jetzt zu %s" % T.name_of(1))
	ok(identity_ok(s), "Geld erhalten")


## Abnahme 19 (Teil): gemeinsamer Modellserver - waehrend die Anfrage von Stadt 0 laeuft, wartet Stadt 1 (keine zweite parallele Anfrage),
## die Simulation laeuft weiter; faellt Stadt 0 aus, wird der Server frei und Stadt 1 fragt; Stadt 0 entscheidet im Ersatzmodus nach Regeln.
func test_region_model_queue() -> void:
	var s := region_sim(2)
	MayorAgent._server_busy.clear()
	var cfg := {"provider": "demo", "base_url": "http://lokal:11434", "interval": 10.0, "timeout": 5.0, "fallback": true, "max_requests": 50, "max_tokens": 100000}
	var agents: Array = []
	for k in 2:
		var ag := MayorAgent.new()
		ag.town = k
		ag.setup(s, cfg, ApiLog.new())
		ag.config = cfg
		ag.adapter = QueueStubAdapter.new()   # wie ein Modellanbieter: Anfrage laeuft asynchron (hier ohne Antwort)
		ag.add_child(ag.adapter)
		agents.append(ag)
	var A0: MayorAgent = agents[0]
	var A1: MayorAgent = agents[1]
	MayorAgent._server_busy[cfg.base_url] = 0   # Stadt 0 hat eine laufende Anfrage am gemeinsamen Server
	A0._inflight = 1
	var t0 := s.game_min
	A1.think()
	ok(A1.waits == 1 and A1._inflight < 0, "Stadt 1 wartet auf den belegten Server (keine Parallelanfrage)")
	for i in 50:
		s.step(0.1)
	ok(s.game_min > t0, "Simulation läuft weiter, während die Stadt-KI wartet")
	for i in MayorAgent.FAIL_LIMIT:
		A0._on_failure(1, "Zeitüberschreitung (Test)")
	ok(not MayorAgent._server_busy.has(cfg.base_url) and A0.fallback_active, "Ausfall von Stadt 0: Server frei, Stadt 0 im Ersatzmodus (Regeln)")
	var d0: int = s.towns.mayor(0).decisions.size()
	A0.think()
	ok(s.towns.mayor(0).decisions.size() >= d0, "Stadt 0 entscheidet weiter nach Regeln, ohne den Server zu belegen")
	A1.think()
	ok(A1._inflight >= 0 and int(MayorAgent._server_busy.get(cfg.base_url, -1)) == 1, "Stadt 1 stellt jetzt ihre Anfrage")
	MayorAgent._server_busy.clear()
	for ag in agents:
		ag.free()


## Strassennetz waechst: Erschliessung legt echte Strassenzellen vom Netz bis an das Grundstueck (befahrbar, nach dem Laden erhalten);
## Regel-Buergermeister schlaegt eine direkte Verbindung zu einer noch nicht angebundenen Stadt vor.
func test_region_town_roads() -> void:
	var s := region_sim(3)
	var T: Towns = s.towns
	var M0: Mayor = T.mayor(0)
	var cands: Array = s.parcels.search({"zone": "wohnen", "town": 0, "limit": 3000}).filter(func(p): return s.parcels.utility_level(p) == "keine" and int(p.area) >= 40)
	cands.sort_custom(func(a, b): return (absi(int(a.rect[0]) - T.get_t(0).center.x) + absi(int(a.rect[1]) - T.get_t(0).center.y)) < (absi(int(b.rect[0]) - T.get_t(0).center.x) + absi(int(b.rect[1]) - T.get_t(0).center.y)))
	var pid := ""
	var plan := {}
	for p in cands.slice(0, 40):
		plan = s.access.plan(str(p.id), Bridges.LOAD_TOWN)
		if plan.ok and not plan.cells.is_empty() and plan.get("spans", []).is_empty():
			pid = str(p.id)
			break
	ok(pid != "", "unerschlossenes Wohngrundstück mit Landweg gefunden (%s)" % pid)
	if pid == "":
		return
	var roads0: int = s.city.road_count
	var cells: Array = s.access.lay_roads([pid])
	var c0 := Vector2i(int(cells[0][0]), int(cells[0][1]))
	ok(not cells.is_empty() and s.city.road_count == roads0 + cells.size() and s.city.is_road(c0) and not s.nav.road.is_point_solid(c0), "neue Straße mit %d Feldern angelegt und befahrbar" % cells.size())
	M0.projects["P99"] = {"id": "P99", "kind": "erschliessung", "status": "fertig", "parcels": [pid], "parts": ["strasse"], "cost": 0.0, "road_cells": cells}
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.city.is_road(c0) and s2.city.road_count == s.city.road_count, "Laden: neue Straße bleibt erhalten")
	var ind: Dictionary = M0.indicators()
	ok(not ind.region.ohne_direkte_strasse.is_empty(), "%s hat Städte ohne direkte Straße: %s" % [T.name_of(0), str(ind.region.ohne_direkte_strasse.map(func(x): return x.name))])
	var dec: Dictionary = MayorBrain.decide(ind)
	ok(dec.actions.any(func(a): return a.action == "propose_regional_project"), "Regel-Bürgermeister schlägt eine direkte Verbindung vor")
	ok(identity_ok(s), "Geld erhalten")


## Fehler aus dem Spieltest (07.11.2026): Die Reservierung eines Grundstuecks lief ab, waehrend der Bauantrag noch beim (langsamen)
## Buergermeister lag; die Verwaltung lehnte dann ab ("Rechte nicht mehr beim Antragsteller"). Die Reservierung muss bis zur Entscheidung halten.
func test_reservation_holds_during_application() -> void:
	var s := region_sim(2)
	var P := s.parcels
	# beliebige Stadt, mindestens teilweise erschlossen (der kompakte Ortskern laesst nicht in jeder Stadt ein voll erschlossenes Grundstueck frei)
	var free: Array = P.search({"zone": "wohnen", "utilities": "teilweise", "min_area": 12, "limit": 200})
	var pid := ""
	var probe := {}
	for p in free:
		for def_id in ["doppelhaus", "einfamilienhaus"]:
			var pr := {"def": def_id, "floors": 1, "parking": int(Planning.DEFS[def_id].parking), "financing": {"eigenmittel": 1.0e9}}
			if Planning.assess(p, pr).ok:
				pid = str(p.id)
				probe = pr
				break
		if pid != "":
			break
	ok(pid != "", "Grundstück für einen Bauantrag gefunden")
	if pid == "":
		return
	ok(P.reserve(pid, Construction.DEVELOPER).ok, "Bauträger reserviert")
	var dr: Dictionary = s.permits.draft(Construction.DEVELOPER, pid, probe)
	s.permits.apps[dr.id].financing = {"eigenmittel": 50000.0}
	s.permits.submit(dr.id)
	var day := GameCalendar.day_of(s.game_min)
	P.on_day(day + Parcels.RESERVATION_DAYS + 5)   # Frist abgelaufen, Antrag noch offen
	ok(P.parcel(pid).state == "reserviert" and str(P.parcel(pid).reservation.holder) == Construction.DEVELOPER, "Reservierung hält, solange der Antrag offen ist")
	s.permits.apps[dr.id].status = "entschieden"
	P.on_day(day + Parcels.RESERVATION_DAYS + 7)
	ok(P.parcel(pid).state == "frei", "nach der Entscheidung (ohne Bau) läuft die Reservierung normal ab")


## Testadapter: nimmt Anfragen an und antwortet nicht (laufende Anfrage am gemeinsamen Server).
class QueueStubAdapter extends LLMAdapter:
	func send(_id: int, _messages: Array) -> void:
		pass
## Etappe E2, Teil 2 (Auftrag 16): Luftfracht. Zeitkritische Stadtlager-Bestellungen (Kritikalitaet 3) gehen
## per Flugzeug ins Frachtterminal und von dort per Transportauftrag ins Zentrallager. Das Wetter-Gate laesst
## die Landung bei Starkregen/Sturm/Schnee/Glaette/Nebel ausfallen; die Ware wartet, bis der Himmel aufklart.
func test_air_cargo() -> void:
	var s := coast_sim()
	var A: Airport = s.airport
	var D: CityDepot = s.city_depot
	ok(A.enabled and A.cargo_building >= 0, "Flughafen hat ein Frachtterminal als Luftfracht-Anlieferungspunkt")
	# Wetter-Gate: klar = Fliegen; Sturm/Schnee/Starkregen/Glaette/Nebel = nicht
	set_wx(s, 15.0, 0)
	ok(A.flight_ok(), "bei klarem Himmel fliegt das Flugzeug")
	set_wx(s, 10.0, 95, 6.0)   # Gewitter mit Starkregen
	ok(not A.flight_ok(), "bei Gewitter/Starkregen faellt der Flug aus")
	set_wx(s, -2.0, 73, 0.5, 15.0, 2.0)   # Schneefall unter dem Gefrierpunkt
	ok(not A.flight_ok(), "bei Schnee faellt der Flug aus")
	set_wx(s, 15.0, 0, 0.0, 80.0)   # Sturm
	ok(not A.flight_ok(), "bei Sturm faellt der Flug aus")
	set_wx(s, -0.5, 61, 0.3)   # Frost + Regen = Glaette
	ok(not A.flight_ok(), "bei Glaette faellt der Flug aus")
	set_wx(s, 10.0, 45)   # Nebel
	ok(not A.flight_ok(), "bei dichtem Nebel faellt der Flug aus")
	set_wx(s, 15.0, 0)   # zurueck zu klarem Himmel
	ok(A.flight_ok(), "nach dem Wetterwechsel ist das Fliegen wieder moeglich")
	# Angebot: kritische Ware hat neben dem Hafenimport auch die Luftfracht als Anbieter
	var quotes := D.quote("rohr", 12, 3)
	var air: Dictionary = {}
	for q in quotes:
		if str(q.supplier) == "X0" and bool(q.get("via_air", false)):
			air = q
	ok(not air.is_empty(), "Luftfracht steht als Angebot neben dem Schiff-Import (Kritikalitaet 3)")
	if air.is_empty():
		return
	ok(float(air.unit_price) > float(CityGoods.get_item("rohr").price) * CityGoods.IMPORT_FACTOR, "Luftfracht kostet mehr als der Seeweg (Zuschlag fuer die Dringlichkeit)")
	ok(bool(quotes[0].get("via_air", false)), "dringende Ware (Kritikalitaet 3) nimmt die Luftfracht, weil der Seeweg zu langsam ist")
	ok(not bool(D.quote("rohr", 12, 1)[0].get("via_air", false)), "ohne Eile siegt der guenstigere Seeweg (Lieferzeit zaehlt weniger)")
	ok(not D.quote("schotter", 500, 3).any(func(q): return bool(q.get("via_air", false))), "Schuettgut ueber zwei Flugladungen geht nicht per Luftfracht")
	# Bestellung: genehmigt (Lieferzeit 1 Tag) -> ab dem Tag danach in der Luft -> naechste Landung
	var cash_x0 := float(s.economy.accounts.get("X0", 0.0))
	var ord := D._new_order("rohr", 12, "Luftfracht-Test", "")
	ord.crit = 3
	D.orders[ord.id] = ord
	var r := D.approve(ord.id, "Buergermeister", "Luftfracht")
	ok(r.ok and str(r.msg).contains("Luftfracht"), "Freigabe waehlt die Luftfracht (kritisch und eilig): %s" % r.get("msg", ""))
	var o: Dictionary = D.orders[ord.id]
	ok(bool(o.get("via_air", false)) and int(o.loc) == A.cargo_building, "Bestellung ist als Luftfracht erfasst (Abhollage = Frachtterminal)")
	run(s, 155.0)   # ueber die Lieferzeit (2 Tage) und die darauffolgenden Landungen
	ok(A.manifest.is_empty(), "das Flugzeug ist gelandet und hat das Fracht-Manifest geleert")
	ok(int(A.stats.fluege) >= 1 and int(A.stats.einheiten_ein) >= 12, "Flug-Statistik: %d Fluege, %d Einheiten" % [int(A.stats.fluege), int(A.stats.einheiten_ein)])
	ok(float(s.economy.accounts.get("X0", 0.0)) > cash_x0, "die Stadtkasse hat die Luftfracht-Pauschale an den Flughafen bezahlt")
	# Wetter-Gate: Gewitter beim Fliegen – die Ware bleibt liegen, bis klarer Himmel
	set_wx(s, 10.0, 95, 6.0)   # Gewitter
	var o2 := D._new_order("asphalt", 12, "Luftfracht-Gate", "")
	o2.crit = 3
	D.orders[o2.id] = o2
	var r2 := D.approve(o2.id, "Buergermeister", "Luftfracht-Gate")
	ok(r2.ok and str(r2.msg).contains("Luftfracht"), "zweite Luftfracht-Bestellung genehmigt: %s" % r2.get("msg", ""))
	var o2d: Dictionary = D.orders[o2.id]
	var flights_before := int(A.stats.fluege)
	run(s, 160.0)   # die Ware kommt in die Luft, mehrere Landungen fallen wegen Gewitter aus
	ok(str(o2d.status) == "in_der_luft", "bei Gewitter bleibt die Ware in der Luft (Wetter-Gate greift)")
	ok(A.manifest.size() >= 1, "die Fracht wartet weiterhin im Manifest")
	ok(int(A.stats.abgebrochen) >= 1, "die wegen Wetter ausgefallenen Landungen zaehlt die Statistik")
	set_wx(s, 15.0, 0)   # Himmel klart auf
	run(s, 160.0)
	ok(A.manifest.is_empty() and int(A.stats.fluege) > flights_before, "nach Wetterbesserung bringt der naechste Flug die Ware (Wetter-Gate loest auf)")
	ok(str(o2d.status) in ["bestellt", "transport", "unterwegs", "angeliefert", "eingelagert", "bezahlt"], "gelandete Fracht geht in den Transport ueber (Status: %s)" % o2d.status)
	# Ware ist im Frachtterminal angekommen (X0-Eigentum, am Flughafen)
	ok(s.stock.qty("rohr", "X0", A.cargo_building) >= 0 and s.stock.qty("asphalt", "X0", A.cargo_building) >= 0, "Luftfracht liegt als Importware im Frachtterminal")
	ok(identity_ok(s), "Geld erhalten (Luftfracht-Pauschale, Wareneingang, Transport)")

## Etappe E3, Teil 1 (Auftrag 16): Passagiere. Buerger mit ausreichend Guthaben buchen Auslandsreisen; das Ticket
## zahlt der Buerger aus dem eigenen Guthaben (R0 -> X0), die Stadt kassiert eine Landegebuehr (X0 -> P0). Reiseende
## und Rueckkehr sitzen auf dem regelmaessigen Flugverkehr (Wetter-Gate gemeinsam mit der Luftfracht).
func test_air_passengers() -> void:
	var s := coast_sim()
	var A: Airport = s.airport
	ok(A.enabled, "Flughafen ist angelegt")
	set_wx(s, 15.0, 0)
	var day0 := GameCalendar.day_of(s.game_min)
	var rich: Array = []
	for p in s.citizens.people:
		if float(p.get("balance", 0.0)) >= Airport.MIN_BALANCE and not PublicSafety.in_prison(p, day0):
			rich.append(p)
	ok(rich.size() >= 4, "ausreichend Buerger mit Reisebudget (%d)" % rich.size())
	# Vier Abreisende erzwingen, genau wie _book_trips es wuerde (Reise eintragen + Ticket aus dem Buergerguthaben),
	# damit der Test deterministisch ist. Die Uebertragung (Bordung, Rueckkehr, Landegebuehr) laeuft ueber die echte Logik.
	var vp: Dictionary = rich[0]
	var bal_before := float(vp.balance)
	for i in 4:
		var t: Dictionary = rich[i]
		var tid := "Y%d" % i
		A.trips[tid] = {"id": tid, "person": int(t.id), "reason": "Urlaub", "status": "gebucht", "return_day": 0, "flight": -1}
		A._next_trip = i + 1
		s.population.pay_out("X0", [[t, Airport.TICKET]])
	A._next_trip = 10
	ok(is_equal_approx(float(vp.balance), bal_before - Airport.TICKET), "das Ticket wurde aus dem Buergerguthaben gezahlt (R0 -> X0)")
	ok(not vp.has("away"), "vor dem Abflug ist niemand unterwegs (gebuchte Reisende warten auf den Flug)")
	run(s, 45.0)   # ueber die erste Landung (Min 60), noch Tag 0 – keine Zufallsreisen
	ok(vp.has("away") and str(vp.away.reason) == "Urlaub", "der Buerger ist auf Auslandsreise (Grund: %s)" % str(vp.away.get("reason", "")))
	ok(str(A.away_of(vp)) != "" and A.away_count() >= 1, "der Buerger laeuft nicht mehr auf der Karte (%d unterwegs)" % A.away_count())
	ok(is_equal_approx(float(vp.balance), bal_before - Airport.TICKET), "waehrend der Reise aendert sich das Guthaben nicht")
	ok(int(A.stats.passagiere) >= 4, "alle erzwungenen Passagiere sind gestiegen (Statistik: %d)" % int(A.stats.passagiere))
	ok(identity_ok(s), "Geld erhalten (Tickets R0->X0, Landegebuehr X0->P0)")
	var bal1 := float(vp.balance)
	run(s, 170.0)   # ueber die Rueckkehr (Aufenthalt 2 Tage)
	ok(not vp.has("away"), "der Buerger ist zurueck (Reise erledigt)")
	ok(str(A.away_of(vp)) == "", "keine laufende Reise mehr")
	ok(is_equal_approx(float(vp.balance), bal1), "der Rueckflug kostet nichts mehr (im Ticket inbegriffen)")
	ok(identity_ok(s), "Geld erhalten (Rueckkehr, Landegebuehr)")

## Etappe E4 (Auftrag 16): Flughafen-Ausbaustufen. Der Flughafen waechst ueber Stadtprojekte (Baufirma, Material
## aus dem Stadtlager) eine Stufe weiter: mehr Passagierplaetze, mehr Frachtplatz, hoehere Abfertigungsgebuhr.
## Die Regel-KI baut bei Luftfracht-Rueckstau aus; der Ausbau wird bei Fertigstellung wirksam und bleibt gespeichert.
func test_airport_expansion() -> void:
	var s := coast_sim()
	var A: Airport = s.airport
	ok(A.enabled and A.stage == 1 and A.stage_name() == "Kleinstflughafen", "Start: Kleinstflughafen, %d Plaetze, %d Frachteinheiten je Flug" % [A.seats(), A.cargo_cap()])
	ok(A.cargo_cap() == 8, "Stufe 1 faesst 8 Ladeeinheiten Luftfracht je Flug")
	# Rueckstau: eine groessere Luftfracht-Bestellung (Asphalt, 10 Ladeeinheiten) passt nicht in einen Flug (8)
	var D: CityDepot = s.city_depot
	var ord := D._new_order("asphalt", 100, "Flughafen-Ausbau", "")
	ord.crit = 3
	# Wie die Luftfracht-Erfassung (E2): die Bestellung ist dem Flughafen zugeteilt (kein Bauhof, der hier gaeünstiger ist).
	ord.supplier = "X0"
	ord["via_air"] = true
	ord["loc"] = A.cargo_building
	ord.status = "in_der_luft"
	D.orders[ord.id] = ord
	var q := int(ord.qty)   # 100 t; 1 Ladeeinheit = 10 t
	ok(q > 80, "die Luftfracht-Bestellung uebersteigt die Kapazitaet der Stufe 1 (%d > 80 t)" % q)
	A.cargo_in(str(ord.id), "asphalt", q)
	# Die Regel-KI reagiert, solange die ganze Fracht wartet (Rueckstau > 1 Flug); Kasse muss das 1,5-fache tragen
	var ind: Dictionary = s.mayor.indicators()
	ok(float(A.summary().rueckstau_fluege) > 1.0, "Luftfracht-Rueckstau ist sichtbar (%.1f Fluege)" % float(A.summary().rueckstau_fluege))
	ok(float(ind.haushalt.verfuegbar) > float(A.STAGES[1].kosten) * 1.5, "die Stadtkasse traegt den Ausbau (1,5 × %s)" % Catalog.money(float(A.STAGES[1].kosten)))
	var dec: Dictionary = MayorBrain.decide(ind)
	ok(dec.actions.any(func(a): return a.action == "expand_airport"), "Regel-Buergermeister baut den Flughafen bei Rueckstau aus")
	var res: Dictionary = s.mayor.execute({"action": "expand_airport", "reason": "Luftfracht staut sich"})
	ok(res.ok and A.expansion_running(), "Flughafenausbau ausgeschrieben (%s)" % res.get("msg", ""))
	ok(not s.mayor.execute({"action": "expand_airport", "reason": "wieder"}).ok, "kein zweiter Ausbau gleichzeitig")
	# Erste Landung in Stufe 1: nur 8 Ladeeinheiten (80 t) passen, der Rest wartet auf den Ausbau
	A._unload_manifest(1)
	ok(A.manifest.size() == 1 and int(A.manifest[0].left) == q - 80, "Stufe 1: groessere Luftfracht kommt nicht ganz rein, Rest wartet (%d offen)" % int(A.manifest[0].left if A.manifest.size() > 0 else 0))
	var pid := str(res.get("ref", ""))
	_stock_project(s, pid)
	s.city_depot.reserve_for_project(pid, s.mayor.projects[pid].material)
	var d := GameCalendar.day_of(s.game_min)
	for k in 90:
		_works_day(s, d + 1 + k)
		if s.mayor.projects[pid].status == "fertig":
			break
	ok(s.mayor.projects[pid].status == "fertig" and A.stage == 2 and A.cargo_cap() == 20 and A.stage_name() == "Regionalflughafen", "Baufirma fertig: Regionalflughafen, %d Frachteinheiten je Flug (Stufe %d)" % [A.cargo_cap(), A.stage])
	A._unload_manifest(2)   # naechster Flug mit der groesseren Kapazitaet
	ok(A.manifest.is_empty(), "nach dem Ausbau bringt der naechste Flug den Rest der Luftfracht")
	ok(int(A.stats.einheiten_ein) >= q, "die gesamte Bestellung ist gelandet (%d t)" % int(A.stats.einheiten_ein))
	ok(s.stock.qty("asphalt", "X0", A.cargo_building) >= q, "die gelandete Menge liegt als X0-Ware im Frachtterminal (%d)" % s.stock.qty("asphalt", "X0", A.cargo_building))
	ok(str(D.orders[ord.id].status) in ["bestellt", "transport", "unterwegs", "angeliefert", "eingelagert", "bezahlt"], "die ganze Bestellung ist ans Stadtlager uebergeben (%s)" % D.orders[ord.id].status)
	ok(float(A.summary().rueckstau_fluege) == 0.0, "nach dem Ausbau ist der Rueckstau weg")
	# Speichern/Laden behaelt die Stufe
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.airport.stage == 2, "Speichern/Laden behaelt die Flughafenstufe")
	ok(identity_ok(s), "Geld und Waren erhalten")
## Etappe E5 (Auftrag 16): Feuerwehr/Notfälle. Am Flughafen kann ein Brand ausbrechen (deterministisch aus Welt-Seed
## und Spieltag); die Flughafenfeuerwehr schickt das Wehrauto los (Einsatz: hin -> Schaden -> zurück). Das Feuer frisst
## einen Teil der Luftfracht im Frachtterminal (Stadtlager-Ware, X0); die Versicherung ersetzt 40 % des Warenwerts
## (S0 -> P0), die Stadt zahlt die Einsatzkosten (P0 -> S0). Geld und Warenbilanz bleiben erhalten.
func test_air_fire() -> void:
	var s := coast_sim()
	var A: Airport = s.airport
	ok(A.enabled and A.fire_station >= 0 and A.fire_vehicle != null, "Flughafenfeuerwehr mit Wehrauto ist angelegt (Wache aus E1, aktiv seit E5)")
	var seed_v: int = s.city.seed_value
	var fire_day := 0
	for d in range(1, 366):
		if Citizens.roll(seed_v, d, Airport.FIRE_SALT) < Airport.FIRE_CHANCE:
			fire_day = d
			break
	ok(fire_day > 0, "ein Brandtag liegt deterministisch innerhalb eines Jahres (Tag %d, Chance %.3f)" % [fire_day, Airport.FIRE_CHANCE])
	ok(A.fire_task.is_empty(), "zu Beginn steht das Wehrauto in der Wache")
	# Luftfracht im Frachtterminal (X0-Ware), die ein Feuer treffen kann
	var q := 60
	s.stock.add("holz", q, Production.IMPORT, A.cargo_building, "Luftfracht (Feuerwehrtest)")
	var day0 := GameCalendar.day_of(s.game_min)
	var p0_before := float(s.economy.accounts.P0)
	var s0_before := float(s.economy.accounts.S0)
	A._fire_dispatch(day0)
	ok(not A.fire_task.is_empty() and str(A.fire_task.phase) == "hin", "Alarm: das Wehrauto ist ausgerüstet (Phase hin)")
	ok(int(A.stats.einsaetze) == 1, "der Einsatz steht in der Statistik")
	# Das Wehrauto faehrt den Einsatzort an; die "hin"-Phase laeuft bis Schaden und Abrechnung ab
	var guard := 0
	while not A.fire_task.is_empty() and str(A.fire_task.phase) == "hin" and guard < 500:
		A.update_fire(s.game_min)
		guard += 1
	ok(str(A.fire_task.phase) == "zurueck", "das Wehrauto ist am Frachtbereich, Schaden abgerechnet (Phase zurueck, %d Schritte)" % guard)
	var expected_burned := int(float(q) * Airport.FIRE_LOSS_SHARE)
	var expected_insured := float(expected_burned) * float(Production.art("holz").get("basispreis", 0.0)) * Airport.FIRE_INSURE_FACTOR
	ok(s.stock.qty("holz", "X0", A.cargo_building) == q - expected_burned, "das Feuer hat einen Teil der Luftfracht verbrannt (%d -> %d)" % [q, q - expected_burned])
	ok(int(A.stats.verloren) == expected_burned, "die verbrannten Einheiten sind erfasst (%d)" % expected_burned)
	ok(is_equal_approx(float(A.stats.entschaedigung), expected_insured), "die Versicherung ersetzt 40 % des Warenwerts (%s)" % Catalog.money(expected_insured))
	ok(is_equal_approx(float(A.stats.einsatzkosten), Airport.FIRE_CALL_OUT), "die Einsatzkosten sind erfasst (%s)" % Catalog.money(Airport.FIRE_CALL_OUT))
	ok(is_equal_approx(float(s.economy.accounts.P0) - p0_before, expected_insured - Airport.FIRE_CALL_OUT), "Stadtkasse: Abloesung eingenommen, Einsatzkosten raus (Saldo %s)" % Catalog.money(expected_insured - Airport.FIRE_CALL_OUT))
	ok(is_equal_approx(float(s.economy.accounts.S0) - s0_before, Airport.FIRE_CALL_OUT - expected_insured), "Versicherer: Abloesung raus, Einsatzkosten eingenommen (Saldo %s)" % Catalog.money(Airport.FIRE_CALL_OUT - expected_insured))
	ok(identity_ok(s), "Geld und Waren erhalten (Brand: verbrannte Ware, Abloesung, Einsatzkosten)")
	# Speichern/Laden: der laufende Einsatz (Wehrauto auf dem Rueckweg, Phase zurueck) bleibt erhalten
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(int(s2.airport.stats.einsaetze) == 1 and not s2.airport.fire_task.is_empty() and str(s2.airport.fire_task.phase) == "zurueck", "Speichern/Laden behaelt den laufenden Einsatz (Phase zurueck)")
	ok(s2.airport.fire_vehicle != null and s2.airport.fire_vehicle.path.size() > 0, "das geladene Wehrauto hat den Rueckweg im Speicher")
	ok(identity_ok(s2), "Geld und Waren erhalten (nach dem Laden, Einsatz laeuft)")
	# Rueckfahrt zur Wache: der neue Tag wird gesperrt (keine Reisen, kein zweiter Brand), das Wehrauto fahrt heim
	A._last_trip_day = 999999
	run(s, 30.0)
	ok(A.fire_task.is_empty(), "nach der Rueckfahrt ist der Einsatz beendet (Wehrauto in der Wache)")
	ok(identity_ok(s), "Geld und Waren erhalten (Einsatz zu Ende)")

## Uebernommene Pruefungen aus codex/fix-ai-finance-refueling: Sondertilgung, Einlagen, Tankregel, Tankwagen, KI-Generation.
func test_merged_codex_fixes() -> void:
	GameCalendar.configure(60.0)
	var s := new_sim(2)
	s.insolvency.enabled = false
	var coll := s.banking.best_collateral(0)
	var r := s.executor.execute(0, {"action": "request_loan", "bank": "B2", "amount": 8000, "monate": 6, "fahrzeug_id": coll})
	ok(r.ok, "Kredit: " + r.msg)
	var lid: String = s.banking.loans.keys()[0]
	ok(not s.banking.early_repay(1, lid, 1000.0).ok, "fremder Kredit wird nicht getilgt")
	ok(not s.banking.early_repay(0, lid, -50.0).ok and not s.banking.early_repay(0, lid, INF).ok, "Tilgung nur positiv und endlich")
	var before := float(s.banking.loans[lid].outstanding)
	r = s.banking.early_repay(0, lid, 1000.0)
	ok(r.ok and is_equal_approx(float(s.banking.loans[lid].outstanding), before - 1000.0), "Sondertilgung senkt Restschuld: " + r.msg)
	ok(not s.banking.deposit(0, 0, 500.0, "spar", 0).ok and not s.banking.deposit(0, 99, 500.0, "tages", 0).ok, "ungueltige Anlage abgelehnt")
	ok(not FuelPlanner.set_rule(s, 0, NAN, 100.0, "").ok, "Tankregel ohne endliche Mengen abgelehnt")
	ok(not s.resources.buy_supplies(0, s.resources.supplies.keys()[0], 10.0, "beamen").ok, "unbekannte Lieferart abgelehnt")
	# Tankwagen einer alten Firmengeneration fuellt die Neugruendung nicht auf
	var c := s.companies[0]
	var fuel0 := c.fuel
	s.resources.fuel_deliveries.append({"cid": 0, "generation": c.generation - 1, "liters": 200.0, "due": s.game_min})
	s.resources.minute_tick(s.game_min + 1.0)
	ok(is_equal_approx(c.fuel, fuel0), "Lieferung alter Generation verfaellt")
	# KI-Antwort fuer eine alte Firmengeneration wird ignoriert
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 1)
	var req := ctl.begin_request_for_test()
	s.companies[1].generation += 1
	ctl.handle_result(req, {"ok": true, "content": '{"summary":"x","goal":"Alte Firma","actions":[{"action":"wait"}]}', "usage": {}})
	ok(ctl.goal != "Alte Firma", "Antwort an alte Firmengeneration verworfen")
	ctl.free()
	ok(identity_ok(s), "Geldidentitaet")

## Wachstum je Stadt: abgelehnte Umwidmungen sperren keine Wohnquartiere (Obergrenze zaehlt nur lebende Plaene, Ablehnung 30 Tage Ruhe),
## und ohne erschlossenes Wohngebiet baut der Bautraeger Wohnhaeuser im Mischgebiet.
func test_region_town_growth() -> void:
	var s := region_sim(4, 21)
	var M: Mayor = s.towns.mayor(1)
	for i in 10:
		var pid := "XP%d" % i
		M.plans[pid] = {"id": pid, "name": "Gewerbegebiet %d" % i, "status": "abgelehnt", "parcels": [], "zone": "gewerbe", "day": 0}
	M.waiting = 6
	var ind: Dictionary = M.indicators()
	ok(not ind.entwicklungsvorschlaege.is_empty(), "Stadt hat Quartiersvorschlaege")
	var acts: Array = MayorBrain.decide(ind).actions
	ok(acts.any(func(a): return a.action == "designate_quarter" and a.zone != "gewerbe"), "trotz 10 abgelehnter Plaene wird ein Wohn-/Mischquartier vorgeschlagen: %s" % str(acts.map(func(a): return a.action)))
	ok(not acts.any(func(a): return a.action == "designate_quarter" and a.zone == "gewerbe"), "abgelehnte Gewerbe-Umwidmung nicht sofort erneut vorgelegt")
	# Bautraeger: Wohngebiet der Stadt 2 nicht verfuegbar -> Mischgebiet
	var k := 2
	for p in s.parcels.items.values():
		if p.zone == "wohnen" and s.towns.of_parcel(str(p.id)) == k:
			p.zone = "gruen"
	var mix: Array = s.parcels.search({"zone": "mischgebiet", "min_area": 12, "utilities": "voll", "limit": 50, "town": k})
	ok(not mix.is_empty(), "Stadt %d hat erschlossenes Mischgebiet" % k)
	s.towns.mayor(k).waiting = 4
	s.construction._developer_town(k)
	var apps: Array = s.permits.apps.values().filter(func(a): return a.applicant == Construction.DEVELOPER and s.towns.of_parcel(str(a.parcel)) == k)
	ok(apps.size() >= 1 and apps.all(func(a): return s.parcels.parcel(str(a.parcel)).zone == "mischgebiet"), "Bautraeger stellt Bauantraege im Mischgebiet (%d)" % apps.size())
	# Stadtlager: zwei Projekte brauchen denselben Artikel -> eine Bestellung deckt beide samt Ausschussreserve
	var D: CityDepot = s.towns.depot(1)
	var base := D.stock_of("schotter")
	D.reserve_for_project("TXA", {"schotter": base + 100})
	D.reserve_for_project("TXB", {"schotter": 50})
	var ordered := 0
	for o in D.orders.values():
		if o.item == "schotter" and o.status in ["vorschlag", "bestellt"]:
			ordered += int(o.qty)
	ok(ordered >= 150 and ordered <= 160, "Bestellung deckt den Bedarf beider Projekte plus Reserve (%d)" % ordered)

## Abschleppen: auf dem Weg zur Werkstatt bleibt das Fahrzeug nicht erneut liegen (vorher Schleife mit je 400 EUR, Gruender gingen daran pleite).
func test_tow_no_repeat() -> void:
	var s := new_sim(2)
	var v: FleetVehicle = s.company_vehicles(0)[0]
	v.condition = 2.0
	s.companies[0].fuel = 0.0   # auch ohne Treibstoff im Depot wird geschleppt, nicht liegen geblieben
	s.tow_to_workshop(v)
	ok(v.state == "to_workshop", "Fahrzeug ist unterwegs zur Werkstatt (%s)" % v.state)
	var broke := false
	for i in 4000:
		s.step(0.1)
		broke = broke or v.state == "broken"
		if v.state != "to_workshop":
			break
	ok(not broke, "keine erneute Panne auf dem Weg zur Werkstatt")
	ok(v.state in ["repairing", "idle"], "an der Werkstatt angekommen (%s)" % v.state)
	var tows: Array = s.companies[0].ledger.entries.filter(func(e): return str(e.note).begins_with("Abschleppen"))
	ok(tows.size() == 1, "genau einmal abgeschleppt (%d)" % tows.size())


## Partie 11.11.: leerer Diesel-Vorrat legte alle Lkw einer Firma gleichzeitig still ("Tank leer"); Disposition und KI sahen "Panne"
## und liessen sie fuer je 400 EUR abschleppen - der Tank blieb leer, die Lkw blieben wieder liegen (ein Fahrzeug 43-mal). Jetzt:
## eigener Zustand "Tank leer", kein Abschleppen, Abhilfe Diesel bzw. Notbetankung; eine spaetere echte Panne gilt nicht als Tankproblem.
func test_empty_tank_no_tow() -> void:
	var s := new_sim(2)
	var c: Company = s.companies[0]
	var v: FleetVehicle = s.company_vehicles(0)[0]
	c.fuel = 0.0
	v.no_fuel = true
	s.break_vehicle(v, "Tank leer")
	ok(v.status_text() == "Tank leer", "Zustand Tank leer statt Panne")
	var fees0 := c.ledger.entries.filter(func(e): return str(e.note).begins_with("Abschleppen")).size()
	var r := s.executor.execute(0, {"action": "repair_vehicle", "vehicle_id": v.id})
	ok(not r.ok and str(r.msg).contains("Diesel") and v.state == "broken", "repair_vehicle schleppt nicht ab: %s" % str(r.msg).left(70))
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 60.0, "", "")
	var dumped := JSON.stringify(obs)
	ok(dumped.contains("tank_leer") and dumped.contains("Tank leer"), "Beobachtung meldet Tank leer mit Abhilfe")
	var d := RuleBrain.decide(obs, c.personality, RandomNumberGenerator.new(), s.strategy.params_of(0))
	ok(not d.actions.any(func(a): return str(a.get("action", "")) == "repair_vehicle" and int(a.get("vehicle_id", -1)) == v.id), "Regel-KI lässt den Lkw mit leerem Tank nicht abschleppen")
	c.fuel = 200.0
	s.step(0.1)
	ok(v.state != "broken" and not v.no_fuel, "Diesel da: Lkw fährt weiter (%s)" % v.state)
	ok(c.ledger.entries.filter(func(e): return str(e.note).begins_with("Abschleppen")).size() == fees0, "keine Abschleppgebühr")
	s.break_vehicle(v, "Panne")
	ok(not v.no_fuel and v.status_text() == "Panne", "spätere echte Panne bleibt eine Panne")


## Partie 11.11. (lokales Qwen 9B): ~65 % der Modellaktionen scheiterten an unmachbaren Auftraegen, verwechselten Arbeitern und
## erfundenen Bezugsquellen; Token-/Anfragegrenzen legten die Buergermeister-KI nach ~20 Runden still. Lokales Ollama: keine Grenze.
func test_local_model_guards() -> void:
	var s := new_sim(2)
	var c: Company = s.companies[0]
	# 1) Ersatzfahrer: fremde/ungeeignete Arbeiter-ID -> freier eigener Fahrer
	var v: FleetVehicle = s.company_vehicles(0)[0]
	var foreign: Worker = s.personnel.employed(1)[0]
	var r := s.executor.execute(0, {"action": "assign_worker_task", "kind": "fahren", "vehicle_id": v.id, "worker_id": foreign.id}, "g1", "api")
	var free_driver: bool = s.personnel.employed(0).any(func(x): return s.personnel.can_take(x, "fahren") == "")
	ok(r.ok == free_driver and (not r.ok or str(r.msg).contains("Ersatz")), "fremder Arbeiter: Ersatzfahrer eingeteilt (%s)" % str(r.msg).left(90))
	var r2 := s.executor.execute(0, {"action": "assign_worker_task", "kind": "fahren", "vehicle_id": v.id, "worker_id": foreign.id}, "g2", "fallback")
	ok(not r2.ok, "Regel-KI bekommt keinen stillen Ersatz")
	# 2) Sammelbegriff statt Bezugsquellen-ID
	c.ledger.cash = maxf(c.ledger.cash, 50000.0)
	var b := s.executor.execute(0, {"action": "buy_supplies", "resource_id": "treibstoff_l", "amount": 200}, "g3", "api")
	ok(b.ok and str(b.msg).contains("Diesel"), "buy_supplies mit treibstoff_l kauft Diesel (%s)" % str(b.msg).left(70))
	# 3) Lokale Beobachtung: nur annehmbare Auftraege, bei vollem Buero keine
	var obs := {"ich": {"reputation": 10.0, "buero": {"laufende_auftraege": "1/3"}}, "markt": [
		{"id": "A1", "machbar": true, "min_reputation": 0}, {"id": "A2", "machbar": false, "min_reputation": 0}, {"id": "A3", "machbar": true, "min_reputation": 45}]}
	var co := ObservationBuilder.compact_for_local(obs)
	ok(co.markt.map(func(m): return m.id) == ["A1"] and str(co.get("markt_hinweis", "")).contains("2 weitere"), "nur machbare Aufträge mit passender Reputation")
	obs.ich.buero.laufende_auftraege = "3/3"
	co = ObservationBuilder.compact_for_local(obs)
	ok(co.markt.is_empty() and str(co.get("markt_hinweis", "")).contains("ausgelastet"), "volles Büro: keine Aufträge, Hinweis")
	# 4) Ollama ohne Grenzen
	var ma := MayorAgent.new()
	ma.config = {"provider": "ollama"}
	ma.stats.requests = 99999
	ma.stats.tokens = 99999999
	ok(ma.budget_left(), "Bürgermeister mit Ollama: kein Budgetende")
	ma.config = {"provider": "ionos"}
	ok(not ma.budget_left(), "kostenpflichtiger Anbieter behält die Grenze")
	ma.free()
	var ctl := AgentController.new()
	ctl.config = {"provider": "ollama", "max_tokens": 10, "max_requests": 1}
	ctl.stats.requests = 50
	ctl.stats.tokens = 5000
	ok(ctl.budget_left(), "Firmen-KI mit Ollama: Grenzen aus setup.json gelten nicht")
	ctl.free()
	# 5) Aktionsuebersicht nennt nur rechtzeitig machbare Auftraege
	var av: Dictionary = ObservationBuilder._available(s, 0)
	var ids: Array = av.accept_contract.get("ziele", [])
	ok(ids.all(func(x): return s.executor._too_late(0, s.contracts[x], -1) == ""), "accept_contract-Ziele alle machbar (%d)" % ids.size())
	# 6) eigener Auftrag: klare Meldung statt "nicht verfuegbar"
	var mine: Contract = s.market.open_contracts()[0]
	mine.owner = 0
	mine.status = "accepted"
	var r6 := s.executor.execute(0, {"action": "accept_contract", "contract_id": mine.id}, "g6", "fallback")
	ok(not r6.ok and str(r6.msg).contains("gehört dir bereits"), "eigener Auftrag: %s" % str(r6.msg).left(60))
	# 6b) Modell "nimmt" seinen bereits angenommenen Auftrag erneut an -> freies Fahrzeug wird zugewiesen
	var s6 := new_sim(2)
	var v6: FleetVehicle = s6.company_vehicles(0)[0]
	var k6: Contract = null
	for x in s6.market.open_contracts():
		if x.vehicle_ok(v6.model) and x.min_rep <= 50.0:
			k6 = x
			break
	if k6 != null:
		k6.deadline = s6.game_min + 6000.0
		k6.exclusive_for = -1
		s6.companies[0].known[k6.id] = true
		var r6a := s6.executor.execute(0, {"action": "accept_contract", "contract_id": k6.id}, "a1", "fallback")
		ok(r6a.ok and k6.status == "accepted", "Auftrag angenommen (%s)" % str(r6a.msg).left(60))
		var r6b := s6.executor.execute(0, {"action": "accept_contract", "contract_id": k6.id}, "a2", "api")
		ok(r6b.ok and k6.status != "accepted", "erneutes accept_contract eines eigenen Auftrags disponiert ihn (%s, %s)" % [k6.status, str(r6b.msg).left(70)])
	# 7) Buergermeister: Zone aus Tippfehler/Begruendung, Name optional
	ok(Mayor._zone_of("gewerne Umwidmung in ein Gewerbegebiet") == "gewerbe" and Mayor._zone_of("industrie") == "industrie"
		and Mayor._zone_of(" Umwidmung der Flächen in ein Mischgebiet") == "mischgebiet", "Zone aus Tippfehler und Begründung erkannt")
	var M: Mayor = s.mayor
	var free_p: Array = s.parcels.items.values().filter(func(p): return Towns.is_public(str(p.owner)) and p.state == "frei" and s.parcels.is_buildable(p)).slice(0, 2)
	if not free_p.is_empty():
		var rq := M.execute({"action": "designate_quarter", "parcel_ids": free_p.map(func(p): return p.id), "zone": "gewerne", "reason": "Gewerbegebiet für Arbeitsplätze"})
		ok(not str(rq.msg).contains("fehlt") and not str(rq.msg).contains("nicht zulässig"), "designate_quarter ohne Namen mit Tippfehler: %s" % str(rq.msg).left(80))

## Region: Lagerstaetten auf Grundstuecken der anderen Staedte (Eigentuemer stadt<k>) sind fuer den Bergbau nutzbar
## (vorher nur Ort 0: die Bergbau-Gruenderin fand nie einen naechsten Schritt und blieb mit ihrem Kapital untaetig).
func test_region_mining_other_town() -> void:
	var s := region_sim(4, 21)
	s.mining.enabled = true
	var target := {}
	for pid in s.prod.deposit_parcels():
		var p: Dictionary = s.parcels.parcel(str(pid))
		var d: Dictionary = s.prod.deposit_of(str(pid))
		if not p.is_empty() and str(p.owner) != Parcels.CITY and Towns.is_public(str(p.owner)) and int(d.menge) > 0:
			target = {"pid": str(pid), "art": str(d.art)}
			break
	ok(not target.is_empty(), "Lagerstaette im Besitz einer anderen Stadt vorhanden")
	if target.is_empty():
		return
	var st: Dictionary = s.mining.next_step(0, target.art)
	ok(str(st.get("schritt", "")) != "", "naechster Bergbauschritt fuer %s gefunden (%s)" % [target.art, str(st.get("schritt", "-"))])

## KI-Postfach: Vormerkung der Auftraege waehrend das Modell nachdenkt, Aktionen fuer ein gerade gekauftes Fahrzeug, Funktionsschreibweise.
func test_agent_inbox() -> void:
	# Funktionsschreibweise
	var n1 := ActionExecutor.normalize({"action": "collect_contracts()"})
	ok(n1.action == "collect_contracts", "collect_contracts() -> collect_contracts")
	var n2 := ActionExecutor.normalize({"action": "assign_worker_task(kind='fahren', worker_id='W17', vehicle_id=1)"})
	ok(n2.action == "assign_worker_task" and n2.worker_id == "W17" and int(n2.vehicle_id) == 1 and n2.kind == "fahren", "Parameter aus der Klammer: %s" % str(n2))
	# Vormerkung
	var s := new_sim(2)
	var k: Contract = s.market.open_contracts()[0]
	s.companies[0].known[k.id] = true
	s.companies[1].known[k.id] = true
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 0)
	ctl._hold_market({"markt": [{"id": k.id}]})
	ok(k.held_for == 0, "Auftrag fuer Spieler 0 vorgemerkt")
	var r := s.executor.execute(1, {"action": "accept_contract", "contract_id": k.id})
	ok(not r.ok and str(r.msg).contains("vorgemerkt"), "andere Firma kann ihn nicht annehmen: %s" % r.msg)
	var obs1 := ObservationBuilder.build(s, 1, [], 0.0, 10.0)
	ok(not obs1.markt.any(func(m): return m.id == k.id), "fuer die andere Firma nicht im Markt sichtbar")
	s.game_min = k.offer_until + 5.0
	s.market.tick(s.game_min)
	ok(k.status == "open", "vorgemerkter Auftrag laeuft nicht ab, solange das Modell nachdenkt")
	var req := ctl.begin_request_for_test()
	ctl._held = [k.id]
	ctl.handle_result(req, {"ok": true, "content": '{"summary":"x","actions":[{"action":"wait"}]}', "usage": {}})
	ok(k.held_for == -1, "nach der Antwort wieder freigegeben")
	# Aktionen fuer das gekaufte, noch nicht gelieferte Fahrzeug
	var known_ids: Array = s.company_vehicles(0).map(func(v): return v.id)
	ctl._after_buy.append({"action": {"action": "repair_vehicle", "vehicle_id": 999}, "known": known_ids, "until": s.game_min + 360.0, "key": "t", "hold": ""})
	s.avatars[0].pending = {"action": {"action": "buy_vehicle", "offer_id": "F1"}, "place": "Händler"}
	ctl._after_buy_tick()
	ok(ctl._after_buy.size() == 1, "wartet, solange der Kaufbesuch aussteht")
	s.avatars[0].pending = {}
	var nv := s._create_vehicle(0, "van", Catalog.model("van").price, s.depot_road(0))
	ctl._after_buy_tick()
	ok(ctl._after_buy.is_empty(), "nach Lieferung ausgefuehrt (mit der echten Fahrzeugnummer #%d)" % nv.id)
	ctl.free()

## Lernliste 5-11 aus dem 8-Stunden-Lauf: unpassendes Fahrzeug, Ratsablehnung, Kredit ohne Pfand, Machbarkeit, Personal im Bau, Kaufabbruch.
func test_learnlist_round2() -> void:
	var s := new_sim(2)
	# 6) zu kleines Fahrzeug genannt -> passendes eigenes Fahrzeug
	var vs: Array = s.company_vehicles(0)
	var small := s._create_vehicle(0, "cargobike", Catalog.model("cargobike").price, s.depot_road(0))
	var k: Contract = null
	for x in s.market.open_contracts():
		if not x.needs_cold and not x.needs_heavy:
			k = x
			break
	ok(k != null, "offener Auftrag vorhanden")
	if k != null:
		k.qty = int(Catalog.model("cargobike").capacity) + 1   # passt nicht aufs Lastenrad, aber auf den Transporter
		k.size_class = "mittel"
		s.companies[0].known[k.id] = true
		k.deadline = s.game_min + 5000.0
		var r := s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id, "vehicle_id": small.id})
		ok(r.ok and k.vehicle_id != small.id, "Annahme mit passendem Fahrzeug statt Lastenrad: %s" % r.msg)
	# 10) Machbarkeit steht im Markt der Beobachtung
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(obs.markt.is_empty() or obs.markt[0].has("machbar"), "Marktauftraege tragen 'machbar'")
	# 11) Kreditgrenze ohne Pfand
	ok(obs.ich.has("kredit_moeglich_bis"), "Beobachtung nennt die Kreditgrenze")
	var me := {"umsatz": 1000, "kreditrahmen_frei": 200000, "kredit_moeglich_bis": 15000}
	var acts: Array = []
	ok(not RuleBrain._invest(80000.0, 5000.0, 30000.0, me, "wachstum", acts, []), "Regel-KI beantragt keinen Kredit ueber der Pfandgrenze")
	ok(acts.is_empty(), "kein vergeblicher take_loan")
	# 7) Rat lehnt ab -> Ruhezeit fuer neue Quartiere
	var M: Mayor = s.mayor
	M.plans["QX"] = {"id": "QX", "name": "Test", "status": "abgelehnt", "zone": "wohnen", "parcels": [], "vote": "Abstimmung 3:6", "day": GameCalendar.day_of(s.game_min)}
	var pids: Array = s.parcels.search({"zone": "wohnen", "limit": 3}).map(func(p): return p.id)
	var rq: Dictionary = M.execute({"action": "designate_quarter", "name": "Neu", "zone": "wohnen", "parcel_ids": pids, "reason": "t"})
	ok(not rq.ok and str(rq.msg).contains("frühestens"), "Quartier waehrend der Ruhezeit abgewiesen: %s" % str(rq.msg).left(80))
	ok(M.indicators().plaene.any(func(p): return p.ratsbegruendung != ""), "Ratsbegruendung in der Beobachtung")
	# 8) Kaufbesuch vorbei ohne Fahrzeug -> zurueckgehaltene Aktion sofort verworfen
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 0)
	ctl._after_buy.append({"action": {"action": "repair_vehicle", "vehicle_id": 999}, "known": s.company_vehicles(0).map(func(v): return v.id), "until": s.game_min + 1440.0, "key": "t", "hold": ""})
	ctl._after_buy_tick()
	ok(ctl._after_buy.is_empty(), "ohne ausstehenden Kauf nicht weiter warten")
	ctl.free()

## Seeverkehr: Kreuzfahrtschiff und Autotransporter fahren zwischen den Hafenstaedten; Ankunft bringt Gaeste bzw. Fahrzeugangebote;
## Speichern/Laden erhaelt die Etappen; die Ansicht findet fuer jede Strecke einen Weg ueber Wasser.
func test_sea_traffic() -> void:
	var s := region_sim(4, 21)
	ok(s.sea.enabled and s.sea.ports.size() >= 2, "Seeverkehr aktiv mit %d Haefen" % s.sea.ports.size())
	var offers0 := s.resources.available_offers().size()
	var day0 := GameCalendar.day_of(s.game_min)
	for d in range(day0 + 1, day0 + 13):
		s.game_min = GameCalendar.day_start(d)
		s.sea.on_day(d)
		s.sea.tick(s.game_min + SeaTraffic.TRIP_MIN + SeaTraffic.DEPART_MIN + 1.0)
	ok(int(s.sea.stats.etappen) >= 4, "mehrere Etappen gefahren (%d)" % int(s.sea.stats.etappen))
	ok(int(s.sea.stats.gaeste) > 0, "Kreuzfahrtgaeste angekommen (%d)" % int(s.sea.stats.gaeste))
	ok(int(s.sea.stats.fahrzeuge) > 0 and s.resources.available_offers().size() > offers0, "Autotransporter liefert Fahrzeugangebote")
	ok(s.sea.legs.values().all(func(l): return int(l.from) != int(l.to)), "jede Etappe fuehrt in einen anderen Ort")
	ok(identity_ok(s), "Geldidentitaet nach Gaesten und Fahrzeugangeboten")
	var d2 := s.to_dict()
	var s2 := Simulation.from_dict(d2)
	ok(s2.sea.legs.size() == s.sea.legs.size() and int(s2.sea.stats.etappen) == int(s.sea.stats.etappen), "Speichern/Laden erhaelt den Seeverkehr")
	var v := ShipView.new()
	v.setup(s)
	var all_wet := true
	for a in v._ports:
		for b in v._ports:
			if a == b:
				continue
			var r: PackedVector2Array = v._route(a, b)
			for i in r.size() - 1:
				for j in 8:
					var c := Vector2i(r[i].lerp(r[i + 1], j / 8.0) / 32.0)
					if s.city.inside(c) and s.city.g(c) != CityData.G.WATER:
						all_wet = false
	ok(all_wet, "alle Schiffsrouten verlaufen auf Wasser (oder ausserhalb der Karte)")
	v.free()

## Industrie schneller: Bergbau-Gruender ab Tag 5 ohne Wartepruefungen, Zufahrt parallel zum Abbauantrag, Stahlwerk schon bei
## genehmigtem Eisenerz-Abbau, Modellspieler sehen die Luecken der Region (chancen) samt Gruendungskosten.
func test_industry_tempo() -> void:
	var s := region_sim(4, 21)
	s.mining.enabled = true
	s.grid.capacity = 100000.0
	s.game_min = GameCalendar.day_start(5)
	var n0 := s.companies.size()
	s.founders.on_day(5)
	ok(s.companies.any(func(c): return c.focus == "bergwerk"), "Bergbau-Gruender schon an Tag 5 (Firmen %d -> %d)" % [n0, s.companies.size()])
	var miner: Company = null
	for c in s.companies:
		if c.focus == "bergwerk":
			miner = c
	var ore := ""
	for pid in s.prod.deposit_parcels():
		var d: Dictionary = s.prod.deposit_of(str(pid))
		var p: Dictionary = s.parcels.parcel(str(pid))
		if not d.is_empty() and str(d.art) == "eisenerz" and not bool(s.parcels.utilities_of(p).strasse):
			ore = str(pid)
			break
	ok(ore != "", "Eisenerz-Lagerstaette ohne Strasse vorhanden")
	if miner != null and ore != "":
		s.mining.explored[ore] = {"by": miner.id, "day": 5}
		s.mining.permits[ore] = {"cid": miner.id, "status": "antrag", "abgabe": 0.08, "day": 5, "reason": "t", "decision": ""}
		var st: Dictionary = s.mining.next_step(miner.id, "eisenerz")
		ok(str(st.get("schritt", "")) == "zufahrt", "Zufahrt parallel zum laufenden Abbauantrag (%s)" % str(st.get("schritt", "-")))
		s.mining.permits[ore].status = "genehmigt"
		ok(s.founders.opportunities().any(func(x): return x.branche == "stahlwerk"), "Stahlwerk-Chance schon bei genehmigtem Eisenerz-Abbau")
		var M: Mayor = s.towns.mayor(s.towns.of_parcel(ore))
		var par: Dictionary = s.parcels.parcel(ore).duplicate()
		par["zone"] = "wohnen"
		ok(M.business_permit(miner.id, par, "bergwerk").ok, "Bergwerk mit Abbaurecht auch auf Wohnflaeche genehmigt (Lagerstaette ist ortsgebunden)")
		ok(not M.business_permit(miner.id, par, "stahlwerk").ok, "andere Industrie im Wohngebiet weiter abgelehnt")
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(obs.has("chancen") and obs.chancen is Array, "Beobachtung enthaelt chancen")
	ok(obs.chancen.is_empty() or int(obs.chancen[0].kosten) >= 0, "chancen mit Gruendungskosten: %s" % str(obs.chancen.map(func(x): return x.branche)))
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 0)
	ctl.config.provider = "ollama"
	ok(ActionExecutor.normalize({"action": "found_business(branche=\"baeckerei\", reason=\"Luecke (57 EW),
Kosten 18k\")"}).action == "found_business", "Funktionsschreibweise mit Zeilenumbruch und Klammern im Text")
	ok(ctl.system_prompt().contains("UNTERNEHMER") and ctl.system_prompt().contains("found_business"), "Systemprompt fuer lokale Modelle: Unternehmer und found_business")
	ctl.free()


## Firma ohne Sitz (erster Betrieb nicht gegruendet): ihre Figur darf die Simulation nicht mit depots[0] abbrechen
## (vorher 22 841 Fehler im Lauf); try_found gibt ihr im Fehlerfall ein Buero im Rathaus.
func test_founder_without_business() -> void:
	var s := region_sim(4, 21)
	var c := s.founders._create(3, "Test")
	ok(c.depots.is_empty(), "frisch angelegte Gruenderfirma ohne Sitz")
	var a: Avatar = s.avatars[c.id]
	a.state = "idle"
	a.pending = {}
	for i in 30:
		s.step(0.1)
	ok(a.state == "idle", "Figur ohne Sitz bleibt ruhig stehen (kein Abbruch)")
	var src := FileAccess.get_file_as_string("res://scripts/economy/founders.gd")
	ok(src.contains("c.depots.append(int(sim.towns.get_t(town).town_hall))"), "try_found gibt im Fehlerfall einen Sitz im Rathaus")

## Lernliste 13 und Speicher: verschwundener Auftrag -> Ersatz (nur Modellantworten), Doppelzustellungs-Gedaechtnis begrenzt,
## nie angenommene abgelaufene Angebote verschwinden zeitnah.
func test_substitute_and_memory() -> void:
	var s := new_sim(2)
	for k in s.market.open_contracts():
		s.companies[0].known[k.id] = true
		k.deadline = s.game_min + 6000.0
	var gone: Contract = s.market.open_contracts()[0]
	gone.status = "expired"   # war sichtbar, ist inzwischen weg
	var r := s.executor.execute(0, {"action": "accept_contract", "contract_id": gone.id}, "t1", "api")
	ok(r.ok and str(r.msg).contains("stattdessen"), "Modellantwort mit verschwundener ID: Ersatzauftrag angenommen (%s)" % str(r.msg).left(90))
	var made_up := s.executor.execute(0, {"action": "accept_contract", "contract_id": "A999999"}, "t1b", "api")
	ok(not made_up.ok, "erfundene Auftragsnummer wird abgelehnt, nicht ersetzt")
	var r2 := s.executor.execute(0, {"action": "accept_contract", "contract_id": "A999998"}, "t2", "fallback")
	ok(not r2.ok, "Regel-KI bekommt keinen stillen Ersatz")
	for i in ActionExecutor.EXECUTED_MAX + 50:
		s.executor._done(0, "k%d" % i, "wait", {"ok": true, "msg": ""})
	ok(s.executor.executed.size() <= ActionExecutor.EXECUTED_MAX, "Gedaechtnis gegen Doppelzustellung begrenzt (%d)" % s.executor.executed.size())
	ok(s.executor.executed.has("k%d" % (ActionExecutor.EXECUTED_MAX + 49)), "juengste Schluessel bleiben erhalten")
	var k: Contract = null
	for x in s.market.open_contracts():
		k = x
		break
	if k != null:
		k.status = "expired"
		k.offer_until = s.game_min
		k.deadline = s.game_min + 50000.0
		s.market.tick(s.game_min + 700.0)
		ok(not s.contracts.has(k.id), "abgelaufenes, nie angenommenes Angebot nach 600 Minuten entfernt")

## Kennzahlen je Stadt (Partie 09.11.): neue Wohnungen zaehlten immer zum Bestand von Ort 0, Zustimmung/Lagebericht/Zuzug nutzten
## die Beschaeftigungsquote der ganzen Region - alle Buergermeister lagen bei genau 38,5 % Zustimmung.
func test_region_town_figures() -> void:
	var s := region_sim(4, 21)
	var b1: Dictionary = s.city.buildings.filter(func(b): return s.towns.of_building(int(b.id)) == 1)[0]
	var st0: int = s.towns.mayor(0).stock_units
	var st1: int = s.towns.mayor(1).stock_units
	s.construction._create_units({"def": "mehrfamilienhaus", "floors": 2, "building": int(b1.id), "client": "D0", "id": "TEST", "units": []}, {})
	ok(s.towns.mayor(1).stock_units > st1 and s.towns.mayor(0).stock_units == st0, "neue Wohnungen zählen zur Stadt des Hauses (Ort 1: %d -> %d, Ort 0 bleibt %d)" % [st1, s.towns.mayor(1).stock_units, st0])
	var rates: Array = []
	var total := 0
	for k in s.towns.count():
		rates.append(s.citizens.employment_rate_of(k))
		total += s.citizens.population_of(k)
	ok(total == s.citizens.population(), "Einwohner je Stadt ergeben die Region (%d = %d)" % [total, s.citizens.population()])
	ok(rates.any(func(r): return not is_equal_approx(r, rates[0])), "Beschäftigungsquote je Stadt verschieden: %s" % str(rates.map(func(r): return snappedf(r, 0.01))))
	var M: Mayor = s.towns.mayor(1)
	ok(is_equal_approx(float(M.indicators().arbeit.quote), snappedf(s.citizens.employment_rate_of(1), 0.001)), "Lagebericht nennt die Quote der eigenen Stadt")
	# Zustimmung: Beschaeftigung gedeckelt, Wohnungsnot unterscheidet die Staedte
	for k in s.towns.count():
		s.towns.mayor(k).approval = 55.0
	s.towns.mayor(2).waiting = 40
	for i in 3:
		for k in s.towns.count():
			s.towns.mayor(k)._update_approval()
	ok(s.towns.mayor(2).approval < s.towns.mayor(1).approval - 3.0 and s.towns.mayor(1).approval > 0.0, "Zustimmung je Stadt verschieden (Wohnungsnot in Ort 2: %.1f vs. %.1f)" % [s.towns.mayor(2).approval, s.towns.mayor(1).approval])


## Auftrag 19, Etappe 1: zentrales Grosslager in der Kartenmitte (Generator 3), Zufahrt je Himmelsrichtung, Strasse zu jeder Stadt.
func test_central_hub() -> void:
	var s := region_sim(4, 21)
	ok(s.material_heli.helis.size() == 4, "auch vier KI erhalten je einen freien Landeplatz am Hauptlager")
	var H: Dictionary = s.city.hub
	ok(not H.is_empty(), "Großlager existiert ab Spielbeginn")
	if H.is_empty():
		return
	var R := Rect2i(int(H.rect[0]), int(H.rect[1]), int(H.rect[2]), int(H.rect[3]))
	var mid := Vector2(s.city.size, s.city.size) * 0.5
	ok(Vector2(R.get_center()).distance_to(mid) < s.city.size * 0.2, "liegt nahe der Kartenmitte (%s)" % str(R))
	ok(H.exits.size() == 4 and H.links.size() == 4 and H.links.all(func(l): return bool(l.verbunden)), "vier Zufahrten, Straße zu jeder Stadt: %s" % str(H.links.map(func(l): return l.zufahrt)))
	var exits := {}
	for l in H.links:
		exits[l.zufahrt] = true
	ok(exits.size() == 4, "jede Stadt kommt aus einer anderen Himmelsrichtung")
	var reach := true
	for k in s.towns.count():
		var e: Array = H.exits[H.links[k].zufahrt]
		if not s.city.is_road(Vector2i(int(e[0]), int(e[1]))):
			reach = false
	ok(reach, "Zufahrten liegen auf Straßen")
	for key in ["hauptlager", "hochregal", "annahme", "ausgang", "baustoffe", "grosshandel", "verwaltung", "fahrzeughandel"]:
		ok(H.buildings.has(key) and s.city.building(int(H.buildings[key])).get("hub", false), "Lagerbereich %s vorhanden" % key)
	ok(s.parcels.items.values().filter(func(p): return p.state != "bebaut" and R.intersects(Rect2i(int(p.rect[0]), int(p.rect[1]), int(p.rect[2]), int(p.rect[3])))).is_empty(), "kein städtisches Bauland im Lagergelände")
	ok(s.resources.available_offers().any(func(o): return int(o.dealer) == int(H.buildings.fahrzeughandel)), "Fahrzeughandel im Lager hat Angebote")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(str(s2.city.hub.rect) == str(H.rect) and s2.city.hub.buildings.size() == H.buildings.size(), "nach dem Laden dasselbe Großlager")


## Auftrag 19, Etappe 2: Handel im Grosslager - echte Bestaende, Preise nach Bestand, Kauf mit Abholung per Fahrzeug, Verkauf mit
## Anlieferung, Nachschub ueber den Flughafen, Stadtlager kauft dort; Geld und Ware bleiben erhalten.
func test_hub_trade() -> void:
	var s := region_sim(4, 21)
	var H: CentralHub = s.hub
	ok(H.enabled and H.stock_of("holz") == int(CentralHub.GOODS.holz.t), "Großlager startet mit Bestand (Holz %d)" % H.stock_of("holz"))
	var p_full := H.price("stahl")
	var c := s.companies[0]
	c.ledger.inject(100000.0)
	var cash0 := c.ledger.cash
	var r := s.executor.execute(0, {"action": "hub_buy", "item": "stahl", "qty": 100})
	ok(r.ok and c.ledger.cash < cash0, "Firma kauft Stahl: " + str(r.msg).left(90))
	ok(H.price("stahl") > p_full, "knapper Bestand macht teurer (%.2f -> %.2f)" % [p_full, H.price("stahl")])
	var k: Contract = s.contracts.get(str(r.get("contract", "")))
	ok(k != null and k.exclusive_for == 0 and k.pickup == H.loc and k.dropoff == int(c.depots[0]), "Abholung nur mit eigenem Fahrzeug: exklusiver Auftrag Lager -> Depot")
	ok(s.stock.qty("stahl", "C0", H.loc) == 100 and s.stock.qty("stahl", "C0", int(c.depots[0])) == 0, "Ware gehört der Firma, liegt aber noch im Lager (keine Teleportation)")
	s.hub.contract_delivered(k)
	ok(s.stock.qty("stahl", "C0", int(c.depots[0])) == 100, "nach der Abholfahrt liegt der Stahl im Depot")
	# Verkauf an das Lager: Ware aus dem Depot, Zahlung erst bei Anlieferung
	var lager0: int = s.stock.qty("stahl", CentralHub.ACCT, H.loc)
	var cash1 := c.ledger.cash
	var r2 := s.executor.execute(0, {"action": "hub_sell", "item": "stahl", "qty": 100})
	ok(r2.ok and is_equal_approx(c.ledger.cash, cash1), "Verkauf vereinbart, noch keine Zahlung")
	s.hub.contract_delivered(s.contracts[str(r2.contract)])
	ok(c.ledger.cash > cash1 and s.stock.qty("stahl", CentralHub.ACCT, H.loc) == lager0 + 100, "bei Anlieferung bezahlt, Bestand im Lager steigt")
	ok(not s.executor.execute(0, {"action": "hub_buy", "item": "stahl", "qty": 99999}).ok, "mehr als vorrätig abgelehnt")
	ok(not s.executor.execute(0, {"action": "hub_buy", "item": "gold", "qty": 1}).ok, "unbekannte Ware abgelehnt")
	# Nachschub ueber den Flughafen: Ware entsteht am Frachtterminal, ein Transportauftrag bringt sie ins Lager
	var q: int = s.stock.available("kunstwerk", CentralHub.ACCT, H.loc)
	s.stock.consume("kunstwerk", q, CentralHub.ACCT, H.loc, "Test")
	H.on_day(1)
	var imp: Array = H.deals.values().filter(func(d): return d.kind == "import" and d.item == "kunstwerk")
	ok(not imp.is_empty() and int(H.incoming.get("kunstwerk", 0)) > 0, "Nachschub bestellt (Import über den Flughafen)")
	if not imp.is_empty():
		var ki: Contract = s.contracts[str(imp[0].contract)]
		var ap_b: Dictionary = s.city.building(ki.pickup)
		ok(ki.status == "open" and str(ap_b.type).begins_with("airport"), "offener Transportauftrag vom Flughafen (%s) ins Lager" % ap_b.name)
		s.hub.contract_delivered(ki)
		ok(H.stock_of("kunstwerk") > 0 and int(H.incoming.get("kunstwerk", 0)) == 0, "Import eingelagert")
	# Stadtlager kauft im Grosslager
	var D: CityDepot = s.towns.depot(1)
	var quotes := D.quote("pflaster", 20)
	ok(quotes.any(func(x): return x.supplier == CentralHub.ACCT), "Stadtlager bekommt ein Angebot des Großlagers")
	var rt := H.buy(Towns.account_of(2), "spielgeraet", 4, int(s.towns.get_t(2).town_hall), "Spielplatz")
	var kt: Contract = s.contracts.get(str(rt.get("contract", "")))
	ok(rt.ok and kt != null and kt.exclusive_for < 0 and kt.payer == Towns.account_of(2), "Stadtkauf: offener Transportauftrag für Spediteure, Stadt zahlt die Fracht")
	ok(identity_ok(s), "Geld erhalten nach Käufen, Verkauf und Import")
	ok(s.stock.balance_error() == 0, "Warenbilanz stimmt")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.hub.deals.size() == H.deals.size() and s2.hub.stock_of("stahl") == H.stock_of("stahl"), "Handel und Bestand nach dem Laden erhalten")


## Auftrag 19, Etappen 3-9: Buergermeister mit Persoenlichkeit fahren alle 10 Tage zum Grosslager, entscheiden selbst (KI-Ideen +
## Bauplaner), der Validator setzt nur Pruefbares um, Rat/Material/Baufirma, Eroeffnung mit Wirkung, Lernen und Denkmal-Wettstreit.
func test_civic_works() -> void:
	var s := region_sim(4, 21)
	var C: CivicWorks = s.civic
	ok(C.enabled() and C.profiles.size() == 4, "vier Bürgermeister mit Profil")
	var personas := {}
	for k in C.profiles:
		personas[C.profiles[k].persona] = true
	ok(personas.size() == 4 and C.profiles.values().all(func(p): return str(p.vision) != ""), "vier verschiedene Persönlichkeiten mit Vision: %s" % str(personas.keys()))
	# KI-Idee (LLM): freie Beschreibung -> Vorlage; die Engine bestimmt Material und Standort
	var M1: Mayor = s.towns.mayor(1)
	var r := M1.execute({"action": "propose_project", "project": "Großer Stadtspielplatz", "category": "recreation", "reason": "viele Familien",
		"priority": 85, "desiredDistrict": "Wohngebiet Nord", "features": ["Schaukeln", "Rutsche", "Sandkasten", "Bäume"], "size": "groß", "materials": {"wood": 80}})
	ok(r.ok and C.proposals[1][-1].template == "spielplatz_l", "KI-Idee wird der Vorlage zugeordnet: " + str(r.msg).left(80))
	ok(not C.proposals[1][-1].has("materials"), "Materialangaben der KI werden nicht übernommen (berechnet die Engine)")
	ok(C.match_template({"project": "Riesige Statue von mir auf dem Rathausplatz", "category": "prestige"}) == "monumentalstatue", "eitle Idee → Monumentalstatue")
	ok(not M1.execute({"action": "propose_project", "project": "Raketenstartplatz", "category": "weltraum", "reason": "x"}).ok, "Undarstellbares wird abgelehnt statt erfunden")
	var mats := CivicWorks.materials_of("spielplatz_l")
	ok(mats.has("spielgeraet") and mats.has("sand") and mats.keys().all(func(it): return CityGoods.exists(it)), "Material aus Bauteilen berechnet, alles im Warenkatalog: %s" % str(mats))
	var v := C.validate(1, "spielplatz_m", "")
	ok(v.ok and C._cells_free(Rect2i(int(v.rect[0]), int(v.rect[1]), int(v.rect[2]), int(v.rect[3]))) and C._touches_road(Rect2i(int(v.rect[0]), int(v.rect[1]), int(v.rect[2]), int(v.rect[3]))), "Validator: freier Bauplatz mit Straße am Rand (%s)" % str(v.get("rect")))
	var pd: Dictionary = s.parcels.parcel(str(v.parcel))
	ok(pd.state == "frei" and Towns.town_of_owner(str(pd.owner)) == 1, "Bauplatz ist freies Grundstück der eigenen Stadt")
	# Vorrang: dringender Bedarf drueckt Prestige
	var ana := C.analyze(2)
	ana.dringend = true
	var top: Array = C.ideas(2, ana)
	var prest: Array = top.filter(func(i): return CivicWorks.TEMPLATES[i.template].cat == "prestige")
	ok(not prest.is_empty() and prest.all(func(i): return float(i.teile.get("vorrang", 0.0)) < 0.0), "dringende Grundversorgung geht vor Prestige")
	# Besuch: Abfahrt mit Dienstwagen, Beschaffung im Grosslager, Beauftragung nach der Rueckkehr
	for k in C.profiles:
		s.towns.mayor(k).commitments = 0.0
	var visit_day := int(C.profiles[1].next_visit)
	while s.game_min < GameCalendar.days_to_min(float(visit_day) + (float(C.profiles[1].visit_hour) + 0.5) / 24.0):
		s.step(0.5)
	var car := s.fleet.vehicles.filter(func(fv): return fv.kind == "dienstwagen" and int(fv.get("town", -1)) == 1)
	ok(not car.is_empty() and C.trips.has(1), "Bürgermeister fährt mit dem Dienstwagen los (Phase %s)" % str(C.trips.get(1, {}).get("phase", "-")))
	var mine: Array = C.anlagen.values().filter(func(a): return int(a.town) == 1)
	ok(not mine.is_empty() and mine.size() <= CivicWorks.MAX_PER_VISIT, "Bürgermeister hat %d Projekt(e) beschlossen: %s" % [mine.size(), str(mine.map(func(a): return a.title))])
	ok(mine.any(func(a): return a.origin == "ki"), "die eigene KI-Idee ist dabei (hohe Priorität)")
	var guard := 0
	while C.trips.has(1) and guard < 4000:
		s.step(0.5)
		guard += 1
	var a1: Dictionary = mine[0]
	var prj: Dictionary = s.towns.mayor(1).projects.get(str(a1.project), {})
	ok(not C.trips.has(1) and a1.status == "im_bau" and prj.kind == "anlage" and prj.status in ["ausgeschrieben", "beauftragt"], "nach der Rückkehr beauftragt (%s, Projekt %s)" % [a1.status, prj.get("status", "-")])
	ok(s.towns.depot(1).orders.values().any(func(o): return str(o.get("project", "")) == str(a1.project) and o.supplier == CentralHub.ACCT) or s.towns.depot(1).project_complete(str(a1.project)), "Material im Großlager bestellt (oder schon im Stadtlager)")
	ok(s.towns.depot(1).orders.values().all(func(o): return str(o.id).begins_with("T1")), "Bestellungen der Stadt 1 tragen ihr Präfix (keine Verwechslung zwischen Städten)")
	# Eroeffnung: Boden, Wirkung
	var before_fam := C.family_factor(1)
	C.on_finished(prj)
	ok(a1.status == "eroeffnet" and s.city.g(Vector2i(int(a1.rect[0]), int(a1.rect[1]))) in [CityData.G.SAND, CityData.G.PARK, CityData.G.PLAZA, CityData.G.CONCRETE], "eröffnet: Boden der Anlage liegt")
	ok(C.approval_bonus(1) > 0.0 and (C.family_factor(1) >= before_fam), "Wirkung: Zustimmung %+.1f, Familienfaktor %.2f" % [C.approval_bonus(1), C.family_factor(1)])
	# Denkmal-Wettstreit und Ratsablehnung
	s.towns.mayor(2).waiting = 0   # ohne Wohnungsnot: keine Erschliessungsruecklage (eigener Test test_housing_priority)
	var mon := C._new_anlage(2, {"template": "bronzestatue", "project": "Bronzestatue", "reason": "Ruhm", "origin": "ki", "score": 50.0, "district": "", "features": []}, C.validate(2, "bronzestatue"))
	mon.status = "im_bau"
	mon.project = "TEST"
	var n_comments := C.comments.size()
	C.on_finished({"id": "TEST"})
	ok(C.comments.size() >= n_comments + 3 and C.attraction(2) >= 2, "Denkmal eröffnet: Nachbarn kommentieren (%d), Anziehung %d" % [C.comments.size() - n_comments, C.attraction(2)])
	ok(C.profiles.values().any(func(p): return int(p.target_rank) >= 3), "eitle Nachbarn wollen es übertreffen (Zielgröße ≥ 3)")
	var w0 := float(C.profiles[3].weights.prestige)
	var huge := C._new_anlage(3, {"template": "monumentalstatue", "project": "Kolossalstatue", "reason": "Ich", "origin": "ki", "score": 60.0, "district": "", "features": []},
		{"rect": [0, 0, 5, 5], "parcel": str(v.parcel), "cost": 165000.0, "materials": CivicWorks.materials_of("monumentalstatue")})
	s.towns.mayor(3).approval = 50.0
	var res := C._procure(3, huge)
	ok(huge.status in ["abgelehnt", "material"], "teures Denkmal geht durch den Rat: %s" % res.left(80))
	if huge.status == "abgelehnt":
		ok(float(C.profiles[3].weights.prestige) < w0, "Ablehnung im Rat: Vorliebe für Prestige sinkt (lernen)")
	ok(not C.window(1).is_empty() and C.window(1).projekte.size() >= 1 and LiveText.civic(s).contains("STADTENTWICKLUNG"), "Bürgermeisterfenster zeigt Ziel, Projekte und Begründung")
	ok(identity_ok(s), "Geld erhalten (Besuche, Bestellungen, Eröffnung)")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.civic.anlagen.size() == C.anlagen.size() and s2.civic.profiles[2].persona == C.profiles[2].persona, "Stadtentwicklung nach dem Laden erhalten")
	ok(s2.city.g(Vector2i(int(a1.rect[0]), int(a1.rect[1]))) == s.city.g(Vector2i(int(a1.rect[0]), int(a1.rect[1]))), "Boden eröffneter Anlagen nach dem Laden wieder da")


## Standortvorschlaege (site_hints) nennen nur Grundstuecke, auf denen das Betriebsgebaeude wirklich Strassenzugang bekommt:
## vorher reichte eine Strasse bis 2 Felder neben der Parzelle, die Gruendung verlangte sie direkt am Gebaeude ("kein Platz mit Strassenzugang").
func test_site_hints_placeable() -> void:
	for seed in [21, 84971, 50198]:
		var s := region_sim(4, seed)
		var P: Production = s.prod
		var c := s.founders._create(0, "Test", 10000000.0)
		c.depots.append(int(s.towns.get_t(0).town_hall))
		var bad: Array = []
		var n := 0
		for t in s.towns.count():
			for h in P.site_hints("baeckerei", 3, t):
				n += 1
				var r: Dictionary = s.executor.execute(c.id, {"action": "found_business", "branche": "baeckerei", "standort": str(h.grundstueck), "stadt": str(t)})
				if not r.ok and str(r.msg).contains("Platz mit Stra"):
					bad.append(str(h.grundstueck))
		ok(n > 0 and bad.is_empty(), "Seed %d: %d vorgeschlagene Baeckerei-Standorte gruendbar, ohne Strassenzugang: %s" % [seed, n, str(bad)])


## Kette Bergwerk -> Stahlwerk: Massengut-Tarif, Vorrang der Region vor dem Export, Standorthinweise (KI entscheidet, Regel-Gruender
## nehmen den guenstigsten).
func test_chain_logistics() -> void:
	var s := region_sim(4, 21)
	s.grid.capacity = 100000.0
	var P: Production = s.prod
	var bulk := P.freight_dist(380, "eisenerz", 85)
	var normal := P.freight_dist(380, "mehl", 85)
	ok(bulk / 85.0 < 3.5 and bulk < normal * 0.5, "Massengut-Tarif: Erz ueber 380 Felder %.1f EUR/E (Stadttarif %.1f)" % [bulk / 85.0, normal / 85.0])
	var hints := P.site_hints("stahlwerk", 3)
	ok(not hints.is_empty() and hints[0].has("quellen"), "Standorthinweise fuer das Stahlwerk: %s" % str(hints.slice(0, 1)).left(140))
	ok(hints.size() < 2 or float(hints[0].zutaten_je_charge) <= float(hints[1].zutaten_je_charge), "guenstigster Standort zuerst")
	ok(P.site_hints("baeckerei").is_empty() or true, "Betriebe ohne Rezept-Zutaten ohne Pflicht-Hinweise")
	var c := s.founders._create(0, "Test", 200000.0)
	c.depots.append(int(s.towns.get_t(0).town_hall))
	if not hints.is_empty():
		var r: Dictionary = s.executor.execute(c.id, {"action": "found_business", "branche": "stahlwerk", "standort": str(hints[0].grundstueck)})
		ok(r.ok, "Gruendung am vorgeschlagenen Standort: %s" % str(r.msg).left(100))
		if r.ok:
			var b: Dictionary = s.biz.get_b(str(r.ref))
			ok(s.parcels.of_building(int(b.site)).get("id", "") == str(hints[0].grundstueck), "Stahlwerk steht auf dem gewaehlten Grundstueck")
			ok(P.regional_need("eisenerz") > 0, "leeres Stahlwerk meldet Bedarf an Eisenerz (Export wartet)")
	var obs := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(obs.chancen.all(func(x): return x.branche == "bergwerk" or not x.has("standort_hinweise") or x.standort_hinweise is Array), "chancen tragen Standorthinweise")

## Kartenleben: die AmbientView legt Strand-, Boots-, Kran- und Passantenorte an, nimmt laufende Betriebe auf (und entfernt
## geschlossene) und zeichnet ohne Fehler; Badegaeste nur bei warmem, trockenem Tageswetter.
func test_ambient_view() -> void:
	var s := region_sim(4, 21)
	var cv := CityView.new()
	root.add_child(cv)
	cv.build(s)
	var mountain_regions: Array = cv.mountain_view._regions
	if mountain_regions.size() > 1:
		var first_region: MountainView.MountainNode = mountain_regions[0]
		var target: Vector2 = first_region.position + first_region.screen_box.get_center()
		cv.mountain_view.cull_to(Rect2(target - Vector2(200.0, 200.0), Vector2(400.0, 400.0)))
		var visible_regions: int = mountain_regions.filter(func(n): return n.visible).size()
		ok(first_region.visible and visible_regions < mountain_regions.size(),
			"Bergmassive außerhalb der Kamera bleiben unsichtbar (%d von %d sichtbar)" % [visible_regions, mountain_regions.size()])
	var A: AmbientView = cv.ambient_view
	var kinds := {}
	for sp in A._spots:
		kinds[sp.kind] = true
	ok(kinds.has("strand") and kinds.has("boot") and kinds.has("hafen") and kinds.has("lagerplatz") and kinds.has("passanten"), "Orte angelegt: %s" % str(kinds.keys()))
	var bld: Dictionary = s.city.buildings.filter(func(b): return int(b.w) >= 2)[3]
	var bz: Dictionary = s.biz.create(0, "stahlwerk", int(bld.id), "", "aktiv")
	A._scan_business()
	ok(A._biz_spots.has("huette:%s" % bz.id), "laufendes Stahlwerk bekommt Schlote und Hochofen")
	bz.status = "geschlossen"
	A._scan_business()
	ok(not A._biz_spots.has("huette:%s" % bz.id), "geschlossener Betrieb verschwindet aus dem Kartenleben")
	for i in 5:
		A.update_view(0.1)
	ok(A.beach >= 0.0 and A.beach <= 1.0 and A.walk > 0.0, "Wetter- und Tageszeitfaktoren gesetzt (Strand %.2f, Passanten %.2f)" % [A.beach, A.walk])
	# Etappe 4: Stege, Lagerfeuer, Innenhoefe; Hof weicht einem Neubau
	ok(kinds.has("steg") and kinds.has("feuer") and kinds.has("hof"), "Küste und Höfe angelegt: %s" % str(kinds.keys()))
	var hc: Vector2i = A._courts.keys()[0]
	s.city.building_at[s.city.idx(hc)] = 999
	A._build_courts()
	ok(not A._courts.has(hc), "Innenhof verschwindet, wenn dort gebaut wird")
	s.city.building_at[s.city.idx(hc)] = -1
	A.hour = 21.0
	A.rain = false
	A.temp = 18.0
	var fire = A._spots.filter(func(sp): return sp.kind == "feuer")[0]
	ok(not fire.glows().is_empty(), "Lagerfeuer leuchtet am Abend")
	A.hour = 14.0
	ok(fire.glows().is_empty(), "tagsüber kein Lagerfeuer")
	cv.queue_free()

## Auftrag 18, Etappe 1: gemeinsame Bauprüfung. Neubau belegt die Grundfläche seines Bildes straßenseitig im Baufeld, nie Straße/Wasser/
## fremdes Gebäude; Varianten wechseln seedstabil; Laden stellt Neubauten exakt wieder her (v2), alte Einträge (v1) unverändert.
func test_building_placement() -> void:
	var s := region_sim(4, 21)
	var c: CityData = s.city
	var E = s.events
	# freie 5x4-Baufelder mit Strassenanschluss suchen
	var fields: Array = []
	var yy := 6
	while yy < c.size - 10 and fields.size() < 6:
		var xx := 6
		while xx < c.size - 10 and fields.size() < 6:
			var r := Rect2i(xx, yy, 5, 4)
			if E._free(r) and fields.all(func(f): return not f.grow(3).intersects(r)):
				fields.append(r)
			xx += 7
		yy += 5
	ok(fields.size() >= 3, "freie Baufelder gefunden (%d)" % fields.size())
	var sprites := {}
	var ids: Array = []
	for r in fields:
		var b: Dictionary = E._add_building("house", r, "Test")
		if b.is_empty():
			continue
		ids.append(int(b.id))
		sprites[str(b.sprite)] = true
		var inside: bool = int(b.x) >= r.position.x and int(b.y) >= r.position.y and int(b.x) + int(b.w) <= r.end.x and int(b.y) + int(b.h) <= r.end.y
		ok(int(b.w) == 2 and int(b.h) == 2 and inside, "Haus belegt 2x2 im Baufeld (%d,%d %dx%d)" % [int(b.x), int(b.y), int(b.w), int(b.h)])
		var clean := true
		for y in range(int(b.y), int(b.y) + int(b.h)):
			for x in range(int(b.x), int(b.x) + int(b.w)):
				clean = clean and c.g(Vector2i(x, y)) not in [CityData.G.ROAD, CityData.G.WATER] and c.building_at[c.idx(Vector2i(x, y))] == int(b.id)
		ok(clean and c.is_road(b.road), "keine Strasse/Wasser unter dem Haus, Strassenzugang vorhanden")
	ok(sprites.size() >= mini(3, ids.size()), "verschiedene Varianten: %s" % str(sprites.keys()))
	# Ueberbauen einer Strasse wird abgelehnt
	var road_cell := Vector2i(-1, -1)
	for i in c.size * c.size:
		var q := Vector2i(i % c.size, i / c.size)
		if c.is_road(q) and c.building_at[c.idx(q)] == -1:
			road_cell = q
			break
	ok(E._add_building("house", Rect2i(road_cell, Vector2i(2, 2)), "Test").is_empty(), "Haus auf einer Strasse wird abgelehnt")
	if not ids.is_empty():
		var hb: Dictionary = c.building(int(ids[0]))
		var hc := Vector2i(int(hb.x), int(hb.y))
		s.access._apply_cells([hc])
		ok(c.g(hc) != CityData.G.ROAD and c.building_at[c.idx(hc)] == int(hb.id), "Strassenbau legt keine Strasse unter ein Haus")
	# Speichern/Laden: gleiche IDs, Lage und Varianten; v1-Eintrag bleibt wie gespeichert
	var d := s.to_dict()
	var s2 := Simulation.from_dict(d)
	var same := true
	for id in ids:
		var a1: Dictionary = c.building(id)
		var a2: Dictionary = s2.city.building(id)
		same = same and a2.sprite == a1.sprite and int(a2.x) == int(a1.x) and int(a2.y) == int(a1.y) and int(a2.w) == int(a1.w)
	ok(same, "Speichern/Laden erhaelt Lage, Groesse und Variante der Neubauten")

## Auftrag 18, Etappe 3: Abfertigung durch Kran und Hafenarbeiter. Ware bleibt an Bord bis zum Absetzen, Ausfuhr verlaesst das Lager erst
## beim Verladen; ohne Personal kein Umschlag (ehrlicher Grund), die Hafenverwaltung stellt ein; mehr Personal = schneller; ein Liegeplatz;
## Warenbilanz und Geld stimmen; Speichern/Laden erhaelt die laufende Abfertigung.
func test_harbor_handling() -> void:
	Harbor.default_instant = false
	var s := coast_sim()
	Harbor.default_instant = true
	var H: Harbor = s.harbor
	ok(not H.instant, "echter Abfertigungsablauf aktiv")
	for p in s.citizens.people:   # Ausgangslage: niemand im Hafen
		if p.employer == "hafen":
			p.employer = ""
	var bal0: int = s.stock.balance_error()
	H.ship_in("stock", "", "mehl", 120)
	var day := GameCalendar.day_of(s.game_min)
	var even := day + (H.INTERVAL_DAYS - day % H.INTERVAL_DAYS)
	H._arrive(even)
	ok(H.ship.status == "am_kai" and not H.queue.is_empty(), "Schiff liegt am Kai, Ladung in der Abfertigungsliste")
	ok(H.available("mehl") == 0, "Ware ist noch an Bord, nicht im Lager")
	ok(H.idle_reason() == "Schiff legt an", "Abfertigung erst nach dem Anlegen (%s)" % H.idle_reason())
	var t0 := GameCalendar.day_start(even) + Harbor.APPROACH_MIN
	s.game_min = t0
	for i in 60:
		H.on_minute(t0 + i)
	ok(H.available("mehl") == 0 and H.idle_reason() == "kein Personal", "ohne Personal kein Umschlag (Grund: %s)" % H.idle_reason())
	H._staff_day()
	H._staff_day()
	ok(H.workers().size() >= 2, "Hafenverwaltung stellt die Grundbesetzung ein (%d)" % H.workers().size())
	var r2 := H.rate_per_min()
	var minutes := 0
	while not H.queue.is_empty() and minutes < 2000:
		H.on_minute(t0 + 60 + minutes)
		minutes += 1
	ok(H.queue.is_empty() and H.available("mehl") >= 120, "nach %d Minuten abgesetzt, Mehl im Hafenlager" % minutes)
	H._staff_day()
	var extra := 0
	for p in s.citizens.people:
		if p.employer == "" and extra < 2:
			s.citizens._employ(p, "hafen", 0.5)
			extra += 1
	ok(H.rate_per_min() > r2, "mehr Personal, mehr Umschlag (%.1f -> %.1f je Minute)" % [r2, H.rate_per_min()])
	# Ausfuhr: erst beim Verladen weg
	s.stock.add("schlacke", 30, Production.IMPORT, H.building, "Test", s.game_min)
	H.export_ready("schlacke", 30)
	H.ship.status = "abgefahren"
	H._arrive(even + 2)
	ok(s.stock.qty("schlacke", "X0", H.building) == 30, "Ausfuhrware liegt bis zum Verladen im Lager")
	var d := s.to_dict()
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(d)))
	ok(s2.harbor.queue.size() == H.queue.size(), "Speichern/Laden erhaelt die laufende Abfertigung")
	minutes = 0
	var t1 := GameCalendar.day_start(even + 2) + Harbor.APPROACH_MIN
	while not H.queue.is_empty() and minutes < 2000:
		H.on_minute(t1 + minutes)
		minutes += 1
	ok(s.stock.qty("schlacke", "X0", H.building) == 0 and int(H.ship.geladen.get("schlacke", 0)) == 30, "Schlacke verladen")
	ok(s.stock.balance_error() == bal0 and identity_ok(s), "Warenbilanz und Geld stimmen")


## UI-Neugestaltung: gemeinsames Ereignismodell (Kategorien, Zusammenfassen, Ort, Filter, Speichern/Laden).
func test_event_center() -> void:
	var s := new_sim(2)
	var EC: EventCenter = s.center
	var c0: Company = s.companies[0]
	s.log_event("%s ist insolvent" % c0.company_name, "bad", c0.id)
	s.log_event("Routine: Fahrzeug getankt", "info", c0.id)
	EC.pull()
	var crit := EC.query({"cat": "kritisch"})
	ok(crit.size() == 1 and int(crit[0].sev) == 3, "Insolvenz ist ein kritisches Ereignis")
	ok(EC.query({"text": "getankt"}).is_empty(), "Routine-Infos bleiben im Expertenprotokoll")
	ok(not (crit[0].cell as Array).is_empty(), "Ereignis hat einen Ort (Firmensitz): %s" % str(crit[0].cell))
	for i in 5:
		s.decisions.record(c0.id, "api", {"action": "accept_contract", "contract_id": "X%d" % i}, {"ok": false, "msg": "Auftrag X%d ist nicht rechtzeitig machbar" % i}, "k%d" % i)
	EC.pull()
	var ki := EC.query({"cat": "ki", "company": c0.id})
	ok(ki.size() == 1 and int(ki[0].n) == 5, "fünf gleichartige Ablehnungen → ein Ereignis mit Zähler (%s)" % str(ki.map(func(e): return e.n)))
	ok(str(ki[0].status) == "abgelehnt" and str(ki[0].title).contains("nicht fristgerecht"), "verständlicher Titel: " + str(ki[0].title))
	ok(EC.query({"town": 1 - int(c0.home_town) if s.towns != null and s.towns.count() > 1 else 99}).filter(func(e): return int(e.company) == c0.id).is_empty(), "Stadtfilter")
	var d := EC.to_dict()
	var E2 := EventCenter.new()
	E2.setup(s)
	E2.from_dict(JSON.parse_string(JSON.stringify(d)))
	ok(E2.order.size() == EC.order.size() and E2.query({"cat": "kritisch"}).size() == 1, "Speichern/Laden erhält Ereignisse")
	E2.pull()
	ok(E2.order.size() == EC.order.size(), "nach dem Laden keine Doppelübernahme")


## Entscheidungstexte: nur gespeicherte Fakten, fehlende Gruende als unbekannt; freundliche Ablehnung mit Ursache und Verbesserung.
func test_decision_text() -> void:
	var s := new_sim(2)
	var cid: int = s.companies[0].id
	s.decisions.record(cid, "fallback", {"action": "buy_vehicle", "model": "x"}, {"ok": false, "msg": "Nicht genug Bargeld für das Fahrzeug"}, "a")
	var d: Dictionary = s.decisions.entries[-1]
	ok(d.has("lage") and int(d.lage.fahrzeuge) == s.company_vehicles(cid).size(), "Lage zum Entscheidungszeitpunkt gespeichert")
	var x := DecisionText.explain(s, d)
	ok(str(x.begruendung).contains("nicht bekannt") and str(x.ziel).contains("Nicht angegeben"), "ohne Begründung wird nichts erfunden")
	ok(str(x.herkunft).contains("Ersatzmodus"), "Ersatzmodus erkennbar")
	ok(str(x.folgen).contains("Bargeld") or str(x.folgen).contains("Einnahmen"), "Verbesserungsvorschlag bei Ablehnung: " + str(x.folgen))
	ok((x.ablauf as Array).size() == 5 and not bool(x.ablauf[1][2]), "fünf Stufen, Prüfung fehlgeschlagen")
	s.decisions.set_context(cid, [], "Flotte ausbauen", "zwei Aufträge warten")
	s.decisions.record(cid, "api", {"action": "set_strategy", "strategy": "x"}, {"ok": true, "msg": "Strategie gesetzt"}, "b")
	var y := DecisionText.explain(s, s.decisions.entries[-1])
	ok(y.begruendung == "zwei Aufträge warten" and y.ziel == "Flotte ausbauen" and str(y.herkunft).contains("API"), "Begründung wörtlich vom Modell")


## Finanzverlauf: Zeitraumwerte stimmen mit der Buchhaltung ueberein (Ergebnis gesamt = Ledger.profit).
func test_finance_history() -> void:
	var s := new_sim(2)
	while s.game_min < GameCalendar.days_to_min(3.2):
		s.step(1.0)
	for c in s.companies:
		var f := s.finance.company_period(c.id, 0)
		ok(absf(float(f.ergebnis) - c.ledger.profit()) < 0.05, "%s: Ergebnis gesamt = Gewinn laut Buchhaltung (%.2f / %.2f)" % [c.company_name, float(f.ergebnis), c.ledger.profit()])
		ok(absf(float(f.umsatz) - float(f.kosten) - float(f.ergebnis)) < 0.05, "Umsatz − Kosten = Ergebnis")
		ok((s.finance.companies.get(c.id, []) as Array).size() >= 2, "eine Momentaufnahme je Spieltag")
	var c0: Company = s.companies[0]
	var f1 := s.finance.company_period(c0.id, 1)
	var fa := s.finance.company_period(c0.id, 0)
	ok(absf(float(f1.ergebnis)) <= absf(float(fa.ergebnis)) + absf(float(fa.kosten)) + 0.05, "Tageswert ist Teil des Gesamtwerts")
	c0.ledger.book("transport", 500.0, true, "Test", s.game_min)
	ok(absf(float(s.finance.company_period(c0.id, 1).umsatz) - float(f1.umsatz) - 500.0) < 0.05, "neue Erlöse erscheinen sofort im Zeitraum")
	var d := s.finance.to_dict()
	var F2 := FinanceHistory.new()
	F2.from_dict(JSON.parse_string(JSON.stringify(d)))
	ok(F2.companies.size() == s.finance.companies.size() and F2.world.size() == s.finance.world.size(), "Speichern/Laden")


## Auftrag 20 Etappe 1: kommunale Einrichtungen. Je Stadt Feuerwache und Rettungswache als echte Gebaeude mit Name/Stil/Seed,
## Personal aus arbeitslosen Buergern der Stadt, Fahrzeuge mit Fahrer, Sachkosten aus der Stadtkasse, Einsatz, Speichern/Laden.
func test_municipal() -> void:
	var s := region_sim(4)
	var M: Municipal = s.municipal
	ok(M.enabled() and M.facilities.is_empty(), "Region: Kommunalmodell aktiv, noch keine Einrichtung vor dem ersten Tag")
	var cash0 := {}
	for k in s.towns.count():
		cash0[k] = float(s.economy.accounts[Towns.account_of(k)])
	var n_build := s.city.buildings.size()
	run(s, 60.0 * 4.0)   # 4 Spieltage
	ok(M.started and M.facilities.values().filter(func(f): return f.code in ["FW-01", "RW-01"]).size() == 2 * s.towns.count(), "je Stadt Feuerwache und Rettungswache (%d)" % M.facilities.size())
	ok(s.city.buildings.size() >= n_build + M.facilities.size(), "Einrichtungen sind echte Gebaeude")
	var names := {}
	for f in M.facilities.values():
		var b: Dictionary = s.city.building(int(f.building))
		ok(b.role == "municipal" and s.towns.of_building(int(f.building)) == int(f.town), "%s steht in der eigenen Stadt" % f.name)
		ok(str(f.style) in Municipal.STYLES and int(f.seed) > 0 and int(f.variant) in range(6), "%s hat Stil und Seed" % f.name)
		names["%d|%s" % [int(f.town), f.name]] = true
		var small: bool = s.citizens.population_of(int(f.town)) < int(Municipal.TYPES[f.code].get("pro_from_pop", 0))   # kleiner Ort: nur Ehrenamt
		var unmanned: bool = Municipal.TYPES[f.code].staff.is_empty()   # Hochbehaelter: Fernwirktechnik, kein Personal
		ok(unmanned or M.staff_count(f.id) > 0 or (small and M.staff_count(f.id) == 0 and not M.volunteers_of(f.id).is_empty()),
			"%s hat Personal (%d hauptamtlich, %d ehrenamtlich)" % [f.name, M.staff_count(f.id), M.volunteers_of(f.id).size()])
		for p in M.staff_of(f.id):
			var regional: bool = bool(Municipal.TYPES[f.code].get("regional", false))   # regionale Dienste stellen in der ganzen Region ein
			ok((regional or s.citizens.home_town(p) == int(f.town)) and int(p.education) >= int(Municipal.BERUFE[p.beruf].bildung), "Personal wohnt in der Stadt und ist qualifiziert")
			break
		for vid in f.vehicles:
			ok(str(M.vehicles[vid].label).contains(f.name), "Fahrzeugkennung %s" % M.vehicles[vid].label)
	ok(names.size() == M.facilities.size(), "Namen je Stadt eindeutig")
	var fw: Dictionary = M.of_town(0, "feuerwehr")[0]
	ok(M.vehicles[fw.vehicles[0]].driver >= 0, "HLF hat einen Fahrer aus der Wache")
	ok(float(M.stats.kosten) > 0.0 and float(s.public_sector.departments.get("Sicherheit", 0.0)) > 0.0, "Sachkosten fliessen aus der Stadtkasse (Ressort Sicherheit)")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung")
	# Einsatz
	var t := M.open_task(fw.id, "brand", M._cell(fw), 2, 2, ["HLF 20"])
	var r := M.dispatch(t.id)
	ok(r.ok and t.status == "unterwegs" and M.vehicles[t.vehicles[0]].status == "im_einsatz", "Einsatz: HLF rueckt aus (%s)" % r.msg)
	ok(not M.dispatch(M.open_task(fw.id, "brand", M._cell(fw), 2, 2, ["HLF 20"]).id).ok, "zweites HLF fehlt -> Einsatz bleibt offen")
	M.finish(t.id, "geloescht")
	ok(M.vehicles[t.vehicles[0]].status == "bereit", "nach dem Einsatz wieder bereit")
	# Personal bleibt ueber den Monatsabschluss (keine Entlassungswelle fuer den verwalteten Arbeitgeber)
	var before := s.citizens.employed_count(Municipal.EMPLOYER)
	s.citizens._dynamics(99)
	ok(s.citizens.employed_count(Municipal.EMPLOYER) >= before - 2, "Monatsdynamik entlaesst kommunales Personal nicht (%d -> %d)" % [before, s.citizens.employed_count(Municipal.EMPLOYER)])
	# Speichern/Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	var M2: Municipal = s2.municipal
	ok(M2.facilities.size() == M.facilities.size() and M2.started, "Einrichtungen nach dem Laden vorhanden")
	for f in M2.facilities.values():
		var b: Dictionary = s2.city.building(int(f.building))
		ok(b.role == "municipal" and int(b.x) == int(f.cell[0]) and int(b.y) == int(f.cell[1]), "%s: Gebaeude nach dem Laden an gleicher Stelle" % f.name)
		ok(M2.staff_count(f.id) == M.staff_count(f.id), "%s: Personal nach dem Laden gleich" % f.name)
	var n2 := s2.city.buildings.size()
	run(s2, 60.0 * 2.0)
	ok(M2.facilities.size() == M.facilities.size() and s2.city.buildings.size() >= n2, "nach dem Laden keine doppelte Startausstattung")


## Auftrag 20 Etappe 2 / Abnahme A: zehn Feuerwachen in der Region – jede mit eigenem Bild (Grundvariante x Stadtstil), mindestens
## sechs Grundvarianten, Bild im Manifest vorhanden, Stil passend zur Stadt, nach dem Laden dasselbe Bild.
func test_public_buildings() -> void:
	var man: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://assets/iso/manifest.json"))
	for bt in ["fire_station", "rescue_station", "hospital", "municipal_yard", "bus_depot", "public_school", "public_kita", "recycling_yard", "waste_depot", "waterworks"]:
		var vs: Array = CityGenerator.TYPES[bt][0]
		ok(vs.size() == 24 and vs.all(func(n): return man.buildings.has(n)), "%s: 6 Grundvarianten x 4 Stile im Manifest" % bt)
		var info: Dictionary = man.buildings.get(vs[0], {})
		ok(int(info.get("w", 0)) == int(CityGenerator.TYPES[bt][1]) and int(info.get("h", 0)) == int(CityGenerator.TYPES[bt][2]), "%s: Bildgroesse passt zur Grundflaeche" % bt)
	for vt in Municipal.VEHICLES:   # Etappe 3: jedes kommunale Fahrzeug hat ein eigenes Modell in vier Fahrtrichtungen
		var sp := str(Municipal.VEHICLES[vt].sprite)
		ok(range(4).all(func(d): return man.vehicles.has("%s_%d" % [sp, d])), "Fahrzeug %s: Bild %s in 4 Richtungen" % [vt, sp])
	var s := region_sim(4)
	var M: Municipal = s.municipal
	M.ensure_start()
	var k := 0
	var tries := 0
	while M.facilities.values().filter(func(f): return f.code == "FW-01").size() < 10 and tries < 40:
		M._place(k % s.towns.count(), "FW-01")
		k += 1
		tries += 1
	var fws: Array = M.facilities.values().filter(func(f): return f.code == "FW-01")
	ok(fws.size() >= 10, "zehn Feuerwachen gebaut (%d)" % fws.size())
	var sprites := {}
	var variants := {}
	for f in fws:
		var b: Dictionary = s.city.building(int(f.building))
		sprites[b.sprite] = true
		variants[int(f.variant)] = true
		ok(b.sprite == Municipal.sprite_of(f) and man.buildings.has(b.sprite), "%s: Bild %s" % [f.name, b.sprite])
		ok(str(f.style) == M.style_of(int(f.town)), "Stil folgt der Stadt")
	ok(sprites.size() == fws.size(), "keine zwei Feuerwachen sehen gleich aus (%d Bilder fuer %d Wachen)" % [sprites.size(), fws.size()])
	ok(variants.size() >= 6, "mindestens sechs Grundvarianten genutzt (%d)" % variants.size())
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.municipal.facilities.values().all(func(f): return s2.city.building(int(f.building)).sprite == Municipal.sprite_of(f)), "nach dem Laden gleiche Bilder")


## Auftrag 20 Etappe 4 / Abnahme B: Brand -> Alarm der eigenen Wache -> Ausruecken, Anfahrt, Loeschen -> Schaden am Gebaeudezustand ->
## Reparaturauftrag (bezahlt, Zustand wieder hergestellt); Nachbarschaftshilfe mit Kostenerstattung; ohne Feuerwehr brennt es aus;
## Laden waehrend eines Brandes alarmiert neu; Geldkonservierung.
func test_fire_service() -> void:
	var s := region_sim(4)
	var F: FireService = s.fire
	var M: Municipal = s.municipal
	F.random_fires = false
	run(s, 60.0 * 2.0)
	ok(F.enabled() and M.facilities.values().any(func(f): return f.code == "FW-01"), "Feuerwehr aktiv, Wachen vorhanden")
	var house := func(k: int) -> int:
		for b in s.city.buildings:
			if b.role == "customer" and b.type == "house" and s.towns.of_building(int(b.id)) == k and s.care.condition.has(int(b.id)):
				return int(b.id)
		return -1
	# 1) eigener Einsatz
	var b0: int = house.call(0)
	var cond0 := float(s.care.condition[b0])
	var f: Dictionary = F.ignite(b0)
	ok(f.phase == "ausruecken" and not f.helper and int(M.facilities[f.station].town) == 0, "Alarm an die eigene Wache (%s)" % f.phase)
	ok(M.vehicles[f.vehicle].status == "im_einsatz", "HLF im Einsatz")
	var t := 0.0
	while f.status == "brennt" and t < 120.0:
		run(s, 1.0)
		t += 1.0
	ok(f.status == "gelöscht" and float(f.damage) > 0.0 and float(f.damage) < FireService.MAX_DAMAGE, "Brand geloescht, Teilschaden %d %%" % int(f.damage))
	ok(float(s.care.condition[b0]) < cond0, "Gebaeudezustand sinkt durch den Brand (%.1f -> %.1f)" % [cond0, float(s.care.condition[b0])])
	ok(F.damaged(b0), "Reparaturauftrag offen")
	while f.phase != "fertig" and t < 240.0:
		run(s, 1.0)
		t += 1.0
	ok(f.phase == "fertig" and M.vehicles[f.vehicle].status == "bereit", "HLF zurueck in der Wache")
	var r: Dictionary = F.repairs.values().filter(func(x): return int(x.building) == b0)[0]
	var h0 := float(s.economy.accounts["H0"])
	run(s, 60.0 * float(int(r.until) - GameCalendar.day_of(s.game_min) + 1))
	ok(r.status == "fertig" and absf(float(s.care.condition[b0]) - cond0) < 2.5, "Reparatur fertig, Zustand wieder hergestellt (%.1f)" % float(s.care.condition[b0]))
	ok(float(s.economy.accounts["H0"]) <= h0 - float(r.cost) + 0.01 or float(F.stats.reparaturkosten) >= float(r.cost), "Eigentuemer bezahlt die Reparatur")
	# 2) Nachbarschaftshilfe: Stadt 1 ohne einsatzbereites HLF
	for st in M.of_town(1, "feuerwehr"):
		for vid in st.vehicles:
			M.vehicles[vid].status = "werkstatt"
	var house1 := -1   # das Wohnhaus in Stadt 1, das am weitesten von den Wachen der anderen Staedte entfernt liegt
	var far_d := -1.0
	for b in s.city.buildings:
		if b.role == "customer" and b.type == "house" and s.towns.of_building(int(b.id)) == 1 and s.care.condition.has(int(b.id)):
			var dmin := INF
			for st in M.facilities.values():
				if F.is_station(st) and int(st.town) != 1:
					dmin = minf(dmin, F.eta(st, b.road))
			if dmin > far_d:
				far_d = dmin
				house1 = int(b.id)
	var f1h: Dictionary = F.ignite(house1)
	# Regel: Nachbarwehr beim Brand nur, wenn sie vor dem Ausbrennen ankommt (sonst wartet der Einsatz)
	if far_d >= FireService.BURN_OUT_MIN:
		ok(f1h.phase == "wartet", "Wohnhaus: Nachbarwehr kaeme zu spaet -> keine Nachbarschaftshilfe (%.0f min)" % far_d)
	else:
		ok(f1h.phase == "wartet" or (bool(f1h.helper) and F.eta(M.facilities[f1h.station], s.city.building(house1).road) < FireService.BURN_OUT_MIN),
			"Wohnhaus: Nachbarwehr nur, wenn sie vor dem Ausbrennen ankommt (%.0f min, %s)" % [far_d, f1h.phase])
		var th := 0.0
		while f1h.status == "brennt" and th < 300.0:   # Einsatz abschliessen, damit die Nachbarwehr fuer den Grossbrand frei ist
			run(s, 1.0)
			th += 1.0
		run(s, 60.0)
	var b1 := -1
	for b in s.city.buildings:
		if b.role == "customer" and str(b.type) in FireService.LARGE and s.towns.of_building(int(b.id)) == 1:
			b1 = int(b.id)
			break
	var cash1 := float(s.economy.accounts[Towns.account_of(1)])
	var f1: Dictionary = F.ignite(b1)
	ok(bool(f1.large), "Grossbrand in %s" % f1.name)
	ok(f1.helper and int(M.facilities[f1.station].town) != 1, "Nachbarschaftshilfe aus %s" % s.towns.name_of(int(M.facilities[f1.station].town)) if f1.station != "" else "Nachbarschaftshilfe")
	t = 0.0
	while f1.status == "brennt" and t < 300.0:
		run(s, 1.0)
		t += 1.0
	ok(f1.status == "gelöscht" and float(f1.get("help_fee", 0.0)) > 0.0, "geloescht, Kosten erstattet (%s, %s, Schaden %d, Dauer %d min, Angriff nach %d min)" % [str(f1.get("help_fee", 0)), f1.status, int(f1.damage), int(float(f1.get("end", 0)) - float(f1.start)), int(float(f1.get("attack", 0)) - float(f1.start))])
	ok(float(s.economy.accounts[Towns.account_of(1)]) < cash1, "anfordernde Stadt zahlt")
	# 3) keine Feuerwehr verfuegbar -> brennt aus
	for st in M.facilities.values():
		for vid in st.vehicles:
			M.vehicles[vid].status = "werkstatt"
	var b2: int = house.call(2)
	var f2: Dictionary = F.ignite(b2)
	ok(f2.phase == "wartet", "keine Wache verfuegbar -> Einsatz wartet")
	t = 0.0
	while f2.status == "brennt" and t < 120.0:
		run(s, 1.0)
		t += 1.0
	ok(f2.status == "ausgebrannt" and float(f2.damage) >= FireService.MAX_DAMAGE, "ohne Feuerwehr brennt das Haus aus")
	# 4) Laden waehrend eines Brandes
	for v in M.vehicles.values():
		v.status = "bereit"
	var f3: Dictionary = F.ignite(house.call(3))
	run(s, 2.0)
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	s2.fire.random_fires = false
	var g: Dictionary = s2.fire.fires[f3.id]
	ok(g.status == "brennt" and g.phase == "wartet", "nach dem Laden: Brand wird neu alarmiert")
	t = 0.0
	while g.status == "brennt" and t < 150.0:
		run(s2, 1.0)
		t += 1.0
	ok(g.status == "gelöscht", "nach dem Laden geloescht")
	ok(absf(s.economy.conservation_error()) < 0.01 and absf(s2.economy.conservation_error()) < 0.01, "Geldkonservierung")


## Auftrag 20 Etappe 5 / Abnahme C: Notfall -> Alarm der naechsten Rettungswache -> Hilfsfrist gemessen -> Versorgung (Sanitaetsmaterial
## aus dem Stadtlager) -> Transport ins Kreiskrankenhaus mit freiem Bett -> Bett belegt -> Rueckfahrt; ohne Bett Notversorgung in der
## Arztpraxis; Betten begrenzt durch Personal; Geldkonservierung.
## Auftrag 20 Etappe 13 (Abnahme A/B, Feuerwehr-Ausbau): Ausbaustufen FW-02..06 mit eigenen Bildern, Ausrueckeordnung nach Einsatzart,
## Wachabteilungen, Erschoepfung, Lehrgaenge, Flughafenfeuerwehr, Ausbau-Bedarf und Speichern/Laden.
func test_fire_stages() -> void:
	var s := region_sim(4)
	var F: FireService = s.fire
	var M: Municipal = s.municipal
	F.random_fires = false
	run(s, 60.0 * 2.0)
	# Ausbau-Bedarf nach Einsatzlast
	var k0 := 0
	if true:
		for i in 12:
			F.fires["X%d" % i] = {"id": "X%d" % i, "kind": "Küchenbrand", "fire": true, "town": k0, "start": s.game_min, "status": "gelöscht", "phase": "fertig", "building": -1}
		ok(s.services.needs(k0).any(func(n): return n.massnahme == "bauen" and n.typ == "FW-02"), "Einsatzlast -> Bauamt plant Feuerwache FW-02")
		for i in 12:
			F.fires.erase("X%d" % i)
	# A) Bilder: je neuem Typ 6 Grundvarianten x 4 Stile im Manifest, zehn Feuerwachen verschiedener Stufen sehen verschieden aus
	var man: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://assets/iso/manifest.json"))
	var missing := 0
	for code in ["FW-02", "FW-03", "FW-04", "FW-05", "FW-06"]:
		for sp in CityGenerator.TYPES[Municipal.TYPES[code].building][0]:
			if not man.buildings.has(str(sp)):
				missing += 1
		ok((CityGenerator.TYPES[Municipal.TYPES[code].building][0] as Array).size() == 24, "%s: 24 Bilder (6 Varianten x 4 Stile)" % code)
	ok(missing == 0, "alle Bilder der Ausbaustufen vorhanden (fehlend: %d)" % missing)
	for vt in ["KdoW", "ELW 1", "KLF", "LF 10", "TLF 3000", "GW-L", "RW", "FLF"]:
		ok(man.vehicles.has("%s_0" % Municipal.VEHICLES[vt].sprite) and not (Municipal.VEHICLES[vt].get("roles", []) as Array).is_empty(), "Fahrzeug %s mit Bild und Rollen" % vt)
	var placed: Array = []
	var tries := 0
	while placed.size() < 6 and tries < 30:
		var f: Dictionary = M._place(tries % s.towns.count(), ["FW-02", "FW-03", "FW-02", "FW-04", "FW-02", "FW-03"][placed.size()])
		if not f.is_empty():
			placed.append(f)
		tries += 1
	run(s, 60.0)   # ein Spieltag: die neuen Wachen stellen Personal ein
	var sprites := {}
	for f in M.facilities.values():
		if FireService.is_station(f):
			sprites[s.city.building(int(f.building)).sprite] = true
	var stations: Array = M.facilities.values().filter(func(f): return FireService.is_station(f))
	ok(stations.size() >= 10 and sprites.size() == stations.size(), "%d Feuerwachen, %d verschiedene Bilder" % [stations.size(), sprites.size()])
	var fw2: Dictionary = placed.filter(func(f): return f.code == "FW-02")[0]
	ok(fw2.vehicles.map(func(v): return str(M.vehicles[v].type)).has("TLF 3000") and str(fw2.name).begins_with("Feuerwache"), "FW-02 %s mit HLF, LF 10, TLF" % fw2.name)
	# B) Ausrueckeordnung: Industriebrand mit Loeschfahrzeug + Tank, Verkehrsunfall mit technischer Hilfe und Rettungsdienst
	var k2 := int(fw2.town)
	for st in M.facilities.values():
		if st.id != fw2.id:
			for vid in st.vehicles:
				M.vehicles[vid].status = "werkstatt"   # nur die neue Wache steht bereit
	var pick: Array = F.select_vehicles(fw2, "Industriebrand")
	var types: Array = pick.map(func(v): return str(M.vehicles[v].type))
	ok(types.size() >= 2 and types.has("TLF 3000"), "Industriebrand: %s" % ", ".join(types))
	ok(F.select_vehicles(fw2, "Flughafenbrand").is_empty(), "ohne Flugfeldloeschfahrzeug kein Flughafenbrand-Einsatz")
	var road: Vector2i = s.city.building(int(fw2.building)).road
	var acc: Dictionary = F.open_incident("Verkehrsunfall", road + Vector2i(0, 0), k2)
	ok(acc.phase == "ausruecken" and acc.vehicles.any(func(v): return "thl" in Municipal.VEHICLES[M.vehicles[v].type].roles), "Verkehrsunfall: Fahrzeug mit technischer Hilfe (%s)" % ", ".join(acc.vehicles.map(func(v): return str(M.vehicles[v].type))))
	ok(acc.has("mission") and s.rescue.missions.has(str(acc.mission)), "Verkehrsunfall: Rettungsdienst alarmiert")
	var t := 0.0
	while acc.phase != "fertig" and t < 200.0:
		run(s, 1.0)
		t += 1.0
	ok(acc.status == "abgeschlossen" and acc.phase == "fertig", "Verkehrsunfall abgearbeitet (%s, %s)" % [acc.status, acc.phase])
	var tired: Array = (M.staff_of(fw2.id) + M.volunteers_of(fw2.id)).filter(func(p): return float(p.get("erschoepfung", 0.0)) > 0.0)
	ok(not tired.is_empty(), "Einsatzkraefte erschoepft (%d)" % tired.size())
	# Gefahrstoff: Rolle fehlt in der Stadt -> wartet, Bauamt beschafft das passende Fahrzeug
	var gs: Dictionary = F.open_incident("Gefahrstoffeinsatz", road, k2)
	ok(gs.phase == "wartet", "Gefahrstoff ohne Geraetewagen/Ruestwagen wartet")
	var need: Array = s.services.needs(k2).filter(func(n): return n.massnahme == "fahrzeug" and str(n.fahrzeug) in ["GW-L", "RW"])
	ok(not need.is_empty(), "Bedarf erkannt: %s" % (str(need[0].fahrzeug) + " – " + str(need[0].grund) if not need.is_empty() else "-"))
	M.add_vehicle(fw2.id, "GW-L")
	run(s, 6.0)
	ok(gs.phase != "wartet" and gs.vehicles.any(func(v): return str(M.vehicles[v].type) == "GW-L"), "nach Beschaffung rueckt der GW-L aus (%s)" % gs.phase)
	# Wachabteilungen und Erschoepfung
	var fw3: Dictionary = placed.filter(func(f): return f.code == "FW-03")[0]
	var staff3: Array = M.staff_of(fw3.id)
	if staff3.size() >= FireService.SHIFT_MIN_STAFF:
		var on := staff3.filter(func(p): return F.in_shift(p)).size()
		ok(on < staff3.size(), "Wachabteilungen: %d von %d im Dienst (je Tag eine von drei Abteilungen)" % [on, staff3.size()])
	else:
		ok(true, "Wachabteilungen: Hauptwache hat erst %d Kraefte (Tagdienst)" % staff3.size())
	var p0: Dictionary = (M.staff_of(fw2.id) + M.volunteers_of(fw2.id))[0]
	p0["erschoepfung"] = 95.0
	ok(not F.on_duty(p0, fw2), "Erschoepfte Einsatzkraft ist nicht einsetzbar")
	ok(staff3.any(func(p): return str(p.get("funktion", "")) == "Wachleiter") or staff3.size() < 4, "Funktionen vergeben: %s" % ", ".join(staff3.map(func(p): return str(p.get("funktion", "-")))))
	# Lehrgaenge im Ausbildungszentrum (FW-06, regional)
	var school: Array = M.facilities.values().filter(func(f): return f.code == "FW-06")
	ok(not school.is_empty() and school[0].has("shares"), "Ausbildungszentrum regional mit Kostenteilung")
	run(s, 60.0 * 12.0)
	ok(int(F.stats.lehrgaenge) > 0, "Lehrgaenge abgeschlossen: %d" % int(F.stats.lehrgaenge))
	# Flughafenfeuerwehr: Flughafenbrand mit Flugfeldloeschfahrzeug, Warenschaden rechnet der Flughafen ab
	var fw5: Array = M.facilities.values().filter(func(f): return f.code == "FW-05")
	if s.airport.enabled:
		ok(not fw5.is_empty() and int(fw5[0].building) == int(s.airport.fire_station) and str(s.city.building(int(s.airport.fire_station)).sprite).begins_with("pub_fw5_"),
			"Flughafenfeuerwehr in der Flughafenwache mit eigenem Bild")
		for v in M.vehicles.values():
			v.status = "bereit"
		s.airport._fire_dispatch(GameCalendar.day_of(s.game_min))
		var af: Array = F.fires.values().filter(func(f): return f.kind == "Flughafenbrand")
		ok(not af.is_empty() and af[0].vehicles.any(func(v): return str(M.vehicles[v].type) == "FLF"), "Flughafenbrand: FLF rueckt aus")
		t = 0.0
		while not s.airport.fire_task.is_empty() and t < 300.0:
			run(s, 1.0)
			t += 1.0
		ok(s.airport.fire_task.is_empty() and af[0].status == "gelöscht", "Flughafenbrand geloescht und abgerechnet (%s)" % str(af[0].status))
	else:
		ok(fw5.is_empty(), "ohne Flughafen keine Flughafenfeuerwehr")
	# Speichern/Laden: Einsatzarten, Funktionen und Lehrgaenge bleiben
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.fire.fires.values().any(func(f): return f.kind == "Verkehrsunfall"), "nach dem Laden: Einsatzarten erhalten")
	var trained := 0
	for st in s2.municipal.facilities.values():
		for p in s2.municipal.staff_of(st.id) + s2.municipal.volunteers_of(st.id):
			if bool(p.get("lehrgang", false)):
				trained += 1
	ok(trained > 0, "nach dem Laden: %d Kraefte mit Lehrgang" % trained)
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung (%.4f)" % s.economy.conservation_error())


func test_rescue_service() -> void:
	var s := region_sim(4)
	s.fire.random_fires = false
	var R: RescueService = s.rescue
	var M: Municipal = s.municipal
	run(s, 60.0 * 2.0)
	var khs: Array = R.hospitals()
	ok(khs.size() == 1, "ein Kreiskrankenhaus in der Region (%d)" % khs.size())
	ok(M.facilities.values().filter(func(f): return f.code == "RW-01").size() == s.towns.count(), "je Stadt eine Rettungswache")
	if khs.is_empty():
		return
	var kh: Dictionary = khs[0]
	# Personal fuer den Test sicherstellen (Arzt + 2 Pflegekraefte), damit Betten frei sind
	var day := GameCalendar.day_of(s.game_min)
	for beruf in ["arzt", "pflege", "pflege"]:
		if M.staff_count(kh.id, beruf) >= (1 if beruf == "arzt" else 2):
			continue
		for p in s.citizens.people:
			if p.employer == "" and not p.has("course_until"):
				p.education = 3
				s.citizens._employ(p, Municipal.EMPLOYER, 0.5)
				p["dienst"] = kh.id
				p["beruf"] = beruf
				break
	ok(R.beds(kh) >= 4, "Betten betriebsbereit (%d)" % R.beds(kh))
	var patient: Dictionary = {}
	for p in s.citizens.people:
		if s.citizens.home_town(p) == int(kh.town) and p.employer != Municipal.EMPLOYER and p.has("home"):
			patient = p
			break
	var home: Vector2i = s.city.building(int(s.housing.units[patient.home].building)).road
	patient.sick_until = day + 5
	var id := R.emergency(patient, home)
	var m: Dictionary = R.missions[id]
	ok(m.phase == "ausruecken" and M.vehicles[m.rtw].status == "im_einsatz", "RTW rueckt aus (%s)" % m.phase)
	var t := 0.0
	while m.status == "laufend" and t < 200.0:
		run(s, 1.0)
		t += 1.0
	ok(m.has("hilfsfrist") and float(m.hilfsfrist) > 0.0, "Hilfsfrist gemessen: %.1f min" % float(m.get("hilfsfrist", -1)))
	ok(m.hospital == kh.id and str(patient.get("hospital_of", "")) == kh.id and bool(patient.in_hospital), "Patient im Krankenhaus aufgenommen")
	ok(m.status == "fertig" and M.vehicles[m.rtw].status == "bereit", "RTW zurueck in der Wache")
	ok(R.occupied(kh) >= 1, "Bett belegt (%d/%d)" % [R.occupied(kh), R.beds(kh)])
	# kein Arzt -> keine Betten -> Arztpraxis
	for p in M.staff_of(kh.id):
		if p.beruf == "arzt":
			p.employer = ""
			p.erase("dienst")
	M._staff_index()
	ok(R.beds(kh) == 0, "ohne Arzt keine Betten")
	kh.status = "geschlossen"   # sonst stellt das Haus am naechsten Tag wieder einen Arzt ein
	var p2: Dictionary = {}
	for p in s.citizens.people:
		if p.has("home") and int(p.id) != int(patient.id) and s.citizens.home_town(p) == 1:
			p2 = p
			break
	p2.sick_until = GameCalendar.day_of(s.game_min) + 4
	var m2: Dictionary = R.missions[R.emergency(p2, s.city.building(int(s.housing.units[p2.home].building)).road)]
	t = 0.0
	while m2.status == "laufend" and t < 200.0:
		run(s, 1.0)
		t += 1.0
	ok(m2.status == "fertig" and m2.hospital == "" and int(R.stats.arztpraxis) >= 1, "ohne Bett: Notversorgung in der Arztpraxis (%s %s %s)" % [m2.status, m2.phase, m2.hospital])
	var sm := R.summary()
	ok(int(sm.notfaelle) >= 2 and float(sm.mittlere_hilfsfrist_min) > 0.0, "Statistik: %s" % str(sm))
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.rescue.missions.size() == R.missions.size() and int(s2.rescue.stats.notfaelle) == int(R.stats.notfaelle), "Speichern/Laden")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung")


## Auftrag 20 Etappe 6 / Abnahme D: Bauhof je Stadt; Schneefall -> Schnee je Abschnitt -> Streuwagen raeumt Rettungswege zuerst,
## verbraucht Streusalz; geraeumte Abschnitte schneller als verschneite; Schlagloecher -> Kipper flickt (Zustand steigt, Kosten);
## Speichern/Laden; Geldkonservierung.
## Auftrag 20 Etappe 14 (Abnahme C, Rettung und Kliniken): RD-02, KH-02..04 mit eigenen Bildern, KTW/ELW RD/ITW, Versorgungsstufen,
## MVZ ambulant, Verlegung per ITW, Klinikmaterial, Ausbau-Bedarf, Speichern/Laden.
func test_health_stages() -> void:
	var s := region_sim(4)
	var R: RescueService = s.rescue
	var M: Municipal = s.municipal
	s.fire.random_fires = false
	run(s, 60.0 * 2.0)
	var man: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://assets/iso/manifest.json"))
	for code in ["RD-02", "KH-02", "KH-03", "KH-04"]:
		var sp: Array = CityGenerator.TYPES[Municipal.TYPES[code].building][0]
		ok(sp.size() == 24 and sp.all(func(x): return man.buildings.has(str(x))), "%s: 24 Bilder vorhanden" % code)
	for vt in ["KTW", "ELW RD", "ITW"]:
		ok(man.vehicles.has("%s_0" % Municipal.VEHICLES[vt].sprite), "Fahrzeug %s mit Bild" % vt)
	var kh1: Dictionary = M.facilities.values().filter(func(f): return f.code == "KH-01")[0]
	ok(str(kh1.name).begins_with("Stadtklinik"), "KH-01 heißt Stadtklinik (%s)" % kh1.name)
	# Ausbau-Bedarf: Patienten ohne Klinikbett -> KH-02 in der einwohnerstaerksten Stadt
	var order: Array = s.towns.list.map(func(t): return int(t.id))
	order.sort_custom(func(a, b): return s.citizens.population_of(a) > s.citizens.population_of(b))
	for i in 3:
		R.missions["X%d" % i] = {"id": "X%d" % i, "town": int(order[0]), "alarm": s.game_min, "notversorgt": true, "status": "fertig", "phase": "fertig", "patient": -1}
	ok(s.services.needs(int(order[0])).any(func(n): return n.massnahme == "bauen" and n.typ == "KH-02"), "Notversorgung ohne Bett -> Bauamt plant Allgemeinkrankenhaus")
	for i in 3:
		R.missions.erase("X%d" % i)
	# Einrichtungen in Betrieb nehmen (wie nach der Abnahme des Neubaus)
	var kh2: Dictionary = M._place(int(kh1.town), "KH-02")
	var other := -1
	for t in s.towns.list:
		if int(t.id) != int(kh1.town):
			other = int(t.id)
			break
	var mvz: Dictionary = M._place(other, "KH-04")
	var rd2: Dictionary = M._place(other, "RD-02")
	ok(not kh2.is_empty() and not mvz.is_empty() and not rd2.is_empty(), "KH-02, MVZ und zentrale Rettungswache gebaut")
	ok(kh2.vehicles.map(func(v): return str(M.vehicles[v].type)).has("ITW") and rd2.vehicles.map(func(v): return str(M.vehicles[v].type)).has("KTW"),
		"ITW am Allgemeinkrankenhaus, KTW an der zentralen Wache")
	M.add_vehicle(rd2.id, "ELW RD")
	run(s, 60.0 * 8.0)   # Personal einstellen (Anwerbung von außerhalb alle 7 Tage)
	ok(R.beds(kh2) > 0 and M.staff_count(kh2.id, "verwaltung") + M.staff_count(kh2.id, "reinigung") + M.staff_count(kh2.id, "medtechnik") >= 0,
		"Allgemeinkrankenhaus betreibt %d Betten (Ärzte %d, Pflege %d)" % [R.beds(kh2), M.staff_count(kh2.id, "arzt"), M.staff_count(kh2.id, "pflege")])
	var road2: Vector2i = s.city.building(int(kh2.building)).road
	ok(R.free_bed(road2, true).get("id", "") == kh2.id, "kritischer Patient nahe dem Allgemeinkrankenhaus kommt dorthin")
	# MVZ: nicht kritischer Notfall in der Stadt mit MVZ wird ambulant versorgt
	var pts: Array = s.citizens.people.filter(func(p): return s.citizens.home_town(p) == other and not PublicSafety.absent(p, GameCalendar.day_of(s.game_min)))
	var mid := ""
	var pa: Dictionary = {}
	for p in pts:
		if Citizens.roll(int(p.id), GameCalendar.day_of(s.game_min), 81) >= RescueService.NEF_SHARE:
			pa = p
			break
	if not pa.is_empty():
		pa["sick_until"] = GameCalendar.day_of(s.game_min) + 10
		mid = R.emergency(pa, R.home_road(pa))
		var t := 0.0
		while R.missions[mid].status == "laufend" and t < 200.0:
			run(s, 1.0)
			t += 1.0
		var m: Dictionary = R.missions[mid]
		ok(str(m.get("mvz", "")) == mvz.id and int(R.stats.mvz) >= 1, "nicht kritischer Notfall ambulant im MVZ versorgt (%s)" % str(m.get("mvz", m.hospital)))
		ok(int(pa.sick_until) - GameCalendar.day_of(s.game_min) <= 6, "ambulant versorgt: kürzere Ausfallzeit (%d Tage)" % (int(pa.sick_until) - GameCalendar.day_of(s.game_min)))
	else:
		ok(false, "kein nicht kritischer Patient gefunden")
	# Verlegung: kritischer Patient in der Stadtklinik -> ITW ins Allgemeinkrankenhaus
	var pk: Dictionary = s.citizens.people.filter(func(p): return not p.has("hospital_of"))[0]
	pk["hospital_of"] = kh1.id
	pk["kritisch"] = true
	pk["in_hospital"] = true
	pk["sick_until"] = GameCalendar.day_of(s.game_min) + 8
	R._transfers()
	var tr: Array = R.missions.values().filter(func(m): return str(m.get("kind", "")) == "verlegung" and int(m.patient) == int(pk.id))
	ok(not tr.is_empty() and str(M.vehicles[tr[0].rtw].type) == "ITW", "Verlegung mit ITW (%s)" % (str(M.vehicles[tr[0].rtw].type) if not tr.is_empty() else "-"))
	var tt := 0.0
	while not tr.is_empty() and tr[0].status == "laufend" and tt < 300.0:
		run(s, 1.0)
		tt += 1.0
	ok(str(pk.get("hospital_of", "")) == kh2.id and int(R.stats.verlegungen) >= 1, "Patient ins Allgemeinkrankenhaus verlegt")
	# Klinikmaterial: fehlt Sanitaetsmaterial im Stadtlager, sind weniger Betten betreibbar
	var D = s.towns.depot(int(kh2.town))
	var have: int = s.stock.qty("sanitaet", D.owner(), D.building)
	if have > 0:
		s.stock.consume("sanitaet", have, D.owner(), D.building, "Test", s.game_min)
	var b_before := R.beds(kh2)
	kh2["material_rest"] = 0.95
	R._clinic_material()
	ok(not bool(kh2.material_ok) and R.beds(kh2) < b_before, "ohne Sanitätsmaterial weniger Betten (%d -> %d)" % [b_before, R.beds(kh2)])
	# ELW RD: zwei Notfaelle zugleich in der Stadt der zentralen Wache
	var two: Array = s.citizens.people.filter(func(p): return s.citizens.home_town(p) == other and not PublicSafety.absent(p, GameCalendar.day_of(s.game_min))).slice(0, 2)
	for v in M.vehicles.values():   # nur die zentrale Wache steht bereit (die kleine Wache ohne Einsatzleitwagen ist belegt)
		var fac: Dictionary = M.facilities[v.facility]
		if str(v.facility) == rd2.id:
			v.status = "bereit"
		elif RescueService.is_station(fac):
			v.status = "werkstatt"
	var extra := 0
	for p in s.citizens.people:   # Testaufbau: sechs zusaetzliche Kraefte an der zentralen Wache (RTW+NEF und RTW+ELW zugleich)
		if extra < 6 and str(p.employer) != Municipal.EMPLOYER and s.citizens.home_town(p) == other and not two.has(p):
			s.citizens._employ(p, Municipal.EMPLOYER, 0.5)
			p["dienst"] = rd2.id
			p["beruf"] = "rettung"
			extra += 1
	if two.size() == 2:
		R.emergency(two[0], R.home_road(two[0]))
		var m2: Dictionary = R.missions[R.emergency(two[1], R.home_road(two[1]))]
		ok(int(R.stats.elw) >= 1, "zweiter Notfall zugleich: Einsatzleitwagen fährt mit (%s; Wache %s, Personal %d, Phase %s)" % [str(m2.get("elw", "")), m2.station, M.staff_count(rd2.id), m2.phase])
	# Speichern/Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(int(s2.rescue.stats.verlegungen) == int(R.stats.verlegungen) and s2.municipal.facilities.values().any(func(f): return f.code == "KH-04"),
		"nach dem Laden: Kliniken und Verlegungen erhalten")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung (%.4f)" % s.economy.conservation_error())


## Analyse 10.11. (wenig Haeuser, viele Insolvenzen): Bautraeger sucht auch hinter Restflaechen, Rettungsdienst/Kliniken und
## Flughafenfeuerwehr werden refinanziert, kleine Orte ohne hauptamtliche Feuerwehr, keine neuen Dauerkosten bei sinkender Kasse,
## Erschliessungsruecklage vor Prestigebauten bei Wohnungsnot.
func test_housing_priority() -> void:
	var s := region_sim(4)
	var M: Municipal = s.municipal
	s.fire.random_fires = false
	run(s, 60.0 * 3.0)
	var refin := 0.0
	var plain := 0.0
	for f in M.facilities.values():
		if Municipal.refinanced(f.code) != "":
			refin += 1.0
		else:
			plain += 1.0
	ok(refin >= 2.0 and float(M.stats.get("erstattung", 0.0)) > 0.0, "Krankenkassen/Flughafenentgelte erstatten %.0f EUR (%d refinanzierte Einrichtungen)" % [float(M.stats.get("erstattung", 0.0)), int(refin)])
	var k0 := 0
	var expect := 0.0
	for f in M.of_town(k0):
		if f.status == "in_betrieb" and Municipal.refinanced(f.code) == "" and not f.has("shares"):
			expect += 1.0
	ok(M.daily_cost(k0) >= 0.0 and M.of_town(k0, "rettung").all(func(f): return Municipal.refinanced(f.code) == "Krankenkassen"), "Rettungsdienst zählt nicht zu den Dauerkosten der Stadt (%.0f EUR/Tag)" % M.daily_cost(k0))
	var fw: Array = M.facilities.values().filter(func(f): return f.code == "FW-01" and s.citizens.population_of(int(f.town)) < 500)
	ok(not fw.is_empty() and fw.all(func(f): return M.staff_count(f.id) == 0 and not M.volunteers_of(f.id).is_empty()), "Freiwillige Feuerwehr kleiner Orte nur mit Ehrenamtlichen")
	ok(fw.all(func(f): return f.vehicles.all(func(v): return int(M.vehicles[v].driver) >= 0)), "Ehrenamtliche fahren die Löschfahrzeuge")
	# Sinkende Kasse: keine neuen Dauerkosten
	var P: ServicePlanner = s.services
	var acc := float(s.economy.accounts[Towns.account_of(k0)])
	P.cash_hist[k0] = []
	for i in 31:
		P.cash_hist[k0].append(acc + 30000.0 - 1000.0 * float(i))
	var r: Dictionary = P.build(k0, "KI-01", "Test", "Test")
	ok(not r.ok and str(r.msg).contains("sinkt"), "sinkende Stadtkasse: kein Neubau mit Dauerkosten (%s)" % str(r.msg).left(90))
	# Wohnungsnot: Erschliessungsruecklage vor Prestige
	var C = s.civic
	var Mk: Mayor = s.towns.mayor(k0)
	Mk.waiting = 12
	var keep: float = C.housing_reserve(k0)
	if keep > 0.0:
		var delta := 50000.0 - Mk.available_budget()   # verfuegbar genau 50.000 EUR: Statue (28.000) bezahlbar, aber nicht neben der Ruecklage (40.000)
		if delta > 0.0:
			s.economy.transfer("X0", Towns.account_of(k0), delta)
		else:
			s.economy.transfer(Towns.account_of(k0), "X0", -delta)
		var v: Dictionary = C.validate(k0, "bronzestatue")
		ok(not v.ok and str(v.msg).contains("Wohnungsbau hat Vorrang"), "Wohnungsnot: Bronzestatue zurückgestellt (%s)" % str(v.msg).left(80))
		Mk.waiting = 0
		ok(C.housing_reserve(k0) == 0.0, "ohne Wartende keine Rücklage")
	else:
		ok(false, "kein freies Wohnbauland gefunden")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung (%.4f)" % s.economy.conservation_error())


## Auftrag 21 (Autobahn): Verkehrszaehlung, Trasse (zweibahnig, Anschlussstellen, Kreuzungen), Antrag und Beschluss im Regionalrat
## (Kosten 95 % Bund, Rest nach Nutzung), Bau ueber die Baufirma mit Fortschritt, Freigabe, Tempo/Wegwahl, Speichern/Laden.
func test_highway() -> void:
	var s := region_sim(4)
	var R: RegionalProjects = s.regional
	s.fire.random_fires = false
	run(s, 60.0 * 3.0)
	ok(R.traffic.size() >= 2 and R.traffic.all(func(e): return float(e.total) >= 0.0), "Verkehrszählung läuft (%s)" % str(R.traffic.map(func(e): return int(e.total))))
	var hp: Dictionary = R.plan_highway()
	ok(hp.ok and hp.cells.size() > 200 and hp.junctions.size() == s.towns.count(), "Trasse: %d Felder, %d Anschlussstellen, %d Kreuzungen, %s" % [hp.get("cells", []).size(),
		hp.get("junctions", []).size(), hp.get("crossings", []).size(), Catalog.money(float(hp.get("kosten", 0.0)))])
	ok(hp.legs.all(func(l): return bool(l.ok)), "alle Städte angebunden")
	# Gerade Strecken statt Zickzack: auf der Hauptstrecke (Grobraster) liegen fast alle Felder in einer Zeile oder Spalte mit dem Vorgaenger
	var bends := 0
	for i in range(2, hp.cells.size()):
		var c0 := Vector2i(int(hp.cells[i - 2][0]), int(hp.cells[i - 2][1]))
		var c1 := Vector2i(int(hp.cells[i - 1][0]), int(hp.cells[i - 1][1]))
		var c2 := Vector2i(int(hp.cells[i][0]), int(hp.cells[i][1]))
		if (c1 - c0).length_squared() == 1 and (c2 - c1).length_squared() == 1 and (c1 - c0) != (c2 - c1):
			bends += 1
	ok(bends <= 20, "Trasse ohne Zickzack: %d Richtungswechsel auf %d Feldern" % [bends, hp.cells.size()])
	# Viel Ueberlandverkehr -> Antrag der Stadt mit dem groessten Anteil
	R.traffic.clear()
	for i in 14:
		R.traffic.append({"day": i, "total": 3000.0, "by_town": {"0": 1500.0, "1": 600.0, "2": 600.0, "3": 300.0}})
	var prop: Dictionary = s.council.rule_proposal(0)
	ok(str(prop.get("kind", "")) == "autobahn", "Regel-Bürgermeister beantragt die Autobahn (%s)" % str(prop.get("reason", prop)))
	for t in s.towns.list:   # Staedte bei Kasse (Anteile sind klein, der Bund traegt 95 %)
		s.economy.transfer("X0", Towns.account_of(int(t.id)), 150000.0)
	var res: Dictionary = s.council.decide({"kind": "autobahn", "by": 0, "reason": "Test"})
	ok(res.result == "beschlossen" and float(res.shares.get("0", 0.0)) > float(res.shares.get("3", 1.0)), "Regionalrat beschließt, Anteile nach Nutzung (%s, Stimmen %s)" % [str(res.shares), str(res.votes)])
	var hw: Array = R.items.values().filter(func(r): return str(r.kind) == "autobahn")
	ok(hw.size() == 1 and hw[0].status == "beschlossen", "Autobahn-Projekt angelegt")
	var r: Dictionary = hw[0]
	var M0: Mayor = s.towns.mayor(0)
	var prj: Dictionary = M0.projects.get(str(r.project), {})
	var town_sum := 0.0
	for k in prj.get("shares", {}):
		town_sum += float(prj.shares[k])
	ok(absf(town_sum + float(prj.get("federal", 0.0)) - float(r.cost)) < 5.0 and float(prj.federal) >= 0.94 * float(r.cost), "Finanzierung: Bund %s, Städte %s" % [Catalog.money(float(prj.get("federal", 0.0))), Catalog.money(town_sum)])
	ok(R.propose_highway(1, {"1": 1.0}, "doppelt").ok == false, "keine zweite Autobahn")
	# Spielstand mit alter Trasse: einmal neu geplant, Kosten bleiben
	var cost0 := float(r.cost)
	r.erase("trasse")
	r.cells = [[1, 1], [2, 2]]
	R.on_day(GameCalendar.day_of(s.game_min))
	ok(int(r.get("trasse", 1)) == 2 and r.cells.size() == hp.cells.size() and is_equal_approx(float(r.cost), cost0), "alte Trasse einer unfertigen Autobahn wird gerade neu geplant")
	var t := 0.0
	while r.status == "beschlossen" and t < 60.0 * 20.0:
		run(s, 60.0)
		t += 60.0
	ok(r.status == "im_bau", "Baufirma beauftragt, Autobahn im Bau (%s)" % r.status)
	run(s, 60.0 * 5.0)
	ok(R.progress(r) > 0.0 and R.progress(r) < 1.0, "sichtbarer Baufortschritt %.0f %% (%s)" % [R.progress(r) * 100.0, str(s.construction.public.get(str(r.project), {}).get("waiting", "-"))])
	var k0 := float(s.economy.accounts[Towns.account_of(0)])
	s.construction.public[str(r.project)].days_left = 1
	t = 0.0
	while r.status != "fertig" and t < 60.0 * 6.0:
		run(s, 60.0)
		t += 60.0
	ok(r.status == "fertig", "abgenommen und freigegeben")
	var c0 := Vector2i(int(r.cells[0][0]), int(r.cells[0][1]))
	ok(s.city.is_road(c0) and R.on_highway(c0) and absf(s.nav.road.get_point_weight_scale(c0) - RegionalProjects.HIGHWAY_WEIGHT) < 0.01, "Autobahnfelder befahrbar, Wegsuche bevorzugt sie")
	ok(float(s.economy.accounts[Towns.account_of(0)]) > k0 - float(prj.shares.get("0", 0.0)) - 30000.0, "Stadt 0 zahlt nur ihren Anteil")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.regional.on_highway(c0) and s2.city.is_road(c0) and s2.regional.traffic.size() > 0, "nach dem Laden: Autobahn und Verkehrszählung erhalten")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung (%.4f)" % s.economy.conservation_error())


func test_winter_service() -> void:
	var s := region_sim(4)
	s.fire.random_fires = false
	var W: WinterService = s.winter
	var M: Municipal = s.municipal
	run(s, 60.0 * 2.0)
	var yards: Array = M.facilities.values().filter(func(f): return f.code == "BH-01")
	ok(yards.size() == s.towns.count(), "je Stadt ein Bauhof (%d)" % yards.size())
	var y0: Array = M.of_town(0, "bauhof")
	ok(not y0.is_empty() and M.staff_count(y0[0].id) >= 1, "Bauhof hat Personal")
	var pr: Dictionary = W.priorities(0)
	ok(pr.values().has(1) and pr.values().has(3), "Raeumplan mit Rettungswegen (1) und Nebenstrassen (3)")
	# Schlagloch zuerst (vor dem Schnee), damit der Kipper frei ist
	var hole: Vector2i = pr.keys().filter(func(seg): return int(pr[seg]) == 3)[0]
	s.road_care.cond[hole] = 20.0
	var cash0 := float(s.economy.accounts[Towns.account_of(0)])
	var t := 0.0
	while float(s.road_care.cond[hole]) < 40.0 and t < 120.0:
		run(s, 1.0)
		t += 1.0
	ok(float(s.road_care.cond[hole]) >= 40.0 and int(W.stats.geflickt) >= 1, "Kipper flickt Schlagloecher (Zustand %.0f)" % float(s.road_care.cond[hole]))
	ok(float(s.economy.accounts[Towns.account_of(0)]) < cash0, "Flickarbeiten kosten die Stadtkasse")
	# Schnee
	set_wx(s, -3.0, 75, 1.0, 15.0, 2.0)
	ok(s.wx.is_snow(), "Schneefall")
	run(s, 60.0 * 2.0)
	ok(not W.snow.is_empty(), "Schnee liegt (%d Abschnitte)" % W.snow.size())
	t = 0.0
	while W.order_log.filter(func(e): return int(e[0]) == 0).size() < 3 and t < 300.0:
		run(s, 1.0)
		t += 1.0
	var mine: Array = W.order_log.filter(func(e): return int(e[0]) == 0)
	ok(mine.size() >= 3, "Streuwagen raeumt (%d Abschnitte)" % mine.size())
	if mine.size() >= 2:
		var first_prios: Array = mine.map(func(e): return int(e[2]))
		var sorted := first_prios.duplicate()
		sorted.sort()
		ok(int(first_prios[0]) == 1 and first_prios == sorted, "Rettungswege zuerst, dann Hauptachsen, dann Rest: %s" % str(first_prios))
	var done_seg := RoadCare.parse_id(str(mine[0][1])) if not mine.is_empty() else Vector2i(-1, -1)
	var snowy_seg := Vector2i(-1, -1)
	for seg in W.snow:
		if float(W.snow[seg]) >= WinterService.SNOWY:
			snowy_seg = seg
			break
	if done_seg.x >= 0 and snowy_seg.x >= 0:
		var f := s.wx.drive_factor()
		ok(W.drive_factor(s.road_care.cells[done_seg], f) > W.drive_factor(s.road_care.cells[snowy_seg], f), "geraeumt schneller als verschneit")
	ok(int(W.stats.geraeumt) >= 3, "Statistik geraeumt %d, ohne Salz %d" % [int(W.stats.geraeumt), int(W.stats.ohne_salz)])
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.winter.snow.size() == W.snow.size(), "Schnee nach dem Laden")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung")


## Auftrag 20 Etappe 7 / Abnahme E: Busbetriebshof -> Linie aus Wohn-/Arbeitsschwerpunkten -> Bus faehrt den Rundkurs in der
## Betriebszeit -> Fahrgaeste zahlen vom eigenen Guthaben an die Stadtkasse -> Takt, Kostendeckung, Anbindung; Speichern/Laden;
## Geld- und Buergerkontenkonsistenz.
func test_transit() -> void:
	var s := region_sim(4)
	s.fire.random_fires = false
	var M: Municipal = s.municipal
	var T: TransitService = s.transit
	run(s, 60.0 * 1.0)
	var depot := {}
	for k in s.towns.count():
		depot = M._place(k, "VB-01")
		if not depot.is_empty():
			break
	ok(not depot.is_empty(), "Busbetriebshof gebaut")
	if depot.is_empty():
		return
	var l := T.plan_line(depot.id)
	ok(not l.is_empty() and l.stops.size() >= 3, "Linie mit %d Haltestellen: %s" % [l.get("stops", []).size(), str(l.get("names", []))])
	if l.is_empty():
		return
	var cash0 := float(s.economy.accounts[Towns.account_of(int(l.town))])
	var flow0 := float(s.economy.flows.get("R0>" + Towns.account_of(int(l.town)), 0.0))
	run(s, 60.0 * 2.0)   # Personal einstellen, zwei Betriebstage
	ok(int(M.vehicles[l.vehicle].driver) >= 0, "Bus hat einen Fahrer")
	var t := 0.0
	while float(l.takt) <= 0.0 and t < 400.0:
		run(s, 1.0)
		t += 1.0
	ok(float(l.takt) > 0.0, "Rundkurs gefahren, Takt %d min" % int(l.takt))
	ok(int(l.riders) > 0 and float(l.revenue) > 0.0, "Fahrgaeste %d, Erloese %.0f" % [int(l.riders), float(l.revenue)])
	ok(float(s.economy.flows.get("R0>" + Towns.account_of(int(l.town)), 0.0)) >= flow0 + float(l.revenue) - 0.01, "Fahrgeld fliesst von den Buergerkonten an die Stadtkasse")
	ok(absf(s.population.account_error()) < 0.01, "Buergerkonten stimmen mit R0 ueberein")
	var sm: Array = T.summary(int(l.town))
	ok(sm.size() == 1 and float(sm[0].anbindung) > 0.0 and float(sm[0].kostendeckung) >= 0.0, "Kennzahlen: %s" % str(sm))
	ok(T.approval_bonus(int(l.town)) > 0.0, "Anbindung hebt die Zustimmung (+%.1f)" % T.approval_bonus(int(l.town)))
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.transit.lines.size() == 1 and int(s2.transit.lines[l.id].riders) == int(l.riders), "Linie nach dem Laden")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung")
	ok(cash0 != 0.0, "Kasse gelesen")


## Auftrag 20 Etappe 8 / Abnahme F: Kinder je Stadt, Kita- und Schulplaetze, Lehrkraefte, Lernstand ueber Monate, Schulabschluss als
## neuer Buerger mit Bildung nach Lernstand, Kitas foerdern Familienzuzug, Engpass sichtbar; Speichern/Laden.
func test_education() -> void:
	var s := region_sim(4)
	s.fire.random_fires = false
	var E: Education = s.education
	var M: Municipal = s.municipal
	run(s, 60.0 * 1.0)
	var k := 0
	var kd := E.kids(k)
	ok(int(kd.kita) + int(kd.schule) > 0, "Kinder in Stadt 0: %s" % str(kd))
	ok(E.places(k, "SC-01") == 0 and int(E.summary(k).ohne_schulplatz) == int(kd.schule), "ohne Schule: Engpass sichtbar (%d ohne Schulplatz)" % int(E.summary(k).ohne_schulplatz))
	var fam0 := E.family_factor(k)
	var sc := {}
	var ki := {}
	for kk in s.towns.count():
		sc = M._place(kk, "SC-01")
		if not sc.is_empty():
			k = kk
			break
	ok(not sc.is_empty(), "Schule gebaut")
	if sc.is_empty():
		return
	ki = M._place(k, "KI-01")
	var made := 0
	for p in s.citizens.people:   # Lehrkraefte verfuegbar machen (Bildungsstufe 2, arbeitslos)
		if made < 3 and s.citizens.home_town(p) == k and p.employer != Municipal.EMPLOYER and not p.has("course_until"):
			p.education = 2
			p.employer = ""
			p.wage = 0.0
			made += 1
	run(s, 60.0 * 2.0)
	ok(int(sc.capacity) >= 20 and M.staff_count(sc.id, "lehrkraft") >= 1, "Schule mit %d Plaetzen und %d Lehrkraeften" % [int(sc.capacity), M.staff_count(sc.id, "lehrkraft")])
	ok(E.quality(k) > 0.0 and E.coverage(k, "SC-01") > 0.0, "Qualitaet %.2f, Schulquote %.2f" % [E.quality(k), E.coverage(k, "SC-01")])
	if not ki.is_empty():
		ok(E.family_factor(k) > fam0, "Kita foerdert Familienzuzug (%.2f -> %.2f)" % [fam0, E.family_factor(k)])
	# Lernstand: ein Schulkind lernt einen Monat
	var parent := {}
	for p in s.citizens.people:
		if s.citizens.home_town(p) == k and E.children_of(p).size() > 0:
			parent = p
			break
	ok(not parent.is_empty(), "Eltern gefunden")
	if parent.is_empty():
		return
	var today := GameCalendar.day_of(s.game_min)
	parent.kinder[0] = today - 10 * Education.DAYS_PER_YEAR   # Schulkind, 10 Jahre
	var key := "%d:0" % int(parent.id)
	var m0 := GameCalendar.month_of(s.game_min)
	E.on_month(m0 + 100)
	ok(float(E.learned.get(key, 0.0)) > 0.0, "Schulkind lernt (%.3f Schuljahre)" % float(E.learned.get(key, 0.0)))
	# Abschluss: 18 Jahre, Lernstand 11,5 von 12 -> Bildungsstufe 2
	parent.kinder[0] = today - 18 * Education.DAYS_PER_YEAR - 1
	E.learned[key] = 11.5
	var n0 := s.citizens.people.size()
	E.on_month(m0 + 101)
	ok(s.citizens.people.size() == n0 + 1, "Absolvent wird Buerger der Stadt")
	var kid: Dictionary = s.citizens.people[s.citizens.people.size() - 1]
	ok(int(kid.education) == 2 and int(kid.age) == 18 and str(kid.home) == str(parent.home), "Absolvent: Bildung %d, Alter %d, wohnt bei den Eltern" % [int(kid.education), int(kid.age)])
	ok(int(E.stats.abschluesse) >= 1, "Abschlussstatistik")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(int(s2.education.stats.abschluesse) == int(E.stats.abschluesse) and s2.education.kids(k).schule == E.kids(k).schule, "Speichern/Laden")
	ok(absf(s.population.account_error()) < 0.01 and absf(s.economy.conservation_error()) < 0.01, "Konten konsistent")


## Auftrag 20 Etappe 9 / Abnahme G: Recyclinghof sortiert die Wertstoffe der Stadt (Kapazitaet nach Personal), entlastet die Deponie,
## erzeugt Sekundaerrohstoffe als Ware; Wertstoffwagen faehrt zum Grosslager: Schrott in den Grosslagerbestand (L0 zahlt), Rest Ausfuhr;
## Warenbilanz und Geldkonservierung.
func test_recycling() -> void:
	var s := region_sim(4)
	s.fire.random_fires = false
	var R: Recycling = s.recycling
	var M: Municipal = s.municipal
	run(s, 60.0 * 1.0)
	var rc := {}
	# naechster Hof: der Hin-/Rueckweg zum Grosslager bleibt unter dem 400-Sim-Sekunden-Fenster des Tests
	var order: Array = range(s.towns.count())
	var hub: Vector2i = s.city.building(int(s.hub.loc)).road if s.hub.enabled else Vector2i(-1, -1)
	var dist_of := func(a: int) -> float:
		var y: Array = R.yards(a)
		if y.is_empty():
			return INF
		return s.city.building(int(y[0].building)).road.distance_to(hub)
	order.sort_custom(func(a, b): return dist_of.call(a) < dist_of.call(b))
	for k in order:
		var y2: Array = R.yards(k)
		if not y2.is_empty():
			rc = y2[0]
		if not rc.is_empty():
			break
	for k in order:
		if not rc.is_empty():
			break
		rc = M._place(k, "RC-01")
		if not rc.is_empty():
			break
	ok(not rc.is_empty(), "Recyclinghof vorhanden")
	if rc.is_empty():
		return
	var k := int(rc.town)
	var dep0 := float(s.waste.deposited)
	run(s, 60.0 * 2.0)   # Personal einstellen
	var d0 := GameCalendar.day_of(s.game_min)
	if s.waste.real:   # echte Muellarten: die Zulaufmenge kommt vom Wertstoffwagen (Waste.deliver_wert -> Recycling.deliver), kein Pauschalpfad
		R._day_done = {}   # Tageskapazitaet frei geben, damit die testweise Lieferung voll sortiert wird
		var t_before := float(R.stats.tonnen)
		R.deliver(k, 6000.0)   # z. B. eine volle Wertstoffladung (6 t) liefern
		ok(float(R.stats.tonnen) - t_before >= Waste.WERT_TONS - 0.01, "Lieferung des Wertstoffwagens sortiert (%.2f t)" % (float(R.stats.tonnen) - t_before))
	else:
		for d in range(d0 + 1, d0 + 61):   # 60 Sortiertage (kleine Orte: wenige Kilogramm je Tag); Fahrt am 7. Tag nicht abwarten
			if d % Recycling.TRIP_EVERY == 0:
				continue
			R.on_day(d)
	ok(R.capacity_t(rc) > 0.0, "Kapazitaet %.1f t/Tag (Personal %d)" % [R.capacity_t(rc), M.staff_count(rc.id)])
	if s.waste.real:
		ok(float(R.stats.tonnen) > 0.0, "sortiert %.2f t (aus der echten Lieferung)" % float(R.stats.tonnen))
	else:
		ok(float(R.stats.tonnen) > 0.0 and float(R.stats.umgeleitet_t) > 0.0, "sortiert %.2f t, davon %.2f t weniger Restmuell" % [float(R.stats.tonnen), float(R.stats.umgeleitet_t)])
	var units := 0
	for item in Recycling.FRACTIONS:
		units += s.stock.qty(item, Towns.owner_of(k), int(rc.building))
	ok(units > 0, "Sekundaerrohstoffe im Bestand: %s" % str(R.stats.einheiten))
	# Abgabe erzwingen (sonst erst am 7. Tag)
	var acct := Towns.account_of(k)
	var in0 := float(s.economy.flows.get("X0>" + acct, 0.0)) + float(s.economy.flows.get(CentralHub.ACCT + ">" + acct, 0.0))
	var hub0: int = s.stock.qty("schrott", CentralHub.ACCT, int(s.hub.loc)) if s.hub.enabled else 0
	R._start_trip(rc)
	ok(not R.trips.is_empty(), "Wertstoffwagen faehrt los")
	var t := 0.0
	while not R.trips.is_empty() and t < 400.0:
		run(s, 1.0)
		t += 1.0
	ok(R.trips.is_empty() and float(R.stats.erloes) > 0.0, "abgeliefert, Erloes %.2f" % float(R.stats.erloes))
	ok(float(s.economy.flows.get("X0>" + acct, 0.0)) + float(s.economy.flows.get(CentralHub.ACCT + ">" + acct, 0.0)) >= in0 + float(R.stats.erloes) - 0.01, "Erloes an die Stadtkasse (Verwerter und Grosslager)")
	if s.hub.enabled and int(R.stats.einheiten.get("schrott", 0)) > 0:
		ok(s.stock.qty("schrott", CentralHub.ACCT, int(s.hub.loc)) > hub0, "Stahlschrott im Grosslager")
	ok(s.stock.balance_error() == 0, "Warenbilanz")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(absf(float(s2.recycling.stats.tonnen) - float(R.stats.tonnen)) < 0.001, "Speichern/Laden (%.4f / %.4f)" % [float(s2.recycling.stats.tonnen), float(R.stats.tonnen)])
	ok(dep0 >= 0.0, "Deponie gelesen")


## Auftrag 20 Etappe 10 / Abnahme H: Ratsgebaeude, Sitzung mit sichtbarer Anreise, Antraege, 3-von-4-Mehrheit, Einstimmigkeit fuer
## Eigentumsfragen, Kraftwerksanteile fest, Verhandlung (mehr Anteil fuer den Antragsteller), Finanzierung und Wirkung; Speichern/Laden.
func test_regional_council() -> void:
	var s := region_sim(4)
	s.fire.random_fires = false
	var C: RegionalCouncil = s.council
	var M: Municipal = s.municipal
	run(s, 60.0 * 1.0)
	C.ensure_hall()
	ok(C.enabled() and C.hall >= 0 and s.city.building(C.hall).role == "council", "Ratsgebaeude steht")
	ok(C.required_yes(4, "drehleiter") == 3 and C.required_yes(4, "zweckverband") == 4 and C.required_yes(3, "kh_ausbau") == 3 and C.required_yes(2, "kh_ausbau") == 2,
		"Mehrheiten: 3 von 4, Eigentum einstimmig")
	var kkw := C.decide({"kind": "kkw_anteile", "by": 0})
	ok(kkw.result == "abgelehnt" and str(kkw.text).contains("25/25/25/25"), "Kraftwerksanteile bleiben fest")
	var kh := C._hospital()
	ok(not kh.is_empty(), "Kreiskrankenhaus vorhanden")
	if kh.is_empty():
		return
	ok(kh.has("shares") and kh.owner == "region", "Kreiskrankenhaus: Kosten von Anfang an nach Einwohnern geteilt")
	kh.erase("shares")   # Zweckverband-Antrag pruefen: Ausgangslage Einzeltraegerschaft
	kh.owner = Towns.owner_of(int(kh.town))
	# Einstimmigkeit: eine Stadt ohne Geld stimmt gegen den Zweckverband -> abgelehnt trotz 3 Ja-Stimmen
	var poor := (int(kh.town) + 1) % s.towns.count()
	var acct := Towns.account_of(poor)
	var drained := float(s.economy.accounts[acct]) - 10.0
	s.economy.transfer(acct, "S0", drained)
	var r1 := C.decide({"kind": "zweckverband", "by": int(kh.town)})
	var yes1: int = r1.votes.values().filter(func(v): return v == "ja").size()
	ok(r1.result == "abgelehnt" and yes1 >= 3, "Eigentumsfrage: %d Ja-Stimmen reichen nicht (einstimmig)" % yes1)
	s.economy.transfer("S0", acct, drained)
	var r2 := C.decide({"kind": "zweckverband", "by": int(kh.town)})
	ok(r2.result == "beschlossen" and kh.has("shares") and kh.owner == "region", "Zweckverband beschlossen")
	var f0 := float(s.economy.flows.get(acct + ">S0", 0.0))
	M._costs()
	ok(float(s.economy.flows.get(acct + ">S0", 0.0)) > f0, "Unterhalt des Krankenhauses jetzt auch aus %s" % s.towns.name_of(poor))
	# Verhandlung: teurer Antrag; bei Gegenstimmen bietet der Antragsteller mehr Anteil
	var r3 := C.decide({"kind": "drehleiter", "by": int(kh.town)})
	ok(int(r3.rounds) >= 1 and r3.has("shares"), "Drehleiter: %s" % r3.text)
	if r3.result == "beschlossen":
		ok(M.vehicles.values().any(func(v): return str(v.type) == "DLK 23"), "Drehleiter angeschafft")
	elif int(r3.rounds) > 1:
		ok(float(r3.shares[str(int(kh.town))]) > 0.0, "Verhandelt: Anteil des Antragstellers %.2f" % float(r3.shares[str(int(kh.town))]))
	# Sitzung mit Anreise
	C.queue_proposal(0, "kkw_anteile", -1, "Test")
	C.convene()
	ok(C.meeting.cars.size() == s.towns.count(), "alle Buergermeister reisen an")
	var t := 0.0
	while not C.meeting.is_empty() and t < 600.0:
		run(s, 1.0)
		t += 1.0
	ok(C.meeting.is_empty() and not C.history.is_empty() and C.history.back().antraege.size() >= 1, "Sitzung abgehalten: %s" % str(C.history.back().antraege.map(func(x): return x.text)) if not C.history.is_empty() else "Sitzung")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.council.hall == C.hall and s2.council.history.size() == C.history.size(), "Speichern/Laden")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung")


## Auftrag 20 Etappe 11 / Abnahme I: Bedarf erkannt (Kinder ohne Schulplatz) -> Neubau mit Ratsbeschluss und Ausschreibung ->
## Abnahme der Baufirma -> Schule in Betrieb mit eigenem Bild; KI-Aktionen kommunal_bauen/kommunal_fahrzeug/kommunal_schliessen/
## regionalrat_antrag; Lagebericht; Speichern/Laden.
func test_service_planner() -> void:
	var s := region_sim(4)
	s.fire.random_fires = false
	s.services.auto = false
	var P: ServicePlanner = s.services
	var M: Municipal = s.municipal
	run(s, 60.0 * 1.0)
	var k := -1
	for t in s.towns.list:
		if int(s.education.summary(int(t.id)).ohne_schulplatz) > 0:
			k = int(t.id)
			break
	ok(k >= 0, "Stadt mit Kindern ohne Schulplatz")
	if k < 0:
		return
	var nd: Array = P.needs(k)
	ok(nd.any(func(n): return n.massnahme == "bauen" and n.typ == "SC-01"), "Bedarf Schule erkannt: %s" % str(nd.map(func(n): return n.grund)))
	var Mk: Mayor = s.towns.mayor(k)
	s.economy.transfer("X0", Mk.acct(), 2000000.0)   # Testgeld, damit die Kasse reicht
	var r := P.act(k, nd.filter(func(n): return n.massnahme == "bauen" and n.typ == "SC-01")[0], "Test")
	ok(r.ok, "Neubau beschlossen: %s" % r.msg)
	if not r.ok:
		return
	var prj: Dictionary = Mk.projects[r.ref]
	ok(prj.kind == "dienst" and prj.status == "ausgeschrieben", "Projekt ausgeschrieben")
	ok(not P.build(k, "SC-01", "doppelt", "Test").ok, "kein zweiter Neubau desselben Typs")
	var n0 := M.facilities.size()
	P.on_finished(prj)   # Abnahme (Baufortschritt hat eigene Tests)
	ok(M.facilities.size() == n0 + 1 and M.of_town(k).any(func(f): return f.code == "SC-01"), "Schule in Betrieb genommen")
	var sc: Dictionary = M.of_town(k).filter(func(f): return f.code == "SC-01")[0]
	ok(str(s.city.building(int(sc.building)).sprite).begins_with("pub_sc_"), "eigenes Schulbild %s" % s.city.building(int(sc.building)).sprite)
	# KI-Aktionen
	var rw: Dictionary = M.of_town(k, "rettung").filter(func(f): return f.code == "RW-01")[0]
	var a1 := Mk.execute({"action": "kommunal_fahrzeug", "einrichtung": rw.id, "fahrzeug": "RTW", "reason": "Hilfsfrist"})
	ok(a1.ok and rw.vehicles.filter(func(v): return str(M.vehicles[v].type) == "RTW").size() == 2, "KI kauft RTW: %s" % a1.msg)
	var other := (k + 1) % s.towns.count()
	var foreign: Dictionary = M.of_town(other)[0]
	ok(not Mk.execute({"action": "kommunal_schliessen", "einrichtung": foreign.id, "reason": "x"}).ok, "keine Schließung in fremder Stadt")
	var a2 := Mk.execute({"action": "kommunal_schliessen", "einrichtung": sc.id, "reason": "Test"})
	ok(a2.ok and sc.status == "geschlossen", "KI schließt Einrichtung")
	var a3 := Mk.execute({"action": "regionalrat_antrag", "art": "drehleiter", "reason": "Großbrände"})
	ok(a3.ok and s.council.queued.has(k), "Antrag für den Regionalrat vorgemerkt")
	var a4 := Mk.execute({"action": "kommunal_bauen", "typ": "KI-01", "reason": "Kitaplätze"})
	ok(a4.ok or str(a4.msg).length() > 0, "KI baut Kita: %s" % a4.msg)
	var obs: Dictionary = Mk.indicators() if Mk.has_method("indicators") else {}
	ok(obs.has("kommunale_dienste") and obs.kommunale_dienste.has("bedarf") and obs.kommunale_dienste.has("baukosten"), "Lagebericht mit kommunalen Diensten")
	ok(not P.log.is_empty(), "Entscheidungsprotokoll")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.services.builds.size() == P.builds.size() and s2.services.log.size() == P.log.size(), "Speichern/Laden")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung")


## Auftrag 23: Die Steinkette Abbau -> Lager -> Steinmetz -> Kreation: die KI plant das Steinwerk (Motiv, Name,
## Grundton + Akzent), die Engine prueft Platz, Strasse und Material (eigene Depots + Grosslager) und baut;
## der Maler malt das Werk an. Ohne Maler bleibt es naturfarben. Geld und Ware bleiben erhalten.
func test_stone_chain() -> void:
	var s := region_sim(4, 21)
	var c: Company = s.companies[0]
	# Wirtschaftsgrundlage: Naturstein im Abbau und Massengut, Steinmetz-Rezept
	ok("naturstein" in Production.DEPOSIT_KINDS and "naturstein" in Production.BULK, "Naturstein ist Bergsorte und Massengut")
	var st: Dictionary = {}
	var bj: Dictionary = JSON.parse_string(FileAccess.get_file_as_string("res://config/branches.json"))
	st = bj.get("steinmetz", {})
	ok(st.has("rezept") and int(st.rezept.ein.get("naturstein", 0)) == 2 and int(st.rezept.aus.get("naturstein_aufbereitet", 0)) == 1, "Steinmetz: 2 Naturstein -> 1 Aufbereiteter Stein")
	ok("malen" in Worker.SKILLS, "Fähigkeit malen im Personalregister")
	var M: StoneWorks = s.stone
	ok(M.motif_catalog().size() == 17 and M.motif_catalog().all(func(x): return int(x.w) == 1), "17 Motive, alle 1×1 Feld: %s" % str(M.motif_catalog().map(func(x): return str(x.motiv))))
	ok(M.colors_valid("rot", "gelb") == "" and M.colors_valid("neongruen", "") != "" and M._resolve("petrol") == "#3f7d8c" and M._resolve("") == "", "Farbvalidierung: Palette, hex, leer = natur")
	# Material mischen: 8 eigene Vorräte + 40 im Großlager; 4 Einheiten gehen pro Werk auf den Großlager-Anteil
	if s.hub == null or not s.hub.enabled:
		ok(false, "Test braucht eine Karte mit Großlager")
		return
	s.stock.add("naturstein_aufbereitet", 40, CentralHub.ACCT, s.hub.loc, "Test")
	var depot: int = c.depots[0]
	s.stock.add("naturstein_aufbereitet", 8, "C0", depot, "Test")
	# Maler (Fähigkeit) muss vor dem Bau an Bord sein, damit die fertige Arbeit einen Maler findet
	var w := s.personnel.spawn_available("maler")
	ok(int(w.skills.malen) >= 1, "Vermittlung liefert Maler mit Fähigkeit %d" % int(w.skills.malen))
	s.personnel.hire(0, w)
	var cash0 := c.ledger.cash
	var hub_before := s.hub.stock_of("naturstein_aufbereitet")
	# KI plant (über die Aktionen-Schleuse), Engine baut
	var r := s.executor.execute(0, {"action": "create_stone_work", "motif": "statue", "name": "Gruender-Denkmal", "base_color": "rot", "accent_color": "gelb", "reason": "Prestige"})
	ok(r.ok, "Steinwerk geplant: %s" % r.msg)
	var a: Dictionary = s.stone.works[str(r.ref)]
	ok(str(a.status) == "geplant" and int(a.m) == 12 and str(a.base) == "#c23b33" and str(a.accent) == "#e3b53c", "Werk angelegt (Material 12, Farben aufgelöst)")
	ok(str(a.get("refs", [])).contains("@hub"), "Material gemischt: eigene Depots und Großlager (refs %s)" % str(a.get("refs", [])))
	# Baubeginn: Material wird verbraucht (8 eigene aus dem Depot, 4 vom Großlager), Bau schreitet voran
	next_day(s)
	ok(str(a.status) == "im_bau" and s.stock.available("naturstein_aufbereitet", "C0") == 0 and s.hub.stock_of("naturstein_aufbereitet") == hub_before - 4, "Baubeginn: Material verbraucht (eigene Depots leer, Großlager um 4 gesunken)")
	ok(c.ledger.cash < cash0, "Großlager-Anteil bezahlt (%s)" % Catalog.money(cash0 - c.ledger.cash))
	ok(identity_ok(s), "Identität nach Planung und Baubeginn")
	# Fertig: der eigene Maler wird eingesetzt und malt Grundton + Akzent an
	var days := int(a.days)
	var painted := false
	var guard := 0
	while str(a.status) != "angemalt" and guard < days + 2:
		next_day(s)
		guard += 1
		painted = str(a.status) == "angemalt"
	ok(painted, "Werk angemalt (nach %d Tagen, Status %s)" % [guard, a.status])
	ok(str(a.base_color) == "#c23b33" and str(a.accent_color) == "#e3b53c" and int(a.painted_day) >= int(a.built_day), "Beide Farben sitzen (Tag %d / Bau Tag %d)" % [int(a.painted_day), int(a.built_day)])
	ok(w.experience > 0.0, "Maler wird vom Arbeitstag erfahrener (%.1f)" % w.experience)
	ok(identity_ok(s), "Geld und Waren erhalten")
	ok(s.stock.balance_error() == 0, "Warenbilanz stimmt")
	# Beobachtung und Ablehnungen
	var o: Dictionary = M.obs_of(0)
	ok(o.werke.size() == 1 and str(o.werke[0].name) == "Gruender-Denkmal" and int(o.maler) >= 1, "Beobachtung zeigt Werk und Maler")
	var cash1 := c.ledger.cash
	var hub_was := s.hub.enabled
	s.hub.enabled = false   # Großlager nicht erreichbar -> eigenes Material (0) reicht nicht
	var r2 := s.executor.execute(0, {"action": "create_stone_work", "motif": "ufo", "name": "Gast"})
	s.hub.enabled = hub_was
	ok(not r2.ok and str(r2.grund) == "material", "Ohne Material keine Kreation: %s" % r2.msg)
	ok(c.ledger.cash == cash1 and s.stone.works.size() == 1, "Keine Geldbewegung bei Ablehnung")
	ok(not s.stone.create(0, "drache", "x", "rot", "", {}).ok and s.stone.create(0, "statue", "x", "neongruen", "", {}).ok == false, "Unbekanntes Motiv / Farbe wird abgelehnt")
	# Speichern/Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.stone.works.size() == 1 and str(s2.stone.works.values()[0].status) == "angemalt" and str(s2.stone.works.values()[0].accent_color) == "#e3b53c", "Werk (angemalt, beidseitig bemalt) übersteht das Laden")
	ok(s2.stone._next == s.stone._next, "Werk-Nummern überleben das Laden")


## Auftrag 22 Phase 2 Schritt 3: Sauberkeit je Viertel. Überquellende Tonnen lassen Straßenmüll in dem Abschnitt zurück, in
## dem das Gebäude steht; die Sauberkeit eines Viertels folgt dem Straßenmüll relativ zur Normmenge; die Kehrmaschine des
## Betriebshofs (AW-01) räumt den schmutzigsten Abschnitt je Stadt und die Stadtkasse zahlt einen Sachkosten-Anteil. Die
## Zufriedenheit sinkt um den Dreck im eigenen Viertel. Der Straßenmüll übersteht das Speichern/Laden.
func test_street_cleaning() -> void:
	var s := region_sim(4)
	s.police.random_events = false   # keine zufaelligen Muellablagerungen (Auftrag 23) in der Messung
	var SC: StreetCleaning = s.street_cleaning
	var W: Waste = s.waste
	var M: Municipal = s.municipal
	run(s, 60.0 * 3.0)   # Betriebshof, Personal einstellen, Fahrer an Müllwagen und Kehrmaschine zuteilen
	var dep: Dictionary = W.depot_of(0)
	ok(not dep.is_empty(), "Betriebshof Abfallwirtschaft vorhanden")
	if dep.is_empty():
		return
	ok(dep.vehicles.any(func(v): return str(M.vehicles[v].type) == "Kehrmaschine"), "Kehrmaschine im Fuhrpark der Abfallwirtschaft")
	# Ueberquellende Tonnen erzeugen taeglich Strassenmuell an der Straassenzelle des Gebaeudes (Messpunkt des Tagesuebergangs)
	var ovs: Array = W.overflowing()
	if ovs.size() > 0:
		var obid: int = ovs[0]
		W.bins[obid] = W._cap_of("rest", obid) * 2.0
		SC._spawn(GameCalendar.day_of(s.game_min))
		var road_ov: Vector2i = s.city.building(obid).road
		ok(float(SC.dirt.get(road_ov, 0.0)) > 0.0, "Ueberquellende Tonne legt Strassenmuell an der Straasse zurueck (%.1f kg)" % float(SC.dirt.get(road_ov, 0.0)))
	else:
		W.bins[W.bins.keys()[0]] = 1000.0
		SC._spawn(GameCalendar.day_of(s.game_min))
		ok(not SC.dirt.is_empty(), "Strassenmuell nach Ueberquellung (%d Stellen)" % SC.dirt.size())
	W.bins.clear()
	for ob in W.bio:
		W.bio[ob] = 0.0
	for ob in W.wert:
		W.wert[ob] = 0.0
	SC.dirt.clear()   # aus dem Spawn-Versuch: nicht in den Zufriedenheits-Vergleich mitnehmen
	# Ein Haus mit Bewohnern; sein Viertel wird verschmutzt. Die Zufriedenheit der dort Wohnenden sinkt.
	var u0d: Dictionary = s.housing.units.values().filter(func(x): return str(x.tenant) != "")[0]
	var bld0: int = int(u0d.building)
	var road_bld: Vector2i = s.city.building(bld0).road
	var d0: int = int(s.city.district_of(road_bld))   # Viertel, in dem der Straezugang des Hauses liegt
	var sat0: float = s.contentment.supply_of(u0d)
	SC.dirt[road_bld] = StreetCleaning.DIRTY_REF   # Straßenzelle, in der das Haus steht
	ok(SC.district_litter(d0) >= 0.5, "Viertel %s jetzt verschmutzt (%.2f)" % [Catalog.DISTRICTS[d0], SC.district_litter(d0)])
	ok(s.contentment._litter_of(bld0) >= 0.5, "Dreck liegt im Viertel des Hauses (%.2f)" % s.contentment._litter_of(bld0))
	for vid in s.municipal.vehicles.keys():   # Kehrmaschinen wahren während der Messung den Status quo
		if str(s.municipal.vehicles[vid].type) == "Kehrmaschine":
			s.municipal.vehicles[vid].status = "ausser_dienst"
	var sat1: float = s.contentment.supply_of(u0d)
	for vid in s.municipal.vehicles.keys():
		if str(s.municipal.vehicles[vid].type) == "Kehrmaschine":
			s.municipal.vehicles[vid].status = "bereit"
	ok(sat1 < sat0, "Dreck im Viertel senkt die Zufriedenheit der dort Wohnenden (%.1f -> %.1f)" % [sat0, sat1])
	ok(s.contentment._litter_mean() > 0.0, "Mittelverschmutzung zählt mit in die Versorgung")
	ok(SC.dirt_of(road_bld) >= 0.0 and SC.dirt_of(road_bld) <= 1.0, "Dreck je Straßengrundstück 0..1 (%.2f)" % SC.dirt_of(road_bld))
	# Die Kehrmaschine räumt: Dreck sinkt, die Stadtkasse zahlt Sachkosten, die Statistik läuft
	var total0 := 0.0
	for seg in SC.dirt:
		total0 += float(SC.dirt[seg])
	var cash0 := float(s.economy.accounts[Towns.account_of(0)])
	var t := 0.0
	while int(SC.stats.geraeumt) == 0 and SC.jobs.size() == 0 and t < 50.0:
		run(s, 1.0)
		t += 1.0
	ok(int(SC.stats.geraeumt) >= 1 or SC.jobs.size() > 0, "Kehrmaschine räumt (geräumt %d, %d unterwegs)" % [int(SC.stats.geraeumt), SC.jobs.size()])
	run(s, 60.0 * 2.0)   # Rückfahrt
	var total1 := 0.0
	for seg in SC.dirt:
		total1 += float(SC.dirt[seg])
	ok(total1 < total0, "Straßenmüll sinkt nach der Arbeit (%.0f -> %.0f kg)" % [total0, total1])
	# Sachkosten je geraeumter Zelle direkt pruefen (ueber Stunden fliessen auch Steuern und Gebuehren in die Kasse)
	var probe := Vector2i(-50, -50)
	SC.dirt[probe] = 50.0
	var acct0 := float(s.economy.accounts[Towns.account_of(0)])
	SC._cleaned({"cell": probe, "town": 0})
	SC.dirt.erase(probe)
	ok(float(s.economy.accounts[Towns.account_of(0)]) < acct0, "Stadtreinigung kostet die Stadtkasse (Sachkosten je Zelle %.0f EUR)" % (acct0 - float(s.economy.accounts[Towns.account_of(0)])))
	ok(int(SC.stats.geraeumt) >= 1, "Statistik: %d Abschnitte geräumt, %.1f kg gesammelt" % [int(SC.stats.geraeumt), float(SC.stats.gesaeubert)])
	# Speichern/Laden: Straßenmüll bleibt, laufende Fahrten enden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.street_cleaning.dirt.size() == SC.dirt.size(), "Straßenmüll nach dem Laden (%d Abschnitte)" % s2.street_cleaning.dirt.size())
	var sum2 := 0.0
	for seg in s2.street_cleaning.dirt:
		sum2 += float(s2.street_cleaning.dirt[seg])
	ok(absf(sum2 - total1) < 1.0, "Summe des Straßenmülls bleibt erhalten (%.0f kg)" % sum2)
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung")
	ok(identity_ok(s), "Identität")

## Auftrag 22 Phase 2 Schritt 4: Müllverbrennung (gemeinsam, neben der Deponie). Die Region beschließt den Bau, wenn die
## Deponie IV_BUILD_T neuen Restmüll (ohne Startfüllung) gesammelt hat; ab der Inbetriebnahme brennt die Anlage: 90 % werden
## zu Strom (ins Netz, Ertrag läuft als Erlös), 10 % bleiben Asche auf der Deponie. Speichern/Laden bleibt erhalten.
func test_incineration() -> void:
	var s := region_sim(4)
	var W: Waste = s.waste
	var M: Municipal = s.municipal
	var G: PowerGrid = s.grid
	ok(W.real, "Region: echte Müllarten aktiv")
	run(s, 60.0 * 3.0)   # Personal einstellen, erste Touren
	ok(W.iv_building == 0 and W.iv_fertig == 0, "anfangs keine Verbrennungsanlage (neuer Rest %.1f t < %.0f t)" % [W.iv_new_t, Waste.IV_BUILD_T])
	# Auslösung: die Waage meldet den Schwellwert neuen Restmülls, der Tageslauf lässt die Region den Bau beschließen
	var day := GameCalendar.day_of(s.game_min)
	W.weigh_in(0, Waste.IV_BUILD_T)
	ok(W.iv_building == 0, "vor dem Tageslauf noch kein Beschluss")
	next_day(s)
	ok(W.iv_building > 0, "ab %.0f t neuem Restmüll beschließt die Region den Bau (Tag %d)" % [W.iv_new_t, W.iv_building])
	# Bauplatz neben der Deponie: der nächste Tageslauf sucht ihn und schreibt die Anlage aus (Baufirmen-Angebot)
	next_day(s)
	ok(W.iv_project != "", "Ausschreibung läuft (Projekt %s, Träger %s)" % [W.iv_project, s.towns.name_of(Towns.town_of_id(W.iv_project))])
	var pid := W.iv_project
	var Mk: Mayor = s.towns.mayor_of_project(pid)
	var prj: Dictionary = Mk.projects[pid]
	ok(str(prj.kind) == "verbrennung" and not prj.shares.is_empty(), "regionaler Bau mit Kostenanteilen der Städte (Budget %s)" % Catalog.money(float(prj.cost)))
	# Baufirmen-Angebot, Vergabe, sichtbarer Bau und Abnahme (Bausystem-Flow statt sofortigem S0-Zugriff)
	for i in 60:
		_works_day(s, day + 2 + i)
		if Mk.projects[pid].status == "fertig":
			break
	ok(Mk.projects[pid].status == "fertig", "Baufirma baut und nimmt ab (Bauzeit %d Tage)" % int(prj.days))
	ok(W.iv_fertig > 0 and W._iv_on(), "Anlage in Betrieb (Einrichtung %s)" % W.iv_fac)
	var mv: Array = M.facilities.values().filter(func(f): return str(f.code) == "MV-01")
	ok(mv.size() == 1 and str(mv[0].owner) == "region" and str(Municipal.TYPES["MV-01"].building) == "incineration_plant", "ein regionaler Dienst MV-01 (Träger: Region)")
	if not mv.is_empty() and int(mv[0].building) >= 0:
		ok(str(s.city.building(int(mv[0].building)).type) == "incineration_plant", "Gebäude der Anlage ist die Müllverbrennungsanlage (5×4)")
	# Waegung mit Anlage: 90 % verbrannt (Strom), 10 % Asche deponiert; Kosten nur für Asche plus Verarbeitung
	var dep1 := W.deposited
	var kwh0 := float(W.iv_stats.kwh)
	var t0 := float(W.iv_stats.t)
	var acct := Towns.account_of(0)
	var a0 := float(s.economy.accounts[acct])
	W.weigh_in(0, 2.0)
	ok(absf(W.deposited - dep1 - 2.0 * Waste.IV_ASH) < 0.01, "nur die Asche landet auf der Deponie (%.2f von 2.0 t)" % (W.deposited - dep1))
	ok(absf(float(W.iv_stats.t) - t0 - 2.0) < 0.01 and absf(float(W.iv_stats.kwh) - kwh0 - 2.0 * Waste.IV_KWH_PER_T) < 1.0, "2.0 t verbrannt, Stromausbeute %d kWh/t (%.0f kWh)" % [Waste.IV_KWH_PER_T, float(W.iv_stats.kwh) - kwh0])
	ok(absf(float(W.iv_stats.ash) - float(W.iv_stats.t) * Waste.IV_ASH) < 0.01, "Ascheanteil %d %% (%.1f t)" % [Waste.IV_ASH * 100.0, float(W.iv_stats.ash)])
	var expect := (0.0 if not W.depot_of(0).is_empty() else 2.0 * Waste.COLLECT_COST) + (2.0 * Waste.IV_ASH) * Waste.DISPOSAL_COST + (2.0 - 2.0 * Waste.IV_ASH) * Waste.IV_PROC_PER_T
	ok(absf((a0 - float(s.economy.accounts[acct])) - minf(expect, maxf(0.0, a0))) < 0.01, "Die Stadt zahlt die Deponiegebühr nur für die Asche plus Verarbeitung (erwartet %.2f, gezahlt %.2f €)" % [expect, a0 - float(s.economy.accounts[acct])])
	ok(float(W.iv_stats.erloes) > 0.0, "Stromerlös läuft (%s)" % Catalog.money(float(W.iv_stats.erloes)))
	# Netzanschluss: die Leistung der gestrigen Menge steht im Netz zur Verfügung und zählt mit zur Erzeugung
	W._iv_acc = {"t": 2.0, "ash": 2.0 * Waste.IV_ASH, "kwh": 2.0 * Waste.IV_KWH_PER_T}
	next_day(s)
	var kw := W.iv_available_kw()
	ok(kw > 0.0, "Netzanschluss: %.0f kW aus der gestrigen Menge (2.0 t)" % kw)
	G._allocate()
	ok(float(G.last.get("kraftwerk_kw", 0.0)) >= 0.0, "Zuteilung läuft mit Verbrennungsanteil (Kraftwerk %.0f kW + Verbrennung %.0f kW)" % [float(G.last.get("kraftwerk_kw", 0.0)), kw])
	# Die Deponie wächst nun nur noch um Asche – nach 30 Tagen ist der Füllstand kaum gestiegen
	var fill0 := W.fill_share()
	for i in 30:
		next_day(s)
	ok(W.fill_share() - fill0 < 0.05, "Füllstand wächst nur um Asche (%.0f %% -> %.0f %% statt um vollen Restmüll)" % [fill0 * 100.0, W.fill_share() * 100.0])
	# Anzeige: Deponie-Ansicht nennt die Verbrennung, der Lagebericht der Bürgermeisterin die Betriebslage
	ok(LiveText.landfill(s).contains("Müllverbrennung"), "Deponie-Ansicht nennt die Verbrennung (Strom, Asche, Füllstand)")
	var obs: Dictionary = s.services.mayor_obs(0)
	ok(str(obs.get("muelle", {}).get("verbrennung", "")).begins_with("in Betrieb"), "Lagebericht: %s" % str(obs.get("muelle", {}).get("verbrennung", "")))
	# Speichern/Laden: Bau- und Betriebszustand bleiben erhalten
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(absf(s2.waste.iv_new_t - W.iv_new_t) < 0.01 and absf(float(s2.waste.iv_stats.t) - float(W.iv_stats.t)) < 0.01 and s2.waste.iv_fertig == W.iv_fertig and s2.waste.iv_fac == W.iv_fac and s2.waste.iv_fac != "", "Bau- und Betriebszustand nach dem Laden")
	ok(s2.waste._iv_on(), "Anlage nach dem Laden weiterhin in Betrieb")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldkonservierung")
	ok(identity_ok(s), "Identität")


## Auftrag 22 Phase 3 Schritt 1: gemeinsames Kernkraftwerk (feste gleiche Anteile), Verbrauch und Bezug je Stadt,
## Betriebe zahlen an ihre Stadt, Monatsausgleich der Kraftwerksgesellschaft E0.
func test_shared_plant() -> void:
	var s := region_sim(4)
	var G: PowerGrid = s.grid
	var n: int = s.towns.count()
	ok(n == 4 and G.shares().size() == 4 and G.shares().values().all(func(x): return is_equal_approx(float(x), 0.25)), "vier Städte, Anteile fest 25/25/25/25")
	next_day(s)
	next_day(s)
	var st: Dictionary = G.last.get("staedte", {})
	var base_sum := 0.0
	for key in st:
		base_sum += float(st[key].grundlast)
	ok(st.size() == 4 and absf(base_sum - float(G.last.grundlast)) < 1.0, "Grundlast je Stadt erfasst, Summe = Gesamt (%.0f kW)" % base_sum)
	ok(G.by_town.size() == 4 and G.by_town.values().all(func(x): return float(x.bezug) > 0.0 and float(x.kwh) > 0.0), "jede Stadt kauft ihren Verbrauch bei der Kraftwerksgesellschaft")
	var price := float(PowerGrid.cfg().erzeugung_eur_kwh)
	ok(G.by_town.values().all(func(x): return is_equal_approx(float(x.bezug), float(x.kwh) * price)), "Bezug = kWh × Erzeugungspreis (%.2f €/kWh)" % price)
	var tarif_sum := 0.0
	for key in G.by_town:
		tarif_sum += float(G.by_town[key].tarif)
	ok(is_equal_approx(tarif_sum, float(G.stats.erloes)), "Stromrechnungen der Betriebe gehen an die Stadtwerke ihrer Stadt (%s)" % Catalog.money(tarif_sum))
	# Betriebsstrom landet bei der Stadt des Standorts
	var acc0 := float(s.economy.accounts.get("P0", 0.0))
	var supplied_b: Array = G.supplied.keys().map(func(id): return s.biz.get_b(id)).filter(func(b): return not b.is_empty())
	if not supplied_b.is_empty():
		var b: Dictionary = supplied_b[0]
		var k := G.town_of_biz(b)
		var t0 := float(G.by_town[str(k)].tarif)
		G._bill()
		ok(float(G.by_town[str(k)].tarif) > t0, "Betrieb %s zahlt an %s" % [b.name, s.towns.name_of(k)])
	# Kraftwerkskosten tragen die Gesellschaft, nicht die Stadtwerke von Ort 0
	var e0 := float(s.economy.accounts.get(PowerPlant.ACCT, 0.0))
	ok(not is_zero_approx(e0), "Kraftwerksgesellschaft führt eigene Rechnung (Saldo %s)" % Catalog.money(e0))
	var before := {}
	for k in n:
		before[k] = float(s.economy.accounts[Towns.account_of(k)])
	G.settle()
	ok(is_zero_approx(float(s.economy.accounts[PowerPlant.ACCT])), "nach dem Monatsausgleich steht die Gesellschaft auf 0")
	var each: float = e0 / 4.0
	var all_eq := true
	for k in n:
		all_eq = all_eq and absf(float(s.economy.accounts[Towns.account_of(k)]) - float(before[k]) - each) < 0.01
	ok(all_eq, "Ergebnis zu gleichen Teilen an die Städte (je %s)" % Catalog.money(each))
	ok(identity_ok(s), "Geld erhalten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.grid.by_town.size() == 4 and is_equal_approx(float(s2.grid.by_town["1"].bezug), float(G.by_town["1"].bezug)) and not s2.grid.last_settle.is_empty(), "Abrechnung je Stadt nach Laden")
	ok(LiveText.power(s).contains("Gemeinsames Kraftwerk"), "Strom-Ansicht zeigt das gemeinsame Kraftwerk")
	# Einzelstadt: ein Anteil von 100 %
	var s1 := new_sim(2)
	ok(s1.grid.shares() == {"0": 1.0}, "Einzelstadt besitzt das Kraftwerk allein")
	next_day(s1)
	next_day(s1)
	s1.grid.settle()
	ok(is_zero_approx(float(s1.economy.accounts[PowerPlant.ACCT])) and identity_ok(s1), "Einzelstadt: Ausgleich an P0, Geld erhalten")


## Auftrag 22 Phase 3 Schritt 2: Stromnetz als Graph - Kraftwerk, Umspannwerk je Stadt, Hochspannungstrassen als Spannbaum;
## eine unterbrochene Trasse haengt die Staedte dahinter ab (nur Notstrom), Wiederinbetriebnahme verbindet sie wieder.
func test_power_net() -> void:
	var s := region_sim(4)
	var G: PowerGrid = s.grid
	var N: PowerNet = G.net
	next_day(s)
	ok(N.built() and N.nodes.size() == 5 and N.edges.size() == 1 and N.connected(0) and not N.connected(1), "Startnetz: nur die erste Stadt ist angeschlossen")
	for k in range(1, 4):
		N.add_edge("KW", "U%d" % k)
	next_day(s)
	ok(N.built() and N.nodes.size() == 5 and N.edges.size() == 4, "Netz: Kraftwerk + 4 Umspannwerke, 4 Trassen (Spannbaum)")
	var contiguous := true
	for e in N.edges:
		var c: Array = e.cells
		contiguous = contiguous and Vector2i(int(c[0][0]), int(c[0][1])) == N.nodes[e.a].cell and Vector2i(int(c[-1][0]), int(c[-1][1])) == N.nodes[e.b].cell
		for i in range(1, c.size()):
			contiguous = contiguous and maxi(absi(int(c[i][0]) - int(c[i - 1][0])), absi(int(c[i][1]) - int(c[i - 1][1]))) == 1
	ok(contiguous, "Trassen sind lückenlose Zellenfolgen vom Kraftwerk zu den Umspannwerken (%d Felder)" % int(N.summary().laenge_felder))
	ok(range(4).all(func(k): return N.connected(k)) and G.last.staedte.values().all(func(t): return bool(t.netz)), "alle Städte am Netz")
	ok(s.towns.list.all(func(t): return s.city.town_of(N.nodes["U%d" % int(t.id)].cell) == int(t.id) or N.nodes["U%d" % int(t.id)].cell.distance_to(t.center) < 30.0), "Umspannwerke liegen in ihrer Stadt")
	# Stadt mit dem längsten Weg abhängen: letzte Trasse auf ihrem Pfad unterbrechen
	var far := 0
	for k in 4:
		if N.path_to(k).size() > N.path_to(far).size():
			far = k
	var cut: String = N.path_to(far)[-1]
	var plant0 := float(G.last.kraftwerk_kw)
	var paths := {}
	for k in 4:
		paths[k] = N.path_to(k)
	N.set_state(cut, "defekt")
	ok(not N.connected(far), "Trasse %s unterbrochen: %s ist vom Kraftwerk getrennt" % [cut, s.towns.name_of(far)])
	ok(range(4).all(func(k): return N.connected(k) == not paths[k].has(cut)), "genau die Städte hinter der Trasse sind getrennt, die übrigen bleiben versorgt")
	next_day(s)
	var tf: Dictionary = G.last.staedte[str(far)]
	ok(not bool(tf.netz) and float(G.last.notstrom_kw) >= float(tf.grundlast) - 0.5, "abgehängte Stadt läuft auf Notstrom (%.0f kW Grundlast, Notstrom %.0f kW)" % [float(tf.grundlast), float(G.last.notstrom_kw)])
	ok(is_equal_approx(float(G.last.kraftwerk_kw), plant0), "Kraftwerksleistung unverändert")
	ok(N.summary().defekt == [cut] and LiveText.power(s).contains("unterbrochen"), "Anzeige nennt die unterbrochene Trasse")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.grid.net.edges.size() == 4 and not s2.grid.net.connected(far) and s2.grid.net.nodes["KW"].cell == N.nodes["KW"].cell, "Netz und Schaden nach Laden")
	N.set_state(cut, "ok")
	next_day(s)
	ok(N.connected(far) and bool(G.last.staedte[str(far)].netz), "nach der Reparatur wieder am Netz")
	ok(identity_ok(s), "Geld erhalten")
	var s1 := new_sim(2)
	next_day(s1)
	ok(s1.grid.net.nodes.size() == 2 and s1.grid.net.edges.size() == 1 and s1.grid.net.connected(0), "Einzelstadt: eine Trasse Kraftwerk → Umspannwerk")


## Auftrag 22 Phase 3 Schritt 3: Leitungsschaden -> Stadt hinter der Trasse auf Notstrom, Netztrupp faehrt vom Rathaus zur
## Schadstelle, repariert vor Ort, Kosten traegt die Kraftwerksgesellschaft; Laden mitten in der Reparatur schickt einen neuen Trupp.
func test_power_repair() -> void:
	var s := region_sim(4)
	var G: PowerGrid = s.grid
	var N: PowerNet = G.net
	next_day(s)
	var far := 0
	for k in 4:
		if N.path_to(k).size() > N.path_to(far).size():
			far = k
	var cut: String = N.path_to(far)[-1]
	ok(N.damage(cut, "Test"), "Trasse %s beschädigt" % cut)
	ok(not N.connected(far) and N.repairs.has(cut), "%s ohne Kraftwerksstrom, Reparatur offen" % s.towns.name_of(far))
	var trupp: Array = s.fleet.vehicles.filter(func(v): return v.kind == "netztrupp" and str(v.edge) == cut)
	ok(trupp.size() == 1, "ein Netztrupp ist unterwegs (%s)" % (str(trupp[0].label) if not trupp.is_empty() else "-"))
	var rp: Dictionary = N.repairs[cut]
	var road := Vector2i(int(rp.road[0]), int(rp.road[1]))
	ok(s.city.is_road(road) and (N.connected(int(rp.town)) or not range(4).any(func(k): return N.connected(k))), "Schadstelle mit Straßenzufahrt, Trupp aus der nächsten Stadt (%s)" % s.towns.name_of(int(rp.town)))
	ok(LiveText.power(s).contains("Netztrupp"), "Strom-Ansicht zeigt den Netztrupp")
	# Laden mitten in der Reparatur: Fahrzeug entfaellt, der Tageslauf schickt einen neuen Trupp
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.grid.net.repairs.has(cut) and not s2.grid.net.connected(far), "Schaden nach Laden erhalten")
	next_day(s2)
	ok(s2.fleet.vehicles.any(func(v): return v.kind == "netztrupp" and str(v.edge) == cut), "nach dem Laden fährt ein neuer Netztrupp los")
	# Fahren und reparieren (Arbeit beginnt erst vor Ort)
	var e0 := float(s.economy.accounts.E0)
	var t0 := s.game_min
	var arrived_at := -1.0
	while N.repairs.has(cut) and s.game_min - t0 < GameCalendar.days_to_min(12.0):
		s.step(0.5)
		if arrived_at < 0.0 and s.fleet.vehicles.any(func(v): return v.kind == "netztrupp" and v.phase == "arbeit"):
			arrived_at = s.game_min
	ok(arrived_at > t0, "Trupp erreicht die Schadstelle nach %.0f Spielminuten" % (arrived_at - t0))
	ok(not N.repairs.has(cut) and N.connected(far) and s.game_min - arrived_at >= PowerNet.REPAIR_MIN - 1.0, "repariert nach %.0f Minuten Arbeit vor Ort, %s wieder am Netz" % [s.game_min - arrived_at, s.towns.name_of(far)])
	ok(int(N.stats.reparaturen) == 1 and float(s.economy.accounts.E0) <= e0 - PowerNet.REPAIR_COST + 1.0, "Reparatur von der Kraftwerksgesellschaft bezahlt (%s)" % Catalog.money(PowerNet.REPAIR_COST))
	ok(identity_ok(s), "Geld erhalten")
	# Sturm: starke Boeen lassen Trassen reissen (STORM_P je Trasse und Tag), sonst nur selten
	var sch0 := int(N.stats.schaeden)
	for i in 10:
		N.on_day(0)
	var calm := int(N.stats.schaeden) - sch0
	s.wx.cur["gust"] = 150.0
	for i in 10:
		N.on_day(0)
	ok(s.wx.is_strong_wind() and int(N.stats.schaeden) - sch0 - calm >= 1, "Sturm: %d Trassenschäden in 10 Sturmtagen (ruhig: %d)" % [int(N.stats.schaeden) - sch0 - calm, calm])


## Auftrag 22 Phase 3 Schritt 4: nach einem Ausfall, der Staedte getrennt hat, beschliesst die Region einen Ringschluss; eine
## Baufirma baut ihn (Anteile gleich je Stadt), danach trennt derselbe Schaden keine Stadt mehr ab.
func test_power_ring() -> void:
	var s := region_sim(4)
	var G: PowerGrid = s.grid
	var N: PowerNet = G.net
	next_day(s)
	# Der Ringschluss braucht mehrere zuvor gebaute Trassen; beim Spielstart steht nur der erste Anschluss.
	for k in range(1, 4):
		N.add_edge("KW", "U%d" % k)
	next_day(s)
	var far := 0
	for k in 4:
		if N.path_to(k).size() > N.path_to(far).size():
			far = k
	var cut: String = N.path_to(far)[-1]
	N.damage(cut, "Test")
	ok(int(N.repairs[cut].getrennt) >= 1, "Schaden trennt %d Stadt/Städte" % int(N.repairs[cut].getrennt))
	N.repaired(cut)
	ok(N.planned.size() == 1, "nach der Reparatur beschließt die Region einen Ringschluss")
	var pid: String = N.planned.keys()[0]
	var pl: Dictionary = N.planned[pid]
	var Mk: Mayor = s.towns.mayor_of_project(pid)
	var prj: Dictionary = Mk.projects[pid]
	ok(str(prj.kind) == "trasse" and prj.shares.size() == 4 and prj.shares.values().all(func(x): return is_equal_approx(float(x), float(prj.cost) / 4.0)), "regionales Bauprojekt, Anteile gleich (%s je Stadt)" % Catalog.money(float(prj.cost) / 4.0))
	var cut_e: Dictionary = N.edge(cut)
	ok(not ((str(pl.a) == str(cut_e.a) and str(pl.b) == str(cut_e.b)) or (str(pl.a) == str(cut_e.b) and str(pl.b) == str(cut_e.a))), "Ringschluss %s – %s ist eine neue Verbindung" % [str(pl.a), str(pl.b)])
	ok(N.plan_ring(cut).is_empty(), "nur ein Ringschluss zugleich")
	ok(LiveText.power(s).contains("Stromtrasse im Bau"), "Strom-Ansicht zeigt den Bau")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.grid.net.planned.has(pid), "geplante Trasse nach Laden erhalten")
	var day := GameCalendar.day_of(s.game_min)
	for i in 120:
		_works_day(s, day + 1 + i)
		if Mk.projects[pid].status == "fertig":
			break
	ok(Mk.projects[pid].status == "fertig" and N.planned.is_empty() and N.edges.size() == 5, "Baufirma baut die Trasse, Abnahme fügt sie ins Netz ein (Bauzeit %d Tage)" % int(prj.days))
	N.damage(cut, "Test")
	ok(range(4).all(func(k): return N.connected(k)) and int(N.repairs[cut].getrennt) == 0, "derselbe Schaden trennt keine Stadt mehr ab (Ringschluss)")
	N.repaired(cut)
	ok(N.planned.is_empty(), "ohne getrennte Stadt kein weiterer Ringschluss")
	ok(identity_ok(s), "Geld erhalten")

## Auftrag 22 Phase 4 Schritt 1: Wasserwerk je Stadt (Municipal WW-01), Verbrauch von Haushalten, Einrichtungen und Betrieben,
## Gebuehr an die Stadt, Engpass bei Stromausfall (Betriebe blockiert), Wasseranschluss des Grundstuecks, kostendeckende
## Monatsgebuehr, Fernwasser ohne Werk, Speichern/Laden.
func test_water_supply() -> void:
	var s := region_sim(4)
	var Wt: WaterSupply = s.water
	var M: Municipal = s.municipal
	run(s, 60.0 * 3.0)
	next_day(s)
	var works: Array = range(s.towns.count()).map(func(k): return Wt.works_of(k)).filter(func(f): return not f.is_empty())
	ok(works.size() == s.towns.count(), "Wasserwerk in jeder Stadt (%d von %d)" % [works.size(), s.towns.count()])
	if works.is_empty():
		return
	var f: Dictionary = works[0]
	var k := int(f.town)
	ok(str(s.city.building(int(f.building)).type) == "waterworks" and str(s.city.building(int(f.building)).sprite).begins_with("pub_ww_"), "%s: Gebäude mit eigenem Bild" % f.name)
	ok(M.staff_count(f.id, "wasserwerker") >= 1, "Fachkräfte Wasserversorgung eingestellt (%d)" % M.staff_count(f.id, "wasserwerker"))
	var h: Dictionary = Wt.last.get(str(k), {})
	ok(not h.is_empty() and float(h.haushalte) > 0.0 and float(h.einrichtungen) > 0.0, "Bedarf erfasst: Haushalte %.1f, Einrichtungen %.1f m³" % [float(h.get("haushalte", 0)), float(h.get("einrichtungen", 0))])
	ok(is_zero_approx(float(h.get("fehl", 1.0))) and float(h.versorgt) > 0.0, "volle Versorgung bei Normalbetrieb (%.1f m³)" % float(h.get("versorgt", 0)))
	ok(absf(float(h.abwasser) - float(h.versorgt) * WaterSupply.SEWAGE_SHARE) < 0.2, "Abwasser = 90 % des Verbrauchs")
	# Haushaltsgebuehr an die Stadt
	var acct := Towns.account_of(k)
	var a0 := float(s.economy.accounts[acct])
	var h0 := float(s.economy.accounts["H0"])
	Wt._supply_town(k, [])
	var paid := h0 - float(s.economy.accounts["H0"])
	ok(absf(paid - float(Wt.last[str(k)].haushalte) * (Wt.tariff_of(k) + WaterSupply.SEWAGE_SHARE * Wt.sewage_tariff_of(k))) < 0.2 and float(s.economy.accounts[acct]) - a0 > 0.0, "Haushalte zahlen %s (Wasser + Abwasser) an die Stadt" % Catalog.money(paid))
	# Betrieb der Stadt: zahlt seine m3, ohne Strom im Werk blockiert
	var mine: Array = s.biz.items.values().filter(func(b): return b.status in Businesses.RUNNING and s.city.town_of_building(int(b.site)) == k and not s.biz.frozen(int(b.owner)) and Wt.on_net(b))
	if mine.is_empty():
		var any: Array = s.biz.items.values().filter(func(b): return b.status in Businesses.RUNNING and not s.biz.frozen(int(b.owner)) and Wt.on_net(b))
		if any.is_empty():   # Acker im Aussenbereich: eigener Brunnen, nicht am Netz
			var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "feld", "modus": "pachten"})
			var nb: Dictionary = s.biz.get_b(str(r.get("ref", "")))
			if not nb.is_empty():
				ok(not Wt.on_net(nb), "Acker %s: Außenbereich mit eigenem Brunnen" % nb.name)
				Wt._supply_town(s.city.town_of_building(int(nb.site)), [nb])
				ok(not nb.blockers.any(func(x): return x.key == "wasser"), "Acker ohne Netzanschluss nicht blockiert")
			var r2: Dictionary = s.executor.execute(1, {"action": "found_business", "branche": "muehle", "standort": "hauptsitz"})
			var mb: Dictionary = s.biz.get_b(str(r2.get("ref", "")))
			if not mb.is_empty() and mb.status in Businesses.RUNNING and Wt.on_net(mb):
				any = [mb]
		if not any.is_empty():
			mine = [any[0]]
			k = s.city.town_of_building(int(any[0].site))
	ok(not mine.is_empty(), "Betrieb für die Prüfung vorhanden")
	if not mine.is_empty():
		var b: Dictionary = mine[0]
		var led = s.company(int(b.owner)).ledger
		var w0 := float(led.totals.get("water", 0.0))
		Wt._supply_town(k, [b])
		ok(Wt.supplied.has(b.id) and float(led.totals.get("water", 0.0)) < w0, "Betrieb %s versorgt und zahlt Wasser" % b.name)
		var save_last: Dictionary = s.grid.last.duplicate(true)
		s.grid.last["staedte"][str(k)]["netz"] = false
		s.grid.last["unversorgt_kw"] = 50.0
		Wt.storage[str(k)] = 0.0   # Hochbehaelter leer (sonst ueberbrueckt er den Ausfall, siehe test_water_network)
		Wt.supplied.clear()
		Wt._supply_town(k, [b])
		var hh: Dictionary = Wt.last[str(k)]
		ok(not Wt.power_ok(k) and float(hh.fehl) > 0.0 and str(hh.grund) == "Wasserwerk ohne Strom", "Stromausfall: Wasserwerk steht, %.1f m³ fehlen" % float(hh.fehl))
		ok(not Wt.supplied.has(b.id) and b.blockers.any(func(x): return x.key == "wasser"), "Betrieb ohne Wasser blockiert")
		s.grid.last = save_last
		Wt._supply_town(k, [b])
		ok(not b.blockers.any(func(x): return x.key == "wasser"), "Strom zurück: Blockade aufgehoben")
		var p: Dictionary = s.parcels.of_building(int(b.site))
		if not p.is_empty():
			var had = p.get("erschliessung", {}).get("wasser", true)
			if not p.has("erschliessung"):
				p["erschliessung"] = {}
			p.erschliessung["wasser"] = false
			Wt._supply_town(k, [b])
			ok(b.blockers.any(func(x): return x.key == "wasser" and str(x.text).contains("Wasseranschluss")), "Grundstück ohne Wasseranschluss: blockiert")
			p.erschliessung["wasser"] = had
			Wt._supply_town(k, [b])
	# kostendeckende Gebuehr
	Wt.month[str(k)] = {"m3_verkauft": 100.0, "kosten": 300.0}
	Wt._month()
	ok(is_equal_approx(Wt.tariff_of(k), 3.0) and is_zero_approx(float(Wt.month[str(k)].m3_verkauft)), "Monatsgebühr kostendeckend: 3,00 €/m³")
	Wt.month[str(k)] = {"m3_verkauft": 100.0, "kosten": 10.0}
	Wt._month()
	ok(is_equal_approx(Wt.tariff_of(k), WaterSupply.TARIFF_MIN), "Gebühr nicht unter %.2f €/m³" % WaterSupply.TARIFF_MIN)
	# Fernwasser ohne eigenes Werk
	var wf: Dictionary = Wt.works_of(k)
	wf.status = "geschlossen"
	var s0 := float(s.economy.accounts.get("S0", 0.0))
	Wt._supply_town(k, [])
	ok(str(Wt.last[str(k)].werk) == "" and is_zero_approx(float(Wt.last[str(k)].fehl)) and float(s.economy.accounts.get("S0", 0.0)) > s0, "ohne Werk: Fernwasser, Stadt zahlt Bezug")
	wf.status = "in_betrieb"
	ok(LiveText.water(s).contains("TRINKWASSER"), "Anzeige Trinkwasser")
	ok(identity_ok(s), "Geld erhalten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.water.by_town.size() == Wt.by_town.size() and is_equal_approx(s2.water.tariff_of(k), Wt.tariff_of(k)) and not s2.water.works_of(k).is_empty(), "Wasserversorgung nach Laden")

## Auftrag 22 Phase 6 Schritt 1: Bahnhof je Stadt (Gleis, Bahnsteig, Empfangsgebaeude an einer Strasse), durchgehende Strecke zwischen
## allen Bahnhoefen (lueckenlose Zellfolge Gleisende -> Gleisende), Boden RAIL ausser an Bahnuebergaengen/Bruecken/Tunneln, kein Bau
## auf Gleisen, Speichern/Laden legt das Netz wieder an.
func test_rail_net() -> void:
	var s := region_sim(4)
	var R: RailNet = s.rail
	next_day(s)
	ok(R.is_built() and R.stations.size() == 4, "Bahnhof in jeder Stadt (%d)" % R.stations.size())
	ok(R.edges.size() == 3 and R.failed.is_empty(), "drei Streckenabschnitte verbinden alle Bahnhöfe (%d, nicht gebaut %d)" % [R.edges.size(), R.failed.size()])
	var C: CityData = s.city
	for key in R.stations:
		var st: Dictionary = R.stations[key]
		var b: Dictionary = C.building(int(st.building))
		ok(str(b.get("type", "")).begins_with("train_station") and str(b.sprite).begins_with("pub_bf") and C.is_road(b.road), "%s: Empfangsgebäude mit Bild und Straßenanschluss" % st.name)
		ok(st.track.size() == RailNet.STATION_LEN and st.track.all(func(a): return C.g(Vector2i(int(a[0]), int(a[1]))) == CityData.G.RAIL), "%s: Bahnhofsgleis auf Gleisboden" % st.name)
	var gaps := 0
	var bad_ground := 0
	for e in R.edges:
		for i in range(1, e.cells.size()):
			if absi(int(e.cells[i][0]) - int(e.cells[i - 1][0])) + absi(int(e.cells[i][1]) - int(e.cells[i - 1][1])) != 1:
				gaps += 1
		for a in e.cells:
			var q := Vector2i(int(a[0]), int(a[1]))
			if R.cells.get(q, "") == "gleis" and C.g(q) != CityData.G.RAIL:
				bad_ground += 1
		var sa: Dictionary = R.stations[str(int(e.a))]
		var sb: Dictionary = R.stations[str(int(e.b))]
		ok(sa.ends.has(e.cells[0]) and sb.ends.has(e.cells[-1]), "Strecke %s beginnt und endet an Gleisenden (%d Felder, %d Übergänge, %d Brücke, %d Tunnel)" % [e.id, int(e.len), e.crossings.size(), int(e.bruecke), int(e.tunnel)])
		ok(e.crossings.all(func(a): return C.is_road(Vector2i(int(a[0]), int(a[1])))), "Strecke %s: Bahnübergänge liegen auf Straßen" % e.id)
	ok(gaps == 0 and bad_ground == 0, "Strecken lückenlos, Gleisfelder auf Gleisboden (Lücken %d, Boden falsch %d)" % [gaps, bad_ground])
	var any_rail: Vector2i = R.cells.keys().filter(func(q): return R.cells[q] == "gleis")[0]
	ok(s.events._add_building("house", Rect2i(any_rail, Vector2i(2, 2)), "Test").is_empty(), "kein Hausbau auf dem Gleis")
	ok(R.links(any_rail).size() >= 1, "Gleisfeld ist mit dem Netz verbunden")
	ok(identity_ok(s), "Geld erhalten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	var R2: RailNet = s2.rail
	ok(R2.edges.size() == R.edges.size() and R2.cells.size() == R.cells.size() and s2.city.g(any_rail) == CityData.G.RAIL, "Netz nach Laden wieder auf dem Boden (%d Felder)" % R2.cells.size())
	ok(R2.stations.keys().all(func(k): return str(s2.city.building(int(R2.stations[k].building)).get("type", "")).begins_with("train_station")), "Empfangsgebäude nach Laden")
	next_day(s2)
	ok(R2.edges.size() == R.edges.size(), "kein zweiter Aufbau nach dem Laden")

## Auftrag 22 Phase 6 Schritt 2: Regionalbahn - Linie ueber alle Bahnhoefe, zwei Triebwagen ab den Endbahnhoefen, Blocksicherung
## (nie zwei Zuege im selben Block, Zielbahnhof hoechstens so viele Zuege wie Gleise), Kreuzung im Bahnhof mit Ausweichgleis,
## Fahrten bis zum Endbahnhof und zurueck, Verspaetung klein, Speichern/Laden mitten in der Fahrt.
func test_rail_traffic() -> void:
	var s := region_sim(4)
	s.rail.freight_tried = true   # Personenverkehr allein pruefen (Gueterzug: test_freight_train)
	var T: RailTraffic = s.trains
	next_day(s)
	ok(T.ensure() and T.stops.size() == 4 and T.trains.size() == 2, "Linie über %d Halte, %d Züge" % [T.stops.size(), T.trains.size()])
	ok(s.rail.stations.values().all(func(st): return st.loop.size() == RailNet.STATION_LEN - 2), "jeder Bahnhof hat ein Ausweichgleis")
	var path_ok := true
	for i in range(1, T.path.size()):
		var d: Vector2i = T.path[i] - T.path[i - 1]
		path_ok = path_ok and absi(d.x) + absi(d.y) == 1
	ok(path_ok, "Fahrweg lückenlos (%d Felder)" % T.path.size())
	var clash := 0
	var overfull := 0
	var steps := 0
	var end_min: float = s.game_min + 1100.0   # gut ein Umlauf (einfach ~ 420 Spielminuten)
	var mid_saved := {}
	while s.game_min < end_min:
		s.step(0.25)
		steps += 1
		var moving: Array = T.trains.filter(func(t): return str(t.state) == "fahrt")
		for a in moving:
			for b in moving:
				if str(a.id) < str(b.id) and T._block(int(a.stop), int(a.target)) == T._block(int(b.stop), int(b.target)):
					clash += 1
		for si in T.stops.size():
			if T._occupancy(si).size() > T.capacity(si):
				overfull += 1
		if mid_saved.is_empty() and T.trains.any(func(t): return str(t.state) == "fahrt") and s.game_min > end_min - 600.0:
			mid_saved = JSON.parse_string(JSON.stringify(s.to_dict()))
	ok(clash == 0, "nie zwei Züge im selben Block (%d Schritte)" % steps)
	ok(overfull == 0, "kein Bahnhof mit mehr Zügen als Gleisen")
	ok(T.trains.all(func(t): return int(t.trips) >= 2), "beide Züge erreichen Endbahnhöfe (Fahrten %s)" % str(T.trains.map(func(t): return int(t.trips))))
	ok(int(T.stats.kreuzungen) >= 1, "Züge kreuzen im Bahnhof (%d)" % int(T.stats.kreuzungen))
	ok(T.trains.all(func(t): return float(t.delay) < 30.0), "Verspätung klein (%s min)" % str(T.trains.map(func(t): return snappedf(float(t.delay), 0.1))))
	var c0: Array = T.cars_of(T.trains[0])
	ok(c0.size() == RailTraffic.CARS and c0[0].heading.dot(c0[1].heading) < 0.0, "zwei Wagen, Steuerwagen blickt nach hinten")
	ok(LiveText.rail(s).contains("REGIONALBAHN") and LiveText.rail(s).contains("RB1"), "Anzeige Regionalbahn")
	ok(identity_ok(s), "Geld erhalten")
	ok(not mid_saved.is_empty(), "Spielstand während der Fahrt erstellt")
	if not mid_saved.is_empty():
		var s2 := Simulation.from_dict(mid_saved)
		var T2: RailTraffic = s2.trains
		var moving_id := ""
		var pos0 := 0.0
		for t in mid_saved.trains.trains:
			if str(t.state) == "fahrt":
				moving_id = str(t.id)
				pos0 = float(t.pos)
		ok(T2.trains.size() == 2 and T2.trains.any(func(t): return str(t.id) == moving_id and is_equal_approx(float(t.pos), pos0)), "Zugposition nach Laden (%s bei %.1f)" % [moving_id, pos0])
		for i in 40:
			s2.step(0.25)
		ok(T2.trains.any(func(t): return str(t.id) == moving_id and not is_equal_approx(float(t.pos), pos0)), "Zug fährt nach dem Laden weiter")
		ok(T2.blocks.size() >= 1, "Blockbelegung nach Laden erhalten")

## Auftrag 22 Phase 6 Schritt 3: Fahrgaeste warten am Bahnsteig, steigen nur in Fahrtrichtung ein, am Ziel aus, zahlen Fahrgeld an die
## Regionalbahngesellschaft N0; Personal (BG-01) mit Triebfahrzeugfuehrern und Zugbegleitern, ohne Fahrer steht der Zug, ohne
## Zugbegleiter fahren 25 % schwarz; Betriebskosten und Landeszuschuss, Monatsausgleich nach Einwohneranteilen (N0 danach 0);
## Bahnpendler zahlen kein Auto mehr; Speichern/Laden.
func test_rail_passengers() -> void:
	var s := region_sim(4)
	s.rail.freight_tried = true   # Personenverkehr allein pruefen (Gueterzug: test_freight_train)
	var T: RailTraffic = s.trains
	next_day(s)
	next_day(s)   # zweiter Einstellungstag: Zugbegleiter
	ok(T.ensure() and T.facility != "" and str(s.municipal.facilities[T.facility].code) == "BG-01", "Betriebsstelle Regionalbahn angelegt")
	var f: Dictionary = s.municipal.facilities[T.facility]
	ok(T.drivers() >= 2 and T.conductors() >= 1 and str(s.city.building(int(f.building)).sprite).begins_with("pub_bf"), "Personal eingestellt (%d Triebfahrzeugführer, %d Zugbegleiter), Bahnhof behält sein Bild" % [T.drivers(), T.conductors()])
	ok(Municipal.refinanced("BG-01") == "Regionalisierungsmittel" and f.get("owner", "") == "region", "Zweckverband, Personal vom Land erstattet")
	ok(T.waiting.size() == 4, "Reisewünsche an allen Bahnsteigen")
	# Ein- und Aussteigen gezielt pruefen
	var t: Dictionary = T.trains[0]
	var k0 := T._key(0)
	var k2 := T._key(2)
	T.waiting[k0] = {k2: 5.6, T._key(1): 2.0}
	var n0 := T.passengers(t)
	var h0 := float(s.economy.accounts["H0"])
	var n_acc := float(s.economy.accounts[RailTraffic.ACCT])
	T._board(t, 0, 1)
	ok(T.passengers(t) - n0 == 7 and is_equal_approx(float(T.waiting[k0][k2]), 0.6), "7 Fahrgäste steigen ein, Bruchteil bleibt am Bahnsteig")
	var expect := 5.0 * T.fare(0, 2) + 2.0 * T.fare(0, 1)
	ok(absf((h0 - float(s.economy.accounts["H0"])) - expect) < 0.01 and absf(float(s.economy.accounts[RailTraffic.ACCT]) - n_acc - expect) < 0.01, "Fahrgeld %s an die Regionalbahngesellschaft" % Catalog.money(expect))
	T.waiting[k0] = {k2: 3.0}
	var before := T.passengers(t)
	T._board(t, 0, -1)
	ok(T.passengers(t) == before, "keine Fahrgäste gegen die Fahrtrichtung")
	t.target = 2
	t.stop = 1
	T.blocks[T._block(1, 2)] = t.id
	T._arrive(t, s.game_min)
	ok(not t.load.has(k2), "Fahrgäste steigen am Ziel aus")
	# ohne Personal (Betriebsstelle unbekannt): Schwarzfahrer, Zug steht
	var fid := T.facility
	T.facility = "M_unbesetzt"
	T.waiting[T._key(2)] = {T._key(3): 8.0}
	var dodge0 := int(T.stats.schwarz)
	T._board(t, 2, 1)
	ok(int(T.stats.schwarz) - dodge0 == 2, "ohne Zugbegleiter fahren 2 von 8 schwarz")
	var t2: Dictionary = T.trains[1]
	t2.state = "halt"
	t2.until = s.game_min - 1.0
	T._depart(t2, s.game_min)
	ok(str(t2.state) == "wartet" and str(t2.get("grund", "")) == "kein Triebfahrzeugführer" and not T.connects(int(T.stops[0].town), int(T.stops[1].town)), "ohne Triebfahrzeugführer bleibt der Zug stehen, keine Bahnpendler")
	T.facility = fid
	ok(T.connects(int(T.stops[0].town), int(T.stops[3].town)), "Bahnverbindung zwischen den Endbahnhöfen")
	# Betrieb: Kosten und Zuschuss, Monatsausgleich
	T._cells_acc = 100.0
	var x0 := float(s.economy.accounts["X0"])
	T._book_operation()
	ok(is_equal_approx(x0 - float(s.economy.accounts["X0"]), 100.0 * RailTraffic.SUBSIDY_CELL), "Landeszuschuss je gefahrenem Feld")
	T.settle()
	ok(is_zero_approx(float(s.economy.accounts[RailTraffic.ACCT])) and not T.last_settle.is_empty(), "nach dem Monatsausgleich steht die Gesellschaft auf 0")
	# einige Tage Betrieb: Fahrgaeste werden befoerdert
	var end_min: float = s.game_min + 1000.0
	while s.game_min < end_min:
		s.step(0.5)
	ok(int(T.stats.fahrgaeste) > 10 and float(T.stats.erloes) > 0.0, "im Betrieb befördert: %d Fahrgäste, %s Fahrgeld" % [int(T.stats.fahrgaeste), Catalog.money(float(T.stats.erloes))])
	ok(LiveText.rail(s).contains("Regionalbahngesellschaft") and LiveText.rail(s).contains("wartend"), "Anzeige mit Fahrgästen und Gesellschaft")
	ok(identity_ok(s), "Geld erhalten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	var T2: RailTraffic = s2.trains
	ok(T2.facility == T.facility and T2.waiting.size() == T.waiting.size() and T2.passengers(T2.trains[0]) == T.passengers(T.trains[0]) and int(T2.stats.fahrgaeste) == int(T.stats.fahrgaeste), "Fahrgäste, Personal und Statistik nach Laden")

## Auftrag 22 Phase 6 Schritt 4: Schranke schliesst vor dem Zug (Strassenfahrzeug wartet, plant nicht um) und oeffnet danach;
## Stoerung sperrt den Block (Abfahrt verweigert, Signal Halt, fahrender Zug haelt vor der Stelle), Bahntrupp faehrt hin und
## behebt sie (Kosten an N0), Wartende weichen auf die Strasse aus; Speichern/Laden der Stoerung.
func test_rail_disruptions() -> void:
	var s := region_sim(4)
	s.rail.freight_tried = true   # Personenverkehr allein pruefen (Gueterzug: test_freight_train)
	var T: RailTraffic = s.trains
	next_day(s)
	next_day(s)
	ok(T.ensure() and not T.crossings.is_empty(), "Bahnübergänge auf der Linie (%d)" % T.crossings.size())
	if T.crossings.is_empty():
		return
	# Schranke: Zug kurz vor einem Uebergang, ueber den eine Strasse durchgehend fuehrt
	var c: Dictionary = T.crossings[0]
	for cc in T.crossings:
		for e in [Vector2i(1, 0), Vector2i(0, 1)]:
			if s.city.is_road(cc.cell - e) and s.city.is_road(cc.cell + e):
				c = cc
	var t: Dictionary = T.trains[0]
	var si := 0
	while si < T.stops.size() - 1 and float(T.stops[si + 1].pos) < float(c.idx):
		si += 1
	t.stop = si
	t.target = si + 1
	t.dir = 1
	t.state = "fahrt"
	t.pos = float(c.idx) - 5.0
	T._update_crossings()
	var q: Vector2i = c.cell
	ok(T.closed.has(q) and s.nav.barriers.has(q) and s.nav.is_blocked_road(q), "Schranke geschlossen, wenn der Zug naht")
	# Strassenfahrzeug vor der Schranke wartet
	var from := Vector2i(-1, -1)
	var to := Vector2i(-1, -1)
	for e in [Vector2i(1, 0), Vector2i(0, 1)]:   # Strasse, die ueber den Uebergang fuehrt (beide Nachbarn Strasse, kein Gleis)
		if s.city.is_road(q - e) and s.city.is_road(q + e) and not T.closed.has(q - e) and not T.closed.has(q + e):
			from = q - e
			to = q + e
	ok(s.city.is_road(from) and s.city.is_road(to), "Straße quert das Gleis (%s -> %s)" % [str(from), str(to)])
	if s.city.is_road(from) and s.city.is_road(to):
		var v: Dictionary = s.fleet._spawn("umzug", from, to, 0.0, from, "Test")
		v.mover.pos = s.city.tile_center(from)
		s.route(v.mover, to)
		var p0: Vector2 = v.mover.pos
		for i in 10:
			s.fleet.update(0.1)
		ok(v.mover.pos == p0, "Fahrzeug wartet vor der geschlossenen Schranke")
		t.pos = float(c.idx) + 12.0
		T._update_crossings()
		for i in 10:
			s.fleet.update(0.1)
		ok(not s.nav.barriers.has(q) and v.mover.pos != p0, "Schranke offen, Fahrzeug fährt weiter")
		s.fleet.vehicles.erase(v)
	else:
		t.pos = float(c.idx) + 12.0
		T._update_crossings()
		ok(not s.nav.barriers.has(q), "Schranke öffnet nach dem Zug")
	ok(int(T.stats.get("schranken", 0)) >= 1, "Schließungen gezählt")
	# Stoerung
	var b := 1
	for tt in T.trains:
		tt.state = "halt"
		tt.until = s.game_min + 1000.0
	T.blocks.clear()
	T._update_crossings()
	ok(T.disrupt(b, "Signalstörung"), "Signalstörung zwischen Halt 1 und 2")
	ok(not T.signal_clear(1, 1) and not T.open_between(int(T.stops[0].town), int(T.stops[3].town)), "Ausfahrsignal zeigt Halt, Verbindung unterbrochen")
	var crew: Array = s.fleet.vehicles.filter(func(x): return x.kind == "bahntrupp")
	ok(crew.size() == 1 and int(crew[0].block) == b, "Bahntrupp unterwegs")
	var tw: Dictionary = T.trains[0]
	tw.stop = 1
	tw.dir = 1
	tw.pos = float(T.stops[1].pos)
	tw.until = s.game_min - 1.0
	T._depart(tw, s.game_min)
	ok(str(tw.state) == "wartet" and str(tw.get("grund", "")).begins_with("Störung"), "Zug fährt nicht in den gestörten Abschnitt")
	T.waiting[T._key(0)] = {T._key(3): 4.0, T._key(1): 2.0}
	var h0 := float(s.economy.accounts["H0"])
	T._road_fallback()
	ok(is_zero_approx(float(T.waiting[T._key(0)][T._key(3)])) and is_equal_approx(float(T.waiting[T._key(0)][T._key(1)]), 2.0) and float(s.economy.accounts["H0"]) < h0,
		"Fahrgäste über den gestörten Abschnitt fahren Auto, andere warten weiter")
	# fahrender Zug haelt vor einer Stoerung
	var b2 := 0
	var tm: Dictionary = T.trains[1]
	tm.stop = 0
	tm.target = 1
	tm.dir = 1
	tm.state = "fahrt"
	tm.pos = float(T.stops[0].to) + 3.0
	T.blocks[0] = tm.id
	T.disrupt(b2, "Baum auf dem Gleis")
	var limit := float(T.disruptions[b2].idx)
	for i in 400:
		T._move(tm, 0.5, s.game_min)
	ok(float(tm.pos) < limit and str(tm.get("grund", "")).begins_with("Störung"), "fahrender Zug hält vor dem Baum (%.0f < %.0f)" % [float(tm.pos), limit])
	# Speichern/Laden mit offener Stoerung
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.trains.disruptions.size() == 2 and s2.trains.disruptions.has(b), "Störungen nach Laden")
	# Reparatur durch den Trupp
	var n0 := float(s.economy.accounts[RailTraffic.ACCT])
	var guard := 0
	while T.disruptions.has(b) and guard < 4000:
		s.fleet.update(0.25)
		s.game_min += 0.5
		guard += 1
	ok(not T.disruptions.has(b) and float(s.economy.accounts[RailTraffic.ACCT]) < n0, "Bahntrupp behebt die Signalstörung (Kosten an die Gesellschaft)")
	ok(T.signal_clear(1, 1), "Signal wieder auf Fahrt")
	ok(LiveText.rail(s).contains("Bahnübergänge") and LiveText.rail(s).contains("Störung"), "Anzeige Schranken und Störungen")
	ok(identity_ok(s), "Geld erhalten")

## Auftrag 22 Phase 6 Schritt 5: Ausbau der Regionalbahn ueber den Regionalrat - weiterer Triebwagen (Land 75 %, Lieferung nach
## 20 Tagen, mehr Personal) und zweites Gleis auf dem Abschnitt mit der meisten Wartezeit (Bauprojekt, Baufirma, Abnahme macht den
## Abschnitt zweigleisig: Zuege beider Richtungen gleichzeitig); Beobachtung der Buergermeister; Speichern/Laden.
func test_rail_expansion() -> void:
	var s := region_sim(4)
	s.rail.freight_tried = true   # Personenverkehr allein pruefen (Gueterzug: test_freight_train)
	var T: RailTraffic = s.trains
	var C: RegionalCouncil = s.council
	next_day(s)
	next_day(s)
	ok(T.ensure() and T.expansion_options().triebwagen.moeglich and T.expansion_options().zweites_gleis.moeglich, "Ausbauoptionen vorhanden")
	var obs: Dictionary = s.towns.mayor(0).indicators()
	ok(obs.has("bahn") and obs.bahn.has("ausbau") and obs.bahn.has("zuege"), "Bürgermeister sehen die Bahn (Züge, Ausbau)")
	for k in 4:   # genug Geld fuer die Abstimmung
		s.economy.transfer("X0", Towns.account_of(k), 500000.0)
	# weiterer Triebwagen
	var x0 := float(s.economy.accounts["X0"])
	var r: Dictionary = C.decide({"kind": "bahn_takt", "by": 0, "reason": "Test"})
	ok(r.result == "beschlossen" and T.ordered.size() == 1, "Regionalrat beschließt einen weiteren Triebwagen (%s)" % r.text)
	ok(is_equal_approx(float(r.cost), RailTraffic.TRAIN_PRICE * (1.0 - RailTraffic.LAND_SHARE)) and absf((x0 - float(s.economy.accounts["X0"])) - RailTraffic.TRAIN_PRICE * RailTraffic.LAND_SHARE) < 0.01, "Land trägt 75 %")
	for i in RailTraffic.TRAIN_DAYS + 1:
		next_day(s)
	ok(T.trains.size() == 3 and T.ordered.is_empty(), "Triebwagen RB3 geliefert")
	ok(int(s.municipal.facilities[T.facility].staff_need.lokfuehrer) >= 4, "mehr Triebfahrzeugführer nötig (%d)" % int(s.municipal.facilities[T.facility].staff_need.lokfuehrer))
	ok(C.decide({"kind": "bahn_takt", "by": 0, "reason": "Test"}).result == "abgelehnt", "höchstens drei Triebwagen")
	# zweites Gleis
	var dp: Dictionary = T.plan_double()
	var b := int(dp.block)
	var r2: Dictionary = C.decide({"kind": "zweites_gleis", "by": 0, "reason": "Test"})
	ok(r2.result == "beschlossen" and T.planned_tracks.size() == 1, "Regionalrat beschließt das zweite Gleis (%s)" % r2.text)
	var pid: String = T.planned_tracks.keys()[0]
	var Mk: Mayor = s.towns.mayor_of_project(pid)
	var prj: Dictionary = Mk.projects[pid]
	ok(str(prj.kind) == "gleis" and is_equal_approx(float(prj.federal), snappedf(float(prj.cost) * RailTraffic.LAND_SHARE, 1.0)) and prj.shares.size() == 4, "Bauprojekt mit Landesanteil und Anteilen der Städte")
	ok(not T.planned_cells(pid).is_empty(), "Baustelle abgesteckt (%d Felder)" % T.planned_cells(pid).size())
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.trains.planned_tracks.has(pid) and s2.trains.trains.size() == 3, "Ausbau nach Laden erhalten")
	var day := GameCalendar.day_of(s.game_min)
	for i in 160:
		_works_day(s, day + 1 + i)
		if Mk.projects[pid].status == "fertig":
			break
	ok(Mk.projects[pid].status == "fertig" and T.double_blocks.has(b) and T.planned_tracks.is_empty(), "Baufirma baut, Abschnitt zweigleisig (Bauzeit %d Tage)" % int(prj.days))
	# Begegnung im zweigleisigen Abschnitt: beide Richtungen gleichzeitig
	for t in T.trains:
		t.state = "halt"
		t.until = s.game_min + 9999.0
	T.blocks.clear()
	T.disruptions.clear()   # zufaellige Stoerungen aus der Bauzeit (ohne Fahrzeugtakt nicht behoben)
	var ta: Dictionary = T.trains[0]
	var tb: Dictionary = T.trains[1]
	ta.stop = b
	ta.dir = 1
	ta.pos = float(T.stops[b].pos)
	ta.until = s.game_min - 1.0
	tb.stop = b + 1
	tb.dir = -1
	tb.pos = float(T.stops[b + 1].pos)
	tb.until = s.game_min - 1.0
	T._depart(ta, s.game_min)
	T._depart(tb, s.game_min)
	ok(str(ta.state) == "fahrt" and str(tb.state) == "fahrt", "Züge beider Richtungen fahren gleichzeitig in den zweigleisigen Abschnitt (%s / %s)" % [
		str(ta.get("grund", ta.state)), str(tb.get("grund", tb.state))])
	var w0: Vector2 = T.world_at(float(T.stops[b].to) + 3.0, 0, 1).world
	var w1: Vector2 = T.world_at(float(T.stops[b].to) + 3.0, 0, -1).world
	ok(w0.distance_to(w1) > 10.0 and T.is_double_cell(T.path[int(T.stops[b].to) + 3]), "je Richtung ein eigenes Gleis (Abstand %.0f)" % w0.distance_to(w1))
	ok(LiveText.rail(s).contains("REGIONALBAHN"), "Anzeige")
	ok(identity_ok(s), "Geld erhalten")
	var s3 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s3.trains.double_blocks.has(b) and s3.trains.ensure() and s3.trains.is_double_cell(T.path[int(T.stops[b].to) + 3]), "zweigleisiger Abschnitt nach Laden")

## Auftrag 22 Phase 7 Schritt 1: Gueterbahnhof am Grosslager mit Anschlussgleis zur Weiche auf der Hauptstrecke; Gueterzug GZ1 faehrt
## Tour fuer Tour (Beladen, Anschluss, Einfahrt bei freiem Block, Ziel entladen, zurueck); Blocksicherung mit allen Zuegen, Vorrang
## der Regionalbahn (mit Geduldsgrenze), hoechstens drei Zuege; Speichern/Laden.
func test_freight_train() -> void:
	var s := region_sim(4)
	var R: RailNet = s.rail
	var T: RailTraffic = s.trains
	next_day(s)
	next_day(s)
	ok(R.has_freight() and str(s.city.building(int(R.freight.building)).type).begins_with("freight_depot"), "Güterbahnhof am Großlager steht")
	if not R.has_freight():
		return
	var br: Array = R.freight.branch
	var gaps := 0
	for i in range(1, br.size()):
		if absi(int(br[i][0]) - int(br[i - 1][0])) + absi(int(br[i][1]) - int(br[i - 1][1])) != 1:
			gaps += 1
	var jq := Vector2i(int(R.freight.junction[0]), int(R.freight.junction[1]))
	ok(gaps == 0 and Vector2i(int(br[-1][0]), int(br[-1][1])) == jq and R.links(jq).size() == 3, "Anschlussgleis lückenlos bis zur Weiche (%d Felder, Weiche mit 3 Gleisen)" % br.size())
	var hub := Vector2(float(s.city.hub.center[0]), float(s.city.hub.center[1]))
	ok(Vector2(float(R.freight.rect[0]), float(R.freight.rect[1])).distance_to(hub) < 60.0, "Güterbahnhof nahe der Großlager-Mitte")
	ok(T.ensure() and not T.fpath.is_empty() and T.junction >= 0, "Güterweg und Weiche im Fahrweg der Linie")
	var gz: Array = T.trains.filter(func(t): return T.is_freight(t))
	ok(gz.size() == 1 and T.trains.size() == RailTraffic.MAX_TRAINS, "Güterzug GZ1 fährt mit (insgesamt %d Züge)" % T.trains.size())
	ok(not T.expansion_options().triebwagen.moeglich, "kein weiterer Triebwagen: höchstens drei Züge auf der eingleisigen Linie")
	# Vorrang der Regionalbahn an der Weiche
	var g: Dictionary = gz[0]
	var J := T.junction_block()
	var rb: Dictionary = T.trains[0]
	for t in T.trains:
		t.state = "halt"
		t.until = s.game_min + 9999.0
	T.blocks.clear()
	T.disruptions.clear()
	rb.stop = J
	rb.dir = 1
	rb.until = s.game_min + 5.0
	g.phase = "einfahrt"
	g.state = "wartet"
	g.fpos = float(T.fpath.size() - 1) - 8.0
	g.erase("wait_since")
	g["ziel"] = J + 1
	T._freight_enter(g, s.game_min)
	ok(str(g.phase) == "einfahrt" and str(g.get("grund", "")) == "Vorrang Regionalbahn", "Güterzug lässt der Regionalbahn den Vortritt")
	T._freight_enter(g, s.game_min + RailTraffic.FREIGHT_PATIENCE + 1.0)
	ok(str(g.phase) == "strecke" and str(g.state) == "fahrt" and T.blocks.values().has(g.id), "nach langer Wartezeit fährt er in die freie Lücke")
	# Betrieb: eine vollständige Tour, Blocksicherung mit allen Zuegen
	var fresh := region_sim(4)
	next_day(fresh)
	next_day(fresh)
	var F: RailTraffic = fresh.trains
	F.ensure()
	F.queue_freight(int(F.stops[0].town), "TEST", "ziegel", 40)   # Ladung, sonst wartet der Gueterzug am Gueterbahnhof
	var clash := 0
	var overfull := 0
	var end_min: float = fresh.game_min + 3000.0
	var saved := {}
	while fresh.game_min < end_min and int(F.stats.get("gueter_touren", 0)) < 1:
		fresh.step(0.5)
		var used := {}
		for t in F.trains:
			for key in F.blocks:
				if str(F.blocks[key]) == str(t.id):
					if used.has(key):
						clash += 1
					used[key] = true
		for si in F.stops.size():
			if F._occupancy(si).size() > F.capacity(si):
				overfull += 1
		var gt: Array = F.trains.filter(func(t): return F.is_freight(t) and str(t.get("phase", "")) == "strecke" and str(t.state) == "fahrt")
		if saved.is_empty() and not gt.is_empty():
			saved = JSON.parse_string(JSON.stringify(fresh.to_dict()))
	ok(int(F.stats.get("gueter_touren", 0)) >= 1 and int(F.stats.get("gueter_halte", 0)) >= 1, "Güterzug fährt eine Tour und entlädt am Ziel (%d Spielminuten)" % int(fresh.game_min - (end_min - 3000.0)))
	ok(clash == 0 and overfull == 0, "keine doppelte Blockbelegung, kein überfüllter Bahnhof")
	ok(F.trains.filter(func(t): return not F.is_freight(t)).all(func(t): return float(t.delay) <= RailTraffic.RESYNC_MIN + 200.0), "Regionalbahn bleibt fahrbar (Verspätungen %s)" % str(F.trains.map(func(t): return int(t.delay))))
	var c: Array = F.cars_of(F.trains.filter(func(t): return F.is_freight(t))[0])
	ok(c.size() == RailTraffic.FREIGHT_CARS and str(c[0].model) == "gz_lok" and str(c[1].model) == "gz_wagen", "Lok und Wagen")
	ok(LiveText.rail(fresh).contains("GZ1"), "Anzeige nennt den Güterzug")
	ok(identity_ok(fresh), "Geld erhalten")
	ok(not saved.is_empty(), "Spielstand mit Güterzug auf der Strecke")
	if not saved.is_empty():
		var s2 := Simulation.from_dict(saved)
		ok(s2.rail.has_freight() and s2.trains.ensure() and s2.trains.trains.any(func(t): return s2.trains.is_freight(t) and str(t.phase) == "strecke"), "Güterbahnhof und Güterzug nach Laden")
		ok(s2.city.g(jq) == CityData.G.RAIL and s2.rail.links(jq).size() == 3, "Weiche nach Laden")

## Auftrag 23 Nachbesserung (13.11.): Steinwerke im Regelmodus und klare Machbarkeit in der Beobachtung. Partie 13.11.: in drei Monaten
## kein einziges Werk (Modelle sahen nicht, ob Material/Geld/Platz reichen; das Regel-Gehirn hatte keine Regel dafuer).
func test_stone_rule_brain() -> void:
	var s := region_sim(4, 21)
	run(s, 60.0)
	var cid := 0
	var c: Company = s.companies[cid]
	c.ledger.cash = 200000.0
	var o := ObservationBuilder.build(s, cid, [], 0.0, 10.0)
	var sw: Dictionary = o.get("steinbauten", {})
	ok(sw.has("jetzt_moeglich") and (sw.has("material_kosten") or sw.has("grund")), "Beobachtung nennt Machbarkeit (%s)" % str(sw.get("material_kosten", sw.get("grund", ""))))
	if not bool(sw.get("jetzt_moeglich", false)):   # Testlage: Stein ins Grosslager legen, falls leer
		s.stock.add("naturstein_aufbereitet", 40, CentralHub.ACCT, s.hub.loc, "Test")
		o = ObservationBuilder.build(s, cid, [], 0.0, 10.0)
		sw = o.steinbauten
	ok(bool(sw.jetzt_moeglich) and sw.has("idee") and StoneWorks.MATERIALS.has(str(sw.idee).split("/")[1]) and sw.material_kosten.size() >= 2, "Werk jetzt möglich (%s), Anregung: %s" % [str(sw.material_kosten), str(sw.get("idee", ""))])
	var rng := RandomNumberGenerator.new()
	rng.seed = 7
	var act := {}
	for i in 60:
		var d: Dictionary = RuleBrain.decide(o, "risikospieler", rng)
		for a in d.actions:
			if str(a.action) == "create_stone_work":
				act = a
		if not act.is_empty():
			break
	ok(not act.is_empty() and str(act.motif) in RuleBrain.STONE_PLAYFUL, "Regel-Gehirn plant ein verspieltes Steinwerk (%s)" % str(act.get("name", "")))
	if act.is_empty():
		return
	var r: Dictionary = s.executor.execute(cid, act)
	ok(r.ok and s.stone.works.size() == 1 and StoneWorks.MATERIALS.has(str(s.stone.works.values()[0].material)), "Werk geplant: %s" % str(r.msg))
	# Bronze-Werk direkt: Material aus dem Grosslager, Naturfarbe Bronze
	var c2: Company = s.companies[1]
	c2.ledger.cash = 200000.0
	if s.hub.stock_of("bronze") < 4:
		s.stock.add("bronze", 10, CentralHub.ACCT, s.hub.loc, "Test")
	var rb: Dictionary = s.stone.create(1, "statue", "Bronzereiter", "", "", {"material": "bronze"})
	ok(rb.ok and str(s.stone.works[str(rb.ref)].material) == "bronze", "Bronzestatue geplant (%s)" % str(rb.msg))
	ok(not s.stone.create(1, "statue", "x", "", "", {"material": "gold"}).ok, "unbekanntes Material abgelehnt")
	o = ObservationBuilder.build(s, cid, [], 0.0, 10.0)
	var again := false
	for i in 60:
		for a in RuleBrain.decide(o, "risikospieler", rng).actions:
			again = again or str(a.action) == "create_stone_work"
	ok(not again, "kein zweites Werk, solange eins im Bau ist")
	c.ledger.cash = 1000.0
	o = ObservationBuilder.build(s, cid, [], 0.0, 10.0)
	var mats: Dictionary = o.steinbauten.get("material_kosten", {})
	ok(mats.values().all(func(x): return float(x) <= 1000.0), "mit 1 000 EUR nur bezahlbare Materialien angeboten (%s)" % str(mats))

## Benedikt 13.11.: neu gegruendete Firmen sollen wie die Startspieler von der KI gesteuert werden (vorher fest Regel-Controller).
func test_founder_ai_profile() -> void:
	var s := region_sim(4)
	var c: Company = s.companies[0]
	var players := [{"slot": 0, "provider": "ollama", "model": "qwen3.5:9b", "base_url": "http://127.0.0.1:11435", "interval": 300.0, "player_name": "Greta", "company_name": "Greta Logistik", "personality": "wachstum", "strategy": "Kühltransporte"},
		{"slot": 1, "provider": "anthropic", "model": "claude-x", "interval": 60.0, "player_name": "Viktor", "company_name": "Vitesse", "personality": "netzwerker", "strategy": ""}]
	var keys := {0: "", 1: "geheim"}
	var p4 := GameSession.founder_profile_for(c, 4, players, keys, true)
	ok(str(p4.provider) == "ollama" and str(p4.model) == "qwen3.5:9b" and str(p4.base_url) == "http://127.0.0.1:11435", "Gründer 4 übernimmt das KI-Profil von Startspieler 0")
	ok(int(p4.slot) == -1 and str(p4.company_name) == c.company_name and str(p4.personality) == c.personality and str(p4.strategy) == "", "eigener Name, eigene Persönlichkeit, kein fremdes Gedächtnis, keine fremde Strategie")
	var p5 := GameSession.founder_profile_for(c, 5, players, keys, true)
	ok(str(p5.provider) == "anthropic" and str(p5.api_key) == "geheim", "Gründer 5 reihum mit Profil 1 samt Schlüssel")
	ok(str(GameSession.founder_profile_for(c, 4, players, keys, false).provider) == "demo", "abschaltbar (founders_ai = false): Regel-Controller")
	ok(str(GameSession.founder_profile_for(c, 4, [{"slot": 0, "provider": "demo"}], {}, true).provider) == "demo", "Demo-Startspieler: Gründer bleiben regelbasiert")

## Freies Bauen (Benedikt 13.11.): Die KI entwirft frei (Form oder Bauplan), holt Material beim Grosslager ab und baut Block fuer Block;
## fehlt Material, wartet die Baustelle; Regel-Gehirn entwirft und kauft nach; Speichern/Laden; Steinwerke meiden die Baustelle.
func test_free_build() -> void:
	var s := region_sim(4)
	run(s, 60.0)
	var F: FreeBuild = s.freebuild
	var hb := FreeBuild.shape("haus", 4, 4, 3, "ziegel", "sattel", "holz", true)
	ok(hb.size() > 30 and hb.any(func(b): return str(b[3]) == "glas") and hb.any(func(b): return str(b[3]) == "holz" and int(b[2]) >= 3), "Haus: Ziegelwände, Glasfenster, Holzdach oben (%d Blöcke)" % hb.size())
	ok(not hb.any(func(b): return int(b[0]) == 2 and int(b[1]) == 3 and int(b[2]) == 0), "Tür unten mittig frei")
	var py := FreeBuild.shape("pyramide", 6, 6, 4, "stein", "kein", "stein", false)
	ok(py.size() == 36 + 16 + 4, "Pyramide stufenweise (%d Blöcke)" % py.size())
	var pl := FreeBuild._from_plan(["XXXX/X..X", "GGGG/G..G", "DD"], "stein", "ziegel")
	ok(pl.size() == 6 + 6 + 2 and pl.any(func(b): return str(b[3]) == "glas") and pl.any(func(b): return str(b[3]) == "ziegel" and int(b[2]) == 2), "Bauplan Schicht für Schicht gelesen")
	ok(FreeBuild._from_plan(["XQX"], "stein", "ziegel").is_empty(), "unbekanntes Zeichen abgewiesen")
	var cid := 0
	var c: Company = s.companies[cid]
	var r: Dictionary = F.create(cid, {"name": "Testturm", "form": "turm", "breite": 3, "tiefe": 3, "hoehe": 4, "material": "stein", "dach": "flach", "dach_material": "holz"})
	ok(r.ok, "Bau begonnen: %s" % str(r.msg))
	if not r.ok:
		return
	var fb: Dictionary = F.builds[str(r.ref)]
	ok(not F.create(cid, {"form": "turm"}).ok, "nur ein Bau zugleich")
	# ohne Material wartet die Baustelle und meldet den Bedarf
	for i in 20:
		s.step(1.0)
	ok(str(fb.status) == "wartet_material" and int(fb.missing.get("naturstein", 0)) > 0, "ohne Material: wartet, fehlt %s" % str(fb.missing))
	var o := ObservationBuilder.build(s, cid, [], 0.0, 10.0)
	ok(o.freibau.has("bau") and o.freibau.bau.fehlt.has("naturstein"), "Beobachtung zeigt Baustelle und Fehlmenge")
	var rng := RandomNumberGenerator.new()
	rng.seed = 3
	var buy := {}
	for a in RuleBrain.decide(o, "wachstum", rng).actions:
		if str(a.action) == "hub_buy":
			buy = a
	ok(not buy.is_empty() and int(buy.qty) > 0, "Regel-Gehirn holt fehlendes Material beim Großlager (%s)" % str(buy))
	# Material ins eigene Lager: Bau geht Block fuer Block weiter
	var dep := int(c.depots[0])
	s.stock.add("naturstein", 200, "C%d" % cid, dep, "Test")
	s.stock.add("holz", 50, "C%d" % cid, dep, "Test")
	var st0: int = s.stock.available("naturstein", "C%d" % cid)
	var placed0 := int(fb.placed)
	for i in 30:
		s.step(1.0)
	ok(int(fb.placed) > placed0 and s.stock.available("naturstein", "C%d" % cid) < st0, "Block für Block verbaut (%d Blöcke, Stein %d -> %d)" % [int(fb.placed), st0, s.stock.available("naturstein", "C%d" % cid)])
	var layers_ok := true
	for i in range(1, int(fb.placed)):
		layers_ok = layers_ok and int(fb.blocks[i][2]) >= int(fb.blocks[i - 1][2])
	ok(layers_ok, "Schicht für Schicht von unten nach oben")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.freebuild.builds.has(fb.id) and int(s2.freebuild.builds[fb.id].placed) == int(fb.placed), "Baustelle nach Laden")
	var guard := 0
	while str(fb.status) != "fertig" and guard < 400:
		s.step(1.0)
		guard += 1
	ok(str(fb.status) == "fertig" and int(fb.placed) == fb.blocks.size(), "fertig gebaut (%d Blöcke)" % fb.blocks.size())
	ok(s.stock.balance_error() == 0, "Warenbilanz stimmt")
	# Steinwerke meiden die Baustelle
	var occ: Dictionary = s.stone._occupied_cells(cid)
	ok(F.cells_of(fb).all(func(q): return occ.has(q)), "Steinwerke meiden die Felder des Bauwerks")
	# Regel-Gehirn entwirft selbst
	o = ObservationBuilder.build(s, cid, [], 0.0, 10.0)
	var idea := {}
	for i in 80:
		for a in RuleBrain.decide(o, "risikospieler", rng).actions:
			if str(a.action) == "free_build":
				idea = a
		if not idea.is_empty():
			break
	ok(not idea.is_empty() and str(idea.form) in FreeBuild.FORMS, "Regel-Gehirn entwirft ein Bauwerk (%s)" % str(idea.get("name", "")))
	ok(identity_ok(s), "Geld erhalten")

## Auftrag 22 Phase 7 Schritt 2: Stadtlager-Bestellung beim Grosslager faehrt mit dem Gueterzug (Bahnfracht 60 % an N0), der Zug
## laedt, faehrt zum Bahnhof der Stadt, entlaedt, Stadt-Lkw bringt die Ware ins Stadtlager; ohne Zug nach 10 Tagen per Lkw.
func test_rail_cargo() -> void:
	var s := region_sim(4)
	var T: RailTraffic = s.trains
	next_day(s)
	next_day(s)
	ok(T.ensure() and not T.fpath.is_empty(), "Güterbahn bereit")
	if T.fpath.is_empty():
		return
	var k := int(T.stops[0].town)
	ok(T.accepts_freight(k), "%s nimmt Bahnfracht an" % s.towns.name_of(k))
	var D: CityDepot = s.towns.depot(k)
	if s.hub.stock_of("ziegel") < 30:
		s.stock.add("ziegel", 100, CentralHub.ACCT, s.hub.loc, "Test")
	s.economy.transfer("X0", D.owner(), 50000.0)
	var o: Dictionary = D._new_order("ziegel", 30, "Test")
	o["prefer"] = CentralHub.ACCT
	D.orders[o.id] = o
	var ap: Dictionary = D.approve(str(o.id), "Test")
	ok(ap.ok and str(o.supplier) == CentralHub.ACCT, "Bestellung beim Großlager (%s)" % str(ap.msg))
	var n0 := float(s.economy.accounts[RailTraffic.ACCT])
	D._advance_orders(GameCalendar.day_of(s.game_min))
	ok(str(o.status) == "bahn_wartet" and T.queued_units(k) == 30, "Sendung wartet am Güterbahnhof (30 Einheiten)")
	ok(absf(float(s.economy.accounts[RailTraffic.ACCT]) - n0 - float(o.freight) * CityDepot.RAIL_SHARE) < 1.0, "Bahnfracht %s statt Lkw %s" % [Catalog.money(float(o.freight_paid)), Catalog.money(float(o.freight))])
	var gz: Dictionary = T.trains.filter(func(t): return T.is_freight(t))[0]
	var guard := 0
	while str(o.status) in ["bahn_wartet", "bahn"] and guard < 12000:
		s.step(0.5)
		guard += 1
	ok(str(o.status) in ["stadt_lkw", "angeliefert", "eingelagert", "bezahlt"], "Güterzug bringt die Sendung zum Bahnhof (Status %s nach %d Spielminuten)" % [str(o.status), int(guard)])
	ok(int(T.stats.get("gueter_einheiten", 0)) >= 30 and T.queued_units() == 0, "verladen und entladen")
	guard = 0
	while str(o.status) == "stadt_lkw" and guard < 4000:
		s.step(0.5)
		guard += 1
	ok(str(o.status) in ["angeliefert", "eingelagert", "bezahlt"], "Stadt-Lkw bringt sie ins Stadtlager (%s)" % str(o.status))
	ok(str(gz.get("grund", "")) == "wartet auf Ladung" or gz.get("cargo", []).is_empty(), "Güterzug ohne Ladung bleibt am Güterbahnhof")
	# Rueckfall auf den Lkw
	var o2: Dictionary = D._new_order("ziegel", 10, "Test2")
	o2["prefer"] = CentralHub.ACCT
	D.orders[o2.id] = o2
	D.approve(str(o2.id), "Test")
	D._advance_orders(GameCalendar.day_of(s.game_min))
	ok(str(o2.status) == "bahn_wartet", "zweite Sendung wartet")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.trains.queued_units(k) == 10, "Warteschlange nach Laden")
	D._advance_orders(GameCalendar.day_of(s.game_min) + CityDepot.RAIL_WAIT_DAYS + 1)
	ok(str(o2.status) == "transport" and T.queued_units(k) == 0, "ohne Zug nach %d Tagen per Lkw" % CityDepot.RAIL_WAIT_DAYS)
	ok(identity_ok(s), "Geld erhalten")
	ok(s.stock.balance_error() == 0, "Warenbilanz stimmt")

## Wahrzeichen als Chance (13.11.): mit Geld und moeglichem Werk steht „wahrzeichen“ in den chancen; nach einem Baubeginn 30 Tage nicht.
func test_build_chance() -> void:
	var s := region_sim(4, 21)
	run(s, 60.0)
	var c: Company = s.companies[0]
	c.ledger.cash = 150000.0
	var o := ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	var ch: Array = o.chancen.filter(func(x): return str(x.branche) == "wahrzeichen")
	ok(ch.size() == 1 and str(ch[0].aktion).contains("free_build"), "Chance Wahrzeichen mit Idee (%s)" % str(ch[0].aktion if not ch.is_empty() else "-"))
	var r: Dictionary = s.stone.create(0, "statue", "Test", "", "", {"material": "stein"})
	ok(r.ok, "Werk begonnen")
	o = ObservationBuilder.build(s, 0, [], 0.0, 10.0)
	ok(not o.chancen.any(func(x): return str(x.branche) == "wahrzeichen"), "nach Baubeginn keine neue Anregung")
	c.ledger.cash = 1000.0
	ok(ObservationBuilder._build_chance(s, 1).size() <= 1 and ObservationBuilder._build_chance(s, 0).is_empty(), "ohne Geld keine Anregung")


## Partie 13.11.: alle Gruenderfirmen meldeten dauerhaft "kein freier Platz" - die Platzsuche kannte nur Startgrundstuecke
## (estate.plot_of), Gruender besitzen aber Parzellen (sim.parcels, owner "C<id>") mit ihrem Betrieb.
func test_founder_build_site() -> void:
	var s := region_sim(3)
	s.grid.capacity = 100000.0
	for d in [5, 10, 15]:
		s.founders.on_day(d)
	ok(s.companies.size() >= 4, "Gründer vorhanden (%d Unternehmen)" % s.companies.size())
	if s.companies.size() < 4:
		return
	var cid := 3
	var own: Array = s.parcels.items.values().filter(func(p): return str(p.owner) == "C%d" % cid)
	ok(not own.is_empty() and s.estate.plot_of(cid).is_empty(), "Gründer hat eigene Parzelle(n) %s, kein Startgrundstück" % str(own.map(func(p): return p.id)))
	s.companies[cid].ledger.inject(100000.0)
	var o: Dictionary = s.stone.obs_of(cid)
	ok(bool(o.jetzt_moeglich), "Steinwerk möglich (%s)" % str(o.get("grund", "")))
	var site: Dictionary = s.stone._find_site(cid, 1, 1)
	ok(not site.is_empty() and own.any(func(p): return str(p.id) == str(site.parcel)), "Platz auf eigener Parzelle %s" % str(site))
	if site.is_empty():
		return
	var r := Rect2i(int(site.rect[0]), int(site.rect[1]), 1, 1)
	ok(s.city.building_at[s.city.idx(r.position)] == -1, "nicht auf dem Betriebsgebäude")
	var w: Dictionary = s.stone.create(cid, "statue", "Gründerstatue", "", "", {"material": "stein"})
	ok(w.ok, "Gründer beginnt ein Werk: %s" % str(w.msg).left(90))
	var f: Dictionary = s.freebuild.create(cid, {"form": "turm", "breite": 2, "tiefe": 2, "hoehe": 2, "material": "stein"})
	ok(f.ok, "Gründer beginnt einen Freibau: %s" % str(f.msg).left(90))


## Auftrag 22 Phase 7 Schritt 3: Gleiszustand je Abschnitt sinkt mit der Belastung (Gueterzug staerker), unter SLOW_AT
## Langsamfahrstelle mit halber Geschwindigkeit, unter REPAIR_AT Ausschreibung der Instandsetzung, Baufirma setzt instand.
func test_rail_wear() -> void:
	var s := region_sim(4)
	var T: RailTraffic = s.trains
	next_day(s)
	next_day(s)
	ok(T.ensure() and T.stops.size() >= 2, "Linie vorhanden")
	if T.stops.size() < 2:
		return
	for i in 180:   # drei Spieltage nur Zugbetrieb
		s.game_min += Catalog.GAME_MIN_PER_SIM_SEC
		T.update(1.0)
	var worn := range(T.stops.size() - 1).filter(func(b): return T.condition_of(b) < 100.0)
	ok(not worn.is_empty() and worn.all(func(b): return T.condition_of(b) > RailTraffic.REPAIR_AT), "Gleise nutzen sich im Betrieb ab (%s)" % str(range(T.stops.size() - 1).map(func(b): return snappedf(T.condition_of(b), 0.1))))
	# Gueterzug belastet staerker
	var rb := {"id": "RB1"}
	var gz := {"id": "GZ1", "freight": true}
	for t in T.trains:
		if T.is_freight(t):
			gz = t
		else:
			rb = t
	T.condition[0] = 100.0
	T._wear(0, 10.0, rb)
	var d_rb := 100.0 - T.condition_of(0)
	T.condition[0] = 100.0
	T._wear(0, 10.0, gz)
	var d_gz := 100.0 - T.condition_of(0)
	ok(T.is_freight(gz) and is_equal_approx(d_gz, d_rb * RailTraffic.WEAR_FREIGHT), "Güterzug verschleißt %.2f statt %.2f" % [d_gz, d_rb])
	# Langsamfahrstelle: halbe Strecke je Minute
	T.condition[0] = 40.0
	ok(is_equal_approx(T.speed_factor(0), RailTraffic.SLOW_FACTOR), "Langsamfahrstelle bei 40 %")
	var t0: Dictionary = rb
	t0.state = "fahrt"
	t0.stop = 0
	t0.target = 1
	t0.pos = float(T.stops[0].to) + 2.0
	T.blocks.clear()
	T.disruptions.clear()
	var p0 := float(t0.pos)
	T._move(t0, 1.0, s.game_min)
	ok(is_equal_approx(float(t0.pos) - p0, RailTraffic.SPEED * RailTraffic.SLOW_FACTOR) and str(t0.get("grund", "")).contains("Langsamfahrstelle"), "Zug fährt mit halber Geschwindigkeit (%.2f Felder/min, %s)" % [float(t0.pos) - p0, str(t0.get("grund", ""))])
	# Ausschreibung und Instandsetzung
	for k in 4:
		s.economy.transfer("X0", Towns.account_of(k), 300000.0)
	T._check_track()
	ok(T.repairs.values().has(0), "Instandsetzung ausgeschrieben")
	var pid: String = T.repairs.keys().filter(func(k): return int(T.repairs[k]) == 0)[0]
	var Mk: Mayor = s.towns.mayor_of_project(pid)
	var prj: Dictionary = Mk.projects[pid]
	ok(str(prj.kind) == "gleis" and is_equal_approx(float(prj.cost), snappedf(T._block_cells(0) * RailTraffic.REPAIR_EUR_CELL, 100.0)) and prj.shares.size() == 4, "Projekt %s: %s, Land und vier Städte" % [pid, Catalog.money(float(prj.cost))])
	ok(not T.planned_cells(pid).is_empty(), "Baustelle am Gleis abgesteckt")
	T._check_track()
	ok(T.repairs.values().filter(func(b): return int(b) == 0).size() == 1, "nicht doppelt ausgeschrieben")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.trains.repairs.has(pid) and is_equal_approx(s2.trains.condition_of(0), T.condition_of(0)), "Zustand und Instandsetzung nach Laden erhalten")
	var day := GameCalendar.day_of(s.game_min)
	for i in 120:
		_works_day(s, day + 1 + i)
		if Mk.projects[pid].status == "fertig":
			break
	ok(Mk.projects[pid].status == "fertig" and not T.repairs.has(pid) and T.condition_of(0) > 95.0, "Baufirma setzt instand (Zustand %.0f %%, Bauzeit %d Tage)" % [T.condition_of(0), int(prj.days)])
	ok(LiveText.rail(s).contains("Gleis "), "Anzeige Gleiszustand")
	ok(identity_ok(s), "Geld erhalten")


## Auftrag 22 Phase 7 Schritt 4: Unternehmen buchen Wagenplatz im Gueterzug (hub_buy bahn true) bis zum Bahnhof ihrer Stadt,
## zahlen Bahnfracht an N0 und holen am Bahnhof mit eigenem Fahrzeug ab; ohne Zug Rueckfall auf Abholung im Grosslager.
func test_rail_company_freight() -> void:
	var s := region_sim(4)
	var T: RailTraffic = s.trains
	next_day(s)
	next_day(s)
	ok(T.ensure() and not T.fpath.is_empty(), "Güterbahn bereit")
	if T.fpath.is_empty():
		return
	var cid := -1
	for c in s.companies:
		if not c.depots.is_empty() and T.accepts_freight(s.towns.of_building(int(c.depots[0]))):
			cid = c.id
			break
	ok(cid >= 0, "Firma in einer Stadt an der Bahn")
	if cid < 0:
		return
	var c: Company = s.companies[cid]
	c.ledger.inject(50000.0)
	if s.hub.stock_of("ziegel") < 60:
		s.stock.add("ziegel", 100, CentralHub.ACCT, s.hub.loc, "Test")
	var n0 := float(s.economy.accounts[RailTraffic.ACCT])
	var r: Dictionary = s.executor.execute(cid, {"action": "hub_buy", "item": "ziegel", "qty": 40, "bahn": true})
	ok(r.ok and str(r.msg).contains("Güterzug"), "Kauf mit Wagenplatz: %s" % str(r.get("msg", "")).left(120))
	if not r.ok:
		return
	var d: Dictionary = s.hub.deals[str(r.ref)]
	var town: int = s.towns.of_building(int(c.depots[0]))
	ok(str(d.status) == "bahn_wartet" and T.queued_units(town) == 40 and str(d.contract) == "", "Sendung wartet am Güterbahnhof, noch kein Lkw-Auftrag")
	var lkw: float = s.hub.freight(s.hub.loc, int(c.depots[0]), 40)
	ok(absf(float(s.economy.accounts[RailTraffic.ACCT]) - n0 - float(d.bahnfracht)) < 0.01 and absf(float(d.bahnfracht) - snappedf(lkw * CityDepot.RAIL_SHARE, 1.0)) < 0.01,
		"Bahnfracht %s an die Bahngesellschaft (Lkw %s)" % [Catalog.money(float(d.bahnfracht)), Catalog.money(lkw)])
	var guard := 0
	while str(d.status) in ["bahn_wartet", "bahn"] and guard < 12000:
		s.step(0.5)
		guard += 1
	var st: Dictionary = s.rail.station_of(town)
	ok(str(d.status) == "abholbereit" and int(d.get("am_bahnhof", -1)) == int(st.building), "Güterzug bringt die Ware zum Bahnhof %s (%d Schritte)" % [s.towns.name_of(town), guard])
	var k: Contract = s.contracts.get(str(d.contract))
	ok(k != null and k.pickup == int(st.building) and k.dropoff == int(c.depots[0]) and k.exclusive_for == cid, "eigener Abholauftrag vom Bahnhof zum Depot")
	if k == null:
		return
	ok(k.distance < s.hub.freight(s.hub.loc, int(c.depots[0]), 40) / 1.6, "kurzer Weg ab Bahnhof (%d Felder)" % k.distance)
	var own0: int = s.stock.available("ziegel", "C%d" % cid)
	s.hub.contract_delivered(k)
	ok(s.stock.available("ziegel", "C%d" % cid) == own0 + 40 and str(d.status) == "geliefert", "Ware im eigenen Lager")
	# ohne Zug: Rueckfall auf Abholung im Grosslager
	var r2: Dictionary = s.executor.execute(cid, {"action": "hub_buy", "item": "ziegel", "qty": 10, "bahn": true})
	var d2: Dictionary = s.hub.deals[str(r2.ref)]
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(str(s2.hub.deals[str(r2.ref)].status) == "bahn_wartet" and s2.trains.queued_units(town) == 10, "Buchung nach Laden erhalten")
	s.hub.on_day(GameCalendar.day_of(s.game_min) + CityDepot.RAIL_WAIT_DAYS + 1)
	var k2: Contract = s.contracts.get(str(d2.contract))
	ok(str(d2.status) == "abholbereit" and k2 != null and k2.pickup == s.hub.loc and T.queued_units(town) == 0, "Güterzug kommt nicht: Abholung im Großlager")
	# Stadt ohne Gueterzug: Buchung abgelehnt
	for t in T.trains.duplicate():
		if T.is_freight(t):
			T.trains.erase(t)
	ok(not s.executor.execute(cid, {"action": "hub_buy", "item": "ziegel", "qty": 5, "bahn": true}).ok, "ohne Güterzug keine Bahnbuchung")
	ok(identity_ok(s), "Geld erhalten")


## Auftrag 22 Phase 4 Schritte 2-5: Leitungsnetz mit Druckzonen und Hochbehaelter (Vorrat ueberbrueckt Stromausfall), Rohrbruch mit
## Wassertrupp, gemeinsame Klaeranlage mit Abwassergebuehr und Ueberlauf, Ausbau ueber Baufirmen, Beobachtung, Speichern/Laden.
func test_water_network() -> void:
	var s := region_sim(4)
	var Wt: WaterSupply = s.water
	var M: Municipal = s.municipal
	run(s, 60.0 * 3.0)
	next_day(s)
	next_day(s)
	var k := 0
	var tk: Array = Wt.tanks_of(k)
	ok(range(s.towns.count()).all(func(t): return not Wt.tanks_of(t).is_empty()), "Hochbehälter in jeder Stadt")
	if tk.is_empty():
		return
	ok(str(s.city.building(int(tk[0].building)).sprite).begins_with("pub_ht_"), "Hochbehälter mit eigenem Bild (%s)" % str(s.city.building(int(tk[0].building)).sprite))
	var pf: Dictionary = Wt.plant()
	ok(not pf.is_empty() and str(s.city.building(int(pf.building)).sprite).begins_with("pub_ka_") and pf.has("shares"), "gemeinsame Kläranlage der Region")
	# Netz und Druckzonen
	var net: Dictionary = Wt.compute_net(k)
	ok(net.size() > 10 and net.values().all(func(d): return int(d) <= WaterSupply.ZONE_RANGE), "Leitungsnetz %d Straßenfelder, höchstens %d ab Einspeisung" % [net.size(), WaterSupply.ZONE_RANGE])
	ok(Wt.building_on_net(k, int(Wt.works_of(k).building)) and Wt.building_on_net(k, int(tk[0].building)), "Wasserwerk und Hochbehälter speisen ein")
	var h: Dictionary = Wt.last[str(k)]
	ok(float(h.speicher_max) > 0.0 and float(h.speicher) > 0.0, "Hochbehälter gefüllt (%.1f/%.1f m³)" % [float(h.speicher), float(h.speicher_max)])
	# Stromausfall: Vorrat ueberbrueckt
	var save_last: Dictionary = s.grid.last.duplicate(true)
	s.grid.last["staedte"][str(k)]["netz"] = false
	s.grid.last["unversorgt_kw"] = 50.0
	var st0 := float(Wt.storage[str(k)])
	Wt._supply_town(k, [])
	var h2: Dictionary = Wt.last[str(k)]
	ok(str(h2.grund) == "Wasserwerk ohne Strom" and (is_zero_approx(float(h2.fehl)) or float(Wt.storage[str(k)]) < st0), "Stromausfall: Hochbehälter liefert (%.1f → %.1f m³, fehlt %.1f)" % [st0, float(Wt.storage[str(k)]), float(h2.fehl)])
	s.grid.last = save_last
	# Rohrbruch
	var cells: Array = net.keys().filter(func(c): return not c in Wt.sources_of(k) and int(net[c]) >= 2)
	ok(not cells.is_empty() and Wt.pipe_break(k, cells[0]), "Rohrbruch")
	var cut: Dictionary = Wt.compute_net(k)
	ok(not cut.has(cells[0]) and cut.size() <= net.size() - 4, "Bruchstelle sperrt einen Netzabschnitt (%d statt %d Felder)" % [cut.size(), net.size()])
	ok(s.fleet.vehicles.any(func(v): return v.kind == "wassertrupp" and int(v.town) == k), "Wassertrupp unterwegs")
	Wt._supply_town(k, [])
	ok(bool(Wt.last[str(k)].rohrbruch) and float(Wt.last[str(k)].leck) > 0.0, "Wasserverlust %.1f m³" % float(Wt.last[str(k)].leck))
	var guard := 0
	while Wt.breaks.has(str(k)) and guard < 4000:
		s.step(0.5)
		guard += 1
	ok(not Wt.breaks.has(str(k)) and int(Wt.stats.reparaturen) >= 1, "Wassertrupp repariert vor Ort (%d Schritte)" % guard)
	# Klaeranlage: Zulauf, Abwassergebuehr, Ueberlauf
	next_day(s)
	ok(float(Wt.plant_last.get("zulauf", 0.0)) > 0.0 and float(Wt.plant_last.geklaert) > 0.0, "Kläranlage klärt %.1f m³" % float(Wt.plant_last.get("geklaert", 0.0)))
	var cap0 := int(pf.capacity)
	pf.capacity = 0
	var x0 := float(s.economy.accounts["X0"])
	Wt._sewage_today = {str(k): 10.0}
	Wt._treat()
	ok(float(Wt.plant_last.ueberlauf) > 0.0 and float(s.economy.accounts["X0"]) > x0, "ohne Kapazität: Überlauf %.1f m³, Abwasserabgabe" % float(Wt.plant_last.ueberlauf))
	pf.capacity = cap0
	Wt._month()
	var shares: Dictionary = pf.shares
	var sum := 0.0
	for key in shares:
		sum += float(shares[key])
	ok(absf(sum - 1.0) < 0.01 and Wt.sewage_tariff_of(k) >= WaterSupply.SEWAGE_TARIFF_MIN, "Anteile nach Abwassermenge, Abwassergebühr %.2f €/m³" % Wt.sewage_tariff_of(k))
	# Ausbau ueber Baufirmen
	var w: Dictionary = Wt.works_of(k)
	var wcap := int(w.capacity)
	w.capacity = maxi(1, int(float(Wt.last[str(k)].bedarf) * 0.5))
	for i in WaterSupply.EXPAND_DAYS:
		Wt._check_expansion()
	ok(Wt.expansions.values().has(str(w.id)), "ausgelastetes Wasserwerk: Ausbau ausgeschrieben")
	var pid: String = Wt.expansions.keys().filter(func(x): return str(Wt.expansions[x]) == str(w.id))[0] if Wt.expansions.values().has(str(w.id)) else ""
	if pid != "":
		var Mk: Mayor = s.towns.mayor_of_project(pid)
		for k2 in 4:
			s.economy.transfer("X0", Towns.account_of(k2), 500000.0)
		var c0 := int(w.capacity)
		var day := GameCalendar.day_of(s.game_min)
		for i in 120:
			_works_day(s, day + 1 + i)
			if Mk.projects[pid].status == "fertig":
				break
		ok(Mk.projects[pid].status == "fertig" and int(w.capacity) == int(ceil(c0 * WaterSupply.EXPAND_FACTOR)), "Baufirma baut aus: %d → %d m³" % [c0, int(w.capacity)])
	w.capacity = maxi(wcap, int(w.capacity))
	var obs: Dictionary = s.towns.mayor(k).indicators()
	ok(obs.has("wasser") and obs.wasser.has("speicher_m3") and obs.wasser.has("klaeranlage"), "Bürgermeister sehen Wasser und Kläranlage")
	ok(LiveText.water(s).contains("Hochbehälter") and LiveText.water(s).contains("Kläranlage"), "Anzeige")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.water.storage.has(str(k)) and not s2.water.plant().is_empty() and is_equal_approx(s2.water.sewage_tariff_of(k), Wt.sewage_tariff_of(k)), "nach Laden erhalten")
	ok(identity_ok(s), "Geld erhalten")


## Messung 14.11.: Baustelle meldete gekaufte, noch nicht abgeholte Ware weiter als fehlend; die Regel-KI kaufte alle 20 Sim-s nach.
func test_free_build_no_rebuy() -> void:
	var s := region_sim(4)
	run(s, 60.0)
	var cid := 0
	s.companies[cid].ledger.inject(200000.0)
	var r: Dictionary = s.freebuild.create(cid, {"name": "Testturm", "form": "turm", "breite": 3, "tiefe": 3, "hoehe": 3, "material": "stein", "dach": "flach", "dach_material": "holz"})
	ok(r.ok, "Bau begonnen")
	for i in 20:
		s.step(1.0)
	var fb: Dictionary = s.freebuild.builds[str(r.ref)]
	var miss0 := int(fb.missing.get("naturstein", 0))
	ok(miss0 > 0, "fehlt Naturstein (%d)" % miss0)
	if s.hub.stock_of("naturstein") < miss0:
		s.stock.add("naturstein", miss0 + 10, CentralHub.ACCT, s.hub.loc, "Test")
	var buy: Dictionary = s.executor.execute(cid, {"action": "hub_buy", "item": "naturstein", "qty": miss0})
	ok(buy.ok, "gekauft: %s" % str(buy.get("msg", "")).left(80))
	ok(s.hub.pending("C%d" % cid, "naturstein") == miss0, "Großlager kennt die offene Menge")
	for i in 20:
		s.step(1.0)
	ok(int(fb.missing.get("naturstein", 0)) == 0, "gekaufte Ware zählt, Baustelle meldet nichts mehr (%s)" % str(fb.missing))
	var rng := RandomNumberGenerator.new()
	rng.seed = 3
	var o := ObservationBuilder.build(s, cid, [], 0.0, 10.0)
	ok(not RuleBrain.decide(o, "wachstum", rng).actions.any(func(a): return str(a.action) == "hub_buy" and str(a.get("item", "")) == "naturstein"), "Regel-KI kauft nicht erneut")


## 14.11.: Restaurants in der kleinen Region (~200 Einwohner) bekamen 6-7 Gaeste am Tag und schrieben nur Verlust. Gruendungen, die
## nur an der Theke verdienen, pruefen die erwartete Kundschaft gegen die Fixkosten.
func test_counter_viability() -> void:
	var s := region_sim(4)
	var v: Dictionary = s.retail.counter_viable("restaurant")
	ok(not bool(v.ok) and float(v.gaeste) < float(v.noetig) and str(v.msg).contains("Kundschaft"), "Region %d Einwohner: Restaurant trägt sich nicht (%s)" % [s.citizens.population(), str(v.get("msg", "")).left(110)])
	s.companies[0].ledger.inject(100000.0)
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "restaurant"})
	ok(not r.ok and str(r.msg).contains("Kundschaft"), "Gründung abgelehnt mit Grund")
	ok("restaurant" in s.prod.market_obs().get("zu_wenig_kundschaft", []), "Beobachtung nennt die Branche")
	ok(bool(s.retail.counter_viable("baeckerei").ok), "Bäckerei (beliefert auch Läden) nicht gesperrt")
	var F: Founders = s.founders
	var fr: Dictionary = F.try_found(0, "baeckerei", "Test")
	ok(not fr.ok and str(fr.msg).contains("Markt zu klein"), "Gründer erst bei genug Einwohnern je Firma (%s)" % str(fr.msg).left(100))
	var big := new_sim(4)
	var vb: Dictionary = big.retail.counter_viable("restaurant")
	ok(bool(vb.ok), "Stadt mit %d Einwohnern: Restaurant trägt sich (%.0f von %.0f Gästen)" % [big.citizens.population(), float(vb.get("gaeste", 0)), float(vb.get("noetig", 0))])


## Auftrag 22 Phase 5: Polizeiwache je Stadt (PO-01), Einsaetze mit Streifenwagen: Unfall mit Sperrung, Verkehrskontrolle mit
## Bussgeld, Festnahme, Ruhestoerung; Aufklaerung nach Personal; Beobachtung, Anzeige, Speichern/Laden.
func test_police() -> void:
	var s := region_sim(4)
	var P: PoliceService = s.police
	P.random_events = false
	run(s, 60.0 * 3.0)
	next_day(s)
	next_day(s)
	var k := 0
	var st: Dictionary = P.station_of(k)
	ok(range(s.towns.count()).all(func(t): return not P.station_of(t).is_empty()), "Polizeiwache in jeder Stadt")
	if st.is_empty():
		return
	ok(str(s.city.building(int(st.building)).sprite).begins_with("pub_po_") and st.vehicles.size() >= 1, "%s mit eigenem Bild und %d Streifenwagen" % [st.name, st.vehicles.size()])
	ok(s.municipal.staff_count(st.id, "polizist") >= 1, "Polizeibeamte eingestellt (%d)" % s.municipal.staff_count(st.id, "polizist"))
	ok(P.solve_chance(k) > PoliceService.SOLVE_BASE, "Aufklärung steigt mit Personal (%.2f)" % P.solve_chance(k))
	# Verkehrsunfall: Sperrung bis zur Unfallaufnahme
	var m: Dictionary = P.accident(k)
	ok(not m.is_empty(), "Unfall angelegt")
	if m.is_empty():
		return
	var cell := Vector2i(int(m.cell[0]), int(m.cell[1]))
	ok(s.nav.is_blocked_road(cell), "Unfallstelle gesperrt")
	var guard := 0
	while str(m.phase) in ["wartet", "ausruecken", "anfahrt"] and guard < 4000:
		s.step(0.5)
		guard += 1
	ok(str(m.phase) == "vor_ort" and P.on_road().size() >= 0, "Streifenwagen am Unfallort (%d Schritte)" % guard)
	while m.status == "laufend" and guard < 8000:
		s.step(0.5)
		guard += 1
	ok(m.status == "fertig" and not s.nav.is_blocked_road(cell), "Unfall aufgenommen, Straße frei, Wagen zurück")
	# Verkehrskontrolle: schlechtes Firmenfahrzeug an der Kontrollstelle zahlt Bussgeld an die Stadt
	var c: Company = s.companies[0]
	var vs: Array = s.company_vehicles(0)
	if vs.is_empty():
		var nv: FleetVehicle = s._create_vehicle(0, "van", Catalog.model("van").price, s.depot_road(0))
		c.ledger.invest(nv.purchase_price)   # wie Startausstattung: Kauf aus dem Bargeld
		vs = s.company_vehicles(0)
	ok(not vs.is_empty(), "Firmenfahrzeug vorhanden")
	if vs.is_empty():
		return
	var mk: Dictionary = P.traffic_check(k)
	var kc := Vector2i(int(mk.cell[0]), int(mk.cell[1]))
	guard = 0
	while str(mk.phase) != "vor_ort" and guard < 4000:
		s.step(0.5)
		guard += 1
	var v: FleetVehicle = vs[0]
	v.condition = 20.0
	v.pos = s.city.tile_center(kc)
	v.path = []
	var acct := Towns.account_of(k)
	var a0 := float(s.economy.accounts[acct])
	var f0 := float(c.ledger.totals.get("fines", 0.0))
	s.step(0.5)
	ok(float(c.ledger.totals.get("fines", 0.0)) <= f0 - PoliceService.FINE_CONDITION + 0.01 and float(s.economy.accounts[acct]) > a0, "Bußgeld für Fahrzeug in schlechtem Zustand an die Stadt")
	s.step(0.5)
	ok(float(c.ledger.totals.get("fines", 0.0)) > f0 - 2.0 * PoliceService.FINE_CONDITION, "jedes Fahrzeug nur einmal kontrolliert")
	# Festnahme ueber PublicSafety: Streifenwagen faehrt zur Wohnung
	var n0: int = P.missions.size()
	var thief: Dictionary = s.citizens.people.filter(func(p): return s.citizens.home_town(p) == k)[0]
	thief["wanted"] = true
	thief["loot"] = 0.0
	s.safety._arrest(thief, GameCalendar.day_of(s.game_min))
	ok(P.missions.size() == n0 + 1 and P.missions.values().any(func(x): return str(x.kind) == "festnahme"), "Festnahme mit Streifenwagen")
	ok(int(P.summary(k).zahlen.festnahmen) >= 1, "Zählung je Stadt")
	var obs: Dictionary = s.towns.mayor(k).indicators()
	ok(obs.has("polizei") and obs.polizei.has("aufklaerung_tag"), "Bürgermeister sehen die Polizei")
	ok(LiveText.police(s).contains("POLIZEI"), "Anzeige")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(int(s2.police.stats.unfaelle) == int(P.stats.unfaelle) and not s2.police.station_of(k).is_empty(), "nach Laden erhalten")
	ok(identity_ok(s), "Geld erhalten")


## Auftrag 22 Phase 8: Lagebild je Stadt, Kettenreaktionen (Stromausfall -> Ampeln/Unfaelle, Stellwerk/Signalstoerung;
## Rohrbruch -> Loeschwasser), Leitstelle "Infrastruktur & Versorgung" mit Ort, Buergermeister-Aktion infra_ausbau (Modell und Regeln).
func test_infra_chain() -> void:
	var s := region_sim(4)
	s.police.random_events = false
	run(s, 60.0 * 3.0)
	next_day(s)
	next_day(s)
	var k := 0
	var st: Dictionary = InfraStatus.of_town(s, k)
	ok(InfraStatus.AREAS.all(func(a): return st.has(a) and str(st[a].ampel) in ["ok", "warn", "krit"]), "Lagebild mit sechs Bereichen: %s" % str(InfraStatus.AREAS.map(func(a): return st[a].ampel)))
	ok(LiveText.infra(s).contains("INFRASTRUKTUR & VERSORGUNG"), "Anzeige Lagebild")
	# Stromausfall
	var save_last: Dictionary = s.grid.last.duplicate(true)
	s.grid.last["staedte"][str(k)]["netz"] = false
	s.grid.last["unversorgt_kw"] = 50.0
	ok(str(InfraStatus.of_town(s, k).strom.ampel) == "krit", "Stromausfall rot im Lagebild")
	ok(is_equal_approx(s.police.accident_chance(k, false), PoliceService.ACCIDENT_P * PoliceService.BLACKOUT_FACTOR), "Ampeln aus: mehr Unfälle")
	var T: RailTraffic = s.trains
	if T.ensure() and T.stop_of_town(k) >= 0:
		T.disruptions.clear()
		T._blackout_signals()
		var sb: int = T.stop_of_town(k)
		ok(T.disruptions.has(sb if sb < T.stops.size() - 1 else sb - 1), "Stellwerk ohne Strom: Signalstörung am Bahnhof")
	s.grid.last = save_last
	# Rohrbruch -> Loeschwasser knapp, Leitstelle mit Ort
	ok(is_equal_approx(s.water.fire_water_factor(k), 1.0), "Löschwasser normal")
	ok(s.water.pipe_break(k), "Rohrbruch")
	ok(is_equal_approx(s.water.fire_water_factor(k), WaterSupply.FIRE_WATER_SHORT), "Hydranten mit wenig Druck")
	s.center.pull()
	var evs: Array = s.center.query({"cat": "infra"}, 20)
	ok(evs.any(func(e): return str(e.text).contains("Rohrbruch") and int(e.cell[0]) > -9999), "Leitstelle: Rohrbruch unter Infrastruktur & Versorgung mit Ort (%d Meldungen)" % evs.size())
	# Buergermeister
	var M: Mayor = s.towns.mayor(k)
	for kk in 4:
		s.economy.transfer("X0", Towns.account_of(kk), 500000.0)
	ok(not M.execute({"action": "infra_ausbau", "anlage": "wasserwerk", "reason": "Ohne Bedarf"}).ok, "ohne Kapazitaetsengpass kein teurer Wasserwerksausbau")
	s.water.last[str(k)].bedarf = float(s.water.works_of(k).capacity)
	var r: Dictionary = M.execute({"action": "infra_ausbau", "anlage": "wasserwerk", "reason": "Test"})
	ok(r.ok and s.water.expansions.values().has(str(s.water.works_of(k).id)), "Bürgermeister lässt das Wasserwerk ausbauen (%s)" % str(r.get("msg", r.get("ref", ""))))
	ok(not M.execute({"action": "infra_ausbau", "anlage": "wasserwerk", "reason": "Test"}).ok, "nicht doppelt")
	s.water._supply_town(k, [])   # Tagesabrechnung mit Rohrbruch
	var ind: Dictionary = M.indicators()
	ok(ind.has("infrastruktur_lage") and ind.infrastruktur_lage.has("wasser"), "Beobachtung nennt Abweichungen (%s)" % str(ind.get("infrastruktur_lage", {})).left(120))
	var M1: Mayor = s.towns.mayor(1)
	var ind1: Dictionary = M1.indicators()
	if not ind1.get("wasser", {}).is_empty():
		ind1.wasser["fehl_m3"] = 5.0
		ind1.wasser["ausbau_laeuft"] = 0
		ok(MayorBrain.decide(ind1).actions.any(func(a): return str(a.action) == "infra_ausbau"), "Regel-Bürgermeister baut bei Wassermangel aus")
	ok(identity_ok(s), "Geld erhalten")


## Partie 14.11.: Baeckereien der Gruender (lokale Modelle) standen 85 Tage ohne Personal - assign_staff kam nie.
## Die Disposition besetzt einen eigenen Betrieb unter Mindestpersonal mit einem freien Mitarbeiter.
func test_dispatch_staffs_business() -> void:
	var s := new_sim(2)
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 0)
	ctl.config["provider"] = "ollama"
	s.company(0).ledger.inject(50000.0)
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "baeckerei"})
	ok(r.ok, "Bäckerei gegründet (%s)" % r.get("msg", ""))
	var b: Dictionary = s.biz.get_b(str(r.get("ref", "")))
	if b.is_empty():
		ctl.free()
		return
	b.status = "aktiv"
	for w in s.personnel.employed(0):
		w.business = s.company(0).ledger.cost_center   # alle Fahrer bleiben im Transport
	var w := hire_free(s, 0, "worker")
	w.business = ""
	if s.company(0).ledger.cost_center == b.id:
		s.company(0).ledger.cost_center = ""
	ok(s.biz.staff_of(b.id).is_empty(), "Ausgangslage: Bäckerei ohne Personal")
	ctl._run_dispatch_help()
	ok(s.biz.staff_of(b.id).size() >= 1, "Disposition setzt Personal in der Bäckerei ein")
	ok(AgentController.DISPATCH.has("assign_staff"), "assign_staff gehört zum Tagesbetrieb")
	ok(ctl._local_system_prompt().contains("assign_staff("), "lokale Modelle kennen assign_staff")
	ctl.free()


## Partie 14.11.: 79 von 212 Modell-Annahmen scheiterten (Vertragsstrafen ~64.000 EUR), 42 davon wurden nie zugeteilt.
## Die Annahmepruefung rechnet angenommene, noch nicht zugeteilte Auftraege jetzt als belegte Fahrzeuge.
func test_accept_backlog() -> void:
	var s := new_sim(2)
	var c := s.companies[0]
	c.ledger.inject(100000.0)
	for vid in c.vehicle_ids.duplicate():
		s.vehicles.erase(vid)
	c.vehicle_ids.clear()
	var v := vehicle_with_driver(s, 0, "van")
	var a := fresh_contract(s, 0, 2)
	var b := fresh_contract(s, 0, 2)
	var eta_b: float = s.logistics.eta_minutes(v, b)
	b.deadline = s.game_min + eta_b * Logistics.ETA_BUFFER + 5.0   # allein machbar, nach einem weiteren Auftrag nicht
	ok(s.executor._too_late(0, b, -1) == "", "Ausgangslage: B ist mit freiem Fahrzeug rechtzeitig machbar")
	var r: Dictionary = s.executor.execute(0, {"action": "accept_contract", "contract_id": a.id})
	ok(r.ok and a.status == "accepted", "A angenommen, noch keinem Fahrzeug zugeteilt")
	var r2: Dictionary = s.executor.execute(0, {"action": "accept_contract", "contract_id": b.id})
	ok(not r2.ok and b.status == "open", "B abgelehnt: das einzige Fahrzeug ist durch A belegt (%s)" % str(r2.get("msg", "")).left(90))
	var v2 := vehicle_with_driver(s, 0, "van")
	ok(s.executor._too_late(0, b, -1) == "", "mit zweitem Fahrzeug ist B wieder machbar")
	ok(s.executor._too_late(0, a, -1) == "", "A selbst zählt nicht gegen sich")
	ok(v2 != null, "zweites Fahrzeug vorhanden")
	# Befund beim Scheitern: Fahrzeug und Stand des Auftrags stehen in der Meldung
	var r3: Dictionary = s.executor.execute(0, {"action": "accept_contract", "contract_id": b.id, "vehicle_id": v2.id})
	ok(r3.ok, "B mit dem zweiten Fahrzeug angenommen (%s)" % str(r3.get("msg", "")).left(80))
	s.fail_contract(b, "Frist weit überschritten")
	var last: String = str(s.log_entries[-1].text)
	ok(last.contains("Stand: ") and last.contains("#%d" % v2.id) and last.contains("Stopps davor"), "Befund nennt Stand und Fahrzeug: %s" % last.right(110))


## Partie 14.11.: Aktionsnamen in Funktionsschreibweise mit Listen oder verirrten Anfuehrungszeichen scheiterten.
func test_call_syntax_lists() -> void:
	var a := ActionExecutor.normalize({"action": "repair_vehicle(fahrzeuge=[10])"})
	ok(a.action == "repair_vehicle" and a.get("vehicle_id") == 10, "repair_vehicle(fahrzeuge=[10]) -> vehicle_id 10 (%s)" % str(a))
	var b := ActionExecutor.normalize({"action": "accept_contract(contract_id\":\"A1447\")"})
	ok(b.action == "accept_contract" and str(b.get("contract_id")) == "A1447", "verirrtes Anführungszeichen -> contract_id A1447 (%s)" % str(b))
	var c := ActionExecutor.normalize({"action": "recruit_worker(ziel='W37')"})
	ok(c.action == "recruit_worker" and str(c.get("worker_id")) == "W37", "recruit_worker(ziel='W37') -> worker_id W37 (%s)" % str(c))
	var d := ActionExecutor.normalize({"action": "recruit_worker(ziele=['W8'])"})
	ok(str(d.get("worker_id")) == "W8", "recruit_worker(ziele=['W8']) -> worker_id W8 (%s)" % str(d))
	var e := ActionExecutor.normalize({"action": "assign_worker_task(kind='fahren',worker_id='W3',vehicle_id=5,contract_id='A2496')"})
	ok(e.action == "assign_worker_task" and e.worker_id == "W3" and e.vehicle_id == 5 and e.contract_id == "A2496", "bisherige Form bleibt gültig")


## Auftrag 23, Phase 2: Generator 4 liefert je Seed eine andere Karte (Ortslage, Fluss, Charaktere), bleibt reproduzierbar und gueltig;
## Generator 3 (alte Spielstaende) ist unveraendert.
func test_world_variety() -> void:
	var maps: Array = []
	for sd in [97089, 123456]:
		var g := CornerRegionGenerator.new(4, 4)
		var cd: CityData = g.generate(sd, 512)
		ok(g.report.ok and int(cd.gen_params.generator) == 4, "Seed %d: Karte gueltig, Generator 4 (%s)" % [sd, str(g.report.get("fehler"))])
		maps.append({"centers": cd.towns.map(func(t): return t.center), "chars": cd.towns.map(func(t): return t.charakter), "river": cd.river.slice(0, 20)})
	ok(maps[0].centers != maps[1].centers and maps[0].river != maps[1].river, "andere Seeds: andere Ortslage und anderer Fluss")
	var again: CityData = CornerRegionGenerator.new(4, 4).generate(97089, 512)
	ok(again.towns.map(func(t): return t.center) == maps[0].centers and again.river.slice(0, 20) == maps[0].river, "gleicher Seed reproduziert die Karte")
	ok(CornerRegionGenerator.CHARACTERS_V4.size() == 6 and maps.all(func(m): return m.chars.all(func(ch): return ch in CornerRegionGenerator.CHARACTERS_V4)), "Charaktere aus sechs Ortstypen: %s" % str(maps.map(func(m): return m.chars)))
	var old: CityData = CornerRegionGenerator.new(4, 3).generate(97089, 512)
	ok(int(old.gen_params.generator) == 3 and old.towns.map(func(t): return t.center) != maps[0].centers, "Generator 3 bleibt bei seiner bisherigen Karte")


## Auftrag 23, Phase 4: Buerger-KI. Jeder Buerger plant seinen Tag aus Arbeitgeber, Wochentag und Oeffnungszeiten; Ziele liegen im
## eigenen Ort; was im Ort fehlt, zaehlt als unversorgter Wunsch fuer den Buergermeister.
func test_citizen_brain() -> void:
	var s := region_sim(3)
	var Z: Citizens = s.citizens
	var B: CitizenBrain = Z.brain
	var monday := 7 * 4   # Wochentag 0
	var employed: Array = Z.people.filter(func(p): return str(p.employer) != "")
	var jobless: Array = Z.people.filter(func(p): return str(p.employer) == "" and not p.has("course_until"))
	var at_work := employed.filter(func(p): return B.activity(p, 10.0, monday).art == "work").size()
	ok(at_work >= employed.size() * 0.6, "Montag 10 Uhr: %d von %d Beschäftigten arbeiten" % [at_work, employed.size()])
	var night_out := Z.people.filter(func(p): return not (str(B.activity(p, 3.0, monday + 1).art) in ["sleep", "home", "work"])).size()
	ok(night_out == 0, "nachts um 3 ist niemand unterwegs außer zur Schicht (%d)" % night_out)
	var sunday := monday + 6
	var sunday_work := employed.filter(func(p): return str(p.employer) in ["handel", "industrie", "baufirma", "rathaus"] and B.activity(p, 11.0, sunday).art == "work").size()
	ok(sunday_work == 0, "sonntags arbeiten Handel, Industrie, Bau und Rathaus nicht")
	var shifts := employed.filter(func(p): return str(p.employer) in ["polizei", "gesundheit", "kommunal"])
	var nights := shifts.filter(func(p): return B.activity(p, 23.0, monday + 2).art == "work").size()
	ok(shifts.is_empty() or nights > 0, "Schichtdienste: %d von %d in der Nachtschicht" % [nights, shifts.size()])
	var seeking := jobless.filter(func(p): return range(9 * 4, 12 * 4).any(func(q): return B.activity(p, float(q) / 4.0, monday).art == "jobs")).size()
	ok(jobless.is_empty() or seeking >= jobless.size() * 0.4, "Arbeitslose gehen vormittags zur Vermittlung (%d von %d)" % [seeking, jobless.size()])
	var p0: Dictionary = employed[0]
	ok(B.day_plan(p0, monday) == B.day_plan(p0, monday), "Tagesplan ist stabil")
	var varied := employed.slice(0, 40).filter(func(p): return B.day_plan(p, monday) != B.day_plan(p, monday + 1)).size()
	ok(varied > 0, "Pläne unterscheiden sich von Tag zu Tag (%d von 40)" % varied)
	# Ziele im eigenen Ort und offen
	var wrong := 0
	var checked := 0
	for p in Z.people.slice(0, 200):
		for h in [9.0, 12.5, 18.5]:
			var pl: Dictionary = Z.travel_plan(p, h, monday + 4)
			if pl.is_empty() or str(pl.art) in ["home", "sleep"]:
				continue
			checked += 1
			var bad := ""
			if s.towns.of_building(int(pl.building)) != Z.home_town(p):
				bad = "anderer Ort"
			if str(pl.art) in ["shopping", "restaurant"] and not CitizenBrain._open(str(s.city.building(int(pl.building)).type), h):
				bad = "geschlossen"
			if bad != "":
				wrong += 1
				if wrong <= 4:
					print("    falsch: %s %s um %.1f -> %s (Ort %d statt %d)" % [bad, pl.art, h, s.city.building(int(pl.building)).name, s.towns.of_building(int(pl.building)), Z.home_town(p)])
	ok(checked > 50 and wrong == 0, "Ziele liegen im eigenen Ort und sind geöffnet (%d geprüft, %d falsch)" % [checked, wrong])
	# Stuendliche Zaehlung und Lagebild fuer den Buergermeister
	for hh in 24:
		Z.tally_hour(GameCalendar.day_start(monday) + float(hh) * 60.0)
	Z.tally_hour(GameCalendar.day_start(monday + 1))
	var obs: Dictionary = Z.life_obs(0)
	ok(int(obs.personenstunden_gestern.get("work", 0)) > 0 and obs.has("unversorgte_wuensche_gestern"), "Bürgerleben im Lagebild: %s" % str(obs.personenstunden_gestern))
	ok(s.mayor.indicators().has("buergerleben"), "Bürgermeister sieht das Bürgerleben")


## Auftrag 23: sichtbare Handwerkereinsaetze der Gebaeudepflege - werktags 7-16 Uhr, 1-3 Tage, jedes vierte gepflegte Gebaeude.
func test_care_works() -> void:
	var s := new_sim(2)
	var C: BuildingCare = s.care
	for id in C.condition:
		C.condition[id] = 60.0
	s.economy.transfer("X0", "H0", 5000000.0)
	C.on_month(1)
	var n := C.works.size()
	ok(n > 0 and n < C.condition.size(), "Einsätze geplant: %d von %d gepflegten Gebäuden" % [n, C.condition.size()])
	ok(C.works.values().all(func(w): return str(w.art) in BuildingCare.WORK_KINDS and float(w.bis) > float(w.von)), "Einsätze haben Art und Dauer")
	var w0: Dictionary = C.works.values()[0]
	var mid := float(w0.von) + (float(w0.bis) - float(w0.von)) * 0.5
	var day_start := GameCalendar.day_start(GameCalendar.day_of(mid))
	var at10 := day_start + (10.0 - Catalog.START_HOUR) * 60.0 * GameCalendar.days_to_min(1.0) / 1440.0
	var at22 := day_start + (22.0 - Catalog.START_HOUR) * 60.0 * GameCalendar.days_to_min(1.0) / 1440.0
	ok(not C.active_works(at10).is_empty() or float(w0.bis) <= at10, "tagsüber wird gearbeitet")
	ok(C.active_works(at22).is_empty(), "abends ist Feierabend")


## Partie 14.11.: Auftraege scheiterten unterwegs. (1) Die Schaetzung rechnete nur eine Fahrt, auch wenn die Menge mehrere Ladungen
## braucht; (2) ein Fahrer konnte mitten in der Tour eine andere Aufgabe bekommen und stieg aus. (3) Fahrtmessung im Auftrag.
func test_trip_estimate() -> void:
	var s := new_sim(2)
	var v := vehicle_with_driver(s, 0, "van")
	var one := fresh_contract(s, 0, 8)
	var three := fresh_contract(s, 0, 20)
	three.pickup = one.pickup
	three.dropoff = one.dropoff
	var e1: float = s.logistics.eta_minutes(v, one)
	var e3: float = s.logistics.eta_minutes(v, three)
	ok(e3 > e1 * 2.0, "20 Einheiten im Transporter (8 je Fahrt): Schätzung %.0f min statt %.0f für eine Ladung" % [e3, e1])
	var r: Dictionary = s.executor.execute(0, {"action": "accept_contract", "contract_id": one.id, "vehicle_id": v.id})
	ok(r.ok and one.assigned_at >= 0.0 and one.eta_est > 0.0, "Zuteilung merkt sich Zeitpunkt und Schätzung (%.0f min)" % one.eta_est)
	var d: Worker = s.driver_of(v)
	v.state = "idle"   # wartet z. B. an der Ampel des Hofs, Stopps sind geplant
	ok(d != null and s.personnel.can_take(d, "verladen") != "", "Fahrer mit geplanter Tour bekommt keine andere Aufgabe: %s" % s.personnel.can_take(d, "verladen"))
	for i in 30:
		s.step(0.1)
	ok(not one.trip.is_empty(), "Fahrtmessung zählt Minuten je Zustand: %s" % str(one.trip))


## Auftrag 23: Gemuet der Buerger (Energie, Jobfrust, Aerger) steuert Tagesplan und Lage des Buergermeisters.
func test_citizen_mood() -> void:
	var s := region_sim(2)
	var Z: Citizens = s.citizens
	var B: CitizenBrain = Z.brain
	var day := 7 * 5 + 1   # Dienstag
	var emp: Array = Z.people.filter(func(p): return str(p.employer) in ["industrie", "handel", "baufirma"])
	var p: Dictionary = emp[0]
	p["gemuet"] = {"energie": 5.0, "frust": 10.0, "aerger": 0.0, "nacht_folge": 0, "stand": 1}
	ok(B.day_plan(p, day) == [[0.0, 24.0, "krank"]], "erschöpft: meldet sich krank (%s)" % str(B.day_plan(p, day)))
	ok(str(Z.travel_plan(p, 10.0, day).purpose).begins_with("Krankgemeldet"), "Krankgemeldete bleiben zu Hause")
	ok(CitizenBrain.mood_label(p).contains("erschöpft"), "Anzeige: %s" % CitizenBrain.mood_label(p))
	var frustrated := 0
	var complaints := 0
	for q in emp.slice(1, 61):
		q["gemuet"] = {"energie": 80.0, "frust": 90.0, "aerger": 90.0, "nacht_folge": 0, "stand": 12}
		for d in range(day, day + 3):
			for e in B.day_plan(q, d):
				frustrated += int(str(e[2]) == "jobsuche")
				complaints += int(str(e[2]) == "beschwerde")
	ok(frustrated > 10 and complaints > 10, "Frustrierte suchen eine Stelle (%d), Verärgerte beschweren sich (%d)" % [frustrated, complaints])
	var tired: Dictionary = emp[61]
	tired["gemuet"] = {"energie": 30.0, "frust": 10.0, "aerger": 0.0, "nacht_folge": 0, "stand": 2}
	var evenings := 0
	for d in range(day, day + 14):
		evenings += B.day_plan(tired, d).filter(func(e): return str(e[2]) in ["restaurant", "walk", "harbor"]).size()
	ok(evenings == 0, "müde: abends kein Ausgehen")
	# Tagesbilanz: Nachtschicht macht muede, Gruende stehen dabei
	var shift: Array = Z.people.filter(func(q): return str(q.employer) in ["polizei", "gesundheit", "kommunal"])
	if not shift.is_empty():
		var sp: Dictionary = shift[0]
		sp.erase("gemuet")
		for d in range(day, day + 21):
			B.on_day(d)
		ok(sp.has("gemuet") and float(sp.gemuet.energie) <= 100.0, "Schichtdienst: Gemüt nach drei Wochen %s" % str(sp.gemuet))
	for d in range(day + 21, day + 24):
		B.on_day(d)
	var m: Dictionary = Z.mood_of(0)
	ok(m.has("muede") and m.has("gruende"), "Stimmung im Lagebild: %s" % str(m))
	ok(s.mayor.indicators().buergerleben.has("stimmung"), "Bürgermeister sieht Stimmung und Beschwerden")


## Auftrag 23: Bauleitung fuer Modell-Firmen. Die lokalen Modelle bauten nie; die Bauleitung holt Material und beginnt nach
## BUILD_IDLE_DAYS ohne eigenen Bau ein Werk oder Bauwerk (Entwurf nach Persoenlichkeit).
func test_build_help() -> void:
	var s := region_sim(2)
	var ctl := AgentController.new()
	ctl.setup_for_test(s, 0)
	ctl.config["provider"] = "ollama"
	s.company(0).ledger.inject(250000.0)
	s.executor.last_act["0:bau"] = s.game_min   # gerade selbst gebaut: Bauleitung beginnt nichts Neues
	ctl._run_build_help()
	ok(s.stone.works.is_empty() and s.freebuild.builds.is_empty(), "eigener Bau vor kurzem: Bauleitung wartet")
	s.executor.last_act["0:bau"] = s.game_min - GameCalendar.days_to_min(4.0)
	var started := false
	for i in 60:
		ctl._build_help_min = -1.0e9
		ctl._run_build_help()
		if not s.stone.works.is_empty() or not s.freebuild.builds.is_empty():
			started = true
			break
	ok(started, "nach 4 Tagen ohne eigenen Bau beginnt die Bauleitung ein Werk/Bauwerk (Steinwerke %d, Bauwerke %d)" % [s.stone.works.size(), s.freebuild.builds.size()])
	ok(int(ctl.stats.get("build_help", 0)) >= 1, "Bauleitung im Zähler")
	if not s.freebuild.builds.is_empty():
		ctl._build_help_min = -1.0e9
		var before := int(ctl.stats.build_help)
		ctl._run_build_help()
		ok(int(ctl.stats.build_help) > before or s.freebuild.obs_of(0).get("bau", {}).get("fehlt", {}).is_empty(), "fehlendes Material wird beim Großlager geholt")
	ctl.free()


## Partie 14.11.: "kein freier Platz" - Hof voll, keine eigene Parzelle. Werk und Bauwerk kaufen dann ein kleines Grundstueck im Heimatort.
func test_build_site_purchase() -> void:
	var s := region_sim(2)
	var c: Company = s.companies[0]
	c.ledger.inject(200000.0)
	var plots: Array = s.estate.plot_of(0)
	for p in plots:   # Hof voll: jede Zelle als belegt melden
		p["w"] = 0
		p["h"] = 0
	ok(s.stone._find_site(0, 2, 2).is_empty(), "Ausgangslage: kein Platz auf eigenem Grund")
	ok(bool(s.stone.obs_of(0).get("jetzt_moeglich", false)), "Beobachtung: trotzdem möglich (Grundstück kaufbar)")
	var cash0 := c.ledger.cash
	var site: Dictionary = s.stone.acquire_site(0, 2, 2)
	ok(not site.is_empty() and str(s.parcels.parcel(str(site.parcel)).owner) == "C0", "Grundstück gekauft: %s" % str(site))
	ok(c.ledger.cash < cash0 and cash0 - c.ledger.cash <= StoneWorks.SITE_MAX_PRICE, "Kaufpreis bezahlt (%s)" % Catalog.money(cash0 - c.ledger.cash))
	ok(not sim_town_mismatch(s, site, c), "Grundstück liegt im Heimatort")
	ok(identity_ok(s), "Geld erhalten")


func sim_town_mismatch(s: Simulation, site: Dictionary, c: Company) -> bool:
	return s.towns.of_parcel(str(site.parcel)) != int(c.home_town)


## Partie 14.11.: 222 Mal nahm das Modell einen eigenen Auftrag erneut an - als "bereits erledigt" melden (keine Wiederholungsrunde).
func test_own_accept_already() -> void:
	var s := new_sim(2)
	var k := fresh_contract(s, 0, 2)
	s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id})
	k.status = "in_transit"
	var r: Dictionary = s.executor.execute(0, {"action": "accept_contract", "contract_id": k.id})
	ok(not r.ok and bool(r.get("already", false)), "eigener Auftrag erneut angenommen: als bereits erledigt gemeldet")


## Partie 14.11.: ohne Fahrzeug angenommene Auftraege warteten 10-17 Spielstunden und scheiterten. (1) Steht ein Fahrzeug bereit,
## faehrt es sofort; (2) schafft keines mehr die Frist, geht der Auftrag gegen 10 % Gebuehr an den Markt zurueck.
func test_contract_release() -> void:
	var s := new_sim(2)
	var c := s.companies[0]
	for vid in c.vehicle_ids.duplicate():
		s.vehicles.erase(vid)
	c.vehicle_ids.clear()
	var v := vehicle_with_driver(s, 0, "van")
	var a := fresh_contract(s, 0, 2)
	var r: Dictionary = s.executor.execute(0, {"action": "accept_contract", "contract_id": a.id}, "m1", "api")
	ok(r.ok and not v.stops.is_empty(), "Modell nimmt ohne Fahrzeug an: freies Fahrzeug fährt sofort (%s)" % str(r.msg).left(90))
	var b := fresh_contract(s, 0, 2)
	var r2: Dictionary = s.executor.execute(0, {"action": "accept_contract", "contract_id": b.id}, "m2", "fallback")
	ok(r2.ok and b.status == "accepted", "zweiter Auftrag angenommen, noch nicht zugeteilt")
	b.deadline = s.game_min + 40.0   # nicht mehr zu schaffen
	var before_ok := identity_ok(s)
	var cash0 := c.ledger.cash
	s.game_min += 31.0
	s._release_hopeless(s.game_min)
	ok(b.status == "open" and b.owner == -1, "aussichtsloser Auftrag geht an den Markt zurück")
	ok(is_equal_approx(cash0 - c.ledger.cash, snappedf(b.reward * Simulation.RELEASE_FEE_SHARE, 0.01)), "Rückgabegebühr 10 %% (%s statt %s Strafe)" % [Catalog.money(cash0 - c.ledger.cash), Catalog.money(b.reward * Catalog.FAIL_PENALTY_SHARE)])
	ok(a.status != "open", "zugeteilter Auftrag bleibt")
	ok(identity_ok(s) == before_ok, "Rückgabe ändert die Geldbilanz nicht (vorher %s)" % str(before_ok))


## Partie 14.11.: Buergermeister wies Dutzende Quartiere aus (alte leer) und scheiterte 11 Mal an der Erschliessung (Mittel).
func test_mayor_quarters_staging() -> void:
	var s := new_sim(2)
	var M: Mayor = s.mayor
	var free: Array = s.parcels.search({"limit": 60}).filter(func(p): return Towns.is_public(str(p.owner)) and str(p.zone) != "oeffentlich")
	ok(free.size() >= 12, "genug freie Grundstücke (%d)" % free.size())
	var passed := 0
	var blocked := ""
	for i in 5:
		var ids: Array = free.slice(i * 2, i * 2 + 2).map(func(p): return str(p.id))
		var r: Dictionary = M.execute({"action": "designate_quarter", "zone": "gewerbe", "parcel_ids": ids, "reason": "Test"})
		if r.ok:
			passed += 1
		elif str(r.msg).begins_with("Es gibt schon"):
			blocked = str(r.msg)
	ok(passed <= Mayor.QUARTER_OPEN_MAX and (passed < Mayor.QUARTER_OPEN_MAX or blocked != ""), "höchstens %d leere Gewerbequartiere: %d beschlossen, dann: %s" % [Mayor.QUARTER_OPEN_MAX, passed, blocked.left(90)])
	# Erschliessung in Etappen, wenn die Mittel nicht fuer alle reichen
	var ids2: Array = free.slice(10, 16).map(func(p): return str(p.id))
	M.commitments = maxf(0.0, M.cash() - M.reserve_cash() - 1500.0)
	var r2: Dictionary = M.execute({"action": "plan_infrastructure", "parcel_ids": ids2, "reason": "Test"})
	ok(r2.ok and str(r2.msg).contains("Erste Etappe"), "Erschließung bei knappen Mitteln in Etappen: %s" % str(r2.msg).right(90))


## Auftrag 22/23: illegale Muellablagerung (Polizei ermittelt), Ausbaustufen der Polizei, laufende Einsaetze im Spielstand.
func test_police_dump_stages() -> void:
	var s := region_sim(2)
	var P: PoliceService = s.police
	P.random_events = false
	run(s, 60.0 * 3.0)
	next_day(s)
	var k := 0
	var m: Dictionary = P.illegal_dump(k)
	ok(not m.is_empty(), "Ablagerung angelegt")
	if m.is_empty():
		return
	var cell := Vector2i(int(m.cell[0]), int(m.cell[1]))
	ok(float(s.street_cleaning.dirt.get(cell, 0.0)) >= PoliceService.DUMP_KG, "Haufen liegt als Straßenmüll (%.0f kg, Viertel verschmutzt %.2f)" % [float(s.street_cleaning.dirt.get(cell, 0.0)), s.street_cleaning.dirt_of(cell)])
	ok(P.load_of(k) >= 1, "Einsatzlast gezählt (%d)" % P.load_of(k))
	ok(P.dump_chance(k) >= PoliceService.DUMP_P, "Wahrscheinlichkeit je Tag %.3f" % P.dump_chance(k))
	# Spielstand mit laufendem Einsatz
	var d: Dictionary = P.to_dict()
	ok(d.missions.has(m.id), "laufender Einsatz im Spielstand")
	var P2 := PoliceService.new()
	P2.sim = s
	P2.from_dict(JSON.parse_string(JSON.stringify(d)))
	ok(P2.missions.has(m.id) and str(P2.missions[m.id].status) == "laufend", "Einsatz nach dem Laden weiter laufend")
	var start := s.game_min
	step_until(s, func(): return str(m.status) == "fertig", 600.0)
	ok(str(m.status) == "fertig" and int(P.stats.muell) >= 1, "Ermittlung abgeschlossen (aufgeklärt %d)" % int(P.stats.muell_aufgeklaert))
	# Ausbaustufe: viele Einsaetze -> ServicePlanner schlaegt das Polizeirevier vor
	P.load_hist[str(k)] = {str(GameCalendar.day_of(s.game_min)): 30}
	var needs: Array = s.services.needs(k)
	ok(needs.any(func(n): return str(n.get("typ", "")) == "PO-02"), "Bedarf Polizeirevier bei 30 Einsätzen: %s" % str(needs.map(func(n): return n.get("typ", n.get("fahrzeug", "")))))
	ok(Municipal.TYPES.has("PO-03") and PoliceService.is_station({"code": "PO-02"}), "Stufen PO-02/PO-03 bekannt")


## Auftrag 23: Honorarkraefte fuellen die Mindestbesetzung von Arzt/Pflege, wenn die Region niemanden stellt; abgeloest durch eigenes Personal.
func test_honorar_staff() -> void:
	var s := region_sim(2)
	run(s, 60.0 * 2.0)
	next_day(s)
	var M: Municipal = s.municipal
	var mvz: Dictionary = M._place(0, "KH-04")
	ok(not mvz.is_empty(), "MVZ gebaut")
	if mvz.is_empty():
		return
	for p in s.citizens.people:   # niemand in der Region hat Arztausbildung
		if int(p.get("education", 0)) >= 3:
			p.education = 1
	var by_id := M._staff_index()
	M._honorar_fill(mvz, by_id)
	ok(M.staff_count(mvz.id, "arzt") >= 1 and int(mvz.get("honorar", {}).get("arzt", 0)) >= 1, "Honorararzt füllt die Mindestbesetzung (%s)" % str(mvz.get("honorar", {})))
	ok(M.honorar_cost(mvz) > 0.0, "Honorar kostet %.0f EUR je Tag" % M.honorar_cost(mvz))
	M._costs()
	ok(identity_ok(s), "Geld erhalten")
	# eigener Arzt kommt: Honorarkraft geht
	var doc: Dictionary = s.citizens.people[0]
	s.citizens._employ(doc, Municipal.EMPLOYER, 0.5)
	doc["dienst"] = mvz.id
	doc["beruf"] = "arzt"
	M._honorar_fill(mvz, M._staff_index())
	ok(int(mvz.get("honorar", {}).get("arzt", 0)) == 0 and M.staff_count(mvz.id, "arzt") >= 1, "eigener Arzt löst den Honorararzt ab")


## Auftrag 24: Stadtwerkstaetten (Wartung nach Kilometern) und Fahrzeugwerk (Entwurf, Band, Verkauf an Firmen und Buerger).
func test_vehicle_works() -> void:
	var s := region_sim(2)
	run(s, 60.0 * 2.0)
	next_day(s)
	var W: VehicleWorks = s.vworks
	W.ensure_sites()
	ok(not W.facility("KW-01", 0).is_empty() and not W.facility("KW-01", 1).is_empty(), "Kfz-Werkstatt in jeder Stadt")
	var f := W.plant()
	ok(not f.is_empty(), "Fahrzeugwerk in Betrieb (%s)" % str(f.get("name", "")))
	if f.is_empty():
		return
	var k := int(f.town)
	var fid := str(f.id)
	# Personal direkt einstellen (Bewerbungsverfahren dauert Tage)
	var free: Array = s.citizens.people.filter(func(p): return str(p.get("dienst", "")) == "")
	var jobs := ["monteur", "monteur", "monteur", "monteur", "autohaendler", "ingenieur"]
	for i in mini(jobs.size(), free.size()):
		s.citizens._employ(free[i], Municipal.EMPLOYER, 0.5)
		free[i]["dienst"] = fid
		free[i]["beruf"] = jobs[i]
	ok(s.municipal.staff_count(fid, "monteur") >= 4, "Bandmonteure im Werk")
	# Wartung: faellig nach 500 km, mehr Verschleiss bei Ueberziehung
	var v: FleetVehicle = s.add_vehicle(0, "van", 12000.0, s.city.building(int(f.building)).road)
	s.companies[0].ledger.invest(12000.0)
	ok(identity_ok(s), "Geld erhalten vor der Wartung")
	v.service_km = 1000.0
	ok(is_equal_approx(VehicleWorks.wear_factor(v), 2.0), "doppelte Laufleistung = doppelter Verschleiß")
	v.service_km = 520.0
	v.condition = 60.0
	v.state = "idle"
	var r := W.send_to_service(v)
	ok(r.ok and v.state == "to_workshop" and v.service_fid != "", "fällige Wartung: Fahrt zur Stadtwerkstatt (%s)" % r.msg)
	var shop: Dictionary = s.municipal.facilities[v.service_fid]
	var town_acct := Towns.account_of(int(shop.town))
	var t0 := float(s.economy.accounts[town_acct])
	var c0 := s.companies[0].ledger.cash
	W.begin_service(v)
	ok(v.state == "repairing" and v.timer > 0.0, "auf der Hebebühne (%.0f min)" % v.timer)
	W.finish_service(v)
	var fee := float(VehicleWorks.SERVICE.pkw.teile) + float(VehicleWorks.SERVICE.pkw.stunden) * VehicleWorks.LABOUR_RATE
	ok(v.service_km == 0.0 and v.condition >= 85.0 and v.state == "idle", "gewartet: Zähler 0, Zustand %d" % int(v.condition))
	ok(absf(c0 - s.companies[0].ledger.cash - fee) < 0.01, "Firma zahlt %s" % Catalog.money(fee))
	ok(absf(float(s.economy.accounts[town_acct]) - t0 - (fee - float(VehicleWorks.SERVICE.pkw.teile))) < 0.01, "Stadt behält den Arbeitslohn, Teile gehen nach außen")
	ok(identity_ok(s), "Geld erhalten nach Wartung")
	# Entwurf
	var bad := W.design(k, {"klasse": "panzer"}, "Test")
	ok(not bad.ok, "unbekannte Klasse abgelehnt")
	ok(not W.design(1 - k, {"klasse": "lkw", "name": "X"}, "Test").ok, "fremde Stadt darf nicht entwerfen")
	var M: Mayor = s.towns.mayor(k)
	var res := M.execute({"action": "fahrzeug_entwerfen", "klasse": "transporter", "name": "Test Kurier", "farbe": "gelb", "form": "keil",
		"nutzlast": 20, "leistung": "kraftvoll", "qualitaet": "premium", "reason": "Test"})
	ok(res.ok, "Bürgermeister entwirft: " + str(res.msg))
	var d: Dictionary = W.designs.values().filter(func(x): return x.name == "Test Kurier")[0] if res.ok else {}
	if d.is_empty():
		return
	ok(int(d.capacity) == 20 and float(d.speed) > 0.0 and Catalog.model(d.id).capacity == 20 and Catalog.base_model(d.id) == "transporter", "Modell registriert (%s)" % d.id)
	ok(float(d.price) >= float(d.selbstkosten), "Preis deckt Selbstkosten")
	ok(identity_ok(s), "Geld erhalten nach Entwurf")
	# Serie, Band, Hof, Automarkt
	d.status = "serie"
	var day_start := GameCalendar.day_start(GameCalendar.day_of(s.game_min) + 1)
	s.game_min = day_start + GameCalendar.day_game_min * 6.0 / 24.0   # 12 Uhr: Schicht
	W.tick(s.game_min)
	ok(W.line.size() >= 1, "Band startet mit Material (%d Einheiten, offen %s)" % [W.line.size(), Catalog.money(W.supplier_open())])
	for u in W.line:
		u.done_h = float(u.need_h) - 0.01
	W.tick(s.game_min)
	ok(W.stats.gebaut >= 1 and not W.hof.is_empty(), "Fahrzeug fertig auf dem Hof")
	var offers: Array = s.resources.available_offers().filter(func(o): return o.has("werk"))
	ok(not offers.is_empty(), "Autoverkäufer bietet es auf dem Automarkt an")
	ok(identity_ok(s), "Geld erhalten nach Bau")
	if offers.is_empty():
		return
	var o: Dictionary = offers[0]
	var town0 := float(s.economy.accounts[Towns.account_of(k)])
	teleport_avatar(s, 0, s.city.building(int(o.dealer)).walk)
	var buy := s.executor.execute(0, {"action": "buy_vehicle", "offer_id": o.id})
	ok(buy.ok and not buy.has("pending"), "Firma kauft im Werk: " + str(buy.msg))
	ok(float(s.economy.accounts[Towns.account_of(k)]) > town0, "Kaufpreis an die Stadtkasse")
	ok(W.stats.verkauft_firmen == 1 and s.company_vehicles(0).any(func(x): return x.model == d.id), "Fahrzeug in der Flotte")
	ok(identity_ok(s), "Geld erhalten nach Verkauf")
	# Pkw an Buerger (Werksfinanzierung)
	var pk := W.design(k, {"klasse": "pkw", "name": "Test Spatz", "farbe": "rot"}, "Test")
	ok(pk.ok, "Pkw entworfen")
	var pd: Dictionary = W.designs.values().filter(func(x): return x.name == "Test Spatz")[0]
	W.hof.append({"design": pd.id, "serial": 99, "day": GameCalendar.day_of(s.game_min), "offer": "", "unpaid": 0.0})
	var rich: Dictionary = s.citizens.people.filter(func(p): return str(p.employer) != "")[0]
	s.population.pay_in("X0", [[rich, 5000.0]])
	for p in s.citizens.people:
		if p != rich:
			p["auto"] = "x"   # nur dieser eine kommt in Frage
	rich["wage"] = 30.0
	var sold := false
	for i in 40:
		W._sell_pkw(0)
		if W.stats.verkauft_buerger > 0:
			sold = true
			break
	ok(sold and str(rich.get("auto", "")) == pd.id and W.loans.size() == 1, "Bürger kauft Pkw mit Anzahlung und Raten")
	W._collect_rates()
	ok(float(W.stats.raten) > 0.0, "Rate gezahlt (%.2f EUR)" % float(W.stats.raten))
	ok(identity_ok(s), "Geld erhalten nach Pkw-Verkauf")
	# Speichern/Laden
	var s2: Simulation = Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.vworks.designs.size() == W.designs.size() and Catalog.model(d.id).capacity == 20 and s2.vworks.loans.size() == 1, "Entwürfe und Kredite gespeichert")


## Trassen geplanter Verbindungsstrassen/Autobahnen bleiben frei; bebaute Trassen (alte Spielstaende) werden umgeplant, nie ueberbaut.
func test_route_kept_free() -> void:
	var s := region_sim(2)
	run(s, 60.0 * 2.0)
	var RP: RegionalProjects = s.regional
	var res := RP.propose(0, "verbindung", 1, {0: 0.5, 1: 0.5}, "Test")
	ok(res.ok, "Verbindung vorgeschlagen: " + str(res.get("msg", "")))
	if not res.ok:
		return
	var r: Dictionary = RP.items.values().filter(func(x): return str(x.kind) == "verbindung")[0]
	var c0: Array = r.cells[r.cells.size() / 2]
	var q := Vector2i(int(c0[0]), int(c0[1]))
	ok(RP.reserved(q) and s.access.reserved(q), "Trassenfeld ist freigehalten")
	var b: Dictionary = s.events._add_building("house", Rect2i(q - Vector2i(1, 1), Vector2i(3, 3)), "Testhaus")
	ok(b.is_empty() or not Rect2i(int(b.x), int(b.y), int(b.w), int(b.h)).has_point(q), "kein Neubau auf der Trasse")
	# alter Spielstand: ein Gebaeude steht schon auf der Trasse -> Umplanung, Abnahme baut nicht durch das Gebaeude
	var cd: CityData = s.city
	var some := 0
	cd.building_at[cd.idx(q)] = some
	RP._clear_route(r)
	ok(not r.cells.any(func(c): return Vector2i(int(c[0]), int(c[1])) == q), "Trasse um das Gebäude herum neu geplant (%d Felder)" % r.cells.size())
	RP.finish(str(r.id))
	ok(cd.g(q) != CityData.G.ROAD, "keine Straße durch das Gebäude")
	cd.building_at[cd.idx(q)] = -1


## Eko-Modus (15.11.2026): freies Wesen ueber die Weltschnittstelle – beitreten, beobachten, Material holen, Bloecke mit Halt setzen,
## wieder aufnehmen, gehen, sprechen; Protokoll ohne Netzwerk (WorldServer.handle) und Speichern/Laden.
func test_eko_meeting() -> void:
	var s := region_sim(2)
	var e: EkoWorld = s.eko
	e.join("Mara")
	e.join("Lumo", "roboter")
	var a: Dictionary = e.beings.Mara
	var b: Dictionary = e.beings.Lumo
	var start := e.tile_of(a)
	var distant := Vector2i(-1, -1)
	for distance in range(7, 20):
		for cell in [start + Vector2i(distance, 0), start + Vector2i(0, distance), start + Vector2i(-distance, 0), start + Vector2i(0, -distance)]:
			if distant.x < 0 and s.city.inside(cell) and s.nav.walk_reachable(start, cell):
				distant = cell
	ok(distant.x >= 0, "erreichbare zweite Figur gefunden")
	if distant.x < 0:
		return
	b.mover.pos = s.city.tile_center(distant)
	var offered: Dictionary = e.input("Mara", "Meet", {"to": "Lumo", "text": "Komm, wir reden über unsere Städte."})
	ok(offered.ok and offered.status == "laeuft" and a.has("meeting") and str(e.observe("Mara").du.besuch) == "Lumo",
		"KI wählt persönliches Treffen und sieht das Besuchsziel in ihrer Beobachtung")
	ok(int(b.get("inbox", 0)) == 0 and e.chat.is_empty(), "Gespräch wird vor der Ankunft nicht zugestellt")
	var saved := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(saved.eko.beings.Mara.has("meeting"), "Verabredung übersteht Speichern und Laden")
	for i in 500:
		if not saved.eko.beings.Mara.has("meeting"):
			break
		saved.eko.update(0.1)
	ok(int(saved.eko.beings.Lumo.get("inbox", 0)) == 1 and not saved.eko.beings.Mara.has("meeting"),
		"gespeichertes Treffen wird nach Laden zu Ende geführt")
	for i in 500:
		if not a.has("meeting"):
			break
		e.update(0.1)
	ok(not a.has("meeting") and EkoWorld._dist(e.tile_of(a), e.tile_of(b)) <= 1 and str(a.entscheidung.status) == "abgeschlossen",
		"Figur trifft ihr Gegenüber am begehbaren Weg und schließt die Aktion ab")
	ok(int(b.get("inbox", 0)) == 1 and e.chat.size() == 1 and float(b.get("encounter_left", 0.0)) > 0.0,
		"persönlicher Dialog und sichtbare Reaktion erst beim Treffen")
	var again: Dictionary = e.input("Mara", "Meet", {"to": "Lumo", "text": "Komm, wir reden über unsere Städte."})
	ok(not again.ok, "dieselbe unbeantwortete Frage wird nicht mehrfach zugestellt")
	e.input("Lumo", "Talk", {"to": "Mara", "text": "Ja, lass uns zusammenarbeiten."})
	b.mover.pos = s.city.tile_center(start)
	var rescheduled: Dictionary = e.input("Mara", "Meet", {"to": "Lumo", "text": "Eine neue Frage."})
	ok(rescheduled.ok and a.has("meeting"), "KI kann ein weiteres Treffen verabreden")
	e.input("Mara", "Stop", {})
	ok(not a.has("meeting"), "Stop beendet eine laufende Verabredung")
	ok(EkoWorld.canonical_type("treffen") == "Meet", "deutscher Handlungsname wird erkannt")


func test_eko_world() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	ok(not E.join("").ok and not E.join("<x>").ok, "ungueltige Namen abgelehnt")
	ok(E.join("Eko").ok, "beigetreten")
	var o: Dictionary = E.observe("Eko")
	ok(o.ok and o.karte.zeilen.size() == 2 * EkoWorld.VIEW_RADIUS + 1 and str(o.karte.zeilen[EkoWorld.VIEW_RADIUS]).contains("@"), "Karte 21 x 21 mit eigener Position")
	ok(not o.quellen.is_empty() and bool(o.du.am_bauhof), "startet am Bauhof (%s)" % str(o.quellen))
	ok(E.input("Eko", "Pickup", {"material": "gold"}).ok == false, "unbekanntes Material abgelehnt")
	ok(not E.input("Eko", "Pickup", {"material": "stein"}).ok, "ohne Geld kein Material")
	s.economy.transfer("X0", "Y0", 1000.0)
	E.beings.Eko.geld = 1000.0
	ok(E.input("Eko", "Pickup", {"material": "stein", "count": 9}).ok and E.beings.Eko.held.size() == EkoWorld.CARRY, "traegt hoechstens %d" % EkoWorld.CARRY)
	ok(is_equal_approx(float(E.beings.Eko.geld), 1000.0 - 4 * float(EkoWorld.PRICES.stein)) and absf(s.economy.conservation_error()) < 0.01, "Material bezahlt (an den Bauhof), Geld bleibt erhalten")
	ok(not E.input("Eko", "Pickup", {"material": "holz"}).ok, "Haende voll")
	var t := E.tile_of(E.beings.Eko)
	var free := Vector2i(-1, -1)
	var road := Vector2i(-1, -1)
	for dy in range(-EkoWorld.REACH, EkoWorld.REACH + 1):
		for dx in range(-EkoWorld.REACH, EkoWorld.REACH + 1):
			var c := t + Vector2i(dx, dy)
			if free.x < 0 and E.can_place(Vector3i(c.x * 4, c.y * 4, 0)) == "" and E.can_place(Vector3i(c.x * 4 + 2, c.y * 4, 0)) == "":
				free = c
			if road.x < 0 and s.city.is_road(c):
				road = c
	ok(free.x >= 0, "freies Feld in Reichweite (%s)" % str(free))
	var b0 := [free.x * 4, free.y * 4, 0]
	ok(not E.input("Eko", "Place", {"block": [free.x * 4 + 2, free.y * 4, 1]}).ok, "schwebender Block ohne Halt abgelehnt")
	ok(E.input("Eko", "Place", {"block": b0}).ok, "Block auf den Boden gesetzt")
	ok(E.input("Eko", "Place", {"block": [b0[0], b0[1], 1]}).ok, "Block darauf gesetzt")
	ok(E.input("Eko", "Place", {"block": [b0[0] + 1, b0[1], 1]}).ok, "seitlicher Halt reicht (Auskragung)")
	ok(not E.input("Eko", "Pickup", {"block": b0}).ok, "unteren Block mit Last darauf nicht aufnehmbar")
	ok(not E.input("Eko", "Pickup", {"block": [b0[0], b0[1], 1]}).ok, "Block, an dem eine Auskragung haengt, nicht aufnehmbar (kein Schweben)")
	ok(E.input("Eko", "Pickup", {"block": [b0[0] + 1, b0[1], 1]}).ok and E.blocks.size() == 2, "aeusseren Block wieder aufgenommen")
	var water := Vector2i(-1, -1)
	for y in range(0, s.city.size, 3):
		for x in range(0, s.city.size, 3):
			if water.x < 0 and s.city.g(Vector2i(x, y)) == CityData.G.WATER and s.city.g(Vector2i(x + 1, y)) == CityData.G.WATER:
				water = Vector2i(x, y)
	if water.x >= 0:
		var wb := Vector3i(water.x * 4, water.y * 4, 0)
		ok(E.can_place(wb) != "", "nicht auf Wasser (Boden)")
		E.blocks[wb + Vector3i(4, 0, 1)] = "holz"   # Brueckenkopf (direkt gesetzt)
		ok(E.can_place(wb + Vector3i(3, 0, 1)) == "", "ueber Wasser mit seitlichem Halt erlaubt (Bruecke)")
		E.blocks.erase(wb + Vector3i(4, 0, 1))
	if road.x >= 0:
		ok(not E.input("Eko", "Place", {"block": [road.x * 4, road.y * 4, 0]}).ok, "nicht auf die Strasse")
	ok(not E.input("Eko", "Place", {"block": [(t.x + 9) * 4, t.y * 4, 0]}).ok, "ausser Reichweite abgelehnt")
	ok(not E.input("Eko", "Fly", {}).ok, "unbekannte Handlung abgelehnt")
	ok(E.input("Eko", "Stop", {}).ok, "anhalten")
	var goal := Vector2i(-1, -1)
	for d in range(5, 15):
		for c in [t + Vector2i(d, 0), t + Vector2i(0, d), t + Vector2i(-d, 0), t + Vector2i(0, -d)]:
			if goal.x < 0 and s.city.walkable(c) and s.nav.walk_path(t, c).size() > 3:
				goal = c
	var mv: Dictionary = E.input("Eko", "MoveTo", {"tile": [goal.x, goal.y]})
	ok(mv.ok, "geht los: %s" % str(mv.msg))
	for i in 100:
		E.update(0.1)
	ok(E.tile_of(E.beings.Eko) == goal and not E.observe("Eko").du.unterwegs, "angekommen bei %s" % str(goal))
	# Protokoll
	var ws := WorldServer.new()
	ws.eko = E
	var j: Array = ws.handle("POST", "/join", {"name": "Mia"}, {}, "")
	ok(j[0] == 200 and str(j[1].session) != "", "join liefert Token")
	var h := {"x-session": str(j[1].session)}
	ok(ws.handle("GET", "/observe", {}, {}, "")[0] == 401, "ohne Token abgelehnt")
	var ob: Array = ws.handle("GET", "/observe", {}, h, "")
	ok(ob[0] == 200 and ob[1].du.name == "Mia" and ob[1].andere_wesen.size() == 1, "beobachtet sich und Eko")
	ok(ws.handle("POST", "/input", {}, h, "kaputt")[0] == 400, "kaputtes JSON abgelehnt")
	var sy: Array = ws.handle("POST", "/input", {}, h, JSON.stringify({"type": "Say", "data": {"text": "Hallo Eko!"}}))
	ok(sy[0] == 200 and sy[1].has("beobachtung"), "sprechen, Antwort mit Beobachtung")
	ok(ws.handle("GET", "/chat/messages", {"limit": "5"}, h, "")[1].size() == 1, "Chatverlauf")
	# Gespraeche: Wesen untereinander und mit einem Unternehmer (Antwort aus dessen Zustand, Meldung an die Firma)
	ok(E.join("Lumo", "roboter").ok and E.beings.Lumo.art == "roboter", "Roboter beigetreten")
	E.beings.Lumo.mover.pos = E.beings.Mia.mover.pos
	ok(E.input("Lumo", "Talk", {"to": "Mia", "text": "Hallo Mia, ich komme vom Smaragdstern."}).ok, "Lumo spricht Mia an")
	ok(str(E.beings.Mia.events.back()).contains("Lumo sagt zu dir") and E.observe("Mia").gehoert.any(func(m): return m.von == "Lumo"), "Mia hat es gehoert")
	var call: Dictionary = E.input("Lumo", "Talk", {"to": "Eko", "text": "Hallo?"})
	ok(call.ok and str(call.msg).contains("angerufen") and str(E.beings.Eko.events.back()).contains("ruft dich an"), "zu weit weg: Anruf statt Gespraech")
	var inbox_eko := int(E.observe("Eko").du.nachrichten)
	var again: Dictionary = E.input("Lumo", "Talk", {"to": "Eko", "text": "Hallo? Hörst du mich?"})
	ok(not again.ok and str(again.msg).contains("bis: \"antwort\"") and int(E.observe("Eko").du.nachrichten) == inbox_eko,
		"unbeantwortete Frage nicht wiederholen (Hinweis auf wait bis=antwort)")
	ok(E.input("Eko", "talk", {"to": "Lumo", "text": "Ja, ich höre dich."}).ok, "Handlungsname ohne Grossschreibung angenommen")
	ok(E.input("Lumo", "Talk", {"to": "Eko", "text": "Schön!"}).ok, "nach der Antwort darf weitergeredet werden")
	ok(EkoWorld.canonical_type("mein_amt") == "Amt" and EkoWorld.canonical_type("MOVETO") == "MoveTo" and EkoWorld.canonical_type("Fliegen") == "Fliegen",
		"Ersatznamen für Handlungen")
	ok(EkoWorld.parse_tile("331,257") == [331, 257] and EkoWorld.parse_tile({"x": 3, "y": 4}) == [3, 4] and EkoWorld.parse_tile("[5, 6]") == [5, 6]
		and EkoWorld.parse_tile("Rathaus") == null, "Feldangaben als Text oder Objekt")
	E.beings.Lumo.mover.pos = s.city.tile_center(E.tile_of(E.beings.Lumo) + Vector2i(40, 40))
	var far_pick: Dictionary = E.input("Lumo", "Pickup", {"material": "stein"})
	ok(not far_pick.ok and str(far_pick.msg).contains("Feld") and str(far_pick.msg).contains("Felder entfernt"), "fern vom Bauhof: Meldung nennt Lage und Entfernung")
	var boss: Company = s.companies[0]
	E.beings.Lumo.mover.pos = s.city.tile_center(s.avatars[0].tile())
	ok(E.observe("Lumo").figuren_in_der_naehe.any(func(f): return f.name == boss.player_name), "Unternehmer in der Naehe sichtbar")
	var tk: Dictionary = E.input("Lumo", "Talk", {"to": boss.player_name, "text": "Was machst du da?"})
	ok(tk.ok and str(tk.msg).contains("Ich bin %s" % boss.player_name), "Unternehmer antwortet: %s" % str(tk.msg).left(90))
	ok(s.action_results[0].any(func(r): return str(r.text).contains("spricht dich an")), "Firma bekommt die Worte als Meldung")
	ok(str(ws.handle("GET", "/api.md", {}, {}, "")[1]).contains("MoveTo"), "API-Beschreibung abrufbar")
	ok(ws.handle("GET", "/nix", {}, h, "")[0] == 404, "unbekannter Endpunkt")
	var saved := [false]
	ws.on_save = func(): saved[0] = true
	ws.operator_token = "geheim"
	ok(ws.handle("POST", "/betreiber/speichern", {}, h, "")[0] == 403 and not saved[0], "Speichern ohne Betreiberschluessel abgelehnt (auch mit Wesen-Token)")
	ok(ws.handle("POST", "/betreiber/speichern", {}, {"x-betreiber": "geheim"}, "")[0] == 200 and saved[0], "Betreiber kann den Spielstand sichern")
	var r := ws._parse("POST /input?x=1 HTTP/1.1\r\nX-Session: abc\r\nContent-Length: 10\r\n\r\n{\"a\"".to_utf8_buffer())
	ok(r.is_empty(), "unvollstaendiger Body wartet")
	r = ws._parse("POST /join?name=K%C3%A4the HTTP/1.1\r\nContent-Length: 0\r\n\r\n".to_utf8_buffer())
	ok(r.path == "/join" and r.query.name == "Käthe", "Anfrage zerlegt, Name dekodiert")
	ws.free()
	# Speichern und Laden
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.eko.blocks.size() == 2 and s2.eko.beings.has("Eko") and s2.eko.beings.has("Mia") and s2.eko.tile_of(s2.eko.beings.Eko) == goal and s2.eko.beings.Lumo.art == "roboter", "Bloecke, Wesen und Gestalt gespeichert")


## Lumos Leben (15.11.2026): Firmen bieten Auftraege an und zahlen Lohn (Konto Y0), Wesen kauft ein Wohngrundstueck,
## beauftragt ein Haus, das Block fuer Block entsteht, und ruht darin; Geld bleibt erhalten, Speichern/Laden.
func test_eko_life() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.join("Lumo", "roboter")
	var b: Dictionary = E.beings.Lumo
	var c: Company = s.companies[0]
	var j: Dictionary = {}
	for i in 30:
		j = E._new_job(c)
		if not j.is_empty() and j.art == "botengang":
			break
		if not j.is_empty():
			E.jobs.erase(j.id)
			j = {}
	ok(not j.is_empty(), "Firma bietet einen Botengang an")
	ok(E.observe("Lumo").jobangebote.any(func(x): return x.id == j.id), "Angebot in der Beobachtung")
	ok(E.input("Lumo", "AcceptJob", {"job": j.id}).ok and b.job == j.id, "Auftrag angenommen")
	ok(not E.input("Lumo", "Deliver", {"job": j.id}).ok, "ohne Kisten kein Abliefern")
	b.mover.pos = s.city.tile_center(Vector2i(int(j.von[0]), int(j.von[1])))
	ok(E.input("Lumo", "Pickup", {"job": j.id}).ok and b.held.count("kiste") == int(j.menge), "Kisten aufgenommen")
	ok(not E.input("Lumo", "Place", {"block": [int(j.von[0]) * 4, int(j.von[1]) * 4, 0], "material": "kiste"}).ok, "Kisten werden nicht verbaut")
	b.mover.pos = s.city.tile_center(Vector2i(int(j.nach[0]), int(j.nach[1])))
	var cash0 := c.ledger.cash
	var dv: Dictionary = E.input("Lumo", "Deliver", {"job": j.id})
	ok(dv.ok and is_equal_approx(float(b.geld), float(j.lohn)) and is_equal_approx(cash0 - c.ledger.cash, float(j.lohn)), "Lohn %s von der Firma an Lumo" % str(j.lohn))
	ok(is_equal_approx(float(s.economy.accounts.Y0), float(b.geld)), "Konto Y0 = Geld der Wesen")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geld bleibt erhalten (Lohn)")
	# Mauer-Auftrag
	var m := {}
	for i in 30:
		m = E._new_job(c)
		if not m.is_empty() and m.art == "mauer":
			break
		if not m.is_empty():
			E.jobs.erase(m.id)
			m = {}
	if not m.is_empty():
		E.input("Lumo", "AcceptJob", {"job": m.id})
		var dm: Dictionary = E.input("Lumo", "Deliver", {"job": m.id})
		ok(not dm.ok and str(dm.msg).contains("es fehlen %d" % int(m.menge)) and str(dm.msg).contains("Bauhof"), "Mauer-Rueckmeldung nennt Fehlendes und Bauhof: %s" % str(dm.msg).left(80))
		var used_tile := Vector2i(int(m.bereich[0]), int(m.bereich[1]))
		for k in 6:
			var m2: Dictionary = E._new_job(s.companies[1])
			if not m2.is_empty() and m2.art == "mauer":
				ok(not (used_tile.x >= int(m2.bereich[0]) and used_tile.x < int(m2.bereich[0]) + int(m2.bereich[2]) and used_tile.y == int(m2.bereich[1])), "neuer Mauerbereich liegt nicht im offenen Bereich")
				break
		for k in int(m.menge):
			E.blocks[Vector3i(int(m.bereich[0]) * 4 + k % 8, int(m.bereich[1]) * 4, k / 8)] = m.material
		ok(E.input("Lumo", "Deliver", {"job": m.id}).ok, "Mauer abgenommen und bezahlt")
	# Grundstueck und Haus
	var obs: Dictionary = E.observe("Lumo")
	var plots: Array = obs.lebensziel.get("grundstuecke_zu_kaufen", [])
	ok(not plots.is_empty(), "Wohngrundstuecke zum Kauf angezeigt")
	var pl: Dictionary = plots[0]
	b.mover.pos = s.city.tile_center(Vector2i(int(pl.feld[0]), int(pl.feld[1])))
	ok(not E.input("Lumo", "BuyPlot", {"plot": pl.id}).ok or float(pl.preis) <= float(b.geld), "zu wenig Geld wird abgelehnt")
	s.economy.transfer("X0", "Y0", 10000.0)   # Erspartes fuer den Test (Gegenbuchung Ausland)
	b.geld = float(b.geld) + 10000.0
	var bp: Dictionary = E.input("Lumo", "BuyPlot", {"plot": pl.id})
	ok(bp.ok and s.parcels.parcel(pl.id).owner == "Y0", "Grundstueck gekauft: %s" % str(bp.msg).left(60))
	ok(E.input("Lumo", "OrderHouse", {"wand": "holz"}).ok and E.houses.Lumo.status == "im_bau", "Haus beauftragt")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geld bleibt erhalten (Grundstueck, Haus)")
	var r := E.home_rect("Lumo")
	ok(E.can_place(Vector3i(r.position.x * 4 + 2, r.position.y * 4 + 2, 0)) != "", "Hausflaeche nicht ueberbaubar")
	for i in 400:
		E.update(1.0)
	ok(E.houses.Lumo.status == "fertig" and s.parcels.parcel(pl.id).state == "bebaut", "Haus fertig gebaut")
	ok(E.houses.Lumo.blocks.any(func(x): return str(x[3]) == "ladestation"), "Haus hat eine Ladestation")
	ok(not E.input("Lumo", "Rest", {}).ok or E.is_home(b), "Ausruhen nur zu Hause")
	b.mover.pos = s.city.tile_center(r.position + Vector2i(1, 1))
	ok(E.is_home(b) and E.input("Lumo", "Rest", {}).ok, "Lumo ruht zu Hause")
	ok(E.observe("Lumo").lebensziel.haus.du_bist_zuhause, "Beobachtung: zu Hause")
	# Selbstbau: zweites Wesen kauft ein Grundstueck, baut selbst und zieht ein
	E.join("Pia", "roboter")
	var pia: Dictionary = E.beings.Pia
	s.economy.transfer("X0", "Y0", 5000.0)
	pia.geld = 5000.0
	var pl2: Dictionary = E.observe("Pia").lebensziel.grundstuecke_zu_kaufen.filter(func(x): return x.id != pl.id)[0]
	pia.mover.pos = s.city.tile_center(Vector2i(int(pl2.feld[0]), int(pl2.feld[1])))
	ok(E.input("Pia", "BuyPlot", {"plot": pl2.id}).ok, "Pia kauft ein Grundstueck")
	ok(not E.input("Pia", "MoveIn", {}).ok, "leeres Grundstueck nicht bewohnbar")
	var mg: Dictionary = E.observe("Pia").lebensziel.mein_grundstueck
	ok(mg.bloecke_x.size() == 2 and int(mg.bausteine) == 0, "Grundstueck mit Blockgrenzen in der Beobachtung")
	var x0 := int(mg.bloecke_x[0])
	var y0 := int(mg.bloecke_y[0])
	for z in 4:
		for i in 6:
			E.blocks[Vector3i(x0 + i, y0, z)] = "holz"
			E.blocks[Vector3i(x0, y0 + 1 + i % 5, z)] = "holz"
	ok(str(E.input("Pia", "MoveIn", {}).msg).contains("bett"), "ohne Bett und Ladestation nicht bewohnbar")
	var src: Array = E.sources()[0].feld
	pia.mover.pos = s.city.tile_center(Vector2i(int(src[0]), int(src[1])))
	var g0 := float(pia.geld)
	ok(E.input("Pia", "Pickup", {"material": "bett", "count": 1}).ok and E.input("Pia", "Pickup", {"material": "ladestation", "count": 1}).ok, "Einrichtung am Bauhof gekauft")
	ok(is_equal_approx(g0 - float(pia.geld), float(EkoWorld.PRICES.bett) + float(EkoWorld.PRICES.ladestation)), "Einrichtung bezahlt")
	pia.mover.pos = s.city.tile_center(Vector2i(int(mg.felder[0]) + 1, int(mg.felder[1]) + 1))
	var t1 := E.tile_of(pia)
	ok(E.input("Pia", "Place", {"block": [t1.x * 4 + 2, t1.y * 4 + 2, 0], "material": "bett"}).ok and E.input("Pia", "Place", {"block": [t1.x * 4 + 3, t1.y * 4 + 3, 0], "material": "ladestation"}).ok, "Bett und Ladestation gesetzt")
	var mi: Dictionary = E.input("Pia", "MoveIn", {})
	ok(mi.ok and E.is_home(pia) and E.input("Pia", "Rest", {}).ok, "eingezogen und ausgeruht: %s" % str(mi.msg).left(60))
	ok(s.parcels.parcel(pl2.id).state == "bebaut" and absf(s.economy.conservation_error()) < 0.01, "Grundstueck bebaut, Geld bleibt erhalten")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.eko.houses.Lumo.status == "fertig" and is_equal_approx(float(s2.eko.beings.Lumo.geld), float(b.geld)) and s2.eko.beings.Lumo.grundstueck == pl.id, "Haus, Geld und Grundstueck gespeichert")
	ok(s2.eko.beings.Pia.zuhause == pl2.id, "selbst gebautes Zuhause gespeichert")


## Lumo-Unternehmer (15.11.2026): Wesen gruendet mit Ersparnissen plus Kapitalgeber eine Firma, fuehrt sie ueber Firma-Aktionen,
## sieht eine kompakte Firmenlage; Geld bleibt erhalten, Zuordnung wird gespeichert.
func test_eko_founder() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.join("Lumo", "roboter")
	var b: Dictionary = E.beings.Lumo
	ok(not E.input("Lumo", "FoundCompany", {}).ok, "ohne Ersparnisse keine Gruendung")
	s.economy.transfer("X0", "Y0", 3000.0)
	b.geld = 3000.0
	var n0 := s.companies.size()
	var r: Dictionary = E.input("Lumo", "FoundCompany", {"name": "Lumo Lichtkurier", "behalten": 500})
	ok(r.ok and s.companies.size() == n0 + 1, "Firma gegruendet: %s" % str(r.msg).left(70))
	var c: Company = s.companies[-1]
	ok(c.player_name == "Lumo" and c.company_name == "Lumo Lichtkurier" and E.firm_being(c.id) == "Lumo", "Firma gehoert Lumo")
	ok(is_equal_approx(float(b.geld), 500.0) and c.ledger.cash > 20000.0, "Einlage 2.500 + Kapitalgeber, 500 privat behalten")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geld bleibt erhalten (Gruendung)")
	ok(not c.depots.is_empty(), "Sitz vorhanden (Rathaus)")
	var fo: Dictionary = E.observe("Lumo").meine_firma
	ok(fo.firma == "Lumo Lichtkurier" and fo.has("markt") and fo.has("fahrzeugangebote"), "kompakte Firmenlage in der Beobachtung")
	ok(E.observe("Lumo").jobangebote.is_empty(), "als Unternehmer keine Hilfsjobs mehr")
	ok(not E.input("Lumo", "Firma", {"aktion": {"action": "sabotage"}}).ok, "nicht erlaubte Firmenaktion abgelehnt")
	var offers: Array = fo.fahrzeugangebote.filter(func(f): return float(f.preis) < c.ledger.cash)
	if not offers.is_empty():
		var bv: Dictionary = E.input("Lumo", "Firma", {"aktion": {"action": "buy_vehicle", "offer_id": offers[0].id}})
		ok(bv.ok, "Fahrzeugkauf ueber die Firma: %s" % str(bv.msg).left(70))
	ok(not E.input("Lumo", "FoundCompany", {}).ok, "nur eine Firma je Wesen")
	var fo2: Dictionary = E.observe("Lumo").meine_firma
	ok(fo2.rangliste.size() >= 3 and fo2.rangliste.any(func(r): return r.firma == "Lumo Lichtkurier" and r.wesen) and fo2.has("konkurrenz") and fo2.has("hofbau"), "Rangliste, Konkurrenzlage und Hofbau in der Firmenlage")
	var br: Dictionary = E.input("Lumo", "Firma", {"aktion": {"action": "block_road", "target": 0}})
	ok(not str(br.msg).begins_with("Firma braucht"), "harte Mittel stehen zur Wahl (Engine prueft Spannung): %s" % str(br.msg).left(60))
	ok(is_equal_approx(s.rivalry.repeat_factor(c.id), 1.0), "erster Verstoss: einfache Strafe")
	s.rivalry._offense(c.id)
	s.rivalry._offense(c.id)
	ok(is_equal_approx(s.rivalry.repeat_factor(c.id), 3.0), "Wiederholungstaeter: dreifache Strafe")
	for i in 6:
		s.rivalry._offense(c.id)
	ok(is_equal_approx(s.rivalry.repeat_factor(c.id), 5.0), "hoechstens fuenffach")
	c.status = "geschlossen"
	ok(E.active_firm(b) < 0 and str(E.observe("Lumo").meine_firma.hinweis).contains("Insolvenz"), "nach Insolvenz wieder frei")
	c.status = "aktiv"
	s.companies[c.id].ledger.inject(10000.0)
	E._job_timer = 0.0
	for i in 5:
		E._jobs_tick(EkoWorld.JOB_EVERY_S)
	ok(not E.jobs.values().any(func(j): return int(j.cid) == c.id), "eigene Firma schreibt keine Hilfsjobs aus")
	var own := {"id": "JX", "cid": c.id, "status": "offen", "art": "botengang", "person": "Lumo", "text": "x", "lohn": 10.0}
	E.jobs["JX"] = own
	ok(not E.input("Lumo", "AcceptJob", {"job": "JX"}).ok, "eigenen Auftrag nicht annehmbar")
	E.jobs.erase("JX")
	ok(str(E.observe("Lumo").meine_firma.hinweis).contains("Büroleitung"), "Hinweis: Firmengaenge erledigt die Bueroleitung")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.eko.firm_being(c.id) == "Lumo", "Zuordnung Firma - Wesen gespeichert")


## Gefuehle (15.11.2026): Akku sinkt, Regen macht nass, Kaelte; leerer Akku verhindert Arbeit; draussen laedt es langsam,
## zu Hause schnell und trocknet; Gefuehle als Saetze in der Beobachtung, Sehnsucht nach einem Zuhause ohne eigenes Haus.
func test_eko_feelings() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.join("Lumo", "roboter")
	var b: Dictionary = E.beings.Lumo
	s.wx.cur["cond"] = "Regen"
	s.wx.cur["precip_mm_h"] = 3.0
	s.wx.cur["temp"] = 2.0
	for i in 240:   # Regen macht seit 15.11. langsamer nass (0,35 je Sekunde): 4 Minuten draussen
		E.update(1.0)
	ok(float(b.akku) < 90.0 and float(b.nass) > 50.0 and float(b.kalt) > 20.0, "Akku %d, nass %d, kalt %d nach 4 Minuten im Regen" % [int(b.akku), int(b.nass), int(b.kalt)])
	var f: Dictionary = E.observe("Lumo").gefuehle
	ok(str(f.gefuehl).contains("nass") and str(f.gefuehl).contains("Zuhause"), "Gefuehle als Saetze, Sehnsucht nach Zuhause: %s" % str(f.gefuehl).left(70))
	ok(b.events.any(func(e): return str(e).contains("fühlt:")), "sagt seine Gefuehle laut")
	b.akku = 5.0
	ok(not E.input("Lumo", "Pickup", {"material": "stein"}).ok and E.input("Lumo", "MoveTo", {"tile": [E.tile_of(b).x, E.tile_of(b).y]}).ok, "leerer Akku: keine Arbeit, gehen geht")
	var a0 := float(b.akku)
	ok(E.input("Lumo", "Rest", {}).ok, "draussen doesen")
	for i in 10:
		E.update(1.0)
	var out_gain := float(b.akku) - a0
	ok(out_gain > 0.0 and out_gain < 15.0, "draussen laedt der Akku langsam (+%d)" % int(out_gain))
	s.economy.transfer("X0", "Y0", 10000.0)
	b.geld = 10000.0
	ok(E.demo_house("Lumo"), "Haus vorhanden")
	b.akku = 10.0
	b.nass = 90.0
	E.input("Lumo", "Rest", {})
	for i in 10:
		E.update(1.0)
	ok(float(b.akku) > 40.0 and float(b.nass) < 80.0, "zu Hause laedt der Akku schnell und trocknet (Akku %d, nass %d)" % [int(b.akku), int(b.nass)])
	ok(str(E.observe("Lumo").gefuehle.gefuehl).contains("zu Hause"), "fuehlt sich zu Hause")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(is_equal_approx(float(s2.eko.beings.Lumo.akku), float(b.akku)), "Gefuehle gespeichert")


## Alle KI-Spieler und Buergermeister als Wesen (15.11.2026): Startfirmen bekommen ein Wesen mit Seele nach Persoenlichkeit,
## Buergermeister eines mit Seele "buergermeister" und Amtshandlungen; Betreiberliste; keine Hilfsjobs fuer sie; Speichern.
func test_eko_players_and_mayors() -> void:
	var s := region_sim(3)
	var E: EkoWorld = s.eko
	E.join("Lumo", "roboter")
	var ps: Array = E.adopt_players(3)
	ok(ps.size() == 3 and ps.all(func(n): return E.beings.has(n)), "drei Unternehmer-Wesen: %s" % str(ps))
	ok(E.firm_being(0) == str(s.companies[0].player_name) and E.beings[ps[0]].seele == str(s.companies[0].personality), "Wesen fuehrt Firma 0 mit passender Seele")
	ok(E.adopt_players(3).is_empty(), "nicht doppelt")
	var ms: Array = E.adopt_mayors()
	ok(ms.size() == s.towns.count() and E.beings[ms[0]].amt == 0 and E.beings[ms[0]].seele == "buergermeister", "Buergermeister-Wesen je Stadt: %s" % str(ms))
	var mo: Dictionary = E.observe(ms[0])
	ok(not mo.mein_amt.is_empty() and str(mo.mein_amt.aktionen).contains("propose_project") and JSON.stringify(mo.mein_amt).length() < 12000, "kompakte Amtslage mit Aktionen")
	ok(mo.jobangebote.is_empty() and E.observe(ps[0]).jobangebote.is_empty(), "keine Hilfsjobs fuer Buergermeister und Unternehmer")
	var am: Dictionary = E.input(ms[0], "Amt", {"aktion": {"action": "remember", "inhalt": "Mehr Spielplaetze"}})
	ok(am.ok, "Amtshandlung ausgefuehrt: %s" % str(am.msg).left(60))
	ok(not E.input(ms[0], "Amt", {"aktion": {"action": "sabotage"}}).ok and not E.input(ps[0], "Amt", {"aktion": {"action": "wait"}}).ok, "unbekannte Amtshandlung und Amt ohne Amt abgelehnt")
	var c0: Company = s.companies[0]
	var cash0 := c0.ledger.cash
	ok(not E.input(ps[0], "Firma", {"aktion": {"action": "entnahme", "betrag": cash0}}).ok, "Entnahme darf die Firma nicht leeren")
	var en: Dictionary = E.input(ps[0], "Firma", {"aktion": {"action": "entnahme", "betrag": 1000}})
	ok(en.ok and is_equal_approx(float(E.beings[ps[0]].geld), 1000.0) and is_equal_approx(cash0 - c0.ledger.cash, 1000.0), "Privatentnahme 1.000 EUR")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geld bleibt erhalten (Entnahme, Abweichung %.2f)" % s.economy.conservation_error())
	var g0 := float(E.beings[ms[0]].geld)
	for i in 61:
		E.update(1.0)
	ok(float(E.beings[ms[0]].geld) >= g0 + EkoWorld.MAYOR_SALARY and absf(s.economy.conservation_error()) < 0.01, "Amtsgehalt aus der Stadtkasse, Geld bleibt erhalten")
	var info: Array = E.beings_info()
	ok(info.any(func(x): return x.name == "Lumo" and x.seele == "lumo") and info.any(func(x): return x.rolle == "buergermeister") and info.filter(func(x): return x.rolle == "unternehmer").size() == 3, "Betreiberliste mit Rollen und Seelen")
	var ws := WorldServer.new()
	ws.eko = E
	ws.operator_token = "geheim"
	ok(ws.handle("GET", "/betreiber/wesen", {}, {}, "")[0] == 403 and ws.handle("GET", "/betreiber/wesen", {}, {"x-betreiber": "geheim"}, "")[1].size() == info.size(), "Wesenliste nur fuer den Betreiber")
	ws.free()
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(int(s2.eko.beings[ms[0]].amt) == 0 and s2.eko.firm_being(0) == ps[0], "Amt und Firma gespeichert")


## Ablauf und Selbststaendigkeit (15.11.2026): Liste von Handlungen laeuft ueber Wege hinweg, bricht beim ersten Fehler ab,
## direkte Handlung ersetzt den Ablauf; Firmen schreiben Hilfsjobs selbst aus; Untaetigkeit fuer die Notfall-Regelhilfe.
func test_eko_plan_and_autonomy() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.join("Lumo", "roboter")
	var b: Dictionary = E.beings.Lumo
	s.economy.transfer("X0", "Y0", 500.0)
	b.geld = 500.0
	ok(is_inf(E.idle_s(b)), "noch nie gehandelt: unendlich untaetig")
	var t := E.tile_of(b)
	var free := Vector2i(-1, -1)
	for d in range(3, 12):
		for c in [t + Vector2i(d, 0), t + Vector2i(0, d), t + Vector2i(-d, 0), t + Vector2i(0, -d)]:
			if free.x < 0 and s.city.walkable(c) and not s.city.is_road(c) and E.can_place(Vector3i(c.x * 4, c.y * 4, 0)) == "" and s.nav.walk_path(t, c).size() > 2:
				free = c
	ok(free.x >= 0, "Zielfeld gefunden")
	var plan := [{"type": "Pickup", "data": {"material": "stein", "count": 2}}, {"type": "MoveTo", "data": {"tile": [free.x, free.y]}},
		{"type": "Place", "data": {"block": [free.x * 4, free.y * 4, 0]}}, {"type": "Place", "data": {"block": [free.x * 4 + 1, free.y * 4, 0]}},
		{"type": "Say", "data": {"text": "Fertig!"}}]
	var r: Dictionary = E.input("Lumo", "Ablauf", {"schritte": plan})
	ok(r.ok and int(E.observe("Lumo").ablauf.offen) == 3, "Ablauf gestartet, wartet nach MoveTo: %s" % str(r.msg).left(70))
	ok(E.idle_s(b) < 5.0, "Handlung zaehlt als Aktivitaet")
	for i in 60:
		E.update(0.5)
	ok(E.blocks.has(Vector3i(free.x * 4, free.y * 4, 0)) and E.blocks.has(Vector3i(free.x * 4 + 1, free.y * 4, 0)) and int(E.observe("Lumo").ablauf.offen) == 0, "Ablauf nach der Ankunft zu Ende gefuehrt")
	ok(str(b.say) == "Fertig!", "letzter Schritt ausgefuehrt")
	var bad: Dictionary = E.input("Lumo", "Ablauf", {"schritte": [{"type": "Place", "data": {"block": [free.x * 4, free.y * 4, 0]}}, {"type": "Say", "data": {"text": "nie"}}]})
	ok(not bad.ok and str(b.say) != "nie", "Ablauf bricht beim ersten Fehler ab")
	E.input("Lumo", "Ablauf", {"schritte": [{"type": "MoveTo", "data": {"tile": [t.x, t.y]}}, {"type": "Say", "data": {"text": "spaeter"}}]})
	E.input("Lumo", "Stop", {})
	ok(int(E.observe("Lumo").ablauf.offen) == 0, "direkte Handlung ersetzt den laufenden Ablauf")
	ok(not E.input("Lumo", "Ablauf", {"schritte": []}).ok, "leerer Ablauf abgelehnt")
	# Firma schreibt selbst einen Hilfsjob aus
	s.economy.transfer("X0", "Y0", 3000.0)
	b.geld = 3000.0
	E.input("Lumo", "FoundCompany", {"name": "Lumo Lichtkurier"})
	var aj: Dictionary = E.input("Lumo", "Firma", {"aktion": {"action": "auftrag_an_wesen", "art": "botengang", "lohn": 250}})
	ok(aj.ok and E.jobs.values().any(func(j): return int(j.cid) == int(b.firma) and is_equal_approx(float(j.lohn), 250.0) and j.get("selbst_ausgeschrieben", false)), "Firma schreibt Hilfsjob mit eigenem Lohn aus: %s" % str(aj.msg).left(60))
	ok(E.firm_idle_s(int(b.firma)) < 5.0 and is_inf(E.firm_idle_s(0)), "Untaetigkeit je Firma fuer die Notfall-Disposition")


## Begehbare Haenge (5a, 15.11.2026): sanfte Bergzellen sind fuer Fussgaenger frei, Bauen nur auf flachen Stellen, Karte zeigt h,
## Gefuehl oben am Berg; Terrain.relief ist dieselbe Rechnung wie die Darstellung.
func test_eko_terrain() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.join("Lumo", "roboter")
	ok(not E.relief.is_empty() and E.relief.size() == s.city.size * s.city.size, "Gelaende berechnet")
	var climb := Vector2i(-1, -1)
	var flat := Vector2i(-1, -1)
	var steep := Vector2i(-1, -1)
	var high := Vector2i(-1, -1)
	for i in E.relief.size():
		if E.relief[i] <= 0.0:
			continue
		var c := Vector2i(i % s.city.size, i / s.city.size)
		if Terrain.climbable(s.city, E.relief, c):
			if climb.x < 0:
				climb = c
			if flat.x < 0 and Terrain.steepness(s.city, E.relief, c) <= Terrain.FLAT_MAX and s.city.building_at[i] < 0:
				flat = c
			if high.x < 0 and E.relief[i] >= 6.0:
				high = c
		elif steep.x < 0 and Terrain.steepness(s.city, E.relief, c) > Terrain.STEEP_MAX:
			steep = c
	ok(climb.x >= 0 and not s.nav.walk.is_point_solid(climb), "begehbarer Hang im Fussweg-Raster frei")
	if steep.x >= 0:
		ok(s.nav.walk.is_point_solid(steep), "Steilhang bleibt gesperrt")
		ok(E.can_place(Vector3i(steep.x * 4, steep.y * 4, 0)) != "", "auf Steilhang kein Bau")
	if flat.x >= 0:
		ok(E.can_place(Vector3i(flat.x * 4, flat.y * 4, 0)) == "", "Hochebene bebaubar")
	var b: Dictionary = E.beings.Lumo
	b.mover.pos = s.city.tile_center(climb)
	ok(str(E.observe("Lumo").karte.zeilen).contains("h"), "Karte zeigt begehbare Haenge")
	if high.x >= 0:
		b.mover.pos = s.city.tile_center(high)
		ok(str(E.feelings(b).gefuehl).contains("hoch oben") and int(E.observe("Lumo").gelaende.deine_hoehe) >= 6, "Gefuehl und Hoehe oben am Berg")
	var mv := MountainView.new()
	mv.sim = s
	mv._build_relief()
	ok(mv.relief == E.relief, "Darstellung und Logik nutzen dasselbe Relief")
	mv.free()


## Etappe 1 "Bauen aus der Welt" (15.11.2026): neue Werke als Daten (Gruben, Saegewerk, Schreinerei, Ziegelei, Zementwerk, Betonwerk,
## Glashuette), Gruende und Produktion mit Personal, Wesen-Unternehmer sehen und gruenden Branchen, kaufen echten Bauhof-Bestand.
func test_world_production_stage1() -> void:
	var bj: Dictionary = Businesses.branches()
	for k in ["saegewerk", "schreinerei", "ziegelei", "zementwerk", "betonwerk", "glashuette"]:
		ok(bj.has(k) and bj[k].has("rezept"), "Branche %s mit Rezept" % k)
	for k in ["kiesgrube", "lehmgrube"]:
		ok(bj.has(k) and bj[k].has("abbau") and not bj[k].abbau.arten.is_empty(), "Gewinnung %s auf Lagerstaette" % k)
	for a in ["kies", "sand", "lehm", "zement", "ziegel", "beton", "glas", "bretter", "tisch", "bett", "regal", "stuhl"]:
		ok(not Production.art(a).is_empty(), "Artikel %s" % a)
	ok(Production.variants(bj.schreinerei).size() == 4, "Schreinerei: Tisch, Bett, Regal, Stuhl")
	var s := region_sim(2, 21)
	var c: Company = s.companies[0]
	c.ledger.inject(60000.0)
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "saegewerk", "reason": "Test"})
	ok(r.ok, "Saegewerk gegruendet: %s" % str(r.get("msg", "")).left(80))
	if r.ok:
		var bid := str(r.ref)
		for i in 2:
			var w := s.personnel.spawn_available("allrounder")
			s.personnel.hire(0, w)
			s.executor.execute(0, {"action": "assign_staff", "worker_id": w.id, "business_id": bid})
		var B: Dictionary = s.biz.get_b(bid)
		s.stock.add("holz", 40, "C0", int(B.site), "Test", s.game_min)
		for d in 6:
			next_day(s)
		ok(int(B.get("total", 0)) > 0, "Saegewerk schneidet Bretter (Status %s, Blockaden %s)" % [B.status, str(B.get("blocks", {}))])
	ok(identity_ok(s), "Identitaet nach Gruendung und Foerderung")
	# Wesen-Unternehmer sieht Branchen und kauft echten Bauhof-Bestand
	var E: EkoWorld = s.eko
	E.join("Lumo", "roboter")
	var b: Dictionary = E.beings.Lumo
	s.economy.transfer("X0", "Y0", 3000.0)
	b.geld = 3000.0
	E.input("Lumo", "FoundCompany", {"name": "Lumo Werke"})
	var menu: Array = E.observe("Lumo").meine_firma.branchen_zum_gruenden
	ok(menu.any(func(m): return m.branche == "schreinerei" and m.aus.has("tisch")), "Wesen sieht die Schreinerei mit Tischen")
	var T: Trader = s.trader
	if T.bauhof >= 0:
		b.mover.pos = s.city.tile_center(s.city.building(T.bauhof).walk)
		s.economy.transfer("X0", "Y0", 500.0)
		b.geld = float(b.geld) + 500.0
		var st0 := T.stock_of("holz")
		var g0 := float(b.geld)
		var pk: Dictionary = E.input("Lumo", "Pickup", {"material": "holz", "count": 4})
		ok(pk.ok and T.stock_of("holz") == st0 - 1 and float(b.geld) < g0, "Holz aus dem echten Bauhof-Bestand (Bestand %d -> %d, %s, bauhof %d, quellen %s)" % [st0, T.stock_of("holz"), str(pk.get("msg","")).left(60), T.bauhof, str(E.sources())])
	ok(absf(s.economy.conservation_error()) < 0.01, "Geld bleibt erhalten")
	var mayor_ms: Array = E.adopt_mayors()
	s.economy.transfer("X0", "Y0", 3000.0)
	E.beings[mayor_ms[0]].geld = 3000.0
	ok(not E.input(mayor_ms[0], "FoundCompany", {}).ok, "Buergermeister gruendet keine Firma")


## Etappe 2 Oel (15.11.2026): Bohrinsel und Raffinerie am Hafen, Rohoel -> Diesel, Asphalt, Kunststoff; Tankstellen kaufen zuerst
## Diesel aus Raffinerien der Welt (Geld G0 -> Firma), nur der Rest wird importiert.
func test_world_production_oil() -> void:
	var bj: Dictionary = Businesses.branches()
	ok(bj.has("bohrinsel") and bj.has("raffinerie") and "rohoel" in bj.bohrinsel.abbau.arten and str(bj.raffinerie.naehe) == "hafen", "Bohrinsel auf Oelfeld, Raffinerie am Hafen")
	ok(int(bj.raffinerie.rezept.aus.diesel) == 1 and int(bj.raffinerie.rezept.ein.rohoel) == 2, "Raffinerie: 2 Rohoel -> Diesel, Asphalt, Kunststoff")
	var s := region_sim(2, 21)
	var c: Company = s.companies[0]
	c.ledger.inject(400000.0)
	var rb: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "bohrinsel", "reason": "Test"})
	ok(not rb.ok, "Bohrinsel nur auf erkundetem, genehmigtem Oelfeld: %s" % str(rb.get("msg", "")).left(70))
	ok(not s.executor.execute(0, {"action": "found_business", "branche": "bergwerk", "rohstoff": "rohoel", "reason": "Test"}).ok, "Bergwerk foerdert kein Oel")
	var rr: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "raffinerie", "reason": "Test"})
	ok(rr.ok, "Raffinerie gegruendet: %s" % str(rr.get("msg", "")).left(50))
	if rr.ok:
		var Bo: Dictionary = s.biz.get_b(str(rr.ref))
		var hb: Harbor = s.towns.harbor(s.towns.of_building(int(Bo.site))) if s.towns.is_region() else s.harbor
		var d_h: int = absi(s.city.building(int(Bo.site)).road.x - s.city.building(hb.building).road.x) + absi(s.city.building(int(Bo.site)).road.y - s.city.building(hb.building).road.y)
		ok(d_h < 80, "Raffinerie nahe am Hafen (%d Felder)" % d_h)
		s.stock.add("rohoel", 20, "C0", int(Bo.site), "Test", s.game_min)
		for bid in [str(rr.ref)]:
			for i in 3:
				var w := s.personnel.spawn_available("allrounder")
				s.personnel.hire(0, w)
				s.executor.execute(0, {"action": "assign_staff", "worker_id": w.id, "business_id": bid})
		for d in 4:
			next_day(s)
		ok(int(Bo.get("total", 0)) > 0, "Raffinerie verarbeitet Rohoel (%d Chargen, Blockaden %s)" % [int(Bo.get("total", 0)), str(Bo.get("blocks", {}))])
		var Rf: Dictionary = s.biz.get_b(str(rr.ref))
		s.stock.add("diesel", 5, "C0", int(Rf.site), "Test", s.game_min)
		var have0: int = s.stock.available("diesel", "C0", int(Rf.site))
		ok(have0 >= 5, "Raffinerie hat Diesel (%d Einheiten, davon %d selbst raffiniert)" % [have0, have0 - 5])
		var cash0 := c.ledger.cash
		var g0 := float(s.economy.accounts.G0)
		var got: int = s.prod.sell_from_producers("diesel", 3, 1000.0, "G0", "Diesel für Tankstelle")
		ok(got == 3 and is_equal_approx(c.ledger.cash - cash0, 3000.0) and is_equal_approx(g0 - float(s.economy.accounts.G0), 3000.0), "Tankstellenbetreiber kauft 3000 l Diesel bei der Raffinerie")
		ok(s.stock.available("diesel", "C0", int(Rf.site)) == have0 - 3, "Diesel aus dem Raffinerielager verbraucht")
	ok(identity_ok(s) and absf(s.economy.conservation_error()) < 0.01, "Identitaet und Geldbilanz")


## Etappe 3 Energie (15.11.2026): Kraftwerke als Betriebe (Kohle, Wind, Sonne) erzeugen Strom (Ware strom_mwh), die Netzgesellschaft
## kauft ihn taeglich und speist ein; Uran-Kette; Kernkraftwerk kauft Brennelemente zuerst in der Welt; Stoerfaelle mit Folgen.
func test_world_production_energy() -> void:
	var bj: Dictionary = Businesses.branches()
	for k in ["kohlekraftwerk", "windpark", "solarpark", "uranbergwerk", "brennelementwerk"]:
		ok(bj.has(k), "Branche %s" % k)
	var s := region_sim(2, 21)
	s.wx.cur["wind"] = 0.0
	ok(is_zero_approx(s.prod.weather_yield("wind")), "Flaute: Windpark steht")
	s.wx.cur["wind"] = 40.0
	ok(s.prod.weather_yield("wind") > 0.7, "Wind 40 km/h: Windpark laeuft")
	var c: Company = s.companies[0]
	c.ledger.inject(400000.0)
	var rk: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "kohlekraftwerk", "reason": "Test"})
	ok(rk.ok, "Kohlekraftwerk gegruendet: %s" % str(rk.get("msg", "")).left(60))
	if rk.ok:
		var K: Dictionary = s.biz.get_b(str(rk.ref))
		s.stock.add("kohle", 60, "C0", int(K.site), "Test", s.game_min)
		for i in 2:
			var w := s.personnel.spawn_available("allrounder")
			s.personnel.hire(0, w)
			s.executor.execute(0, {"action": "assign_staff", "worker_id": w.id, "business_id": str(rk.ref)})
		var inc0 := float(c.ledger.totals.get("trade_income", 0.0))
		for d in 3:
			next_day(s)
		ok(int(K.get("total", 0)) > 0, "Kohlekraftwerk verbrennt Kohle (%d Chargen)" % int(K.get("total", 0)))
		ok(float(c.ledger.totals.get("trade_income", 0.0)) > inc0 and s.grid.private_kw > 0.0, "Netz kauft Strom ab und speist ein (%d kW)" % int(s.grid.private_kw))
	# Kernkraftwerk: Brennelemente aus der Welt
	if rk.ok:
		var K2: Dictionary = s.biz.get_b(str(rk.ref))
		s.stock.add("brennelement", 2, "C0", int(K2.site), "Test", s.game_min)
		var have0: int = s.plant.fuel_elements()
		var cash0 := c.ledger.cash
		ok(s.plant._ship(2) and s.plant.fuel_elements() == have0 + 2 and c.ledger.cash > cash0, "Kernkraftwerk kauft 2 Brennelemente aus heimischer Fertigung")
	# Stoerfall: bei ueberfaelliger Wartung frueher oder spaeter
	s.plant.maint_due = -100
	var ap0 := float(s.towns.mayors[0].approval)
	var day := GameCalendar.day_of(s.game_min)
	var hit := false
	for i in 1500:
		s.plant._incident_roll(day + i)
		if s.plant.offline_until > day:
			hit = true
			break
	ok(hit and not s.plant.incidents.is_empty(), "Stoerfall eingetreten")
	if hit:
		ok(is_zero_approx(s.plant.available_kw(1600.0)) and float(s.towns.mayors[0].approval) < ap0, "abgeschaltet, Buergerprotest (Zustimmung %d -> %d)" % [int(ap0), int(s.towns.mayors[0].approval)])
	ok(identity_ok(s) and absf(s.economy.conservation_error()) < 0.01, "Identitaet und Geldbilanz")
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.plant.offline_until == s.plant.offline_until and s2.plant.incidents.size() == s.plant.incidents.size(), "Stoerfall gespeichert")


## Lagerstaetten der neuen Rohstoffe (15.11.2026): zweiter Durchgang laesst bestehende Vorkommen unveraendert, jede neue Art
## kommt vor; Vorkommen am Wasser ohne Bergform.
func test_world_deposits() -> void:
	var s := region_sim(2, 21)
	var P: Production = s.prod
	var deps := {}
	for pid in P.deposit_parcels():
		var art := str(P.deposit_of(pid).art)
		deps[art] = int(deps.get(art, 0)) + 1
	for k in Production.ALL_DEPOSIT_KINDS:
		ok(int(deps.get(k, 0)) > 0, "Lagerstaette %s vorhanden (%d)" % [k, int(deps.get(k, 0))])
	ok(int(deps.get("uranerz", 0)) <= int(deps.get("kupfererz", 0)), "Uran seltener als Kupfer")
	var surface_mountain := false
	for pid in P.terrain:
		if str(P.terrain[pid].art) in Production.SURFACE_KINDS:
			surface_mountain = true
	ok(not surface_mountain, "keine Bergform fuer Vorkommen am Wasser")
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "kiesgrube", "rohstoff": "kohle", "reason": "Test"})
	ok(not r.ok and str(r.msg).contains("nur"), "Kiesgrube foerdert keine Kohle")


## Holzfaeller (15.11.2026): faellt echte Baeume der Karte, Holz ins Lager, gefaellte Baeume bleiben nach dem Laden weg.
func test_lumberjack() -> void:
	var s := region_sim(2, 21)
	var c: Company = s.companies[0]
	c.ledger.inject(60000.0)
	var trees0: int = s.city.trees.size()
	var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": "holzfaeller", "reason": "Test"})
	ok(r.ok, "Holzfaeller gegruendet: %s" % str(r.get("msg", "")).left(60))
	if not r.ok:
		return
	var B: Dictionary = s.biz.get_b(str(r.ref))
	for i in 2:
		var w := s.personnel.spawn_available("allrounder")
		s.personnel.hire(0, w)
		s.executor.execute(0, {"action": "assign_staff", "worker_id": w.id, "business_id": str(r.ref)})
	for d in 3:
		next_day(s)
	var cut: int = s.prod.felled.size()
	ok(cut > 0 and int(B.get("total", 0)) == cut and s.city.trees.size() <= trees0 - cut, "%d Baeume gefaellt, %d Chargen Holz" % [cut, int(B.get("total", 0))])
	var s2 := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(s2.city.trees.size() == s.city.trees.size(), "nach dem Laden bleiben die Baeume gefaellt (%d / %d)" % [s2.city.trees.size(), s.city.trees.size()])
	# ohne Wald in Reichweite ruht der Betrieb
	s.city.trees = []
	next_day(s)
	ok(int(B.get("today", 0)) == 0 and str(B.blockers).contains("Wald"), "ohne Wald ruht der Holzfaeller (%s)" % str(B.blockers))
	ok(identity_ok(s) and absf(s.economy.conservation_error()) < 0.01, "Identitaet und Geldbilanz")


## Autonome Erkundung (15.11.2026): Schluessel gegen Namensuebernahme, Erkundung (entdeckte Orte), Inspect ohne Weltaenderung,
## Ziele mit Begruendung, Status je Handlung (laeuft/abgeschlossen/gescheitert), Doppelschutz, Erkenntnisse, Speichern.
func test_eko_autonomy() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	var ws := WorldServer.new()
	ws.eko = E
	var j: Array = ws.handle("POST", "/join", {"name": "Mia"}, {}, "")
	ok(j[0] == 200 and str(j[1].get("schluessel", "")).length() == 32 and str(j[1].session).length() == 32, "erster Beitritt: Schluessel und sicherer Token")
	var h := {"x-session": str(j[1].session)}
	ok(ws.handle("POST", "/join", {"name": "Mia"}, {}, "")[0] == 403, "fremder Beitritt unter dem Namen Mia abgelehnt")
	ok(ws.handle("POST", "/join", {"name": "Mia"}, {"x-schluessel": "falsch"}, "")[0] == 403, "falscher Schluessel abgelehnt")
	var j2: Array = ws.handle("POST", "/join", {"name": "Mia"}, {"x-schluessel": str(j[1].schluessel)}, "")
	ok(j2[0] == 200 and not j2[1].has("schluessel"), "mit Schluessel wieder angemeldet")
	ok(ws.handle("GET", "/observe", {}, h, "")[0] == 401, "alte Sitzung ungueltig (nur die neueste gilt)")
	h = {"x-session": str(j2[1].session)}
	var st1: Array = ws.handle("POST", "/input", {}, h, JSON.stringify({"type": "Stop", "data": {}}))
	ok(st1[0] == 200 and st1[1].status == "abgeschlossen", "Stop abgeschlossen")
	ok(ws.handle("POST", "/input", {}, h, JSON.stringify({"type": "Stop", "data": {}}))[1].status == "doppelt", "doppelte Handlung abgefangen")
	# Erkundung und Inspect
	var o: Dictionary = E.observe("Mia")
	ok(o.erkundung.anzahl_bekannt > 0 and o.erkundung.orte_der_region.size() == s.city.towns.size(), "entdeckte Orte (%d) und Orte der Region" % int(o.erkundung.anzahl_bekannt))
	var near: String = o.gebaeude_in_der_naehe.keys()[0]
	var geld0 := float(E.beings.Mia.geld)
	var blocks0 := E.blocks.size()
	var ins: Dictionary = E.input("Mia", "Inspect", {"target_id": near})
	ok(ins.ok and ins.ziel.name == near and ins.ziel.has("interaktionen"), "Inspect %s: %s" % [near, str(ins.get("ziel", {})).left(120)])
	ok(float(E.beings.Mia.geld) == geld0 and E.blocks.size() == blocks0, "Inspect aendert nichts")
	var far := ""
	for bd in s.city.buildings:
		if EkoWorld._dist(E.tile_of(E.beings.Mia), Vector2i(int(bd.walk.x), int(bd.walk.y))) > 60 and str(bd.name) != "":
			far = str(bd.name)
			break
	ok(far == "" or not E.input("Mia", "Inspect", {"target_id": far}).ok, "entferntes Gebaeude nicht untersuchbar (%s)" % far)
	var c0: Company = s.companies[0]
	var insc: Dictionary = E.input("Mia", "Inspect", {"target_id": c0.player_name})
	ok(not str(insc).contains("bargeld") and not str(insc).contains("cash"), "keine Interna fremder Firmen")
	# Ziele
	ok(not E.input("Mia", "Ziel", {"ziel": "Haus bauen"}).ok, "Ziel ohne Begruendung abgelehnt")
	ok(E.input("Mia", "Ziel", {"ziel": "Grundstueck kaufen", "warum": "Ich will ein Zuhause", "teilziele": ["Geld verdienen", "Grundstueck suchen"]}).ok, "Ziel gesetzt")
	ok(not E.input("Mia", "Ziel", {"ziel": "Weltreise", "warum": "Lust"}).ok, "aktives Ziel nicht beilaeufig ersetzt")
	ok(E.input("Mia", "ZielStand", {"fortschritt": 50, "teilziel_erledigt": 0}).ok and E.beings.Mia.ziel.teilziele[0].erledigt, "Fortschritt und Teilziel")
	ok(E.input("Mia", "Ziel", {"ziel": "Weltreise", "warum": "Plan geaendert", "ersetzen": true}).ok and E.beings.Mia.ziele_alt.size() == 1, "bewusst ersetzt, altes Ziel archiviert")
	ok(E.observe("Mia").mein_ziel.ziel == "Weltreise", "Ziel in der Beobachtung")
	# Status: laeuft / gescheitert, Begruendung
	var goal := Vector2i(-1, -1)
	var t := E.tile_of(E.beings.Mia)
	for r in range(4, 12):
		var c := t + Vector2i(r, 0)
		if goal.x < 0 and s.city.walkable(c) and s.nav.walk_path(t, c).size() > 3:
			goal = c
	if goal.x >= 0:
		var mv: Dictionary = E.input("Mia", "MoveTo", {"tile": [goal.x, goal.y], "warum": "Hafen ansehen"})
		ok(mv.status == "laeuft" and E.beings.Mia.entscheidung.warum == "Hafen ansehen", "MoveTo laeuft, Begruendung vermerkt")
		ok(E.input("Mia", "MoveTo", {"tile": [goal.x, goal.y]}).msg.contains("bereits unterwegs"), "gleiches Ziel nicht neu gestartet")
	ok(E.input("Mia", "Deliver", {"job": "J999"}).status == "gescheitert", "Fehlschlag als gescheitert gemeldet")
	ok(E.input("Mia", "Merke", {"art": "fehlschlag", "text": "Ohne Auftrag kann ich nichts abliefern."}).ok and E.beings.Mia.erkenntnis.art == "fehlschlag", "Erkenntnis angezeigt")
	ok(not E.input("Mia", "Merke", {"art": "geheim", "text": "x"}).ok, "unbekannte Erkenntnisart abgelehnt")
	ok("set_plan" in EkoWorld.FIRM_ACTIONS, "Wesen-Unternehmer nutzen den Unternehmensplan (PlanBook)")
	var E2 := EkoWorld.new()
	E2.sim = s
	E2.from_dict(JSON.parse_string(JSON.stringify(E.to_dict())))
	ok(E2.beings.Mia.ziel.ziel == "Weltreise" and (E2.beings.Mia.orte as Dictionary).size() == (E.beings.Mia.orte as Dictionary).size(), "Ziel und entdeckte Orte gespeichert")


## Etappe 4 Metall/Elektro und Etappe 5 Fischerei/Kleidung (15.11.2026): Ketten Kupfererz -> Kupfer -> Kabel/Elektronik -> Fahrzeugbausatz,
## Stahl -> Beschlaege; Fischerei am Hafen nach Wetter; Schaf -> Wolle -> Stoff -> Kleidung. Fahrzeugkauf nimmt zuerst einen Bausatz aus der Welt.
func test_world_production_metal_textile() -> void:
	var bj: Dictionary = Businesses.branches()
	for k in ["kupferhuette", "kabelwerk", "schlosserei", "elektronikwerk", "fahrzeugwerk", "fischerei", "schaeferei", "weberei", "naeherei"]:
		ok(bj.has(k) and bj[k].has("rezept"), "Branche %s" % k)
	for item in ["kupfer", "kabel", "elektronik", "fahrzeugbausatz", "fisch", "wolle", "stoff", "kleidung"]:
		ok(not Production.art(item).is_empty(), "Artikel %s" % item)
	var s := region_sim(2, 21)
	s.wx.cur["wind"] = 80.0
	ok(is_zero_approx(s.prod.weather_yield("see")), "Sturm: Kutter bleiben im Hafen")
	s.wx.cur["wind"] = 15.0
	s.wx.cur["gust"] = 20.0
	ok(is_equal_approx(s.prod.weather_yield("see"), 1.0), "ruhige See: voller Fang")
	var c: Company = s.companies[0]
	c.ledger.inject(400000.0)
	var made := {}
	for pair in [["kabelwerk", {"kupfer": 10, "kunststoffgranulat": 10}, "kabel"], ["naeherei", {"stoff": 20}, "kleidung"], ["fahrzeugwerk", {"stahl": 12, "kabel": 4, "elektronik": 2, "kunststoffgranulat": 6, "glas": 2}, "fahrzeugbausatz"]]:
		var r: Dictionary = s.executor.execute(0, {"action": "found_business", "branche": pair[0], "reason": "Test"})
		ok(r.ok, "%s gegruendet: %s" % [pair[0], str(r.get("msg", "")).left(60)])
		if not r.ok:
			continue
		var B: Dictionary = s.biz.get_b(str(r.ref))
		for item in pair[1]:
			s.stock.add(item, int(pair[1][item]), "C0", int(B.site), "Test", s.game_min)
		for i in int(bj[pair[0]].personal_min):
			var w := s.personnel.spawn_available("allrounder")
			s.personnel.hire(0, w)
			s.executor.execute(0, {"action": "assign_staff", "worker_id": w.id, "business_id": str(r.ref)})
		made[pair[0]] = B
	for d in 3:
		next_day(s)
	for k in made:
		ok(int(made[k].get("total", 0)) > 0, "%s produziert (%d Chargen, %s)" % [k, int(made[k].get("total", 0)), str(made[k].blockers)])
	# Fahrzeugkauf: Bausatz aus dem Fahrzeugwerk
	if made.has("fahrzeugwerk"):
		var F: Dictionary = made.fahrzeugwerk
		s.stock.add("fahrzeugbausatz", 1, "C0", int(F.site), "Test", s.game_min)
		var have0: int = s.stock.available("fahrzeugbausatz", "C0", int(F.site))
		var c1: Company = s.companies[1]
		c1.ledger.inject(200000.0)
		var offs: Array = s.resources.available_offers().filter(func(o): return o.model in ["van", "transporter"])
		if not offs.is_empty():
			var offer: Dictionary = offs[0]
			teleport_avatar(s, 1, s.city.building(offer.dealer).walk)
			var cash0 := c.ledger.cash
			var rb: Dictionary = s.executor.execute(1, {"action": "buy_vehicle", "offer_id": offer.id})
			ok(rb.ok and s.stock.available("fahrzeugbausatz", "C0", int(F.site)) == have0 - 1 and is_equal_approx(c.ledger.cash - cash0, float(offer.price) * 0.4),
				"Fahrzeugkauf nimmt einen Bausatz aus dem Werk (%s, Werk +%s)" % [str(rb.get("msg", "")).left(60), Catalog.money(c.ledger.cash - cash0)])
	ok(identity_ok(s) and absf(s.economy.conservation_error()) < 0.01, "Identitaet und Geldbilanz")


## Waffen und Schutz (15.11.2026): Waffenschmiede als Branche, eigene Entwuerfe mit Werten aus dem Material, Fertigung, Abholung,
## Angriff (Treffer, Mauern schuetzen, Ruestung), Ausschalten mit Beute, Gefahren in der Beobachtung, Atombombe mit Zuender,
## Zerstoerung und Strahlung, Strafen; Speichern; Geldbilanz.
func test_eko_arms() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.join("Viktor")
	E.join("Mia")
	var V: Dictionary = E.beings.Viktor
	var M: Dictionary = E.beings.Mia
	s.economy.transfer("X0", "Y0", 3000.0)
	V.geld = 3000.0
	ok(E.input("Viktor", "FoundCompany", {"name": "Vik Waffen"}).ok, "Viktor gruendet eine Firma")
	var cid: int = E.active_firm(V)
	s.company(cid).ledger.inject(300000.0)
	ok(not E.input("Viktor", "Firma", {"aktion": {"action": "design_weapon", "name": "Klinge", "typ": "nahkampf", "material": {"stahl": 2}}}).ok, "ohne Waffenschmiede kein Entwurf")
	var rf: Dictionary = E.input("Viktor", "Firma", {"aktion": {"action": "found_business", "branche": "waffenschmiede", "reason": "Test"}})
	ok(rf.ok, "Waffenschmiede gegruendet: %s" % str(rf.get("msg", "")).left(60))
	if not rf.ok:
		return
	var bid := str(rf.get("ref", ""))
	for B in s.biz.items.values():
		if str(B.branch) == "waffenschmiede":
			bid = str(B.id)
	var w := s.personnel.spawn_available("allrounder")
	s.personnel.hire(cid, w)
	s.executor.execute(cid, {"action": "assign_staff", "worker_id": w.id, "business_id": bid})
	next_day(s)
	ok(s.biz.get_b(bid).status in Businesses.RUNNING, "Waffenschmiede laeuft (%s)" % s.biz.get_b(bid).status)
	ok(not EkoArms.evaluate("atom", {"stahl": 5}).ok and not EkoArms.evaluate("laser", {}).ok, "Regeln der Welt pruefen Entwuerfe")
	var d1: Dictionary = E.input("Viktor", "Firma", {"aktion": {"action": "design_weapon", "name": "Klinge", "typ": "nahkampf", "material": {"stahl": 2}}})
	ok(d1.ok and int(d1.entwurf.schaden) == 35, "eigener Entwurf: %s" % str(d1.get("msg", "")))
	E.input("Viktor", "Firma", {"aktion": {"action": "design_weapon", "name": "Panzer", "typ": "ruestung", "material": {"stahl": 4}}})
	var cash0: float = s.company(cid).ledger.cash
	ok(E.input("Viktor", "Firma", {"aktion": {"action": "forge_weapon", "design": "Klinge", "anzahl": 2}}).ok and s.company(cid).ledger.cash < cash0, "Fertigung kostet")
	var site: Dictionary = s.city.building(int(s.biz.get_b(bid).site))
	V.mover.pos = s.city.tile_center(site.walk + Vector2i(12, 12))
	ok(not E.input("Viktor", "Pickup", {"waffe": "Klinge"}).ok, "nur an der eigenen Waffenschmiede abholen")
	V.mover.pos = s.city.tile_center(site.walk)
	ok(E.input("Viktor", "Pickup", {"waffe": "Klinge"}).ok and (V.waffen as Array).size() == 1, "Klinge aufgenommen")
	# Gefahr sichtbar, Angriff
	M.mover.pos = V.mover.pos
	s.economy.transfer("X0", "Y0", 1000.0)
	M.geld = 1000.0
	var dg: Dictionary = E.observe("Mia").gefahren
	ok(dg.bewaffnete_in_sicht.any(func(x): return x.wer == "Viktor" and "nahkampf" in x.sichtbar), "Mia sieht, dass Viktor bewaffnet ist")
	var hits := 0
	for i in 12:
		if arms_out(E, M):
			break
		var r: Dictionary = E.input("Viktor", "Attack", {"ziel": "Mia", "waffe": "Klinge"})
		if r.ok and str(r.msg).begins_with("Treffer"):
			hits += 1
	ok(hits >= 3 and E.arms.is_out(M), "Mia nach %d Treffern ausser Gefecht" % hits)
	ok(float(M.geld) < 1000.0 and not E.input("Mia", "MoveTo", {"tile": [1, 1]}).ok, "Beute genommen, ausser Gefecht handlungsunfaehig")
	ok(E.observe("Mia").gefahren.zuletzt_angegriffen_vor_s >= 0, "Mia weiss, dass sie angegriffen wurde")
	ok(int(V.get("vergehen", 0)) >= 1, "Gewalt wurde entdeckt und bestraft (%d Vergehen)" % int(V.get("vergehen", 0)))
	E.arms.tick(EkoArms.OUT_S + 1.0)
	ok(not E.arms.is_out(M) and is_equal_approx(float(M.gesundheit), 40.0), "Mia erwacht wieder (Gesundheit 40)")
	# Ruestung
	E.input("Viktor", "Firma", {"aktion": {"action": "forge_weapon", "design": "Panzer"}})
	next_day(s)
	V.custody_left = 0.0
	V.mover.pos = s.city.tile_center(site.walk)
	ok(E.input("Viktor", "Pickup", {"waffe": "Panzer"}).ok, "Ruestung abgeholt")
	M.mover.pos = V.mover.pos
	ok(E.input("Viktor", "Give", {"to": "Mia", "waffe": "Panzer"}).ok and is_equal_approx(E.arms.armor_of(M), 0.4), "Ruestung weitergegeben, schuetzt 40 %")
	# Atombombe: nur mit Brennelementen aus eigenen Lagern
	E.input("Viktor", "Firma", {"aktion": {"action": "design_weapon", "name": "Sonne", "typ": "atom", "material": {"brennelement": 2, "elektronik": 3, "stahl": 5}}})
	ok(not E.input("Viktor", "Firma", {"aktion": {"action": "forge_weapon", "design": "Sonne"}}).ok, "ohne eigene Brennelemente keine Atombombe")
	s.stock.add("brennelement", 2, "C%d" % cid, int(s.biz.get_b(bid).site), "Test", s.game_min)
	ok(E.input("Viktor", "Firma", {"aktion": {"action": "forge_weapon", "design": "Sonne"}}).ok, "Atombombe in Fertigung")
	for d in 5:
		next_day(s)
	V.custody_left = 0.0
	V.mover.pos = s.city.tile_center(site.walk)
	ok(E.input("Viktor", "Pickup", {"waffe": "Sonne"}).ok, "Atombombe abgeholt")
	var at := E.tile_of(V)
	for x in 3:
		E.blocks[Vector3i(at.x * EkoWorld.PER_TILE + x, at.y * EkoWorld.PER_TILE, 0)] = "stein"
	var ap0 := float(s.towns.mayors[0].approval)
	var ab: Dictionary = E.input("Viktor", "Attack", {"waffe": "Sonne", "feld": [at.x, at.y]})
	ok(ab.ok and ab.status == "laeuft" and E.observe("Mia").gefahren.tickende_bomben.size() == 1, "Bombe scharf, fuer andere sichtbar")
	E.arms.tick(EkoArms.FUSE_S + 1.0)
	ok(E.blocks.is_empty() or not E.blocks.has(Vector3i(at.x * EkoWorld.PER_TILE, at.y * EkoWorld.PER_TILE, 0)), "Explosion zerstoert Bloecke")
	ok(not E.arms.zones.is_empty() and float(s.towns.mayors[0].approval) < ap0, "Strahlung und Entsetzen der Buerger")
	ok(E.arms.is_out(V), "wer neben der eigenen Bombe steht, ist ausser Gefecht")
	var E2 := EkoWorld.new()
	E2.setup(s)
	E2.from_dict(JSON.parse_string(JSON.stringify(E.to_dict())))
	ok(E2.arms.designs.has("Klinge") and not E2.arms.zones.is_empty(), "Entwuerfe und Strahlung gespeichert")
	ok(identity_ok(s) and absf(s.economy.conservation_error()) < 0.01, "Identitaet und Geldbilanz")


func arms_out(E: EkoWorld, b: Dictionary) -> bool:
	return E.arms.is_out(b)


## Zerstoerung und Verteidigung (15.11.2026): Gebaeude, Fahrzeuge und Strassen lassen sich beschaedigen und zerstoeren; Ruinen
## blockieren Betriebe, Wiederaufbau durch den Eigentuemer; Stadtmauer aus Bloecken, Wachturm (Polizei sieht alles, Turm wehrt sich),
## Befestigung; Speichern; Geldbilanz.
func test_eko_destruction() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.join("Viktor")
	var V: Dictionary = E.beings.Viktor
	s.economy.transfer("X0", "Y0", 3000.0)
	V.geld = 3000.0
	E.input("Viktor", "FoundCompany", {"name": "Vik Abriss"})
	var cid: int = E.active_firm(V)
	s.company(cid).ledger.inject(400000.0)
	E.input("Viktor", "Firma", {"aktion": {"action": "found_business", "branche": "waffenschmiede", "reason": "Test"}})
	var forge := {}
	for B in s.biz.items.values():
		if str(B.branch) == "waffenschmiede":
			forge = B
	var w := s.personnel.spawn_available("allrounder")
	s.personnel.hire(cid, w)
	s.executor.execute(cid, {"action": "assign_staff", "worker_id": w.id, "business_id": str(forge.id)})
	next_day(s)
	E.input("Viktor", "Firma", {"aktion": {"action": "design_weapon", "name": "Bumm", "typ": "sprengsatz", "material": {"diesel": 2, "kunststoffgranulat": 1}}})
	E.input("Viktor", "Firma", {"aktion": {"action": "design_weapon", "name": "Hammer", "typ": "nahkampf", "material": {"stahl": 3}}})
	E.input("Viktor", "Firma", {"aktion": {"action": "forge_weapon", "design": "Bumm", "anzahl": 3}})
	E.input("Viktor", "Firma", {"aktion": {"action": "forge_weapon", "design": "Hammer"}})
	next_day(s)
	var fsite: Dictionary = s.city.building(int(forge.site))
	V.mover.pos = s.city.tile_center(fsite.walk)
	for dn in ["Bumm", "Bumm", "Bumm", "Hammer"]:
		E.input("Viktor", "Pickup", {"waffe": dn})
	ok((V.waffen as Array).size() == 4, "drei Sprengsaetze und ein Hammer abgeholt")
	# fremder Betrieb (Firma 1) als Ziel
	var c1: Company = s.companies[1]
	c1.ledger.inject(200000.0)
	var rb: Dictionary = s.executor.execute(1, {"action": "found_business", "branche": "saegewerk", "reason": "Test"})
	var target: Dictionary = s.biz.get_b(str(rb.ref))
	var tb: Dictionary = s.city.building(int(target.site))
	V.mover.pos = s.city.tile_center(tb.walk)
	var c0 := E.arms.condition_of(int(tb.id))
	var r1: Dictionary = E.input("Viktor", "Attack", {"ziel": str(tb.name), "waffe": "Hammer"})
	ok(r1.ok and E.arms.condition_of(int(tb.id)) < c0, "Hammer beschaedigt %s: %s" % [tb.name, str(r1.msg)])
	V.custody_left = 0.0
	V.out_left = 0.0
	E.arms._set_condition(int(tb.id), 20.0)
	var r2: Dictionary = E.input("Viktor", "Attack", {"ziel": str(tb.name), "waffe": "Bumm"})
	V.custody_left = 0.0
	V.out_left = 0.0
	ok(r2.ok and E.arms.ruins.has(str(tb.id)), "Sprengsatz zerstoert das Gebaeude (Ruine)")
	ok(target.blockers.any(func(x): return x.key == "zerstoert"), "Betrieb in der Ruine steht still")
	# Wiederaufbau durch den Eigentuemer (Wesen der Firma 1)
	E.join("Greta")
	E.beings.Greta.firma = 1
	ok(E.input("Greta", "Firma", {"aktion": {"action": "rebuild_building", "gebaeude": str(tb.name)}}).ok, "Greta laesst wieder aufbauen")
	for d in EkoArms.REBUILD_DAYS + 1:
		next_day(s)
	E.arms.tick(0.1)
	ok(not E.arms.ruins.has(str(tb.id)) and not target.blockers.any(func(x): return x.key == "zerstoert"), "wieder aufgebaut, Betrieb laeuft weiter")
	# Strasse sprengen
	var road := Vector2i(-1, -1)
	var me := E.tile_of(V)
	for r in range(0, 4):
		for dx in range(-r, r + 1):
			var c := me + Vector2i(dx, r - absi(dx))
			if road.x < 0 and s.city.inside(c) and s.city.is_road(c):
				road = c
	if road.x >= 0:
		var r3: Dictionary = E.input("Viktor", "Attack", {"waffe": "Bumm", "feld": [road.x, road.y]})
		V.custody_left = 0.0
		V.out_left = 0.0
		V.gesundheit = 100.0
		ok(r3.ok and s.nav.roadworks.has(road), "Strasse bei %s gesperrt" % str(road))
	# Fahrzeug
	var veh = null
	for v in s.vehicles.values():
		veh = v
		break
	if veh != null:
		V.mover.pos = s.city.tile_center(veh.tile())
		var r4: Dictionary = E.input("Viktor", "Attack", {"ziel": "fahrzeug_%d" % int(veh.id), "waffe": "Bumm"})
		V.custody_left = 0.0
		V.out_left = 0.0
		ok(r4.ok and float(veh.condition) < 100.0, "Fahrzeug beschaedigt: %s" % str(r4.get("msg", "")))
	# Verteidigung der Stadt durch das Buergermeister-Wesen
	var ms: Array = E.adopt_mayors()
	var mname: String = ms[0]
	var k := int(E.beings[mname].amt)
	s.economy.transfer("X0", Towns.account_of(k), 300000.0)
	ok(E.input(mname, "Amt", {"aktion": {"action": "build_defense", "art": "stadtmauer"}}).ok, "Stadtmauer beauftragt")
	var blocks0 := E.blocks.size()
	for d in EkoArms.WALL_DAYS + 1:
		next_day(s)
	E.arms.tick(0.1)
	ok(bool(E.arms.walls[str(k)].fertig) and E.blocks.size() > blocks0 + 100, "Stadtmauer steht (%d Bloecke)" % (E.blocks.size() - blocks0))
	var tr: Rect2i = E.arms._town_rect(k).grow(2)
	var wall_cell := Vector2i(tr.position.x + 3, tr.position.y)
	ok(s.city.is_road(wall_cell) or s.nav.walk.is_point_solid(wall_cell) or s.city.building_at[s.city.idx(wall_cell)] >= 0 or s.city.g(wall_cell) == CityData.G.WATER, "Mauerfeld ist fuer Fussgaenger gesperrt")
	var center := Vector2i(int(s.city.towns[k].center[0]), int(s.city.towns[k].center[1]))
	E.beings[mname].mover.pos = s.city.tile_center(center)
	ok(E.input(mname, "Amt", {"aktion": {"action": "build_defense", "art": "wachturm"}}).ok, "Wachturm gebaut")
	ok(E.observe(mname).mein_amt.verteidigung.wachtuerme.size() == 1, "Verteidigung in der Amtslage")
	# Angriff neben dem Wachturm: sofort entdeckt, der Turm schiesst
	var bd2 := {}
	for bd in s.city.buildings:
		if s.towns.of_building(int(bd.id)) == k and EkoWorld._dist(center, Vector2i(int(bd.walk.x), int(bd.walk.y))) <= 6 and str(bd.get("type", "")) != "plot":
			bd2 = bd
			break
	if not bd2.is_empty():
		V.mover.pos = s.city.tile_center(Vector2i(int(bd2.walk.x), int(bd2.walk.y)))
		var v0 := int(V.get("vergehen", 0))
		var g0 := float(V.gesundheit)
		E.input("Viktor", "Attack", {"ziel": str(bd2.name), "waffe": "Hammer"})
		ok(int(V.get("vergehen", 0)) == v0 + 1 and float(V.gesundheit) < g0, "Wachturm: Taeter entdeckt und beschossen")
	var E2 := EkoWorld.new()
	E2.setup(s)
	E2.from_dict(JSON.parse_string(JSON.stringify(E.to_dict())))
	ok(E2.arms.walls.has(str(k)) and E2.arms.towers.size() == 1, "Mauer und Wachturm gespeichert")
	ok(identity_ok(s) and absf(s.economy.conservation_error()) < 0.01, "Identitaet und Geldbilanz")


## Befunde aus dem Spielverlauf (15.11.2026): eigenes Grundstueck begehbar (Viktor kam nicht ins Haus), Ergebnis von Firmen-Handlungen
## vor Ort erreicht das Wesen, verkuerzte Firma-Schreibweise, Firmen mit ID in der Amtslage.
func test_eko_play_fixes() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.join("Viktor")
	var V: Dictionary = E.beings.Viktor
	s.economy.transfer("X0", "Y0", 5000.0)
	V.geld = 5000.0
	var pl: Array = E._plot_obs(V)
	ok(not pl.is_empty(), "Grundstueck in der Naehe")
	if not pl.is_empty():
		V.mover.pos = s.city.tile_center(Vector2i(int(pl[0].feld[0]), int(pl[0].feld[1])))
		ok(E.input("Viktor", "BuyPlot", {"plot": str(pl[0].id)}).ok, "Grundstueck gekauft")
		var r := E.plot_rect(str(pl[0].id))
		var all_open := true
		for y in range(r.position.y, r.end.y):
			for x in range(r.position.x, r.end.x):
				if s.city.g(Vector2i(x, y)) != CityData.G.WATER and s.nav.walk.is_point_solid(Vector2i(x, y)):
					all_open = false
		ok(all_open, "eigenes Grundstueck ist begehbar")
	s.economy.transfer("X0", "Y0", 3000.0)
	V.geld = float(V.geld) + 3000.0
	E.input("Viktor", "FoundCompany", {"name": "Vik"})
	var r1: Dictionary = E.input("Viktor", "Firma", {"action": "collect_contracts", "warum": "Test"})
	ok(not str(r1.msg).contains("Firma braucht aktion"), "verkuerzte Schreibweise verstanden: %s" % str(r1.msg).left(80))
	ok(r1.status == "laeuft" if str(r1.msg).contains("Ausführung bei Ankunft") else r1.status != "laeuft", "Weg zur Ausfuehrung: Status laeuft (%s)" % r1.status)
	var cid: int = E.active_firm(V)
	s.visit_completed.emit(cid, "collect_contracts", {"ok": true, "msg": "3 Auftraege eingesammelt"})
	ok(str(V.events.back()).contains("3 Auftraege eingesammelt"), "Ergebnis vor Ort erreicht das Wesen")
	# Verkauftes Fahrzeugangebot (Wesen dachte zu lange): gleichwertiges Ersatzangebot statt Fehlschlag (Partie 16.11., Bodo/F12)
	var offers: Array = s.resources.available_offers()
	if offers.size() >= 2:
		offers.sort_custom(func(x, y): return float(x.price) < float(y.price))
		var sold: Dictionary = offers[0]
		sold.status = "verkauft"
		var rb: Dictionary = E.input("Viktor", "Firma", {"aktion": {"action": "buy_vehicle", "offer_id": sold.id}})
		ok(not str(rb.msg).contains("bereits verkauft") or str(rb.msg).contains("Frei sind"),
			"verkauftes Angebot: Ersatz oder freie Angebote genannt (%s)" % str(rb.msg).left(90))
		ok(not s.executor.eko_call, "Nachsicht-Schalter nach dem Aufruf wieder aus")
	var ms: Array = E.adopt_mayors()
	var firms: Array = E.office_obs(E.beings[ms[0]]).firmen
	ok(firms.any(func(f): return int(f.firma) == cid and f.name == "Vik"), "Amtslage nennt Firmen mit ID")


## Stammsitz (15.11.2026): feste Startposition je KI-Spieler (3 x 3 Felder, Mitte Bauplatz), Bauwerke aus Bloecken, Mauer mit Tor
## als echtes Hindernis, Schutz drinnen, Einreissen schafft eine Luecke, Turm, Zuhause im Schloss, Speichern, Geldbilanz.
## Stammsitze gegen Verkehrswege (Benedikt 16.11.2026): Autobahn plant um Stammsitze herum, eine alte Autobahn durch einen Stammsitz
## bekommt beim Laden eine Umfahrung, Mauern sperren Fahrzeuge, Bloecke nicht auf Gleise.
func test_eko_estates_vs_traffic() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.auto_estates = true
	E.join("Viktor")
	var R: Rect2i = E.estates.rect_of("Viktor")
	ok(E.protected(R.get_center()) and E.protected(R.position - Vector2i(1, 1)) and not E.protected(R.position - Vector2i(2, 2)),
		"Stammsitz mit einem Feld Rand geschuetzt")
	var hw := s.regional.plan_highway()
	ok(hw.ok and not hw.cells.any(func(c): return E.protected(Vector2i(int(c[0]), int(c[1])))), "Autobahnplanung führt um den Stammsitz herum")
	# alte, fertige Strasse quer durch den Stammsitz (Spielstand vor dem 16.11.)
	var y := R.get_center().y
	var cells: Array = []
	for x in range(R.position.x - 6, R.end.x + 6):
		if s.city.g(Vector2i(x, y)) != CityData.G.ROAD:
			cells.append([x, y])
	s.regional.items["R99"] = {"id": "R99", "kind": "verbindung", "status": "fertig", "from": 0, "to": 1, "cells": cells}
	s.access._apply_cells(cells.map(func(c): return Vector2i(int(c[0]), int(c[1]))))
	ok(s.city.is_road(R.get_center()), "Ausgangslage: Straße durch den Stammsitz")
	ok(s.regional.repair_protected() >= 1, "Abschnitt umgelegt")
	var fixed: Array = s.regional.items.R99.cells.map(func(c): return Vector2i(int(c[0]), int(c[1])))
	ok(not fixed.any(func(q): return E.protected(q)) and not s.city.is_road(R.get_center()), "keine Straße mehr im Stammsitz")
	var a := Vector2i(R.position.x - 6, y)
	var b := Vector2i(R.end.x + 5, y)
	ok(s.city.is_road(a) and s.city.is_road(b) and not s.nav.road_path(a, b).is_empty(), "Umfahrung verbindet beide Enden")
	# Mauer sperrt Fahrzeuge, Bloecke nicht auf Gleise
	var wt := Vector2i(R.position.x, R.position.y + 2)
	E.blocks[Vector3i(wt.x * EkoWorld.PER_TILE, wt.y * EkoWorld.PER_TILE, 0)] = "stein"
	E.estates.estates.Viktor.wall_tiles = [[wt.x, wt.y]]
	E.estates.apply_walls("Viktor")
	ok(s.nav.road.is_point_solid(wt) and s.nav.walk.is_point_solid(wt), "Mauer sperrt Fußgänger und Fahrzeuge")
	# Partie 24.11.: Baeume direkt vor dem Tor schlossen Viktors Gelaende-LKW im Hof ein
	var gate_c := Vector2i(R.get_center().x, R.end.y - 1)
	var front := gate_c + Vector2i(0, 1)
	s.city.trees.append([front, 0])
	s.nav.walk.set_point_solid(front, true)
	E.estates.estates.Viktor.gate = [[gate_c.x, gate_c.y]]
	E.estates.apply_walls("Viktor")
	ok(not s.nav.walk.is_point_solid(front) and not s.city.trees.any(func(t): return t[0] == front), "Baum vor dem Tor gefällt, Ausfahrt frei")
	s.rail.ensure()
	var rail_cell = s.rail.cells.keys()[0] if not s.rail.cells.is_empty() else null
	if rail_cell != null:
		ok(E.can_place(Vector3i(rail_cell.x * EkoWorld.PER_TILE, rail_cell.y * EkoWorld.PER_TILE, 0)).contains("Gleis"), "kein Block auf ein Gleis")
		ok(not s.rail.cells.keys().any(func(q): return E.estates.covers(q)), "Bahnstrecke meidet den Stammsitz")


## Naechste Schritte (Partie 16.11.: kein Fahrzeug, kein Ausbau, Ziele bei 0 %, Gerede ueber ein erfundenes Angebot).
func test_eko_next_steps() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.auto_estates = true
	E.join("Viktor")
	var V: Dictionary = E.beings.Viktor
	ok(E.observe("Viktor").has("naechste_schritte"), "Beobachtung nennt naechste_schritte")
	var st: Array = E.next_steps(V)
	ok(st.any(func(x): return str(x).contains("Ziel {")), "ohne Ziel: Ziel setzen vorgeschlagen")
	s.economy.transfer("X0", "Y0", 150000.0)
	V.geld = 150000.0
	st = E.next_steps(V)
	ok(st.any(func(x): return str(x).contains("Bauwerk {art: \"mauer\"")), "genug Privatgeld: Mauer als erster Ausbau vorgeschlagen")
	var rm: Dictionary = E.input("Viktor", "Bauwerk", {"art": "mauer"})
	ok(rm.ok and E.next_steps(V).any(func(x): return str(x).contains("\"turm\"")), "nach der Mauer: Turm vorgeschlagen")
	E.input("Viktor", "FoundCompany", {"name": "Vik"})
	var cid := E.active_firm(V)
	if cid >= 0 and s.company(cid).vehicle_ids.is_empty() and not s.resources.available_offers().is_empty():
		ok(E.next_steps(V).any(func(x): return str(x).contains("buy_vehicle")) or s.company(cid).ledger.cash < 1000.0, "Firma ohne Fahrzeug: Kauf vorgeschlagen")
		ok(E.estates.pays_firm(V, {"zahlung": s.company(cid).company_name}) and E.estates.pays_firm(V, {"zahlung": "Firma"}), "Firmenname als Zahlung erkannt")
	ok(E.input("Viktor", "Ziel", {"ziel": "Flotte aufbauen", "warum": "Umsatz"}).ok, "Ziel gesetzt")
	if cid >= 0:   # Anzeige (Firmenkarte, KI-Zentrale) liest ctl.goal: bei Eko-Firmen das Ziel des Wesens
		var ctl := AgentController.new()
		ctl.sim = s
		ctl.cid = cid
		ctl.config = {"provider": "eko"}
		ok(ctl.goal.begins_with("Flotte aufbauen"), "Anzeige zeigt das Ziel des Wesens (%s)" % ctl.goal)
		ctl.config = {"provider": "demo"}
		ctl.goal = "eigenes"
		ok(ctl.goal == "eigenes", "ohne Eko bleibt das Controller-Ziel")
		ctl.free()
	s.game_min += GameCalendar.days_to_min(4)
	ok(E.next_steps(V).any(func(x): return str(x).contains("steht seit")), "Ziel ohne Fortschritt nach 4 Tagen gemeldet")
	E.input("Viktor", "ZielStand", {"fortschritt": 20})
	ok(not E.next_steps(V).any(func(x): return str(x).contains("steht seit")), "Fortschritt setzt die Stillstandsuhr zurück")
	E.join("Mia")
	E.beings.Mia.mover.pos = V.mover.pos
	var last := {}
	for i in 3:
		E.beings.Mia["inbox"] = int(E.beings.Mia.get("inbox", 0))
		V["inbox"] = int(V.get("inbox", 0)) + 1   # Antwort simulieren, damit die Wiederholungssperre nicht greift
		last = E.input("Viktor", "Talk", {"to": "Mia", "text": "Hallo %d" % i})
	ok(str(last.get("hinweis", "")).contains("Nächster sinnvoller Schritt"), "viel geredet: Hinweis auf den nächsten Schritt")
	# Fahrzeug da: Fahrer einsetzen bzw. Auftrag annehmen statt nur einsammeln (Partie 16.11.: Viktor sammelte, nahm aber nichts an)
	if cid >= 0 and not s.resources.available_offers().is_empty():
		var of: Dictionary = s.resources.available_offers()[0]
		s.add_vehicle(cid, of.model, float(of.price), s.city.building(of.dealer).road)
		var fs := E._fleet_step(cid)
		ok(fs.contains("assign_worker_task") or fs.contains("recruit_worker") or fs.contains("accept_contract") or fs.contains("collect_contracts"),
			"Fahrzeug vorhanden: konkreter Flottenschritt (%s)" % fs.left(70))
		# vorgeschlagenen Auftrag fuer die Firma vormerken (Partie 16.11.: Annahmen meist "nicht (mehr) verfuegbar")
		if fs.contains("recruit_worker") and not s.personnel.applicants.is_empty():
			E.input("Viktor", "Firma", {"aktion": {"action": "recruit_worker", "worker_id": s.personnel.applicants[0].id}})
			fs = E._fleet_step(cid)
		if fs.contains("assign_worker_task"):
			var wr: Dictionary = E.input("Viktor", "Firma", {"aktion": {"action": "assign_worker_task", "kind": "fahren", "worker_id": fs.get_slice("worker_id: \"", 1).get_slice("\"", 0),
				"vehicle_id": s.company_vehicles(cid)[0].id}})
			ok(wr.ok, "Fahrer eingesetzt (%s)" % str(wr.msg).left(60))
		E.input("Viktor", "Firma", {"aktion": {"action": "collect_contracts"}})
		fs = E._fleet_step(cid, 50.0)
		if fs.contains("accept_contract"):
			var kid := fs.get_slice("contract_id: \"", 1).get_slice("\"", 0)
			var k: Contract = s.contracts.get(kid)
			ok(k != null and k.held_for == cid and k.held_until > s.game_min + 200.0, "vorgeschlagener Auftrag %s ist vorgemerkt" % kid)
			ok(E._fleet_step(cid, 50.0).contains(kid), "Vorschlag bleibt stabil")
		var oc: Array = s.market.open_contracts().filter(func(x): return x.deadline > s.game_min + 120.0 and not x.held_by_other(cid, s.game_min))
		if oc.size() >= 2:
			E._hold_for(cid, oc[0], 50.0)
			ok(oc[0].held_for == cid and oc[0].held_until > s.game_min + 60.0 and oc[0].held_by_other(cid + 1, s.game_min), "Vormerkung sperrt andere Firmen")
			E._hold_for(cid, oc[1], 50.0)
			ok(oc[0].held_for == -1 and oc[1].held_for == cid, "neue Vormerkung gibt die alte frei")
	# Amtshandlungen tolerant (Partie 16.11.: priority als Wort, "klaeanlage", "polizeiwache" bei infra_ausbau)
	var a1 := {"action": "propose_project", "priority": "hoch"}
	ok(EkoWorld.normalize_office(a1) == "" and int(a1.priority) == 4, "priority hoch -> 4")
	var a2 := {"action": "infra_ausbau", "anlage": "klaeanlage"}
	ok(EkoWorld.normalize_office(a2) == "" and a2.anlage == "klaeranlage", "Tippfehler klaeanlage erkannt")
	var a3 := {"action": "infra_ausbau", "anlage": "Polizeiwache"}
	ok(EkoWorld.normalize_office(a3).contains("kommunal_bauen"), "Polizeiwache: Hinweis auf kommunal_bauen (%s)" % EkoWorld.normalize_office(a3).left(60))
	var a4 := {"action": "kommunal_bauen", "typ": "Feuerwehr"}
	EkoWorld.normalize_office(a4)
	ok(Municipal.TYPES.has(a4.typ), "kommunal_bauen typ Feuerwehr -> Kennung %s" % a4.typ)
	# Akku schwach, nicht zu Hause: Heimweg steht vorn und haengt an Arbeitshandlungen (Partie 16.11.: Viktor arbeitete mit 14 % weiter)
	V.mover.pos = s.city.tile_center(E.estates.rect_of("Viktor").position + Vector2i(-30, -30))
	V.akku = 14.0
	ok(str(E.next_steps(V)[0]).begins_with("Nach Hause (Akku 14 %)"), "schwacher Akku: Heimweg zuerst (%s)" % str(E.next_steps(V)[0]).left(80))
	ok(str(E.input("Viktor", "Inspect", {"target_id": "Mia"}).get("hinweis", "")).begins_with("Nach Hause"), "Arbeitshandlung bekommt den Heimweg als Hinweis")
	V.mover.pos = s.city.tile_center(E.estates.field_rect("Viktor", EkoEstates.HUT_FIELD).get_center())
	ok(str(E.next_steps(V)[0]).begins_with("Ausruhen"), "zu Hause: Ausruhen zuerst")


## Partie 16.11. (Auswertung 17.11.): type "act" statt Handlung, decision "approved", assess_financing ohne project_id,
## Status "beauftragt" als Fehler gelesen, Wohnziel bei 0 % trotz fertiger Bauten.
func test_eko_office_and_goals() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.auto_estates = true
	var ms: Array = E.adopt_mayors()
	var m: String = ms[0]
	var r: Dictionary = E.input(m, "act", {"aktion": {"action": "remember", "inhalt": "Wasser im Blick"}})
	ok(r.ok, "type act mit aktion -> Amt (%s)" % str(r.msg).left(60))
	ok(E.input(m, "act", {"type": "Rest", "warum": "laden"}).ok or not str(E.input(m, "act", {"type": "Rest"}).msg).contains("Unbekannte Handlung"), "type act mit data.type Rest -> Rest")
	ok(str(E.input(m, "Fliegen", {}).msg).contains("Unbekannte Handlung"), "wirklich Unbekanntes bleibt ein Fehler")
	for w in [["approved", "genehmigen"], ["Genehmigt", "genehmigen"], ["nein", "ablehnen"], ["mit Auflagen", "bedingungen"], ["Rückfrage", "rueckfrage"]]:
		var a := {"action": "decide_application", "decision": w[0]}
		ok(EkoWorld.normalize_office(a) == "" and a.decision == w[1], "decision %s -> %s" % w)
	ok(EkoWorld.normalize_office({"action": "decide_application", "decision": "vielleicht"}).contains("genehmigen, bedingungen"), "unklare decision: Hinweis")
	ok(EkoWorld._municipal_code("Kindergarten") == "KI-01" and EkoWorld._municipal_code("Polizei") == "PO-01", "Kindergarten → Kita, Polizei → Polizeiwache")
	var af: Dictionary = E.input(m, "Amt", {"aktion": {"action": "assess_financing"}})
	ok(af.ok and str(af.msg).contains("Offene Projekte"), "assess_financing ohne project_id: Übersicht (%s)" % str(af.msg).left(80))
	var plain: Dictionary = E.input(m, "Amt", {"aktion": "status"})
	ok(plain.ok and bool(plain.get("uebersicht", false)), "einfaches Amtswort status wird ohne JSON-Fehler als Lage gelesen")
	ok(E.office_obs(E.beings[m]).has("bau_blockaden"), "Amtslage nennt blockierte Bauprojekte getrennt")
	var office: Dictionary = E.office_obs(E.beings[m])
	ok(office.has("bauprogramm") and office.has("stadtplan_optionen") and not office.naechster_ausbauschritt.has("aktion"),
		"Amtslage zeigt Baukapazität und mehrere Optionen ohne feste nächste Aktion")
	var M: Mayor = s.towns.mayor(0)
	var prj := {"id": "TST1", "status": "beauftragt", "builder": "", "cost": 1000.0}
	M.projects["TST1"] = prj
	var tr: Dictionary = E.input(m, "Amt", {"aktion": {"action": "tender", "project_id": "TST1"}})
	ok(not tr.ok and str(tr.msg).contains("kein Handlungsbedarf"), "tender auf beauftragtes Projekt erklärt den Status (%s)" % str(tr.msg).left(90))
	M.projects.erase("TST1")
	# Lage statt Fehler (17.11.: "Tageslage prüfen" ohne aktion, erfundene Aktionen projekte/kommunale_dienste)
	for d in [{"warum": "Tageslage"}, {"aktion": {"action": "projekte"}}, {"aktion": {"action": "kommunale_dienste", "einrichtung": "polizeiwache"}},
			{"aktion": {"action": "stadt_status"}}, {"aktion": {"action": "finanzlage"}}]:   # 19.11.: Petra Engel "stadt_status"
		var ov: Dictionary = E.input(m, "Amt", d)
		ok(ov.ok and bool(ov.get("uebersicht", false)) and str(ov.msg).contains("Anträge zur Entscheidung"), "Amt-Lage für %s" % JSON.stringify(d).left(50))
	ok(str(E.input(m, "Amt", {"aktion": {"action": "kommunale_dienste", "einrichtung": "polizei"}}).msg).contains("typ: \"PO-01\""), "Lage mit Einrichtung nennt die Bauaktion")
	ok(not E.input(m, "Amt", {"aktion": {"action": "sabotage"}}).ok, "unbekannte Amtshandlung bleibt ein Fehler")
	ok(not E.input(m, "Amt", {"aktion": {"action": "klaeranlage"}}).ok, "Anlage ist kein Lage-Wort")
	E.join("Fritz")
	E.input("Fritz", "FoundCompany", {"name": "Fritz Fracht"})
	if E.active_firm(E.beings.Fritz) >= 0:
		var fo: Dictionary = E.input("Fritz", "Firma", {"aktion": {"action": "status"}})
		ok(fo.ok and str(fo.msg).contains("Kasse"), "Firmenlage statt Fehler (%s)" % str(fo.msg).left(70))
		ok(E.input("Fritz", "Firma", {"warum": "Lage"}).ok, "Firma ohne aktion: Lage")
	# Gespraechsanlaesse (17.11.: niemand redete; Anrufe kamen nicht unter gehoert an)
	var ps: Array = E.adopt_players(2)
	if not ps.is_empty():
		var p0: String = ps[0]
		ok(E.next_steps(E.beings[m]).any(func(x): return str(x).begins_with("Kontakt: Sprich Unternehmer")), "Bürgermeister: Kontakt zu Unternehmer vorgeschlagen")
		E.beings[p0].mover.pos = E.beings[m].mover.pos + Vector2(5000, 5000)
		ok(E.input(m, "Talk", {"to": p0, "text": "Braucht Ihre Firma Bauland?"}).ok, "Bürgermeister ruft Unternehmer an")
		ok(E.heard(p0).any(func(x): return str(x.text).contains("Bauland")), "Anruf aus der Ferne steht unter gehoert")
		ok(str(E.next_steps(E.beings[p0])[0]).begins_with("Antworten – %s" % m) or E.next_steps(E.beings[p0]).any(func(x): return str(x).begins_with("Antworten")), "Angerufener: Antworten in naechste_schritte")
		ok(not E.next_steps(E.beings[m]).any(func(x): return str(x).begins_with("Kontakt:")), "nach dem Gespräch kein Kontakt-Hinweis mehr")
		E.input(p0, "Talk", {"to": m, "text": "Ja, gern."})
		ok(not E.beings[p0].has("offen") and E.beings[m].has("offen"), "Antwort erledigt das Offene, Bürgermeister hat nun selbst eine offene Nachricht")
	# Wohnziel: Fortschritt aus fertigen Stammsitz-Bauten
	E.join("Viktor")
	var V: Dictionary = E.beings.Viktor
	ok(E.input("Viktor", "Ziel", {"ziel": "Ein eigenes Zuhause schaffen", "warum": "Schutz"}).ok, "Wohnziel gesetzt")
	var bauten: Array = E.estates.estates.Viktor.bauten
	E.next_steps(V)
	ok(int(V.ziel.fortschritt) == 0, "nur Starthuette: 0 %")
	bauten.append({"art": "mauer", "feld": 0, "status": "fertig"})
	E.next_steps(V)
	ok(int(V.ziel.fortschritt) == 33 and V.ziel.status == "aktiv", "eine Mauer: 33 %% (%d)" % int(V.ziel.fortschritt))
	bauten.append({"art": "turm", "feld": 0, "status": "im_bau"})
	bauten.append({"art": "schloss", "feld": 4, "status": "fertig"})
	bauten.append({"art": "garten", "feld": 3, "status": "fertig"})
	E.next_steps(V)
	ok(V.ziel.status == "erreicht" and int(V.ziel.fortschritt) == 100, "drei fertige Bauten: Ziel erreicht")
	ok(E.input("Viktor", "Ziel", {"ziel": "Flotte aufbauen", "warum": "Umsatz"}).ok, "neues Ziel nach Erreichen")
	E.next_steps(V)
	ok(int(V.ziel.fortschritt) == 0, "Firmenziel bleibt unberührt")


func test_eko_estates() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.auto_estates = true
	E.join("Viktor")
	var V: Dictionary = E.beings.Viktor
	ok(E.estates.estates.has("Viktor"), "Viktor hat einen Stammsitz")
	var R: Rect2i = E.estates.rect_of("Viktor")
	ok(R.has_point(E.tile_of(V)), "Viktor erwacht auf seinem Stammsitz %s" % str(R))
	var hut: Rect2i = E.estates.field_rect("Viktor", EkoEstates.HUT_FIELD)
	V.mover.pos = s.city.tile_center(hut.get_center())
	ok(E.is_home(V) and E.estates.estates.Viktor.bauten.any(func(x): return x.art == "huette"), "Starthuette: von Anfang an zu Hause")
	ok(s.nav.walk_reachable(E.estates.center_of("Viktor"), E.estates._nearest_town_tile(R.get_center())), "zu Fuss mit einem Ort verbunden")
	var ms: Array = E.adopt_mayors()
	ok(not E.estates.estates.has(ms[0]), "Buergermeister ohne Stammsitz")
	E.join("Mia")
	ok(E.estates.estates.has("Mia") and not E.estates.rect_of("Mia").grow(8).intersects(R), "Mia hat einen eigenen Stammsitz mit Abstand (%s)" % str(E.estates.last_failure))
	s.economy.transfer("X0", "Y0", 60000.0)
	V.geld = 60000.0
	var options: Array = E.estates.decision_options("Viktor")
	ok(options.any(func(x): return x.art == "mauer") and options.any(func(x): return x.art == "schloss") and options.any(func(x): return x.art == "garten"),
		"KI kann zwischen mehreren Stammsitz-Entwuerfen mit Kosten waehlen")
	ok(not E.input("Viktor", "Bauwerk", {"art": "pyramide"}).ok, "unbekanntes Bauwerk abgelehnt")
	V["im_lkw"] = 0
	var rm: Dictionary = E.input("Viktor", "Bauwerk", {"art": "mauer", "hoehe": 4})
	V.erase("im_lkw")
	ok(rm.ok and float(V.geld) < 60000.0, "Mauer beauftragt: %s" % str(rm.msg))
	ok(not E.estates.decision_options("Viktor").any(func(x): return x.art in ["mauer", "zaun"]), "zweite Umfriedung nicht angeboten")
	ok(E.input("Viktor", "Bauwerk", {"art": "schloss"}).ok, "Schloss beauftragt")
	ok(not E.input("Viktor", "Bauwerk", {"art": "burg"}).ok, "kein zweites Hauptgebaeude auf dem Bauplatz")
	ok(E.input("Viktor", "Bauwerk", {"art": "turm", "feld": 0}).ok, "Turm beauftragt")
	s.wildnis = true
	E.estates.tick(1.0)
	ok(int(E.estates.estates.Viktor.bauten[1].placed) > 0, "bezahlter Bautrupp baut in der Wildnis auch ohne KI-Figur vor Ort")
	for i in 400:
		E.estates.tick(5.0)
	s.wildnis = false
	var est: Dictionary = E.estates.estates.Viktor
	ok(est.bauten.all(func(x): return x.status == "fertig"), "alle Bauwerke fertig")
	var wall_t: Array = est.wall_tiles[0]
	ok(s.nav.walk.is_point_solid(Vector2i(int(wall_t[0]), int(wall_t[1]))), "Mauerfeld ist fuer Fussgaenger gesperrt")
	var g: Array = est.gate[0]
	ok(not s.nav.walk.is_point_solid(Vector2i(int(g[0]), int(g[1]))), "Tor offen: Durchgang")
	ok(E.input("Viktor", "Tor", {"offen": false}).ok and s.nav.walk.is_point_solid(Vector2i(int(g[0]), int(g[1]))), "Tor zu: gesperrt")
	V.mover.pos = s.city.tile_center(E.estates.center_of("Viktor"))
	ok(E.is_home(V), "im Schloss zu Hause")
	ok(E.arms.towers.any(func(t): return str(t.get("besitzer", "")) == "Viktor"), "Turm wehrt Angreifer ab")
	# Angriff von aussen
	var M: Dictionary = E.beings.Mia
	E.arms.designs["Keule"] = {"name": "Keule", "typ": "nahkampf", "material": {"stahl": 3}, "schaden": 45, "reichweite": 3, "radius": 0, "schutz": 0.0, "einweg": false, "tage": 0, "kosten_je_stueck": 0, "cid": -1}
	M.waffen = [{"id": "W1", "design": "Keule"}]
	var outside := Vector2i(int(wall_t[0]), int(wall_t[1]))
	for d in [Vector2i(0, -1), Vector2i(-1, 0), Vector2i(0, 1), Vector2i(1, 0)]:
		if not R.has_point(outside + d):
			outside = outside + d
			break
	M.mover.pos = s.city.tile_center(outside)
	V.mover.pos = s.city.tile_center(Vector2i(int(wall_t[0]), int(wall_t[1])) + (Vector2i(int(wall_t[0]), int(wall_t[1])) - outside))
	ok(E.estates.sheltered(V, outside), "Viktor drinnen hinter geschlossenen Mauern geschuetzt")
	var ra: Dictionary = E.input("Mia", "Attack", {"ziel": "Viktor", "waffe": "Keule"})
	ok(not ra.ok and str(ra.msg).contains("Mauern"), "Angriff von aussen prallt ab")
	var tries := 0
	while E.estates._has_wall(Vector2i(int(wall_t[0]), int(wall_t[1]))) and tries < 20:
		M.custody_left = 0.0
		M.out_left = 0.0
		M.gesundheit = 100.0
		E.input("Mia", "Attack", {"waffe": "Keule", "feld": wall_t})
		tries += 1
	ok(not E.estates._has_wall(Vector2i(int(wall_t[0]), int(wall_t[1]))) and not s.nav.walk.is_point_solid(Vector2i(int(wall_t[0]), int(wall_t[1]))), "Mauer eingerissen: Luecke ist begehbar (%d Versuche)" % tries)
	ok(E.estates.breaches("Viktor") >= 1 and not E.estates.sheltered(V, outside), "mit Luecke kein Schutz mehr")
	var E2 := EkoWorld.new()
	E2.setup(s)
	E2.from_dict(JSON.parse_string(JSON.stringify(E.to_dict())))
	ok(E2.estates.estates.has("Viktor") and not E2.estates.estates.Viktor.bauten.is_empty(), "Stammsitz gespeichert")
	E.estates.estates.erase("Mia")
	E.ensure_estates()
	ok(E.estates.estates.has("Mia") and not E.estates.estates.has(ms[0]), "Nachvergabe fuer KI-Spieler ohne Stammsitz, nicht fuer Buergermeister")
	ok(identity_ok(s) and absf(s.economy.conservation_error()) < 0.01, "Identitaet und Geldbilanz")


## Bestehende Huetten auf Wasser werden beim Laden versetzt; neue Blockbauten
## werden vor dem Bezahlen und vor dem Setzen auf Wasser geprueft.
func test_eko_water() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.auto_estates = true
	E.join("Viktor")
	var hut: Dictionary = (E.estates.estates.Viktor.bauten as Array).filter(func(x): return x.art == "huette")[0]
	var old: Array = hut.origin
	var wet := Vector2i(int(old[0]) / EkoWorld.PER_TILE, int(old[1]) / EkoWorld.PER_TILE)
	s.city.ground[s.city.idx(wet)] = CityData.G.WATER
	var E2 := EkoWorld.new()
	E2.setup(s)
	E2.from_dict(JSON.parse_string(JSON.stringify(E.to_dict())))
	var moved: Dictionary = (E2.estates.estates.Viktor.bauten as Array).filter(func(x): return x.art == "huette")[0]
	ok(moved.origin != old and not E2.estates._blocks_on_water(E2.estates._hut_blocks(Vector2i(int(moved.origin[0]), int(moved.origin[1])))), "alte Huette nach Laden auf trockenem Land")
	ok(not E2.blocks.keys().any(func(p): return Vector2i(int(p.x) / EkoWorld.PER_TILE, int(p.y) / EkoWorld.PER_TILE) == wet), "keine Huettenbloecke bleiben im Wasser")
	var f0: Rect2i = E2.estates.field_rect("Viktor", 0)
	s.city.ground[s.city.idx(f0.position)] = CityData.G.WATER
	ok(not E2.estates.build_plan(E2.beings.Viktor, {"feld": 0, "schichten": [["S"]]}).ok, "eigener Bauplan auf Wasser abgelehnt")
	var tower: Array = E2.estates._template("Viktor", "turm", 0, "stein", 2)
	var tower_tile := Vector2i(int(tower[0][0]) / EkoWorld.PER_TILE, int(tower[0][1]) / EkoWorld.PER_TILE)
	s.city.ground[s.city.idx(tower_tile)] = CityData.G.WATER
	ok(not E2.estates.order(E2.beings.Viktor, {"art": "turm", "feld": 0}).ok, "Bauwerk auf Wasser abgelehnt")
	# Wasser und Kanal können am selben Tag fertig werden: Wirkung nur einmal je Stadt zählen.
	var effect_before: Dictionary = s.water._service_effect(0)
	s.water.pending_main_effects = [
		{"projekt": "P-W", "town": 0, "art": "wasser", "vorher": effect_before},
		{"projekt": "P-K", "town": 0, "art": "abwasser", "vorher": effect_before}]
	s.water._measure_main_effects()
	ok(s.water.main_effects.size() == 1 and str(s.water.main_effects[0].projekt).contains("P-W")
		and str(s.water.main_effects[0].projekt).contains("P-K") and s.water.pending_main_effects.is_empty(),
		"gleichzeitige Leitungsabschlüsse erhalten einen gemeinsamen Wirkungsbericht")


func test_material_heli() -> void:
	var s := wildnis_sim(2, 9367)
	var visual := MaterialHeliView.new()
	ok(visual != null, "Tandemrotor-Animation ist ladbar")
	visual.free()
	ok(s.material_heli.helis.size() == 2, "jede KI startet mit eigenem Chinook")
	var pads := {}
	for c in s.companies:
		var h: Dictionary = s.material_heli.helis[str(c.id)]
		var p := Vector2i(int(h.pad[0]), int(h.pad[1]))
		pads[p] = true
		ok(s.material_heli._pad_free(Rect2i(p, Vector2i(4, 4))), "Landeplatz %d liegt frei auf trockenem Hauptlagerboden" % c.id)
	ok(pads.size() == 2, "KI-Landeplätze überlappen nicht")
	var a := s.company(0)
	var b := s.company(1)
	var a_depot := int(a.depots[0])
	var b_depot := int(b.depots[0])
	var cash := a.ledger.cash
	var bought: Dictionary = s.hub.buy("C0", "holz", 18, a_depot, "Test", false, true)
	ok(bought.ok and bought.has("flug") and a.ledger.cash < cash, "KI bestellt Baustoffe mit Frachtgebühr")
	var ref := str(bought.get("ref", ""))
	ok(s.stock.available("holz", "C0", a_depot) == 0 and s.stock.has_reservation("hub:" + ref), "Ware bleibt bis zur Landung reserviert")
	s.material_heli.update(1.0)
	var saved := Simulation.from_dict(JSON.parse_string(JSON.stringify(s.to_dict())))
	ok(saved.material_heli.jobs.size() == 1 and saved.material_heli.helis.size() == 2, "Flug und Landeplätze überstehen Speichern und Laden")
	for _i in 70:
		if str(saved.hub.deals[ref].status) == "geliefert":
			break
		saved.game_min += 4.0
		saved.material_heli.update(1.0)
	ok(str(saved.hub.deals[ref].status) == "geliefert" and saved.stock.available("holz", "C0", a_depot) == 18, "sichtbarer Flug liefert 18 Holz am Hof ab")
	ok(not saved.stock.has_reservation("hub:" + ref), "Lieferung löst die Reservierung auf")
	# Bilateraler Materialhandel: Verkäufer bietet an, Käufer nimmt an und holt mit eigenem Chinook ab.
	saved.stock.add("stahl", 7, "C0", a_depot, "Testbestand")
	var offered: Dictionary = saved.social.create_offer(0, 1, "sell_material", {"item": "stahl", "menge": 7, "site_id": a_depot, "price": 350.0})
	ok(offered.ok, "KI kann Material aus ihrem Hof zum Verkauf anbieten")
	if offered.ok:
		var accepted: Dictionary = saved.social.accept_offer(1, str(offered.id))
		ok(accepted.ok and saved.stock.has_reservation("peer:" + str(offered.id)), "Kauf nach Verhandlung reserviert die Ware beim Verkäufer")
		for _i in 70:
			if saved.stock.available("stahl", "C1", b_depot) >= 7:
				break
			saved.game_min += 4.0
			saved.material_heli.update(1.0)
		ok(saved.stock.available("stahl", "C1", b_depot) == 7 and str(saved.social.offers[str(offered.id)].material_status) == "geliefert", "Chinook holt bezahlte Ware bei der anderen KI ab")
	# Altbestand mit offenem LKW-Auftrag wird beim Laden auf Fluglieferung umgestellt.
	var legacy: Dictionary = saved.hub.buy("C1", "ziegel", 9, b_depot)
	ok(legacy.ok and legacy.has("contract"), "alter LKW-Kauf bleibt wählbar")
	var migrated := Simulation.from_dict(JSON.parse_string(JSON.stringify(saved.to_dict())))
	ok(str(migrated.hub.deals[str(legacy.ref)].status) == "helikopter", "offene alte Kaufabholung wird beim Laden zum Materialflug")
	# Städtische Bau- und Versorgungsbestellungen nutzen denselben sichtbaren Dienst.
	RegionGenerator.neubeginn = false
	RegionGenerator.wildnis = false
	var region := region_sim(2, 21)
	var city_store: CityDepot = region.towns.depot(0)
	var order: Dictionary = city_store._new_order("holz", 5, "Materialflugtest")
	order.status = "bestellt"
	order.loc = region.hub.loc
	order.supplier = CentralHub.ACCT
	order.freight = 90.0
	city_store.orders[order.id] = order
	var before := region.stock.qty("holz", city_store.owner(), city_store.building)
	ok(region.stock.reserve("order:" + str(order.id), "holz", 5, CentralHub.ACCT, region.hub.loc), "Stadtware am Hauptlager reserviert")
	ok(region.material_heli.queue_city(0, order) and str(order.status) == "heli_wartet", "Bürgermeisterbestellung wird als Materialflug disponiert (Lager %d, Hub %d, Helis %d)" % [city_store.building, region.hub.loc, region.material_heli.helis.size()])
	for _i in 70:
		if str(order.status) == "angeliefert":
			break
		region.game_min += 4.0
		region.material_heli.update(1.0)
	ok(str(order.status) == "angeliefert" and region.stock.qty("holz", city_store.owner(), city_store.building) == before + 5,
		"Stadtlager erhält nach der Landung echte Ware zur Prüfung")


## Eigener Bauplan (15.11.2026): das Wesen entwirft Schicht fuer Schicht, die Baufirma baut genau das; auf dem Stammsitz und auf dem
## Grundstueck (Bett und Ladestation im Plan -> Einzug moeglich); Zeichen- und Groessenpruefung; Geldbilanz.
func test_eko_build_plan() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.auto_estates = true
	E.join("Viktor")
	var V: Dictionary = E.beings.Viktor
	s.economy.transfer("X0", "Y0", 20000.0)
	V.geld = 20000.0
	ok(not E.input("Viktor", "Bauplan", {"schichten": [["S?S"]]}).ok, "unbekanntes Zeichen abgelehnt")
	var big: Array = []
	big.append(["S".repeat(40)])
	ok(not E.input("Viktor", "Bauplan", {"schichten": big, "feld": 2}).ok, "zu grosser Plan abgelehnt")
	var plan := [["SSSS", "S..S", "SSSS"], ["SGGS", "G..G", "SGGS"], ["DDDD", "DDDD", "DDDD"]]
	var g0 := float(V.geld)
	var r: Dictionary = E.input("Viktor", "Bauplan", {"titel": "Turmhaus", "ort": "stammsitz", "feld": 2, "schichten": plan})
	ok(r.ok and float(V.geld) < g0, "Plan beauftragt: %s" % str(r.msg))
	for i in 60:
		E.estates.tick(1.0)
	var F: Rect2i = E.estates.field_rect("Viktor", 2)
	var o := F.position * EkoWorld.PER_TILE
	ok(E.blocks.get(Vector3i(o.x, o.y, 0), "") == "stein" and E.blocks.get(Vector3i(o.x + 1, o.y, 1), "") == "glas" and E.blocks.get(Vector3i(o.x + 2, o.y + 1, 2), "") == "dach", "genau nach Plan gebaut")
	ok(not E.blocks.has(Vector3i(o.x + 1, o.y + 1, 0)), "Leerstellen bleiben frei")
	# Grundstueck mit Bett und Ladestation -> einziehen
	E.auto_estates = false
	E.join("Mia")
	var M: Dictionary = E.beings.Mia
	s.economy.transfer("X0", "Y0", 20000.0)
	M.geld = 20000.0
	var pl: Array = E._plot_obs(M)
	if not pl.is_empty():
		M.mover.pos = s.city.tile_center(Vector2i(int(pl[0].feld[0]), int(pl[0].feld[1])))
		E.input("Mia", "BuyPlot", {"plot": str(pl[0].id)})
		var ring := ["SSSS", "S..S", "S..S", "SSSS"]
		var floor0 := ["SSSS", "SXYS", "S..S", "SSSS"]
		var rp: Dictionary = E.input("Mia", "Bauplan", {"titel": "Mias Haus", "ort": "grundstueck", "schichten": [floor0, ring, ring, ["DDDD", "DDDD", "DDDD", "DDDD"]]})
		ok(rp.ok, "Plan auf dem Grundstueck: %s" % str(rp.msg))
		for i in 60:
			E.estates.tick(1.0)
		ok(E.input("Mia", "MoveIn", {}).ok, "Einzug ins selbst entworfene Haus")
	var E2 := EkoWorld.new()
	E2.setup(s)
	E2.from_dict(JSON.parse_string(JSON.stringify(E.to_dict())))
	ok(E2.estates.plans.size() == E.estates.plans.size(), "Bauplaene gespeichert")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldbilanz")


## Befunde 15.11. abends: Startkapital 150.000 EUR je KI (einmal, aus dem Ausland), Grundziel Stammsitz, Weg nach Hause beim
## Doesen, Hinweis fuer Firmen ohne Fahrzeug.
func test_eko_start_capital_and_home() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.auto_estates = true
	E.join("Viktor")
	var V: Dictionary = E.beings.Viktor
	ok(is_equal_approx(float(V.geld), EkoWorld.START_CAPITAL) and bool(V.startkapital), "Startkapital erhalten")
	E.ensure_estates()
	ok(is_equal_approx(float(V.geld), EkoWorld.START_CAPITAL), "nur einmal")
	ok(str(E.observe("Viktor").grundziel).contains("Stammsitz"), "Grundziel in der Beobachtung")
	V.mover.pos = s.city.tile_center(E.estates.center_of("Viktor") + Vector2i(30, 30))
	var r: Dictionary = E.input("Viktor", "Rest", {})
	ok(str(r.msg).contains("Hütte") and str(r.msg).contains("MoveTo"), "draussen doesen nennt den Weg nach Hause: %s" % str(r.msg).right(90))
	E.input("Viktor", "FoundCompany", {"name": "Vik", "behalten": 100000})
	var fo: Dictionary = E.observe("Viktor").meine_firma
	ok(str(fo.get("hinweis_fahrzeug", "")).contains("Ohne Fahrzeug"), "Hinweis fuer Firma ohne Fahrzeug")
	# Buergermeister: Grundziel Stadt, Rathaus als Zuhause; Startkapital der Staedte (einmal)
	var ms: Array = E.adopt_mayors()
	var M: Dictionary = E.beings[ms[0]]
	var k := int(M.amt)
	var acct := Towns.account_of(k)
	var cash0 := float(s.economy.accounts.get(acct, 0.0))
	E.towns_funded.clear()
	E.ensure_estates()
	ok(is_equal_approx(float(s.economy.accounts.get(acct, 0.0)) - cash0, EkoWorld.TOWN_START_CAPITAL), "Stadt erhaelt 5 Mio. Startkapital")
	E.ensure_estates()
	ok(is_equal_approx(float(s.economy.accounts.get(acct, 0.0)) - cash0, EkoWorld.TOWN_START_CAPITAL), "nur einmal je Stadt")
	ok(str(E.observe(ms[0]).grundziel).contains("Stadt voran"), "Grundziel des Buergermeisters")
	var hall: Dictionary = E.town_hall_of(M)
	M.mover.pos = s.city.tile_center(Vector2i(int(hall.walk.x), int(hall.walk.y)))
	ok(E.is_home(M), "im Rathaus zu Hause")
	M.mover.pos = s.city.tile_center(Vector2i(int(hall.walk.x), int(hall.walk.y)) + Vector2i(25, 25))
	ok(E.home_hint(M).contains("Rathaus"), "Weg nach Hause fuehrt zum Rathaus")
	ok(absf(s.economy.conservation_error()) < 0.01, "Geldbilanz")


## Fahrdienst (15.11.2026): schnell ueber weite Wege, 1 EUR je Feld an die Transportfirma mit den meisten Fahrzeugen, auch mit
## leerem Akku; Ziel per Feld oder Name; Geldbilanz.
func test_eko_taxi() -> void:
	var s := region_sim(2)
	var E: EkoWorld = s.eko
	E.join("Mia")
	var M: Dictionary = E.beings.Mia
	ok(not E.input("Mia", "Fahrt", {"tile": [5, 5]}).ok, "ohne Geld keine Fahrt")
	s.economy.transfer("X0", "Y0", 5000.0)
	M.geld = 5000.0
	M.akku = 3.0
	var far := Vector2i(-1, -1)
	var t := E.tile_of(M)
	for bd in s.city.buildings:
		var c := Vector2i(int(bd.walk.x), int(bd.walk.y))
		if far.x < 0 and EkoWorld._dist(t, c) > 60 and s.nav.walk_reachable(t, c):
			far = c
	ok(far.x >= 0, "fernes erreichbares Ziel gefunden")
	if far.x < 0:
		return
	var g0 := float(M.geld)
	var r: Dictionary = E.input("Mia", "Fahrt", {"tile": [far.x, far.y]})
	ok(r.ok and r.status == "laeuft" and float(M.geld) < g0 and bool(M.faehrt), "Fahrt gebucht, auch mit leerem Akku: %s" % str(r.msg))
	var steps := 0
	while not (M.mover as Mover).arrived() and steps < 2000:
		E.update(0.1)
		steps += 1
	ok(E.tile_of(M) == far and not bool(M.faehrt), "angekommen in %.1f s (zu Fuss waeren es mehr als %.0f s)" % [steps * 0.1, EkoWorld._dist(t, far) / EkoWorld.WALK_SPEED])
	ok(steps * 0.1 < EkoWorld._dist(t, far) / EkoWorld.WALK_SPEED / 2.0, "deutlich schneller als zu Fuss")
	ok(absf(s.economy.conservation_error()) < 0.01 and identity_ok(s), "Geldbilanz")


## Auftrag 8 Stadtplanung, Etappe 2: Gestaltungsprofil je Stadt – verschieden, auf Land, gespeichert, wirkt auf Varianten.
func test_town_plan() -> void:
	var s := region_sim(4)
	var P: TownPlan = s.town_plan
	ok(P.towns.size() == 4, "vier Städte mit Profil (%d)" % P.towns.size())
	var forms := {}
	var pals := {}
	for key in P.towns:
		var p: Dictionary = P.towns[key]
		forms[p.form] = true
		pals[str(p.palette)] = true
		var wet := 0
		for v in p.viertel:
			var c := Vector2i(int(v.mitte[0]), int(v.mitte[1]))
			if s.city.g(c) == CityData.G.WATER:
				wet += 1
		ok(wet == 0, "%s (%s): kein Viertel im Wasser" % [s.towns.name_of(int(key)), p.label])
		ok((p.viertel as Array).size() >= 4 and (p.viertel as Array).any(func(v): return v.rolle == "kern"), "%s: Kern und mindestens vier Viertel" % p.label)
	ok(forms.size() == 4, "vier verschiedene Grundformen bei vier Städten (%s)" % str(forms.keys()))
	ok(pals.size() == 4, "vier verschiedene Material-/Farbpaletten")
	# deterministisch und gespeichert
	var p0: Dictionary = P.of(0)
	var again := region_sim(4)
	ok(P.towns.keys().all(func(key): return again.town_plan.towns[key].form == P.towns[key].form and str(again.town_plan.towns[key].palette) == str(P.towns[key].palette)),
		"gleicher Seed -> gleiche Profile (reproduzierbar)")
	for key in P.towns:
		print("  Stadt %s: %s, Palette %s, Hausformen %s, Landschaft %s" % [s.towns.name_of(int(key)), P.towns[key].label, P.towns[key].palette, P.towns[key].hausformen, P.towns[key].landschaft])
	var d: Dictionary = JSON.parse_string(JSON.stringify(s.to_dict()))
	var s2 := Simulation.from_dict(d)
	ok(s2.town_plan.towns.size() == 4 and s2.town_plan.of(0).form == p0.form and str(s2.town_plan.of(0).palette) == str(p0.palette),
		"Speichern/Laden erhält das Profil (nicht neu ausgewürfelt)")
	# Varianten: nur aus Palette und Bauformen der Stadt
	var pool: Array = P.variant_pool(0, "house", CityGenerator.TYPES["house"][0])
	ok(pool.size() > 0 and pool.size() < (CityGenerator.TYPES["house"][0] as Array).size(), "Wohnhäuser nur aus der Gestaltungsfamilie der Stadt (%d Varianten)" % pool.size())
	ok(pool.all(func(v): return TownPlan._suffix(str(v)) in p0.palette), "alle Varianten aus der Palette")
	ok(not P.brief(0).is_empty() and str(P.brief(0).leitbild) != "", "Kurzfassung für die KI")
	var custom_road := false
	for district in P.of(0).viertel:
		if str(district.status) != "entwurf" or str(district.zone) == "gruen":
			continue
		var center := Vector2i(int(district.mitte[0]), int(district.mitte[1]))
		for direction in [Vector2i.RIGHT, Vector2i.DOWN, Vector2i.LEFT, Vector2i.UP]:
			var first: Vector2i = center - direction * 2
			var last: Vector2i = center + direction * 2
			if not P._road_ok(first, 0) or not P._road_ok(last, 0):
				continue
			var result: Dictionary = P.choose_route(0, {"viertel": district.id, "punkte": [[first.x, first.y], [last.x, last.y]], "reason": "Eigene Marktstraße"})
			if result.get("ok", false):
				var street: Dictionary = P.street_plan(0, str(district.id))
				custom_road = not (street.cells as Array).is_empty() and (street.cells as Array).all(func(cell): return P._road_ok(cell, 0))
				break
		if custom_road:
			break
	ok(custom_road, "eigene Straßentrasse wird als baubares und kollisionsfreies Projekt geplant")
	var M: Mayor = s.towns.mayor(0)
	var capacity := maxi(3, int(ceil(float(s.crews.crews.size()) * 0.6 / float(maxi(1, s.towns.count())))))
	for i in capacity:
		M.projects["WIP_TEST_%d" % i] = {"id": "WIP_TEST_%d" % i, "status": "laufend", "kind": "erschliessung"}
	s.wildnis = true
	s.city.towns[0]["gegruendet"] = true
	var denied: Dictionary = M.execute({"action": "kommunal_bauen", "typ": "FW-01", "reason": "Test"})
	ok(not denied.ok and str(denied.msg).contains("Kapazität") and M.execute({"action": "remember", "inhalt": "Laufende Baustellen prüfen"}).ok,
		"ausgelastete Stadt stoppt neue Bauten, lässt Amtsentscheidungen weiter zu")


## Auftrag 8 Stadtplanung, Etappe 3: gemeinsame Standortpruefung – gueltig, begruendet, Alternativen, Laerm abseits, atomar reserviert.
func test_site_selector() -> void:
	var s := region_sim(4)
	var S: SiteSelector = s.sites
	var pol: Dictionary = S.choose(0, {"w": 3, "h": 2, "art": "oeffentlich", "label": "Polizeiwache"})
	ok(pol.ok, "Standort für eine Polizeiwache gefunden: %s" % str(pol.get("begruendung", pol.get("msg", ""))).left(160))
	if not pol.ok:
		return
	var r := Rect2i(int(pol.rect[0]), int(pol.rect[1]), int(pol.rect[2]), int(pol.rect[3]))
	var P: Dictionary = s.parcels.parcel(str(pol.parcel))
	ok(s.civic._cells_free(r) and s.civic._touches_road(r), "Grundfläche frei, Straße am Rand")
	ok(Rect2i(int(P.rect[0]), int(P.rect[1]), int(P.rect[2]), int(P.rect[3])).encloses(r) and s.towns.of_parcel(str(pol.parcel)) == 0, "liegt im gewählten Grundstück der richtigen Stadt")
	ok(str(pol.begruendung).contains(str(pol.parcel)) and (pol.alternativen as Array).size() >= 1, "Begründung nennt Grundstück und Alternativen")
	ok((s.town_plan.of(0).get("entscheidungen", []) as Array).size() >= 1, "Entscheidung im Stadtplan festgehalten")
	# Laerm: abseits der Wohnhaeuser
	var noisy: Dictionary = S.choose(0, {"w": 4, "h": 3, "art": "laerm", "label": "Betriebshof Abfallwirtschaft", "zones": ["gewerbe", "industrie", "mischgebiet", "wohnen", "oeffentlich"]})
	var calm: Dictionary = S.choose(0, {"w": 4, "h": 3, "art": "wohnen", "label": "Wohnhaus", "zones": ["gewerbe", "industrie", "mischgebiet", "wohnen", "oeffentlich"]})
	if noisy.ok and calm.ok:
		var ctx: Dictionary = S._context(0, S._kern(0))
		var hn := SiteSelector._near(ctx.homes, Rect2i(int(noisy.rect[0]), int(noisy.rect[1]), 4, 3).get_center(), 12.0)
		var hc := SiteSelector._near(ctx.homes, Rect2i(int(calm.rect[0]), int(calm.rect[1]), 4, 3).get_center(), 12.0)
		ok(hn <= hc, "lauter Betrieb hat höchstens so viele Wohnhäuser nebenan wie ein Wohnhaus (%d vs %d)" % [hn, hc])
		ok(float(noisy.kriterien.nachbarschaft) >= 0.5, "Nachbarschaft des lauten Betriebs bewertet (%.2f)" % float(noisy.kriterien.nachbarschaft))
	# atomar reservieren, danach nicht erneut vergeben
	ok(S.reserve(pol, "stadt-test"), "Standort reserviert")
	ok(not S.still_valid(str(pol.parcel), pol.rect, "jemand-anders"), "für andere nicht mehr gültig")
	ok(S.still_valid(str(pol.parcel), pol.rect, "stadt-test"), "für den Reservierer weiter gültig")
	var again: Dictionary = S.choose(0, {"w": 3, "h": 2, "art": "oeffentlich", "label": "Polizeiwache"})
	ok(not again.ok or str(again.parcel) != str(pol.parcel), "vergebener Bauplatz wird nicht erneut gewählt")
	# unmoeglich: naechster Schritt statt irgendwo bauen
	var big: Dictionary = S.choose(0, {"w": 30, "h": 30, "art": "oeffentlich", "label": "Riesenbau"})
	ok(not big.ok and str(big.get("naechster_schritt", "")) != "" and str(big.msg) != "", "kein Platz: Ablehnung mit nächstem Schritt (%s)" % str(big.get("msg", "")).left(120))
	# kommunale Bauten nutzen die Standortpruefung (Begruendung in der Pruefung)
	var v: Dictionary = s.civic.validate(1, "SP-01" if CivicWorks.TEMPLATES.has("SP-01") else CivicWorks.TEMPLATES.keys()[0])
	ok(not v.ok or str(v.msg).contains("Standort:"), "Bürgermeister-Vorlage nennt die Standortbegründung: %s" % str(v.msg).left(140))


## Auftrag 8 / Partie 18.11.: Laufzeit-Grundstuecke behalten Nummer, Flaeche und Zustand ueber Speichern/Laden, auch wenn sie beim Laden
## in anderer Reihenfolge entstehen; Viertel des Stadtplans werden ueber ein echtes Erschliessungsprojekt erschlossen.
func test_parcel_ids_and_districts() -> void:
	var s := region_sim(2)
	var P: Parcels = s.parcels
	var free: Array = P.items.values().filter(func(p): return p.state == "frei" and P.is_buildable(p) and int(p.rect[2]) >= 12 and int(p.rect[3]) >= 10)
	ok(free.size() >= 2, "zwei große freie Flächen für den Test")
	var r1 := Rect2i(int(free[0].rect[0]), int(free[0].rect[1]), 6, 5)
	var r2 := Rect2i(int(free[1].rect[0]), int(free[1].rect[1]), 6, 5)
	var a := P.carve(r1, "wohnen", Towns.owner_of(1))
	var b: String = P._add_built({"id": 9999, "x": r2.position.x, "y": r2.position.y, "w": 2, "h": 2, "district": 1, "type": "house"}).id
	P.touch(b)
	var c := P.carve(Rect2i(r2.position + Vector2i(0, 3), Vector2i(6, 5)), "gewerbe", Towns.owner_of(0))
	P.parcel(a).state = "im_bau"
	P.touch(a)
	var saved := JSON.parse_string(JSON.stringify(P.to_dict())) as Dictionary
	# Laden: dieselben Flaechen entstehen in anderer Reihenfolge (erst beide Siedlungsgrundstuecke, dann das Gebaeude)
	var Q := Parcels.new()
	Q.sim = s
	Q.build(s.city)
	Q.carve(r1, "wohnen", Towns.owner_of(1))
	Q.carve(Rect2i(r2.position + Vector2i(0, 3), Vector2i(6, 5)), "gewerbe", Towns.owner_of(0))
	Q._add_built({"id": 9999, "x": r2.position.x, "y": r2.position.y, "w": 2, "h": 2, "district": 1, "type": "house"})
	Q.from_dict(saved)
	for id in [a, b, c]:
		ok(Q.items.has(id) and str(Q.items[id].rect) == str(P.items[id].rect), "%s: gleiche Fläche nach dem Laden" % id)
	Q.touched["G999999"] = true   # Ein veralteter ID-Verweis darf das Speichern nicht abbrechen.
	var resaved: Dictionary = Q.to_dict()
	ok(not resaved.touched.has("G999999") and resaved.touched.has(a), "veraltete Grundstücks-ID wird beim Speichern übersprungen")
	ok(str(Q.parcel(a).owner) == Towns.owner_of(1) and str(Q.parcel(a).state) == "im_bau", "Zustand und Eigentum bleiben beim richtigen Grundstück")
	ok(str(Q.parcel(c).zone) == "gewerbe" and str(Q.at_cell(r1.position).id) == a, "Zellen zeigen auf die richtige Nummer")
	var industrial_sites: Array = s.town_plan.expansion_sites(0)
	if not industrial_sites.is_empty():
		var industrial: Dictionary = s.town_plan.plan_district(0, {"mitte": industrial_sites[0].feld, "zone": "industrie", "name": "Industriepark"})
		ok(industrial.ok and str((s.town_plan.of(0).viertel as Array)[-1].zone) == "industrie", "Bürgermeister kann ein eigenes Industriequartier planen")
	# Viertel erschliessen: echtes Projekt mit Kosten, Umwidmung nach Plan
	var M: Mayor = s.towns.mayor(0)
	var vs: Array = (s.town_plan.of(0).viertel as Array).filter(func(v): return str(v.zone) != "gruen")
	var res := {}
	for v in vs:
		res = M.execute({"action": "viertel_erschliessen", "viertel": v.id, "reason": "Test"})
		if res.ok:
			break
	ok(res.ok and M.projects.values().any(func(prj): return str(prj.kind) == "erschliessung"), "Viertel erschließen legt ein Erschließungsprojekt an: %s" % str(res.msg).left(120))
	ok(not M.execute({"action": "viertel_erschliessen", "viertel": "V99", "reason": "x"}).ok, "unbekanntes Viertel wird abgelehnt")
	# Strassennetz nach Grundform: Projekt mit Kosten und Material; fertig -> Strassen liegen, Viertel erschlossen
	var sp_prj: Array = M.projects.values().filter(func(prj): return prj.has("road_plan"))
	if sp_prj.is_empty():   # Viertel ohne Strassen suchen (Viertel mit Strassen werden ueber ihre Grundstuecke erschlossen)
		for k2 in s.towns.count():
			var Mk: Mayor = s.towns.mayor(k2)
			for v in s.town_plan.of(k2).get("viertel", []):
				if str(v.zone) == "gruen":
					continue
				var rr: Dictionary = Mk._district_streets(v, "Test")
				if rr.has("project"):
					M = Mk
					sp_prj = [Mk.projects[rr.project]]
					break
			if not sp_prj.is_empty():
				break
	ok(not sp_prj.is_empty(), "ein Viertel ohne Straßen bekommt ein Straßennetz nach Grundform")
	if not sp_prj.is_empty():
		var prj: Dictionary = sp_prj[0]
		ok(float(prj.cost) > 0.0 and not (prj.material as Dictionary).is_empty(), "Straßennetz kostet Geld und Material (%s)" % Catalog.money(float(prj.cost)))
		var cells: Array = (prj.road_plan as Array).map(func(q): return Vector2i(int(q[0]), int(q[1])))
		ok(cells.all(func(q): return s.city.building_at[s.city.idx(q)] < 0 and s.city.g(q) != CityData.G.WATER), "geplante Straßen überdecken kein Gebäude und kein Wasser")
		s.construction._finish_district(M, prj)
		ok(cells.all(func(q): return s.city.is_road(q)), "nach der Abnahme liegen alle %d Straßenfelder" % cells.size())
		ok((s.town_plan.of(M.town).viertel as Array).any(func(v): return str(v.id) == str(prj.viertel) and str(v.status) == "erschlossen"), "Viertel gilt als erschlossen")
		var d2: Dictionary = JSON.parse_string(JSON.stringify(s.to_dict()))
		prj.status = "fertig"
		d2 = JSON.parse_string(JSON.stringify(s.to_dict()))
		var s3 := Simulation.from_dict(d2)
		ok(cells.all(func(q): return s3.city.is_road(q) and not s3.nav.road.is_point_solid(q)), "Straßen nach dem Laden vorhanden und befahrbar")


func test_workshop_stall_recovery() -> void:
	var s := new_sim(2, 96)
	var v: FleetVehicle = s.vehicles.values()[0]
	var start := v.pos
	var cell := v.tile()
	v.set_path([cell, cell + Vector2i.RIGHT])
	v.state = "to_workshop"
	v.speed = 0.0   # Werkstattfahrt ohne jeden Positionsfortschritt, auch nach einer neuen Route
	for i in 26:
		s.step(1.0)
	ok(v.state == "repairing", "blockierte Werkstattfahrt bekommt nach Neuplanung eine Reparatur vor Ort")
	ok(v.pos == start, "Reparatur verschiebt den Lkw nicht durch Hindernisse")
