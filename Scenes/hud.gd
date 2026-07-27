extends Node2D
@export var red : Sprite2D
@export var blue : Sprite2D
@export var yellow : Sprite2D


func _physics_process(_delta: float) -> void:
	top_level = true
	if(global.red):
		red.show()
	else:
		red.hide()
	if(global.blue):
		blue.show()
	else:
		blue.hide()
	if(global.yellow):
		yellow.show()
	else:
		yellow.hide()
