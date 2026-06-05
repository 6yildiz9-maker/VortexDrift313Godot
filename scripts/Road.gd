extends Node2D

const CYAN = Color("#00F5FF")
const MAGENTA = Color("#FF006E")
const PURPLE = Color("#8338EC")

var scroll := 0.0
var speed := 720.0

func _process(delta: float) -> void:
	scroll = fmod(scroll + speed * delta, 180.0)
	queue_redraw()

func _draw() -> void:
	draw_rect(Rect2(Vector2.ZERO, Vector2(1080, 1920)), Color("#01010B"))
	draw_rect(Rect2(180, 0, 720, 1920), Color("#060616"))
	draw_line(Vector2(180, 0), Vector2(180, 1920), PURPLE, 8.0)
	draw_line(Vector2(900, 0), Vector2(900, 1920), PURPLE, 8.0)
	for x in [400.0, 680.0]:
		var y := -180.0 + scroll
		while y < 2040.0:
			draw_line(Vector2(x, y), Vector2(x, y + 92.0), Color(1, 1, 1, 0.68), 8.0)
			y += 180.0
	for i in range(12):
		var y2 := fmod(float(i) * 190.0 + scroll * 0.55, 2280.0) - 180.0
		var alpha := 0.10 + sin(Time.get_ticks_msec() * 0.006 + i) * 0.04
		draw_line(Vector2(200, y2), Vector2(880, y2 + 36), Color(CYAN.r, CYAN.g, CYAN.b, alpha), 3.0)
		draw_line(Vector2(200, y2 + 70), Vector2(880, y2 + 106), Color(MAGENTA.r, MAGENTA.g, MAGENTA.b, alpha), 2.0)
