extends Node2D


var block = preload("res://Scenes/block.tscn")
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

func room_1():
	for i in range(0, 10):
		var instance = block.instantiate()
		instance.position.x = i * 50 
		instance.position.y = 0
		add_child(instance)
	for i in range(13, 23):
		var instance = block.instantiate()
		instance.position.x = i * 50 
		instance.position.y = 0
		add_child(instance)
	for i in range(0, 23):
		var instance = block.instantiate()
		instance.position.x = 0
		instance.position.y = i * 50
		add_child(instance)
	for i in range(0, 23):
		var instance = block.instantiate()
		instance.position.x = 1132
		instance.position.y = i * 50
		add_child(instance)
	for i in range(0, 23):
		var instance = block.instantiate()
		instance.position.x = i * 50 
		instance.position.y = 620
		add_child(instance)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	room_1()
