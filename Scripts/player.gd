extends CharacterBody2D

class_name Player

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var health = 6
var damage_timer = 0

func _physics_process(delta: float) -> void:
	if(damage_timer > 0):
		damage_timer -= delta
	var direction := Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
	if direction:
		velocity = direction * SPEED
		#velocity.y = direction * SPEED
	else:
		velocity = Vector2.ZERO

	move_and_slide()

func _on_player_area_entered(area: Area2D) -> void:
	if((area.name.begins_with("enemy") || area.name.begins_with("spikes")) && damage_timer <= 0):
		health -= 1
		damage_timer = 0.5
	if area.name.begins_with("potion"):
		health = 6
