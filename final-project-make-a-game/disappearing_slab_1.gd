extends StaticBody3D
@export var visible_time: float = 3.5
@export var hidden_time: float = 1.5
@export var phase_offset: float = 0.0

var elapsed_time: float = 0.0
var platform_active: bool = true

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	elapsed_time = phase_offset
	update_platform()
	
func _physics_process(delta: float) -> void:
	elapsed_time += delta
	update_platform()

func update_platform() -> void:
	var cycle_time = visible_time + hidden_time
	var should_be_active = fposmod(elapsed_time, cycle_time) < visible_time

	
	if should_be_active == platform_active:
		return
		
	platform_active = should_be_active
	$MeshInstance3D.visible = platform_active
	$CollisionShape3D.set_deferred("disabled", not platform_active)
