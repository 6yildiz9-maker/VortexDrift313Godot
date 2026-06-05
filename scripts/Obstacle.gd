extends Area2D

const BLUE = Color("#00F5FF")
const RED = Color("#FF006E")

var speed := 720.0
var phase := GameManager.PHASE_BLUE
var was_scored := false
var near_miss_scored := false
var player_ref: Node2D

@onready var body: Polygon2D = $Body
@onready var aura: Polygon2D = $Aura

func setup(lane_x: float, obstacle_phase: int, scroll_speed: float, player: Node2D) -> void:
	position = Vector2(lane_x, -120.0)
	phase = obstacle_phase
	speed = scroll_speed
	player_ref = player

func _ready() -> void:
	var color := BLUE if phase == GameManager.PHASE_BLUE else RED
	body.color = color
	aura.color = Color(color.r, color.g, color.b, 0.16)

func _process(delta: float) -> void:
	position.y += speed * delta
	if player_ref and not near_miss_scored:
		var close_y := absf(position.y - player_ref.position.y) < 125.0
		var close_x := absf(position.x - player_ref.position.x) < 190.0
		var collision_x := absf(position.x - player_ref.position.x) < 92.0
		if close_y and close_x and not collision_x:
			near_miss_scored = true
			GameManager.add_score(50)
			GameManager.add_voltage(18.0)
			Input.vibrate_handheld(35)
	if not was_scored and position.y > 1760.0:
		was_scored = true
		GameManager.add_score(10)
	if position.y > 2100.0:
		queue_free()

func get_phase() -> int:
	return phase
