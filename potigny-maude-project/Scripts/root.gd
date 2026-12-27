extends Node2D

@onready var hud: HUD = $Menu

signal coins_updated(new_coins)

var coins:int = 0:
	set(value):
		coins = value
		coins_updated.emit(coins)
		print(coins)


var inventory: Array[String]



func _ready() -> void:
	
	
	##Tentative d'utilisation des groupes (ne fonctionne pas)
	#var coin: Array = get_tree().get_nodes_in_group("CollectibleCoins")
	#for i in coin:
		#if i is PickupCoin:
			#i.connect("collected", _on_pickup_collected)
	
	update_hud()
	coins_updated.connect(hud.update_coins)
	#coins_updated.connect(update_hud)
	
	sort_coins()
	print(inventory)
	coins_updated.connect(sort_coins)
	print(inventory)



func _process(_delta: float) -> void:
	pass



###Coins
#ajoute les nouveaux coins
func add_coins(coins_to_add: int):
	coins += coins_to_add

#renvoie le nombre de coins au HUD
func update_hud():
	hud.update_coins(coins)

#fonctionne sur 1 instance -> puis dupliquer
func _on_pickupcoin_collected(_base_value: int) -> void:
	add_coins(1)


###Inventaire
##ajouter et supprimer de l'inventaire
func add_to_inventory(item):
	inventory.append(str(item))
	
func delete_from_inventory(item):
	inventory.erase(str(item))

func sort_coins():
	if coins_updated:
	#if coins == 1 :
		#inventory.append("1 coin")
	#if coins > 1 :
		#inventory.append(str(coins) + " coins")
		if coins > 0 :
			inventory.append("coins")
		if coins <= 0 :
			inventory.erase("coins")

##signal pour update l'inventaire ou au moins les clefs ?
#
