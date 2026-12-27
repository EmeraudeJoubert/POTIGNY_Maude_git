extends Area2D
class_name PickupCoin

@export var base_value: int = 1
@export var speed: float = 100
@export var moving_on_x: bool = true

var current_position: float = position.x
@onready var initial_position_x: float = position.x
	#set(location):
		#local_position = location
	#get:
		#return local_position

signal collected(base_value: int)

func _ready() -> void:
	#position.x += 100
	pass

func _physics_process(delta: float) -> void:
	#moving(delta)
	#oui(delta)
	#test_moving(delta, -1)
	
	pass


func _on_area_entered(_area: Area2D) -> void:
	print("coin area entered")
	
	collected.emit(base_value)
	
	#faire disparaître le pickup
	queue_free()


##tentatives de movement de droite à gauche (à revoir si possible)
func moving(delta: float):
	
	#for i in range(11):
			#position.x += 1
			#print(i)
	
	#si l'objet bouge sur x
	if moving_on_x == true:
		
		if position.x > (initial_position_x + 10):
			print("going backwards ")
			test_moving(delta, -1)
		if position.x < (initial_position_x - 10):
			print("going forward ")
			test_moving(delta, 1)
	
	#si l'objet bouge sur y
	else:
		#on définit son point "d'ancrage" y
		position.y += delta * speed
	print(initial_position_x)

func test_moving(delta: float, direction: float):
	position.x += delta * speed * direction

func oui(delta: float):
	clampf(current_position, initial_position_x - 100, initial_position_x + 100)
	
	if current_position == (initial_position_x - 100):
		test_moving(delta, 1)
		print("forward")
	if current_position == (initial_position_x + 100):
		test_moving(delta, -1)
		print("backwards")


func _on_child_entered_tree(node: Node) -> void:
	#test_moving(delta, 1)
	print("coin spawned")
