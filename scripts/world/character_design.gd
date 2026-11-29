class_name CharacterDesign
extends RefCounted
## Ein einziges, dauerhaftes Erscheinungsbild pro Name fuer Kartenfigur und UI-Portraet.
## Weitere Merkmale koennen hinzukommen, ohne dass bestehende Spielstaende neue Felder brauchen.

const SKINS := [Color("f3d2b5"), Color("e8b98f"), Color("d29a6a"), Color("b07a4f"), Color("8a5a36"), Color("5e3b22")]
const HAIRS := [Color("2a1c14"), Color("4a2e1c"), Color("7a4a26"), Color("b07a3a"), Color("d8b25a"), Color("c0502a"), Color("8a8a8a"), Color("e8e4dc"), Color("3a2a5a"), Color("1e3a5a")]
const EYES := [Color("3a2a1c"), Color("2a4a7a"), Color("2a6a3a"), Color("5a5a5a")]
const BGS := [Color("1d2440"), Color("23324a"), Color("2a2238"), Color("1f3a3a"), Color("3a2a22")]
const PANTS := [Color("2d2a32"), Color("3b4a6b"), Color("4e3b2a"), Color("2f4f3a"), Color("555555"), Color("694d68")]
const ACCENTS := [Color("f3cf78"), Color("a9d9e3"), Color("e9aaa6"), Color("b4d99c"), Color("f6b46b"), Color("d3b5f2")]

static var _cache: Dictionary = {}


static func for_name(name: String) -> Dictionary:
	if _cache.has(name):
		return _cache[name]
	var h := absi(hash(name))
	var r := func(k: int, n: int) -> int: return absi(hash([h, k])) % n
	var design := {"skin": SKINS[r.call(1, SKINS.size())], "hair": HAIRS[r.call(2, HAIRS.size())],
		"style": r.call(3, 8), "beard": r.call(4, 6), "hat": r.call(5, 7), "glasses": r.call(6, 6),
		"earring": r.call(7, 5) == 0, "freckles": r.call(8, 5) == 0, "eye": EYES[r.call(9, EYES.size())],
		"collar": r.call(10, 3), "tie": r.call(11, 4), "bg": BGS[r.call(12, BGS.size())],
		"brow": r.call(13, 3), "head_w": 10 + r.call(14, 3), "phase": float(r.call(15, 100)) / 10.0,
		"pants": PANTS[r.call(16, PANTS.size())], "outfit": r.call(17, 10),
		"accent": ACCENTS[r.call(18, ACCENTS.size())], "accessory": r.call(19, 10),
		"gait": r.call(20, 5), "idle": r.call(21, 6), "talk": r.call(22, 5),
		"blink_ms": 2400 + r.call(23, 2100), "badge": r.call(24, 7)}
	_cache[name] = design
	return design
