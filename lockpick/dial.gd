extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	queue_redraw()

func _draw():
	draw_circle(Vector2(0.0, 0.0), 250.0, Color.INDIGO, true)
	draw_circle(Vector2(0.0, 0.0), 190.0, Color.SKY_BLUE, true)
	for i in range(0, 360, 9):
		draw_line(Vector2(250 * cos(i * (PI / 180)), 250 * sin(i * (PI / 180))), Vector2(275 * cos(i * (PI / 180)), 275 * sin(i * (PI / 180))), Color.ANTIQUE_WHITE, 10.0)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass
