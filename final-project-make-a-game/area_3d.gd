extends Area3D

var collected = false
# Called when the node enters the scene tree for the first time.
func _on_body_entered(body: Node3D) -> void:
	if collected:
		return
		
	if body.has_method("collect_key"):
		collected = true
		body.call("collect_key")
		hide()
		$CollisionShape3D.set_deferred("disabled", true)
	
