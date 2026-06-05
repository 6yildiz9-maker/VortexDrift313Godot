extends Node2D

const PlayerScene = preload("res://scenes/Player.tscn")
const ObstacleScene = preload("res://scenes/Obstacle.tscn")
const RoadScene = preload("res://scenes/Road.tscn")
const HUDScene = preload("res://scenes/HUD.tscn")

var lane_x := [260.0, 540.0, 820.0]
var player: Area2D
var hud: CanvasLayer
var spawn_timer := 0.0
var spawn_interval := 0.78
var scroll_speed := 720.0
var run_time := 0.0
var touch_start := Vector2.ZERO
var touch_active := false
var last_spawn_lane := -1

func _ready() -> void:
	Engine.max_fps = 60
	randomize()
	_start_run()

func _start_run() -> void:
	for child in get_children():
		child.queue_free()
	await get_tree().process_frame
	GameManager.reset_run()
	var road := RoadScene.instantiate()
	add_child(road)
	player = PlayerScene.instantiate()
	add_child(player)
	hud = HUDScene.instantiate()
	add_child(hud)
	spawn_timer = 0.0
	spawn_interval = 0.78
	scroll_speed = 720.0
	run_time = 0.0
	last_spawn_lane = -1

func _process(delta: float) -> void:
	if GameManager.is_game_over:
		return
	run_time += delta
	scroll_speed = 720.0 + run_time * 18.0 + GameManager.multiplier * 18.0
	spawn_interval = maxf(0.42, 0.78 - run_time * 0.008)
	GameManager.drain_voltage(delta)
	spawn_timer -= delta
	if spawn_timer <= 0.0:
		_spawn_pattern()
		spawn_timer = spawn_interval

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("lane_left"):
		player.move_lane(-1)
	elif event.is_action_pressed("lane_right"):
		player.move_lane(1)
	elif event.is_action_pressed("phase_shift"):
		GameManager.toggle_phase()
	elif event.is_action_pressed("restart") and GameManager.is_game_over:
		_start_run()

	if event is InputEventScreenTouch:
		if event.pressed:
			if GameManager.is_game_over:
				_start_run()
				return
			touch_start = event.position
			touch_active = true
		else:
			if not touch_active:
				return
			var delta_pos := event.position - touch_start
			_handle_touch_gesture(delta_pos, event.position)
			touch_active = false

	if event is InputEventScreenDrag:
		var delta_pos := event.position - touch_start
		if absf(delta_pos.x) > 140.0 or delta_pos.y < -120.0:
			_handle_touch_gesture(delta_pos, event.position)
			touch_start = event.position

func _handle_touch_gesture(delta_pos: Vector2, end_pos: Vector2) -> void:
	if GameManager.is_game_over:
		return
	if delta_pos.y < -120.0 and absf(delta_pos.y) > absf(delta_pos.x):
		GameManager.toggle_phase()
	elif absf(delta_pos.x) > 90.0:
		player.move_lane(1 if delta_pos.x > 0.0 else -1)
	elif end_pos.x < 540.0:
		player.move_lane(-1)
	else:
		player.move_lane(1)

func _spawn_pattern() -> void:
	var lane := randi_range(0, 2)
	if lane == last_spawn_lane and randf() < 0.55:
		lane = (lane + [-1, 1].pick_random() + 3) % 3
	last_spawn_lane = lane
	var phase := GameManager.PHASE_BLUE if randf() < 0.5 else GameManager.PHASE_RED
	_spawn_obstacle(lane, phase)
	if run_time > 18.0 and randf() < 0.22:
		var second_lane := (lane + [1, 2].pick_random()) % 3
		_spawn_obstacle(second_lane, GameManager.PHASE_RED if phase == GameManager.PHASE_BLUE else GameManager.PHASE_BLUE)

func _spawn_obstacle(lane: int, phase: int) -> void:
	var obstacle := ObstacleScene.instantiate()
	obstacle.setup(lane_x[lane], phase, scroll_speed, player)
	add_child(obstacle)
