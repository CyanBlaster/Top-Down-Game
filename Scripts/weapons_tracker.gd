extends Node2D
@export var sword : Sprite2D
@export var boomerang : Sprite2D


func _process(_delta: float) -> void:
	if(global.weapon == 1):
		sword.show()
		boomerang.hide()
	elif(global.weapon == 2):
		sword.hide()
		boomerang.show()
