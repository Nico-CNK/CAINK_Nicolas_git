extends Area2D
class_name Animal

signal animal_health(health)

@export var health: int:
	set (value):
		health = value
		animal_health.emit(health)
	
