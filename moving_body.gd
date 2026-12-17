extends AnimatableBody2D
@export var travel_distance=100
@export var speed = 50.0
var start_position:Vector2
var end_position:Vector2
var moving_to_end=true
func _ready()->void:
	start_position=global_position
	end_position=start_position+Vector2(travel_distance,0)
func _physics_process(delta):
	var target_position = end_position if moving_to_end else start_position
	global_position = global_position.move_toward(target_position,speed * delta)
	if global_position.distance_to(target_position) < 1.0:
		moving_to_end = not moving_to_end
