class_name EkoFigure
extends RefCounted
## Pixelfigur eines Wesens (Benedikt 15.11.2026: "die KI-Spieler sehen lieblos aus, je Spielfigur eine gute animierte Pixelfigur,
## die je nach dem, was sie macht, interagiert"). Aussehen fest aus dem Namen (Haut, Frisur, Haarfarbe, Hose, Gesicht), Kleidung in
## der Spielerfarbe, Rolle sichtbar (Buergermeister: Zylinder und Amtskette; Unternehmer: Krawatte, Aktentasche; Ruestung: Helm und
## Brustpanzer; Waffe in der Hand). Animation nach Zustand: gehen, stehen (atmen, blinzeln), tragen, bauen, reden, untersuchen,
## angreifen, ausruhen, ausser Gefecht, Gewahrsam. Zeichnung in ganzen Pixeln (draw_rect), Ursprung an den Fuessen.

const OUTLINE := Color("#1b1b24")


static func look(name: String) -> Dictionary:
	return CharacterDesign.for_name(name)


## ctx: {ms, walking, facing (1/-1), action (letzte Handlung, frisch), out, custody, resting, talking, armor, weapon (Typ oder ""),
##       role ("buergermeister"|"unternehmer"|"frei"), carrying}
static func draw(n: CanvasItem, b: Dictionary, ctx: Dictionary) -> void:
	var L := look(str(b.name))
	var ms: int = ctx.ms
	var col: Color = b.color
	if bool(ctx.out):
		_lying(n, L, col, ms)
		return
	var f: int = ctx.facing
	var walking: bool = ctx.walking
	var resting: bool = ctx.resting
	var act: String = ctx.action
	var soul := str(b.get("seele", ""))
	var clock_ms := ms + int(float(L.phase) * 1000.0)
	var stride_time := 95.0 + float(L.gait) * 15.0
	if soul == "wachstum":
		stride_time *= 0.82
	elif soul == "kostenoptimierer":
		stride_time *= 1.14
	var step := sin(float(clock_ms) / stride_time) if walking else 0.0
	var idle_time := fmod(float(clock_ms), 3300.0 + float(L.idle) * 270.0)
	var idle_quirk := not walking and not resting and not bool(ctx.talking) and not bool(ctx.encounter) and idle_time < 850.0
	var bob := -absf(step) * (1.0 + float(L.gait % 2) * 0.4) if walking else roundf(sin(float(clock_ms) / 520.0) * 0.6)
	if idle_quirk and soul == "risikospieler":
		bob -= 1.0
	if bool(ctx.reacting):
		bob -= absf(sin(ms / 180.0))   # kleine, komische Schreckreaktion auf ein Gegenueber
	var sit := 4.0 if resting else 0.0
	var y0 := bob + sit
	# Beine
	if resting:
		_px(n, -4, -4, 3, 2, L.pants)
		_px(n, 1, -4, 3, 2, L.pants)
		_px(n, -5, -3, 2, 2, Color("#222"))
		_px(n, 3, -3, 2, 2, Color("#222"))
	else:
		var a := int(round(step * (2.0 + float(L.gait % 2))))   # individuelle Schrittweite
		_px(n, -3 + a, -7 + y0, 3, 6, L.pants)
		_px(n, 0 - a, -7 + y0, 3, 6, L.pants)
		_px(n, -3 + a + (1 if f > 0 else -1), -1 + y0, 3, 1, Color("#222"))   # Schuhe
		_px(n, 0 - a + (1 if f > 0 else -1), -1 + y0, 3, 1, Color("#222"))
		if walking and absf(step) > 0.7:   # kleine Staubfahne unter schnellen Schritten
			var dust := Color(0.9, 0.85, 0.68, 0.28 if soul == "kostenoptimierer" else 0.52)
			n.draw_circle(Vector2(-5.0 * f, 0.0), 1.2, dust)
			if soul == "wachstum" or int(L.gait) >= 3:
				n.draw_circle(Vector2(-8.0 * f, -1.0), 0.7, dust)
	# Koerper
	var armor: float = ctx.armor
	_px(n, -4, -16 + y0, 8, 9, col)
	_px(n, -4, -16 + y0, 8, 1, col.lightened(0.2))
	_px(n, 3 if f > 0 else -4, -16 + y0, 1, 9, col.darkened(0.25))
	# Die Firmenfarbe bleibt erkennbar, Schnitte und Accessoires unterscheiden einzelne Wesen.
	match int(L.outfit):
		0:  # Jacke mit hellem Revers
			_px(n, -3, -15 + y0, 2, 4, L.accent)
			_px(n, 1, -15 + y0, 2, 4, L.accent)
			_px(n, 0, -12 + y0, 1, 2, col.darkened(0.35))
		1:  # Lange Weste
			_px(n, -4, -13 + y0, 2, 8, col.darkened(0.2))
			_px(n, 2, -13 + y0, 2, 8, col.darkened(0.2))
			_px(n, -1, -15 + y0, 2, 6, L.accent)
		2:  # Mantel mit breitem Saum
			_px(n, -5, -15 + y0, 10, 11, col.darkened(0.12))
			_px(n, -5, -6 + y0, 10, 2, col.darkened(0.32))
			_px(n, -1, -14 + y0, 2, 8, L.accent)
		3:  # Kapuzenpullover mit Tasche
			_px(n, -5, -16 + y0, 10, 4, col.darkened(0.25))
			_px(n, -3, -10 + y0, 6, 3, L.accent)
		4:  # Arbeitsoverall und Schultergurte
			_px(n, -3, -13 + y0, 6, 7, col.darkened(0.18))
			_px(n, -3, -16 + y0, 2, 5, L.accent)
			_px(n, 1, -16 + y0, 2, 5, L.accent)
		5:  # Lockeres Oberteil und Umhaengetasche
			_px(n, -5, -15 + y0, 10, 9, col.lightened(0.08))
			_px(n, -4, -14 + y0, 1, 7, L.accent)
			_px(n, 3, -9 + y0, 4, 5, Color("#8f6240"))
		6:  # Gestreifter Pullover
			_px(n, -4, -15 + y0, 8, 2, L.accent)
			_px(n, -4, -11 + y0, 8, 1, L.accent.darkened(0.1))
			_px(n, -4, -7 + y0, 8, 1, L.accent)
		7:  # Schicker Blazer
			_px(n, -5, -16 + y0, 10, 10, col.darkened(0.18))
			_px(n, -3, -15 + y0, 3, 5, L.accent)
			_px(n, 1, -15 + y0, 3, 5, L.accent)
			_px(n, 0, -9 + y0, 1, 1, Color("#f8e3b4"))
		8:  # Regenmantel mit hellen Knoepfen
			_px(n, -5, -16 + y0, 10, 12, col.lightened(0.08))
			_px(n, -1, -14 + y0, 2, 10, col.darkened(0.2))
			for q in 3:
				_px(n, 1, -13 + q * 3 + y0, 1, 1, L.accent)
		9:  # Kurze Collegejacke
			_px(n, -5, -16 + y0, 10, 5, col.darkened(0.22))
			_px(n, -4, -8 + y0, 8, 2, L.accent)
			_px(n, -1, -14 + y0, 2, 5, L.accent.lightened(0.25))
	if armor > 0.0:   # Brustpanzer
		_px(n, -3, -15 + y0, 6, 6, Color("#9aa3ad"))
		_px(n, -3, -15 + y0, 6, 1, Color("#cfd6dd"))
	match str(ctx.role):
		"unternehmer":
			_px(n, -1, -15 + y0, 2, 1, Color.WHITE)
			_px(n, 0 if f > 0 else -1, -14 + y0, 1, 4, Color("#a31d1d"))   # Krawatte
		"buergermeister":   # Amtskette (V-Form mit Anhaenger)
			for p in [Vector2i(-3, 0), Vector2i(-2, 1), Vector2i(-1, 2), Vector2i(0, 2), Vector2i(1, 1), Vector2i(2, 0)]:
				_px(n, p.x, -15 + y0 + p.y, 1, 1, Color("#f2c94c"))
			_px(n, -1, -12 + y0, 2, 2, Color("#f2c94c"))
	if armor <= 0.0:
		_accessory(n, L, col, y0, f)
	# Arme (je nach Taetigkeit)
	var arm_col := col.darkened(0.1)
	var hand: Color = L.skin
	var front_x := 4 if f > 0 else -6
	var back_x := -6 if f > 0 else 4
	if bool(ctx.custody):   # Handschellen vor dem Bauch
		_px(n, -3, -11 + y0, 6, 2, arm_col)
		_px(n, -1, -10 + y0, 2, 1, Color("#cccccc"))
	elif bool(ctx.carrying):   # Arme hoch, Last ueber dem Kopf
		_px(n, -6, -22 + y0, 2, 7, arm_col)
		_px(n, 4, -22 + y0, 2, 7, arm_col)
	elif act == "Place" or act == "Bauwerk":   # Hammer schwingen
		var up := sin(ms / 70.0) > 0.0
		_px(n, back_x, -15 + y0, 2, 6, arm_col)
		_px(n, front_x, (-19 if up else -14) + y0, 2, 6, arm_col)
		_px(n, front_x + (2 if f > 0 else -3), (-21 if up else -12) + y0, 3, 2, Color("#6b6b6b"))
		_px(n, front_x + (1 if f > 0 else 0), (-20 if up else -13) + y0, 1, 4, Color("#8b5a2b"))
	elif act == "Attack":   # Schlag mit Blitz
		var hit := (ms / 90) % 3
		_px(n, back_x, -15 + y0, 2, 6, arm_col)
		_px(n, front_x + hit * f, -16 + y0, 4, 2, arm_col)
		n.draw_circle(Vector2(front_x + (7 + hit) * f, -15 + y0), 2.0 + hit, Color(1.0, 0.9, 0.3, 0.8))
	elif act == "Inspect":   # Lupe vor dem Auge
		_px(n, back_x, -15 + y0, 2, 6, arm_col)
		_px(n, front_x, -20 + y0, 2, 5, arm_col)
		n.draw_arc(Vector2(front_x + 3 * f, -22 + y0), 2.5, 0.0, TAU, 10, Color("#8a6d3b"), 1.0)
		n.draw_circle(Vector2(front_x + 3 * f, -22 + y0), 1.8, Color(0.7, 0.9, 1.0, 0.6))
	elif bool(ctx.encounter):   # die Persoenlichkeit praegt die Begruessung
		_px(n, back_x, -15 + y0, 2, 6, arm_col)
		var wave := int(round(sin(float(clock_ms) / 120.0) * 2.0))
		var hello_y := -21.0 + float(wave)
		if soul == "kostenoptimierer":
			hello_y = -14.0 + float(wave) * 0.5   # knapper Haendedruck
		elif soul == "buergermeister":
			hello_y = -24.0 + float(wave) * 0.4   # Hutgruessen
		elif soul == "wachstum":
			hello_y = -23.0 + float(wave)   # energische Faust
		var outer_x := 8 if f > 0 else -10
		n.draw_line(Vector2(front_x + f, -13 + y0), Vector2(outer_x + 1, hello_y + 5 + y0), arm_col, 2.0)
		_px(n, outer_x, hello_y + y0, 2, 6, arm_col)
		_px(n, outer_x - 1, hello_y - 3.0 + y0, 4, 3, hand)
		if soul == "risikospieler":
			_px(n, back_x - f, -12 + y0 - wave, 3, 2, hand)   # freches Schulterzucken
	elif bool(ctx.talking):   # eigene Sprechgeste je Figur
		_px(n, back_x, -15 + y0, 2, 6, arm_col)
		var g := int(round(sin(float(clock_ms) / (135.0 + float(L.talk) * 14.0)) * 2.0))
		match int(L.talk):
			0:  # deutet auf sein Gegenueber
				_px(n, front_x, -15 + y0 - g, 5, 2, arm_col)
				_px(n, front_x + 4, -15 + y0 - g, 2, 2, hand)
			1:  # erzaehlt mit offener Hand
				_px(n, front_x, -17 + y0 - g, 2, 6, arm_col)
				_px(n, front_x - 1, -19 + y0 - g, 4, 2, hand)
			2:  # Hand am Kinn
				_px(n, front_x, -18 + y0 + g, 2, 7, arm_col)
				_px(n, front_x - f, -20 + y0 + g, 2, 2, hand)
			3:  # beide Haende bewegen sich
				_px(n, front_x, -17 + y0 - g, 2, 6, arm_col)
				_px(n, back_x, -17 + y0 + g, 2, 6, arm_col)
				_px(n, front_x, -18 + y0 - g, 2, 2, hand)
				_px(n, back_x, -18 + y0 + g, 2, 2, hand)
			_:  # kleine rhythmische Betonung
				_px(n, front_x, -16 + y0 - g, 2, 6, arm_col)
				_px(n, front_x, -17 + y0 - g, 2, 2, hand)
	elif walking:
		var s := int(round(step * 2.0))
		_px(n, -6, -15 + y0 + s, 2, 6, arm_col)
		_px(n, 4, -15 + y0 - s, 2, 6, arm_col)
		_px(n, -6, -10 + y0 + s, 2, 2, hand)
		_px(n, 4, -10 + y0 - s, 2, 2, hand)
		if str(ctx.role) == "unternehmer":   # Aktentasche
			_px(n, front_x - (1 if f < 0 else 0), -9 + y0 - s, 3, 3, Color("#4a2f1a"))
	elif idle_quirk:
		_idle_gesture(n, L, arm_col, hand, y0, f, soul, clock_ms)
	else:
		_px(n, -6, -15 + y0, 2, 7, arm_col)
		_px(n, 4, -15 + y0, 2, 7, arm_col)
		_px(n, -6, -9 + y0, 2, 2, hand)
		_px(n, 4, -9 + y0, 2, 2, hand)
	# Waffe in der Hand
	var wt: String = ctx.weapon
	if wt != "" and act != "Attack" and not bool(ctx.carrying):
		var wx := 5 if f > 0 else -7
		match wt:
			"nahkampf":
				_px(n, wx, -16 + y0, 1, 7, Color("#c0c6cc"))
				_px(n, wx - 1, -10 + y0, 3, 1, Color("#8b5a2b"))
			"fernkampf":
				_px(n, wx - (2 if f < 0 else 0), -11 + y0, 4, 2, Color("#333"))
			"sprengsatz":
				n.draw_circle(Vector2(wx + 1, -9 + y0), 2.0, Color("#222"))
				_px(n, wx + 1, -12 + y0, 1, 2, Color("#e6a23c"))
			"atom":
				_px(n, wx - 1, -12 + y0, 4, 4, Color("#4b5320"))
				_px(n, wx, -11 + y0, 2, 2, Color("#f2e600"))
	# Ein Kopf, dieselben Merkmale wie im grossen Portraet; Breite, Augenfarbe und Mimik variieren.
	var extra := int(L.head_w) - 10
	var hx := -5 - int(extra / 2)
	_px(n, hx, -25 + y0, 10 + extra, 9, L.skin)
	_px(n, hx + (9 + extra if f > 0 else 0), -25 + y0, 1, 9, L.skin.darkened(0.15))
	_px(n, hx + 1, -17 + y0, 8 + extra, 1, L.skin.darkened(0.08))   # Kinnschatten
	var blink := fmod(float(clock_ms), float(L.blink_ms)) < 125.0
	var wink := soul == "risikospieler" and fmod(float(clock_ms), 5100.0) < 180.0
	var glance := 1 if f > 0 else -1
	var reacting: bool = ctx.reacting
	var talking: bool = ctx.talking
	var brow_l := -1 if reacting or soul == "netzwerker" else (1 if soul == "kostenoptimierer" else 0)
	var brow_r := 1 if reacting or soul == "risikospieler" else 0
	_px(n, -4, -24 + y0 + brow_l, 3, 1, L.hair.darkened(0.25))
	_px(n, 1, -24 + y0 + brow_r, 3, 1, L.hair.darkened(0.25))
	if resting or blink:
		_px(n, -4, -21 + y0, 3, 1, OUTLINE)
		_px(n, 1, -21 + y0, 3, 1, OUTLINE)
	else:
		_px(n, -4, -22 + y0, 3, 3 if reacting else 2, Color.WHITE)
		if wink:
			_px(n, 1, -21 + y0, 3, 1, OUTLINE)
		else:
			_px(n, 1, -22 + y0, 3, 3 if reacting else 2, Color.WHITE)
			_px(n, 3 if f > 0 else 1, -21 + y0, 1, 2, L.eye)
		_px(n, -2 if f > 0 else -4, -21 + y0, 1, 2, L.eye)
		_px(n, -4, -22 + y0, 1, 1, Color.WHITE)
	if int(L.glasses) == 1:
		_px(n, -5, -22 + y0, 10, 1, Color("#30343c"))
		_px(n, 0, -21 + y0, 1, 1, Color("#30343c"))
	elif int(L.glasses) == 2:
		_px(n, -4, -22 + y0, 3, 2, Color("#252932"))
		_px(n, 1, -22 + y0, 3, 2, Color("#252932"))
		_px(n, -1, -22 + y0, 2, 1, Color("#252932"))
	if bool(L.freckles):
		_px(n, -4, -19 + y0, 1, 1, L.skin.darkened(0.25))
		_px(n, 3, -19 + y0, 1, 1, L.skin.darkened(0.25))
	_px(n, 0, -20 + y0, 1, 1, L.skin.darkened(0.16))   # kleine Nase
	if bool(L.earring):
		_px(n, hx + 10 + extra, -18 + y0, 1, 2, L.accent)
	match int(L.beard):
		1:
			_px(n, -4, -17 + y0, 8, 2, L.hair)
		2:
			_px(n, -2, -18 + y0, 4, 1, L.hair)
		3:
			_px(n, -4, -17 + y0, 2, 1, L.hair.lightened(0.25))
			_px(n, 2, -17 + y0, 2, 1, L.hair.lightened(0.25))
	var lip := Color("#793c3c")
	var mouth_open := (talking and (clock_ms / 130) % 2 == 0) or reacting
	if mouth_open:
		_px(n, -1 + glance, -19 + y0, 2, 3 if reacting else 2, lip)
	elif soul == "netzwerker" or bool(ctx.encounter):
		_px(n, -2 + glance, -18 + y0, 4, 1, lip)
		_px(n, -2 + glance, -19 + y0, 1, 1, lip)
		_px(n, 1 + glance, -19 + y0, 1, 1, lip)
	elif soul == "risikospieler":
		_px(n, -2 + glance, -18 + y0, 3, 1, lip)
		_px(n, 1 + glance, -19 + y0, 1, 1, lip)
	else:
		_px(n, -1 + glance, -18 + y0, 2 if soul == "kostenoptimierer" else 3, 1, lip)
	if soul == "kostenoptimierer" and act != "" and str(b.get("entscheidung", {}).get("status", "")) == "gescheitert":
		_px(n, hx - 1, -19 + y0, 1, 2, Color("#8fceef"))   # komischer Schweissperle nach Fehlschlag
	# Haare / Kopfbedeckung
	if armor > 0.0:
		_px(n, -5, -26 + y0, 10, 3, Color("#8a939c"))
		_px(n, -5, -26 + y0, 10, 1, Color("#cfd6dd"))
	elif str(ctx.role) == "buergermeister":
		var brim := Color("#24242a").lerp(col.darkened(0.55), 0.3)
		var crown_top := -31.0 - float(int(L.badge) % 2)
		_px(n, -5, -25 + y0, 10, 1, brim)
		_px(n, -3, crown_top + y0, 6, -25.0 - crown_top, brim)
		_px(n, -3, -27 + y0, 6, 1, L.accent)
		_px(n, -1, crown_top + 1 + y0, 2, 1, L.accent.lightened(0.3))
	else:
		match int(L.style):
			0:   # kurz
				_px(n, -4, -25 + y0, 8, 2, L.hair)
			1:   # lang
				_px(n, -4, -25 + y0, 8, 2, L.hair)
				_px(n, -5, -24 + y0, 2, 7, L.hair)
				_px(n, 3, -24 + y0, 2, 7, L.hair)
			2:   # Dutt
				_px(n, -4, -25 + y0, 8, 2, L.hair)
				_px(n, -2, -29 + y0, 4, 4, L.hair)
			3:   # Locken
				for i in 5:
					_px(n, -5 + i * 2, -26 + y0 + (i % 2), 2, 2, L.hair)
			4:   # Glatze mit Kranz
				_px(n, -4, -22 + y0, 1, 3, L.hair)
				_px(n, 3, -22 + y0, 1, 3, L.hair)
			5:   # Pferdeschwanz, schwingt beim Gehen
				_px(n, -4, -25 + y0, 8, 2, L.hair)
				var sw := int(round(step * 2.0))
				_px(n, (-6 if f > 0 else 4) + sw, -23 + y0, 2, 5, L.hair)
			6:   # Irokese
				_px(n, -2, -30 + y0, 4, 7, L.hair)
			7:   # Seitenscheitel
				_px(n, -5, -26 + y0, 9, 2, L.hair)
				_px(n, -5, -24 + y0, 2, 4, L.hair)
		match int(L.hat):
			1:  # Kappe
				_px(n, -6, -27 + y0, 12, 2, col)
				_px(n, 3 if f > 0 else -7, -25 + y0, 4, 1, col.darkened(0.3))
			2:  # Bauhelm
				_px(n, -6, -28 + y0, 12, 4, Color("#f2c14e"))
				_px(n, -7, -25 + y0, 14, 1, Color("#c8961f"))
			3:  # Bommelmuetze
				_px(n, -6, -28 + y0, 12, 4, col.lightened(0.2))
				_px(n, -1, -30 + y0, 2, 2, L.accent)
			4:  # Filzhut
				_px(n, -7, -26 + y0, 14, 1, Color("#26262b"))
				_px(n, -5, -30 + y0, 10, 4, Color("#33343a"))
				_px(n, -5, -27 + y0, 10, 1, col)
	_draw_emote(n, L, soul, ctx, idle_quirk, clock_ms, y0)
	if resting:   # Zzz
		var zp := fmod(ms / 1200.0, 1.0)
		n.draw_string(ThemeDB.fallback_font, Vector2(4 + zp * 6, -26 - zp * 10), "z", HORIZONTAL_ALIGNMENT_LEFT, -1, 7, Color(1, 1, 1, 1.0 - zp))
	if bool(ctx.custody):
		n.draw_string(ThemeDB.fallback_font, Vector2(-3, -34), "!", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, Color("#4aa3ff"))


static func _draw_emote(n: CanvasItem, L: Dictionary, soul: String, ctx: Dictionary, idle_quirk: bool, clock_ms: int, y0: float) -> void:
	var lift := float((clock_ms / 180) % 2)
	var x := 9.0
	var y := -33.0 + y0 - lift
	if bool(ctx.encounter):
		match soul:
			"netzwerker":  # kleines Herz
				_px(n, x, y, 2, 2, Color("#f77b96"))
				_px(n, x + 3, y, 2, 2, Color("#f77b96"))
				_px(n, x + 1, y + 2, 3, 2, Color("#f77b96"))
				_px(n, x + 2, y + 4, 1, 1, Color("#f77b96"))
			"kostenoptimierer":  # Muenze
				n.draw_arc(Vector2(x + 2, y + 2), 2.2, 0.0, TAU, 12, Color("#f5d776"), 1.0)
				_px(n, x + 2, y + 1, 1, 3, Color("#f5d776"))
			"risikospieler":
				n.draw_string(ThemeDB.fallback_font, Vector2(x, y + 5), "?", HORIZONTAL_ALIGNMENT_LEFT, -1, 9, L.accent)
			_:
				_px(n, x + 2, y, 1, 6, L.accent)
				_px(n, x, y + 2, 5, 1, L.accent)
				_px(n, x + 1, y + 1, 3, 3, Color(1, 1, 1, 0.45))
	elif bool(ctx.talking) and fmod(float(clock_ms), 620.0) < 310.0:
		_px(n, x, -19 + y0, 1, 2, L.accent)
		_px(n, x + 3, -21 + y0, 1, 3, L.accent)
	elif idle_quirk and int(L.idle) == 4:
		_px(n, x, y + 3, 2, 2, Color(1, 1, 1, 0.65))
		_px(n, x + 3, y + 1, 2, 2, Color(1, 1, 1, 0.75))
		_px(n, x + 6, y - 1, 3, 3, Color(1, 1, 1, 0.85))


static func _accessory(n: CanvasItem, L: Dictionary, col: Color, y0: float, f: int) -> void:
	match int(L.accessory):
		0:  # seidiger Schal
			_px(n, -4, -16 + y0, 8, 2, L.accent)
			_px(n, 2 if f > 0 else -3, -15 + y0, 2, 5, L.accent)
		1:  # kleine Blume am Revers
			_px(n, 2 if f > 0 else -3, -13 + y0, 2, 2, L.accent)
			_px(n, 3 if f > 0 else -2, -11 + y0, 1, 2, Color("#5b8e58"))
		2:  # Taschenuhr und Kette
			_px(n, -3, -10 + y0, 3, 1, L.accent)
			_px(n, -1, -9 + y0, 1, 2, L.accent)
		3:  # Hosentraeger
			_px(n, -3, -16 + y0, 1, 8, L.accent)
			_px(n, 2, -16 + y0, 1, 8, L.accent)
		4:  # Tasche ueber der Schulter
			_px(n, -3 if f > 0 else 2, -15 + y0, 1, 8, L.accent)
			_px(n, 4 if f > 0 else -7, -9 + y0, 3, 4, col.darkened(0.35))
		5:  # Armbanduhr
			_px(n, 4 if f > 0 else -5, -9 + y0, 2, 1, L.accent)
		6:  # farbige Schulterklappe
			_px(n, -5, -16 + y0, 3, 1, L.accent)
			_px(n, 2, -16 + y0, 3, 1, L.accent)
		7:  # Fliege
			_px(n, -3, -15 + y0, 2, 2, L.accent)
			_px(n, 1, -15 + y0, 2, 2, L.accent)
		8:  # Werkzeugtasche
			_px(n, 3 if f > 0 else -6, -8 + y0, 3, 4, L.accent.darkened(0.35))
			_px(n, 4 if f > 0 else -5, -9 + y0, 1, 2, Color("#b8bec4"))
		_:  # Stern-Abzeichen
			_px(n, 2 if f > 0 else -3, -13 + y0, 2, 2, L.accent)
			_px(n, 3 if f > 0 else -2, -14 + y0, 1, 4, L.accent)


static func _idle_gesture(n: CanvasItem, L: Dictionary, arm: Color, hand: Color, y0: float, f: int, soul: String, clock_ms: int) -> void:
	var kind := int(L.idle)
	match soul:
		"kostenoptimierer": kind = 4
		"wachstum": kind = 2
		"netzwerker": kind = 1
		"risikospieler": kind = 3
		"buergermeister": kind = 5
	var front := 4 if f > 0 else -6
	var back := -6 if f > 0 else 4
	_px(n, back, -15 + y0, 2, 7, arm)
	_px(n, back, -9 + y0, 2, 2, hand)
	match kind:
		0:  # Hand in der Huefte
			_px(n, front, -13 + y0, 2, 5, arm)
			_px(n, front - f, -10 + y0, 3, 2, hand)
		1:  # gruessendes Minizwinkern
			_px(n, front, -20 + y0, 2, 7, arm)
			_px(n, front, -22 + y0, 2, 2, hand)
		2:  # selbstbewusstes Faustpumpen
			_px(n, front, -19 + y0, 2, 7, arm)
			_px(n, front, -21 + y0 - float((clock_ms / 110) % 2), 2, 2, hand)
		3:  # laessiges Schulterzucken
			_px(n, front, -14 + y0, 2, 5, arm)
			_px(n, front - f, -13 + y0, 3, 2, hand)
		4:  # nachdenklich am Kinn
			_px(n, front, -18 + y0, 2, 8, arm)
			_px(n, front - f, -20 + y0, 2, 2, hand)
		_:  # ordnet den Kragen
			_px(n, front, -17 + y0, 2, 6, arm)
			_px(n, front - f, -18 + y0, 2, 2, hand)


## Fahrer hinter der Scheibe (Benedikt 18.11.2026: "wie sie mit dem Fahrzeug faehrt ... muss wesentlich besser und detaillierter
## werden"). Ursprung = Kopfmitte auf dem Fahrersitz (EkoView.DRIVER_SEAT). dir wie die Fahrzeugbilder: 0 rechts unten, 1 links unten
## (Gesicht sichtbar), 2 links oben, 3 rechts oben (Hinterkopf durch die Rueckscheibe). Lenkrad mit beiden Haenden, lenkt bei
## Richtungswechseln (steer -1..1) sichtbar ein, der Kopf wippt mit der Federung, schaut ab und zu zur Seite, blinzelt, spricht.
static func draw_driver(n: CanvasItem, b: Dictionary, dir: int, ms: int, steer: float, boss: bool) -> void:
	var L := look(str(b.name))
	var col: Color = b.color
	var front := dir <= 1
	var f := 1 if dir == 0 or dir == 3 else -1
	var clock_ms := ms + int(float(L.phase) * 1000.0)
	var bob := roundf(sin(float(clock_ms) / (88.0 + float(L.gait) * 8.0)) * 0.6)
	var talking := float(b.get("say_left", 0.0)) > 0.0 and str(b.get("say", "")) != ""
	var look_t := (clock_ms / 100) % 60
	var glance := 0 if look_t < 46 else (f * -1 if look_t < 53 else f)   # schaut kurz in den Spiegel und zur Seite
	var robot := str(b.get("art", "mensch")) == "roboter"
	# Oberkoerper und Schultern (Sitzlehne dahinter)
	_px(n, -6, 2 + bob, 12, 6, Color("#2b2d33"))
	_px(n, -5, 3 + bob, 10, 5, col)
	_px(n, -5, 3 + bob, 10, 1, col.lightened(0.2))
	if int(L.outfit) in [0, 1, 2]:
		_px(n, -3, 4 + bob, 2, 3, L.accent)
		_px(n, 1, 4 + bob, 2, 3, L.accent)
	if boss and front:   # Hemdkragen und Krawatte
		_px(n, -1, 3 + bob, 2, 1, Color.WHITE)
		_px(n, (0 if f > 0 else -1), 4 + bob, 1, 3, Color("#a31d1d"))
	if int(b.get("amt", -1)) >= 0 and front:
		_px(n, -2, 4 + bob, 4, 1, Color("#f2c94c"))
	# Kopf
	if robot:
		var robot_metal := Color("#a8e6cf").lerp(col.lightened(0.25), 0.28)
		var robot_eye := Color("#6ff3ff").lerp(L.accent, 0.35)
		_px(n, -5, -5 + bob, 10, 8, robot_metal)
		_px(n, -4, -4 + bob, 8, 5, Color("#10202a") if front else robot_metal.darkened(0.18))
		if front:
			_px(n, -3 + glance, -3 + bob, 2, 2, robot_eye)
			_px(n, 1 + glance, -3 + bob, 2, 2, robot_eye)
		var pulse := 0.5 + 0.5 * sin(float(clock_ms) / 250.0)
		if int(L.accessory) % 3 == 1:
			for x in [-3.0, 3.0]:
				_px(n, x, -8 + bob, 1, 3, robot_metal.darkened(0.55))
				n.draw_circle(Vector2(x + 0.5, -8.5 + bob), 1.1, robot_eye.lerp(Color.WHITE, pulse * 0.4))
		else:
			_px(n, 0, -8 + bob, 1, 3, robot_metal.darkened(0.55))
			n.draw_circle(Vector2(0.5, -8.5 + bob), 1.3, robot_eye.lerp(Color.WHITE, pulse * 0.4))
	else:
		_px(n, -4, -5 + bob, 8, 8, L.skin)
		if front:
			_px(n, (3 if f > 0 else -4), -5 + bob, 1, 8, (L.skin as Color).darkened(0.15))
			var ex := (1 if f > 0 else -2) + glance
			if fmod(float(clock_ms), float(L.blink_ms)) < 125.0:
				_px(n, ex - 1, -1 + bob, 4, 1, OUTLINE)
			else:
				_px(n, ex - 1, -2 + bob, 2, 2, Color.WHITE)
				_px(n, ex + 2, -2 + bob, 2, 2, Color.WHITE)
				_px(n, ex + (1 if f > 0 else -1), -1 + bob, 1, 1, L.eye)
				_px(n, ex + 3 if f > 0 else ex + 2, -1 + bob, 1, 1, L.eye)
			if int(L.glasses) == 1:
				_px(n, ex - 2, -2 + bob, 6, 1, Color(0.2, 0.2, 0.25, 0.8))
			elif int(L.glasses) == 2:
				_px(n, ex - 2, -2 + bob, 7, 2, Color("#252932"))
			_px(n, ex, 1 + bob, 2, 2 if talking and (clock_ms / 140) % 2 == 0 else 1, Color("#7a2e2e"))
			if int(L.beard) == 1:
				_px(n, -3, 2 + bob, 6, 1, L.hair)
			elif int(L.beard) == 2:
				_px(n, -2, 1 + bob, 4, 1, L.hair)
		# Haare: von vorn nur oben, von hinten der ganze Hinterkopf
		if int(b.get("amt", -1)) >= 0:
			_px(n, -4, -6 + bob, 8, 1, Color("#111"))
			_px(n, -3, -10 + bob, 6, 4, Color("#111"))
		elif front:
			match int(L.style):
				4:  # Glatze
					_px(n, -4, -3 + bob, 1, 3, L.hair)
					_px(n, 3, -3 + bob, 1, 3, L.hair)
				3:  # Locken
					for i in 5:
						_px(n, -5 + i * 2, -7 + bob + (i % 2), 2, 2, L.hair)
				2:  # Dutt
					_px(n, -4, -6 + bob, 8, 2, L.hair)
					_px(n, -2, -9 + bob, 4, 3, L.hair)
				6:  # Irokese
					_px(n, -2, -10 + bob, 4, 6, L.hair)
				_:
					_px(n, -4, -6 + bob, 8, 2, L.hair)
		else:
			_px(n, -4, -6 + bob, 8, 7 if int(L.style) != 4 else 3, L.hair)
			if int(L.style) == 5:
				_px(n, -1, 1 + bob, 2, 3, L.hair)
		if front and int(L.hat) in [1, 2, 3, 4] and int(b.get("amt", -1)) < 0:
			var hat_col: Color = col if int(L.hat) != 2 else Color("#f2c14e")
			_px(n, -5, -8 + bob, 10, 3, hat_col)
			_px(n, 3 if f > 0 else -6, -6 + bob, 3, 1, hat_col.darkened(0.2))
	# Lenkrad und Haende (von vorn sichtbar; lenkt bei Richtungswechseln ein, kleine Korrekturen im Gelaende)
	var turn := steer + sin(ms / 260.0) * 0.15
	if front:
		var wc := Vector2(f * 2.0, 7.0 + bob)
		n.draw_arc(wc, 4.5, PI + 0.3, TAU - 0.3, 10, Color("#1b1b1f"), 1.6)
		var hl := wc + Vector2(-4, -1).rotated(turn * 0.6)
		var hr := wc + Vector2(4, -1).rotated(turn * 0.6)
		_px(n, hl.x - 1, hl.y - 1, 2, 2, L.skin)
		_px(n, hr.x - 1, hr.y - 1, 2, 2, L.skin)
		_px(n, -6, 4 + bob, 2, 3, col.darkened(0.1))
		_px(n, 4, 4 + bob, 2, 3, col.darkened(0.1))
	else:   # von hinten: Ellbogen wandern mit dem Lenken
		var el := int(round(turn * 2.0))
		_px(n, -7, 4 + bob - el, 2, 3, col.darkened(0.15))
		_px(n, 5, 4 + bob + el, 2, 3, col.darkened(0.15))
	# Scheibe davor: leichte Toenung und ein wandernder Lichtreflex
	n.draw_rect(Rect2(-7, -9, 14, 18), Color(0.55, 0.75, 0.95, 0.12))
	var gl := fmod(ms / 2600.0, 1.0) * 22.0 - 11.0
	n.draw_line(Vector2(gl - 3, 8), Vector2(gl + 3, -8), Color(1, 1, 1, 0.18), 1.5)


## Ausser Gefecht: liegend, blass, Sterne kreisen.
static func _lying(n: CanvasItem, L: Dictionary, col: Color, ms: int) -> void:
	var grey := col.lerp(Color("#777777"), 0.5)
	_px(n, -10, -4, 7, 3, L.pants)
	_px(n, -3, -5, 9, 4, grey)
	_px(n, 6, -6, 6, 5, (L.skin as Color).lerp(Color("#bbbbbb"), 0.4))
	_px(n, 8, -5, 1, 1, OUTLINE)
	for i in 3:
		var a := ms / 300.0 + i * TAU / 3.0
		n.draw_string(ThemeDB.fallback_font, Vector2(9 + cos(a) * 6, -9 + sin(a) * 2), "*", HORIZONTAL_ALIGNMENT_LEFT, -1, 7, Color("#ffe27a"))


static func _px(n: CanvasItem, x: float, y: float, w: float, h: float, c: Color) -> void:
	n.draw_rect(Rect2(round(x), round(y), w, h), c)
