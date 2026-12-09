extends Area3D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	$Label3D.hide()
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _on_body_entered(body: Node3D) -> void:
	if body.has_method("collect_key"):
		if body.get("Keys") >= 5:
			$Label3D.text = "Five Keys in hand, the seal is undone. \nGo forth, traveler, your quest is won!"
		else:
			$Label3D.text = "Five trials, five keys, one way through. \nReturn when all five belong to you."
			
		$Label3D.show()
		
func _on_body_exited(body: Node3D) -> void:
	if body.has_method("collect_key"):
		$Label3D.hide()
