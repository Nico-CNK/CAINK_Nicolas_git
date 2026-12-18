#TO DO: gérer conflits timer dead - timeout, décider si l'animal peut être frappé
#pendant l'animation de "mort"
extends Area2D
class_name Animal
@onready var timer: Timer = $Timer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D


signal died()
signal dead_animal(animal)
var is_dead: bool = false
var animal_type: String

@export var max_health: int = 2
var health: int:
	set(value):
		health = clampi(value, 0, max_health)
		if health <= 0:
			died.emit()
			dead_animal.emit(self)
	
func _ready() -> void:
	health = max_health
	died.connect(on_died)
	
func take_damage(damage_amount:int) -> void:
	if is_dead:
		return
	health -= damage_amount

#DISPARAIT SI PAS MORT
func _on_timer_timeout() -> void:
	if is_dead:
		return
	await play_timeout_animation()
	disappear()
	
#DISPARAIT SI LE HAMMER LE TUE
func on_died() -> void:
	timer.stop()
	await play_death_animation()
	disappear()
func disappear() -> void:
	queue_free()
#ANIMATION SI MORT PAR MAILLET
func play_death_animation() -> void:
	pass
#ANIMATION SI DISPARITION APRES TIMEOUT
func play_timeout_animation() -> void:
	pass
