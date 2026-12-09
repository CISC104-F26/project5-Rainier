extends Control


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
	$CenterContainer/VBoxContainer/RestartButton.pressed.connect(_on_restart_pressed)
	$CenterContainer/VBoxContainer/QuitButton.pressed.connect(_on_quit_pressed)
	
func _on_restart_pressed() -> void:
	get_tree().change_scene_to_file("res://node_3d.tscn")

func _on_quit_pressed() -> void:
	get_tree().quit()
	
