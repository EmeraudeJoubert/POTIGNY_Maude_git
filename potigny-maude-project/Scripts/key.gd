extends Area2D
class_name Key

##trop grand scope (faire un spawn random de clefs différentes)
#@onready var sprite_2d: Sprite2D = %Sprite2D
#@export var image: Sprite2D
var red_key
var green_key
var blue_key

signal key_collected()


func _ready() -> void:
	pass # Replace with function body.


func _process(_delta: float) -> void:
	pass



#signal et disparition
func _on_area_entered(_area: Area2D) -> void:
	print("key area entered")
	key_collected.emit()
	queue_free()
