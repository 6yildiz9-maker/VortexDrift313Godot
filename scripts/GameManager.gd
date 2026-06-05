extends Node

signal score_changed(score: int)
signal voltage_changed(voltage: float, multiplier: int)
signal phase_changed(phase: int)
signal game_over(final_score: int)

const PHASE_BLUE = 0
const PHASE_RED = 1

var score := 0
var voltage := 0.0
var multiplier := 1
var phase := PHASE_BLUE
var is_game_over := false

func reset_run() -> void:
	score = 0
	voltage = 0.0
	multiplier = 1
	phase = PHASE_BLUE
	is_game_over = false
	score_changed.emit(score)
	voltage_changed.emit(voltage, multiplier)
	phase_changed.emit(phase)

func add_score(amount: int) -> void:
	if is_game_over:
		return
	score += amount * multiplier
	score_changed.emit(score)

func add_voltage(amount: float) -> void:
	if is_game_over:
		return
	voltage = clampf(voltage + amount, 0.0, 100.0)
	if voltage >= 75.0:
		multiplier = 8
	elif voltage >= 45.0:
		multiplier = 4
	elif voltage >= 20.0:
		multiplier = 2
	else:
		multiplier = 1
	voltage_changed.emit(voltage, multiplier)

func drain_voltage(delta: float) -> void:
	if is_game_over:
		return
	if voltage <= 0.0:
		return
	voltage = maxf(0.0, voltage - (delta * 12.0))
	var old_multiplier := multiplier
	if voltage >= 75.0:
		multiplier = 8
	elif voltage >= 45.0:
		multiplier = 4
	elif voltage >= 20.0:
		multiplier = 2
	else:
		multiplier = 1
	if old_multiplier != multiplier or int(voltage) % 3 == 0:
		voltage_changed.emit(voltage, multiplier)

func toggle_phase() -> void:
	if is_game_over:
		return
	phase = PHASE_RED if phase == PHASE_BLUE else PHASE_BLUE
	phase_changed.emit(phase)

func fail_run() -> void:
	if is_game_over:
		return
	is_game_over = true
	game_over.emit(score)
