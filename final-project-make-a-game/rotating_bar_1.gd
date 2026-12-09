extends Area3D

@export var rotation_speed: float = 1.0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	body_entered.connect(_on_body_entered) 


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _physics_process(delta: float) -> void:
	rotate_y(rotation_speed*delta)
	
func _on_body_entered(body:Node3D) ->void:
	if body.has_method("die"):
		body.call("die")
