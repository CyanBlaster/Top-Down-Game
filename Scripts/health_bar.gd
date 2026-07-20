extends Node2D

@export var player : CharacterBody2D

var health = 6

@export var heart3full : Sprite2D
@export var heart3half : Sprite2D
@export var heart3empty : Sprite2D

@export var heart2full : Sprite2D
@export var heart2half : Sprite2D
@export var heart2empty : Sprite2D

@export var heart1full : Sprite2D
@export var heart1half : Sprite2D
@export var heart1empty : Sprite2D


func _ready() -> void:
	heart3empty.show()
	heart2empty.show()
	heart1empty.show()


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	health = global.health
	
	if health == 6:
		heart3full.show()
		heart2full.show()
		heart1full.show()
	elif health == 5:
		heart3half.show() 
		heart3full.hide()
	elif health == 4:
		heart3half.hide() 
		heart3full.hide()
		heart2full.show()
	elif health == 3:
		heart3half.hide() 
		heart3full.hide()
		heart2half.show() 
		heart2full.hide()
	elif health == 2:
		heart3half.hide() 
		heart3full.hide()
		heart2half.hide() 
		heart2full.hide()
		heart1full.show()
	elif health == 1:
		heart3half.hide() 
		heart3full.hide()
		heart2half.hide() 
		heart2full.hide()
		heart1full.hide()
		heart1half.show()
	else:
		heart3half.hide() 
		heart3full.hide()
		heart2half.hide() 
		heart2full.hide()
		heart1full.hide()
		heart1half.hide()
