#TO DO: gérer conflits timer dead - timeout, décider si l'animal peut être frappé
#pendant l'animation de "mort"
extends Area2D
class_name Animal
@onready var disappearing_timer: Timer = %DisappearingTimer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

enum AnimalType {SNAKE, ROUND_RABBIT, SQUARE_RABBIT, HIPPO}
var animal_type: AnimalType
var is_dead: bool = false
var rand_time: float
var spawn_marker: SpawnMarker
var max_health: int = 2
var health: int:
	set(value):
		health = clampi(value, 0, max_health)
		if health <= 0:
			is_dead = true
			died.emit()
			dead_animal.emit(self)

signal died()
signal dead_animal(animal: Animal)
signal removed(animal: Animal)


func _ready() -> void:
	init_animal()
	disappearing_timer.set_wait_time(rand_time)
	disappearing_timer.start()
	health = max_health
	died.connect(on_died)
	
func init_animal():
	match animal_type:
		AnimalType.SNAKE:
			max_health = 1
			rand_time = randf_range(1, 2)
		AnimalType.ROUND_RABBIT:
			max_health = 1
			rand_time = randf_range(0.5, 1)
		AnimalType.SQUARE_RABBIT:
			max_health = 2
			rand_time = randf_range(1, 1.5)
		AnimalType.HIPPO:
			max_health = 3
			rand_time = randf_range(1, 2)
			
func take_damage(damage_amount:int) -> void:
	if is_dead:
		return
	health -= damage_amount

#DISPARAIT SI PAS MORT
func _on_disappearing_timer_timeout() -> void:
	if is_dead:
		return
	await play_timeout_animation()
	disappear()
	
#DISPARAIT SI LE HAMMER LE TUE
func on_died() -> void:
	disappearing_timer.stop()
	await play_death_animation()
	disappear()
func disappear() -> void:
	removed.emit(self)
	queue_free()
#ANIMATION SI MORT PAR MAILLET
func play_death_animation() -> void:
	pass
#ANIMATION SI DISPARITION APRES TIMEOUT
func play_timeout_animation() -> void:
	pass
