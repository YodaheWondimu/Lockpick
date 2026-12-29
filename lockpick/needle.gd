extends Node2D

signal rotation_changed(new_rotation: float)

var rot_direction: int = 1
var added_speed: float = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	queue_redraw()
	global_rotation = 0

func _draw():
	draw_line(Vector2(0.0, -195.0), Vector2(0.0, -245.0), Color.CRIMSON, 15.0)

func _on_coin_hit() -> void:
	rot_direction *= -1
	added_speed += 1.629 * (PI / 180)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	position = Vector2(0.0, 0.0)
	var starting_rate = (3 * PI / 10)
	rotation += (starting_rate + added_speed) * delta * rot_direction
	rotation_changed.emit(wrapf(rotation, -PI, PI))
