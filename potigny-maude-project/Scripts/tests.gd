extends Node

#feuille de test pour farfouiller du code si besoin (+ commentaires)

#sans characterbody les collisions ne fonctionnent pas !

const SPEED = 10


var blue_key: int = 1
var red_key: Key

var inventory_array: Array[String] = ["key", "key"]
var inventory_dictionary : Dictionary = {"Blue_Key": 1, "Red_Key": true}
#l'array peut avoir deux fois la même valeur mais pas le dictionaire

#un enum est composé de constantes (non modifiables)
enum KeyColor {RED=1, BLUE=2, GREEN=3}

func _ready() -> void:
	give_key()



func _init(key_color: KeyColor) -> void:
	print(KeyColor)

func give_key():
	blue_key += 1


func _process(_delta: float) -> void:
	pass
