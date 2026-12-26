extends Button
#class_name ButtonMenu


func _ready() -> void:
	pass

func _process(_delta: float) -> void:
	pass

#pour quitter le jeu
func _on_pressed() -> void:
	get_tree().quit()


#func _on_nine_patch_rect_mouse_entered() -> void:
	#pass

func _on_mouse_entered() -> void:
	print("mouse on button")
	modulate.a = 0.85

func _on_mouse_exited() -> void:
	print("mouse out of button")
	modulate.a = 1
