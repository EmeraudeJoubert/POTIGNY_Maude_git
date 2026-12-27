extends Node2D

@onready var hud: HUD = $Menu

signal coins_updated(new_coins)

var coins:int = 0:
	set(value):
		coins = value
		coins_updated.emit(coins)
		print(coins)



func _ready() -> void:
	
	##Tentative d'utilisation des groupes (ne fonctionne pas)
	#var coin: Array = get_tree().get_nodes_in_group("CollectibleCoins")
	#for i in coin:
		#if i is PickupCoin:
			#i.connect("collected", _on_pickup_collected)
	
	update_hud()
	coins_updated.connect(hud.update_coins)
	#coins_updated.connect(update_hud)



func _process(_delta: float) -> void:
	pass

#quand un coin est collecté, il augmente le nombre de coin du joueur
func collecting_a_coin():
	#récupérer le signal collected ?
	"collected"


#ajoute les nouveaux coins
func add_coins(coins_to_add: int):
	coins += coins_to_add

#renvoie le nombre de coins au HUD
func update_hud():
	hud.update_coins(coins)

#fonctionne sur 1 instance -> puis dupliquer
func _on_pickupcoin_collected(base_value: int) -> void:
	add_coins(1)
