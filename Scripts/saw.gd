extends CharacterBody2D

@export var move : int

const speed = 150
var direction = 1
var timer = 2.5


func _physics_process(delta: float) -> void:
	if(move == 1):
		position.x += delta * speed * direction;
	if(move == 2):
		position.y += delta * speed * direction;
	timer -= delta
	if(timer <= 0):
		direction *= -1
		timer = 2.5
	move_and_slide()
