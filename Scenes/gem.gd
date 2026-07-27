extends StaticBody2D


func _on_area_2d_area_entered(area: Area2D) -> void:
	if(area.name):
		get_tree().change_scene_to_file("res://Scenes/victory_screen.tscn")
