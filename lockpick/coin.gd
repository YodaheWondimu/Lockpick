extends Node2D

@export var tolerance_degrees: float = 10.0

signal hit()

var coin_angle: float = 2 * PI / 3
var reloc_direction: int = -1

var needle_rotation: float = 0.0
var needle_rotated: bool = false

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	queue_redraw()

func _draw():
	draw_circle(Vector2(220 * sin(coin_angle), -220 * cos(coin_angle)), 25.0, Color.CHARTREUSE, true)

func _on_needle_rotation_changed(new_rotation: float) -> void:
	needle_rotation = new_rotation
	needle_rotated = true

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	if not needle_rotated:
		return
	queue_redraw()
	
	# debug prints
	# print(
	# rad_to_deg(needle_rotation),
	# " | ",
	# rad_to_deg(coin_angle),
	# " | ",
	# rad_to_deg(angle_difference(coin_angle, needle_rotation))
	# )
	
	# handle angle wrapping and radian conversion safely
	var range_diff: float = abs(angle_difference(coin_angle, needle_rotation))
	var max_range_diff: float = deg_to_rad(tolerance_degrees)
	
	if Input.is_action_just_pressed("press") and range_diff <= max_range_diff:
		hit.emit()
		coin_angle += randf_range(42 * (PI / 180), 120 * (PI / 180)) * reloc_direction
		reloc_direction *= -1
