extends Area2D
class_name Animal

signal animal_health(current_health)
signal IsDead

@export var max_health: int = 2
@export var health: int:
	set(value):
		health = max_health
		health = clampi(value, 0, max_health)
		animal_health.emit(health)
		if health <= 0:
			IsDead.emit()
			
	
