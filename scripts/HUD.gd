extends CanvasLayer

var score_label: Label
var phase_label: Label
var combo_label: Label
var voltage_bar: ColorRect
var game_over_panel: Control
var game_over_score: Label

func _ready() -> void:
	_build_ui()
	GameManager.score_changed.connect(_on_score_changed)
	GameManager.voltage_changed.connect(_on_voltage_changed)
	GameManager.phase_changed.connect(_on_phase_changed)
	GameManager.game_over.connect(_on_game_over)
	_on_score_changed(GameManager.score)
	_on_voltage_changed(GameManager.voltage, GameManager.multiplier)
	_on_phase_changed(GameManager.phase)

func _build_ui() -> void:
	score_label = Label.new()
	score_label.position = Vector2(48, 48)
	score_label.add_theme_font_size_override("font_size", 52)
	add_child(score_label)

	phase_label = Label.new()
	phase_label.position = Vector2(48, 122)
	phase_label.add_theme_font_size_override("font_size", 32)
	add_child(phase_label)

	combo_label = Label.new()
	combo_label.position = Vector2(760, 48)
	combo_label.add_theme_font_size_override("font_size", 46)
	add_child(combo_label)

	var voltage_back := ColorRect.new()
	voltage_back.position = Vector2(48, 184)
	voltage_back.size = Vector2(984, 18)
	voltage_back.color = Color(1, 1, 1, 0.12)
	add_child(voltage_back)

	voltage_bar = ColorRect.new()
	voltage_bar.position = voltage_back.position
	voltage_bar.size = Vector2(0, 18)
	voltage_bar.color = Color("#00F5FF")
	add_child(voltage_bar)

	game_over_panel = Control.new()
	game_over_panel.visible = false
	game_over_panel.set_anchors_preset(Control.PRESET_FULL_RECT)
	add_child(game_over_panel)

	var dim := ColorRect.new()
	dim.set_anchors_preset(Control.PRESET_FULL_RECT)
	dim.color = Color(0, 0, 0, 0.72)
	game_over_panel.add_child(dim)

	var title := Label.new()
	title.text = "VORTEX LOST"
	title.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	title.position = Vector2(0, 720)
	title.size = Vector2(1080, 80)
	title.add_theme_font_size_override("font_size", 72)
	game_over_panel.add_child(title)

	game_over_score = Label.new()
	game_over_score.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	game_over_score.position = Vector2(0, 820)
	game_over_score.size = Vector2(1080, 60)
	game_over_score.add_theme_font_size_override("font_size", 44)
	game_over_panel.add_child(game_over_score)

	var hint := Label.new()
	hint.text = "Tap / R to restart"
	hint.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
	hint.position = Vector2(0, 910)
	hint.size = Vector2(1080, 50)
	hint.add_theme_font_size_override("font_size", 30)
	game_over_panel.add_child(hint)

func _on_score_changed(score: int) -> void:
	score_label.text = str(score).pad_zeros(6)

func _on_voltage_changed(voltage: float, multiplier: int) -> void:
	voltage_bar.size.x = 984.0 * voltage / 100.0
	combo_label.text = "x%d" % multiplier

func _on_phase_changed(phase: int) -> void:
	if phase == GameManager.PHASE_BLUE:
		phase_label.text = "PHASE: BLUE"
		phase_label.modulate = Color("#00F5FF")
		voltage_bar.color = Color("#00F5FF")
	else:
		phase_label.text = "PHASE: RED"
		phase_label.modulate = Color("#FF006E")
		voltage_bar.color = Color("#FF006E")

func _on_game_over(final_score: int) -> void:
	game_over_score.text = "SCORE %s" % str(final_score).pad_zeros(6)
	game_over_panel.visible = true

func hide_game_over() -> void:
	game_over_panel.visible = false

