extends CharacterBody2D

class_name Player

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var damage_timer = 0

@export var red : Sprite2D
@export var blue : Sprite2D
@export var yellow : Sprite2D

func _ready() -> void:
	global.weapon = 1
	

func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("weapon 1"):
		global.weapon = 1
	if Input.is_action_just_pressed("weapon 2"):
		global.weapon = 2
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
	
	if(global.health <= 0):
		get_tree().change_scene_to_file("res://Scenes/demo_scene.tscn")
		global.health = 6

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
