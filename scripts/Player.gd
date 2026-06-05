extends Area2D

signal lane_changed(lane: int)

const BLUE = Color("#00F5FF")
const RED = Color("#FF006E")

var lane := 1
var lane_x := [260.0, 540.0, 820.0]
var target_x := 540.0
var move_speed := 18.0

@onready var body: Polygon2D = $Body
@onready var glow: Polygon2D = $Glow
@onready var trail: Line2D = $Trail

func _ready() -> void:
	position = Vector2(target_x, 1570.0)
	area_entered.connect(_on_area_entered)
	GameManager.phase_changed.connect(_on_phase_changed)
	_on_phase_changed(GameManager.phase)

func _process(delta: float) -> void:
	position.x = lerpf(position.x, target_x, 1.0 - exp(-move_speed * delta))
	trail.clear_points()
	trail.add_point(Vector2(0, 110))
	trail.add_point(Vector2(0, 310))

func move_lane(direction: int) -> void:
	var new_lane := clampi(lane + direction, 0, 2)
	if new_lane == lane:
		return
	lane = new_lane
	target_x = lane_x[lane]
	lane_changed.emit(lane)
	Input.vibrate_handheld(16)

func _on_phase_changed(phase: int) -> void:
	var color := BLUE if phase == GameManager.PHASE_BLUE else RED
	body.color = color
	glow.color = Color(color.r, color.g, color.b, 0.22)
	trail.default_color = Color(color.r, color.g, color.b, 0.44)

func _on_area_entered(area: Area2D) -> void:
	if not area.has_method("get_phase"):
		return
	if area.get_phase() == GameManager.phase:
		GameManager.add_score(30)
		GameManager.add_voltage(8.0)
		area.queue_free()
		Input.vibrate_handheld(25)
	else:
		GameManager.fail_run()
		Input.vibrate_handheld(180)
