extends SceneTree
## Vorschau der KI-Figuren und ihrer Animationen:
## Godot --path . -s res://tools/preview_characters.gd -- C:/Temp/figuren.png

const PEOPLE := [
	["Greta", "kostenoptimierer", Color("#df655b")],
	["Viktor", "wachstum", Color("#5fb3d9")],
	["Mira", "netzwerker", Color("#65c47b")],
	["Jaro", "risikospieler", Color("#d8aa45")],
	["Monika Winter", "buergermeister", Color("#b98ad9")],
	["Kian", "", Color("#52c1bb")],
	["Lumo", "lumo", Color("#65d9b8"), "roboter"],
]
const STATES := ["wartet", "geht", "spricht", "trifft"]


class FigureSample extends Node2D:
	var being: Dictionary
	var state := "wartet"
	var now_ms := 0

	func _draw() -> void:
		EkoFigure.draw(self, being, {"ms": now_ms, "walking": state == "geht", "facing": 1,
			"action": "", "out": false, "custody": false, "resting": false,
			"talking": state == "spricht", "encounter": state == "trifft", "reacting": state == "trifft",
			"armor": 0.0, "weapon": "", "role": "buergermeister" if being.seele == "buergermeister" else "unternehmer",
			"carrying": false})


class RobotSample extends EkoView.BeingNode:
	var sample_b: Dictionary

	func _draw() -> void:
		_draw_robot(sample_b)


class Backdrop extends Node2D:
	func _draw() -> void:
		draw_rect(Rect2(0, 0, 1092, 574), Color("#25333b"))
		for col in 7:
			var x := float(col * 156)
			draw_rect(Rect2(x + 5, 5, 146, 564), Color("#34494b") if col % 2 == 0 else Color("#3b4d48"))
			for row in 4:
				var y := float(116 + row * 112)
				draw_rect(Rect2(x + 12, y, 132, 106), Color("#75a86d"))
				draw_rect(Rect2(x + 12, y + 81, 132, 25), Color("#5c975f"))
				draw_line(Vector2(x + 12, y + 105), Vector2(x + 144, y + 105), Color("#456b52"), 2)


func _initialize() -> void:
	call_deferred("render_preview")


func render_preview() -> void:
	var viewport := SubViewport.new()
	viewport.size = Vector2i(1092, 574)
	viewport.render_target_update_mode = SubViewport.UPDATE_ALWAYS
	root.add_child(viewport)
	viewport.add_child(Backdrop.new())
	for col in PEOPLE.size():
		var sample: Array = PEOPLE[col]
		var being := {"name": str(sample[0]), "seele": str(sample[1]), "color": sample[2]}
		if sample.size() >= 4 and str(sample[3]) == "roboter":
			var bot := RobotSample.new()
			bot.sample_b = {"name": sample[0], "color": sample[2], "seele": sample[1], "mover": Mover.new(),
				"rest_left": 0.0, "say_left": 0.0, "say": "", "akku": 100.0, "encounter_left": 0.0}
			bot.position = Vector2(col * 156 + 59, 85)
			bot.scale = Vector2(2.2, 2.2)
			viewport.add_child(bot)
		else:
			var face := PortraitArt.new()
			face.position = Vector2(col * 156 + 17, 12)
			face.size = Vector2(82, 82)
			face.setup(str(sample[0]), sample[2], str(sample[1]))
			viewport.add_child(face)
		var name_label := Label.new()
		name_label.position = Vector2(col * 156 + 13, 94)
		name_label.add_theme_font_size_override("font_size", 12)
		name_label.text = str(sample[0])
		viewport.add_child(name_label)
		for row in STATES.size():
			var figure: Node2D
			if sample.size() >= 4 and str(sample[3]) == "roboter":
				var bot := RobotSample.new()
				var mover := Mover.new()
				if STATES[row] == "geht":
					mover.set_path([Vector2i.ZERO, Vector2i.ONE])
				bot.sample_b = {"name": sample[0], "color": sample[2], "seele": sample[1], "mover": mover,
					"rest_left": 0.0, "say_left": 8.0 if STATES[row] == "spricht" else 0.0,
					"say": "Hallo!" if STATES[row] == "spricht" else "", "akku": 100.0,
					"encounter_left": 8.0 if STATES[row] == "trifft" else 0.0}
				figure = bot
			else:
				var human := FigureSample.new()
				human.being = being
				human.state = STATES[row]
				human.now_ms = 875 + row * 417
				figure = human
			figure.position = Vector2(col * 156 + 78, 116 + row * 112 + 87)
			figure.scale = Vector2(3.0, 3.0)
			viewport.add_child(figure)
			var state_label := Label.new()
			state_label.position = Vector2(col * 156 + 17, 116 + row * 112 + 4)
			state_label.add_theme_font_size_override("font_size", 10)
			state_label.text = STATES[row]
			viewport.add_child(state_label)
	await RenderingServer.frame_post_draw
	var args := OS.get_cmdline_user_args()
	var target := str(args[0]) if not args.is_empty() else "user://figuren-vorschau.png"
	print("Figuren-Vorschau: ", viewport.get_texture().get_image().save_png(target), " ", target)
	quit()
