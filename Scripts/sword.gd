extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var slash = false
var recent_direction = Vector2(1, 0)
var timer = 0
@export var a : CollisionShape2D

func _ready() -> void:
	a.set_deferred("disabled", true)
	hide()

	

func _process(_delta: float) -> void: 
	if(Input.is_action_pressed("left") && timer <= 0):
		rotation = -PI/2
		recent_direction = Vector2(-1, 0)
	elif(Input.is_action_pressed("right") && timer <= 0):
		rotation = PI/2
		recent_direction = Vector2(1, 0)
	elif(Input.is_action_pressed("up") && timer <= 0):
		rotation = 0
		recent_direction = Vector2(0, -1)
	elif(Input.is_action_pressed("down") && timer <= 0):
		rotation = PI
		recent_direction = Vector2(0, 1)


func _physics_process(delta: float) -> void:
	if(Input.is_action_just_pressed("ui_accept") && !slash && global.weapon == 1):
		show()
		print("a")
		position = recent_direction
		if(recent_direction == Vector2(0, 1)):
			position.y += 50 
		elif(recent_direction == Vector2(0, -1)):
			position.y -= 50
		elif(recent_direction == Vector2(1, 0)):
			position.x += 50
		elif(recent_direction == Vector2(-1, 0)):
			position.x -= 50
		timer = 0.25
	
	if(timer > 0):
		show()
		a.set_deferred("disabled", false)
		timer -= delta
		if(timer <= 0):
			a.set_deferred("disabled", true)
			timer = 0
			hide()
	move_and_slide()
