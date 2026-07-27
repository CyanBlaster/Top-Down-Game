extends CharacterBody2D
const SPEED = 300.0
const JUMP_VELOCITY = -400.0

var slash = false
var recent_direction = Vector2(1, 0)
var timer = 0
var boomerang_timer = 0
var back_timer = 0
@export var a : CollisionShape2D

func _ready() -> void:
	a.set_deferred("disabled", true)
	hide()

func _process(_delta: float) -> void:
	#top_level = true
	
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
	if(boomerang_timer > 0):
		if(recent_direction == Vector2(0, 1)):
			position.y += 300 * delta
		elif(recent_direction == Vector2(0, -1)):
			position.y -= 300 * delta
		elif(recent_direction == Vector2(1, 0)):
			position.x += 300 * delta
		elif(recent_direction == Vector2(-1, 0)):
			position.x -= 300 * delta
		boomerang_timer -= delta
		if(boomerang_timer <= 0):
			print("1")
			back_timer = 1
	if(back_timer > 0):
		if(recent_direction == Vector2(0, 1)):
			position.y -= 300 * delta
		elif(recent_direction == Vector2(0, -1)):
			position.y += 300 * delta
		elif(recent_direction == Vector2(1, 0)):
			position.x -= 300 * delta
		elif(recent_direction == Vector2(-1, 0)):
			position.x += 300 * delta
			
		back_timer -= delta
		if(back_timer <= 0):
			hide()
			a.set_deferred("disabled", true)
			timer = 0
	
	
	if(Input.is_action_just_pressed("ui_accept") && !slash && global.weapon == 2):
		a.set_deferred("disabled", false)
		boomerang_timer = 1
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
	move_and_slide()
