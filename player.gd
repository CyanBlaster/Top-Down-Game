extends CharacterBody2D

class_name Player

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var health = 6

func _physics_process(_delta: float) -> void:

	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	
	if direction:
		velocity = direction * SPEED
		#velocity.y = direction * SPEED
	else:
		velocity = Vector2.ZERO
		#velocity.y = move_toward(0, velocity.y, SPEED)
		
	#var vert_direction := Input.get_axis("ui_left", "ui_right", "ui")
	#if vert_direction:
		#velocity.x = direction * SPEED
	#else:
		#velocity.x = move_toward(0, velocity.y, SPEED)
	#
	move_and_slide()

func _on_player_area_entered(_area: Area2D) -> void:
	print(_area)
	if(_area.name.begins_with("enemy")):
		health -= 1
