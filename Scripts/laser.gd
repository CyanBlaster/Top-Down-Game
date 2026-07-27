extends CharacterBody2D
var timer = 1



@export var a : CollisionShape2D
func _ready() -> void:
	a.set_deferred("disabled", true)
	hide()
func _process(delta: float) -> void:
	timer -= delta
	if(timer <= 0):
		if(is_visible_in_tree() == true):
			a.set_deferred("disabled", true)
			hide()
		else:
			a.set_deferred("disabled", false)
			show()
		timer = 1
