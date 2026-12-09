extends AnimatableBody3D

@export var move_distance: float = 3.0
@export var move_speed: float = 1.5
@export var move_direction: Vector3 = Vector3(1, 0, 0)

var start_position: Vector3
var elapsed_time: float = 0.0

func _ready() -> void:
	start_position = position

func _physics_process(delta: float) ->void:
	elapsed_time += delta * move_speed
	position = start_position + move_direction.normalized() * sin(elapsed_time)*move_distance

# Called when the node enters the scene tree for the first time.
