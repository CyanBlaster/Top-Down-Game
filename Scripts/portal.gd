extends Node2D

@export var room_change : int
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_area_2d_area_entered(_area: Area2D) -> void:
	if(room_change == 2):
		get_tree().change_scene_to_file("res://Scenes/room_2.tscn")
	elif(room_change == 1):
		get_tree().change_scene_to_file("res://Scenes/demo_scene.tscn")
