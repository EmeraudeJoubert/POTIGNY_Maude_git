extends Area2D
class_name Player

#la vitesse paraît très basse en code et très rapide en jeu ?
#possiblement lié à la différence entre _physics_process et _process
@export var player_speed: float = 6
@export var player: Area2D 

##variables de déplacement du personnage
var screen_size: Vector2
	#test raté
	#set(size):
		#screen_size = get_viewport().get_visible_rect().size

var screen_left: Vector2 = Vector2.ZERO

var player_position: Vector2
	#set(value):
		#player_position = player_position.clamp(Vector2.ZERO, screen_size)




func _ready() -> void:
	screen_size = get_viewport().get_visible_rect().size
	screen_size -= Vector2(45, 40)
	screen_left += Vector2(45, 45)
	print("screen size : ", screen_size)
	
	




func _physics_process(_delta: float) -> void:
	
	#bouger dans la bonne direction
	var velocity = Vector2.ZERO
	if Input.is_action_pressed("move_right"):
			velocity.x += 1
	if Input.is_action_pressed("move_left"):
		velocity.x -= 1
	if Input.is_action_pressed("move_down"):
		velocity.y += 1
	if Input.is_action_pressed("move_up"):
		velocity.y -= 1
	
	#faire bouger le sprite
	if velocity.length() > 0:
		velocity = velocity.normalized() * player_speed
		player.global_position += velocity
		
	
	
	##clamp de la position du personnage (essai)
	#if (global_position.x < 0) or (global_position.x > 1152):
		#speed = 0
	#player.get_global_position
	#position = position.clamp(Vector2.ZERO, screen_size)
	
	position += velocity * _delta
	position = position.clamp(screen_left, screen_size)

	#player_position = player.global_position
	#player_position += velocity * _delta
	#player_position.clamp(Vector2.ZERO, screen_size)
	#player_position = player.global_position
	
	
	#player.global_position.clampf(screen)
