extends StaticBody2D

func _process(_delta: float) -> void:
	if(global.boomerang):
		hide()

func _on_area_2d_area_entered(_area: Area2D) -> void:
	global.boomerang = true
	queue_free()
