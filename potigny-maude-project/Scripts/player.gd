extends Sprite2D

#la vitesse paraît très basse en code et très rapide en jeu ?
@export var speed: float = 3


func _ready() -> void:
	pass


func _process(_delta: float) -> void:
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
		velocity = velocity.normalized() * speed
		$".".global_position += velocity
