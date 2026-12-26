extends Button


@export var target_scene: PackedScene

func _ready() -> void:
	pressed.connect(_on_pressed)

func _on_pressed() -> void:
	get_tree().change_scene_to_packed(target_scene)

func _on_mouse_entered() -> void:
	print("mouse on button")
	modulate.a = 0.85

func _on_mouse_exited() -> void:
	print("mouse out of button")
	modulate.a = 1
