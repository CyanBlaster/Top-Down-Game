extends CharacterBody2D

class_name Player

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var damage_timer = 0



func _ready() -> void:
	pass
	

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("weapon 1"):
		global.weapon = 1
	if Input.is_action_just_pressed("weapon 2") && global.boomerang:
		global.weapon = 2
	
	if(global.health <= 0):
		get_tree().change_scene_to_file("res://Scenes/game_over_screen.tscn")
		global.health = 6
	if Input.is_action_pressed("left"):
		global.direction = 1
	elif Input.is_action_pressed("right"):
		global.direction = 2
	elif Input.is_action_pressed("up"):
		global.direction = 3
	elif Input.is_action_pressed("down"):
		global.direction = 4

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
		global.health -= 1
		damage_timer = 0.5
	if area.name.begins_with("potion"):
		global.health = 6
