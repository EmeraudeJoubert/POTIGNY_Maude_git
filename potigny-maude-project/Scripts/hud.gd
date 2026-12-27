extends CanvasLayer
class_name HUD


@onready var coin_label: Label = %CoinLabel



func _ready() -> void:
	pass # Replace with function body.


func update_coins(new_coins: int):
	coin_label.text = "Coins : %d" %new_coins
	#revient à écrire ("Coins : " + String(new_coins)





func _process(delta: float) -> void:
	pass
