#TO DO: gérer conflits timer dead - timeout, décider si l'animal peut être frappé
#pendant l'animation de "mort"
extends Area2D
class_name Animal
@onready var timer: Timer = $Timer

signal died
var is_dead: bool = false

@export var max_health: int = 2
var health: int:
	set(value):
		health = clampi(value, 0, max_health)
		if health <= 0:
			died.emit()
	
	
#animation à l'apparition
func _ready() -> void:
	health = max_health
	died.connect(on_died)
	
func take_damage(damage_amount:int) -> void:
	if is_dead:
		return
	health -= damage_amount
	

func _on_timer_timeout() -> void:
	if is_dead:
		return
	await play_timeout_animation()
	disappear()
	
func on_died() -> void:
	timer.stop()
	await play_death_animation()
	disappear()
	
func disappear() -> void:
	queue_free()

func play_death_animation() -> void:
	pass
func play_timeout_animation() -> void:
	pass
