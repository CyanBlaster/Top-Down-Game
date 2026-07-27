extends CharacterBody2D

@export var dialogue : Label
@export var hurt_dialogue : Label
@export var alive : Sprite2D
@export var dead : Sprite2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var death = false


func _process(_delta: float) -> void:
	pass

func _physics_process(_delta: float) -> void:
	if(death):
		dead.show()
		alive.hide()
	else:
		dead.hide()
		alive.show()

func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name == "player" && !death:
		dialogue.show()
	if area.name == "blade":
		dialogue.hide()
		hurt_dialogue.show()
		death = true

func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.name == "player" && !death:
		dialogue.hide()
