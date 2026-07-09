extends CharacterBody2D

@export var dialogue : Label
@export var hurt_dialogue : Label

const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _process(_delta: float) -> void:
	pass

func _physics_process(_delta: float) -> void:
	pass


func _on_area_2d_area_entered(area: Area2D) -> void:
	if area.name == "player":
		dialogue.show()

func _on_area_2d_area_exited(area: Area2D) -> void:
	if area.name == "player":
		dialogue.hide()
