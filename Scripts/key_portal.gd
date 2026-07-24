extends Node2D
@export var room_change : int
@export var label : Label

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	label.hide()

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass


func _on_area_2d_area_entered(_area: Area2D) -> void:
	if(global.blue && global.red && global.yellow):
		if(room_change == 1):
			get_tree().change_scene_to_file("res://Scenes/demo_scene.tscn")
		elif(room_change == 2):
			get_tree().change_scene_to_file("res://Scenes/room_2.tscn")
		elif(room_change == 3):
			get_tree().change_scene_to_file("res://Scenes/room_3.tscn")
		elif(room_change == 4):
			get_tree().change_scene_to_file("res://Scenes/room_4.tscn")
		elif(room_change == 5):
			get_tree().change_scene_to_file("res://Scenes/room_5.tscn")
		elif(room_change == 6):
			get_tree().change_scene_to_file("res://Scenes/room_6.tscn")
		elif(room_change == 7):
			get_tree().change_scene_to_file("res://Scenes/room_7.tscn")
		elif(room_change == 8):
			get_tree().change_scene_to_file("res://Scenes/room_8.tscn")
		elif(room_change == 9):
			get_tree().change_scene_to_file("res://Scenes/room_9.tscn")
		elif(room_change == 10):
			get_tree().change_scene_to_file("res://Scenes/room_10.tscn")
	else:
		label.show()



func _on_area_2d_area_exited(_area: Area2D) -> void:
	label.hide()
