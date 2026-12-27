extends Area2D
class_name Animal

@onready var disappearing_timer: Timer = %DisappearingTimer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

#VARIABLES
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
			dead_animal.emit(self) #L'animal se transmet lui-même au spawner

#SIGNAUX
signal died()
signal dead_animal(animal: Animal)
signal removed(animal: Animal)

#FONCTIONS
func _ready() -> void:
	init_animal()
	init_animal_timer()
	died.connect(on_died)
	
#Charactéristiques de l'animal instancié:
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
	health = max_health
	
#Initialisation du timer de disparition, 
#aléatoire et défini par l'enum de l'animal ci-dessus.
func init_animal_timer() -> void:
	disappearing_timer.set_wait_time(rand_time)
	disappearing_timer.start()
	
func take_damage(damage_amount:int) -> void:
	if is_dead:
		return
	health -= damage_amount

#Disparaît à la fin de son timer :
func _on_disappearing_timer_timeout() -> void:
	if is_dead:
		return
	await play_timeout_animation()
	disappear()
	
#Disparaît par coup de hammer :
func on_died() -> void:
	disappearing_timer.stop()
	await play_death_animation()
	disappear()
	
#Disparaît
func disappear() -> void:
	removed.emit(self)
	queue_free()
	
#ANIMATION SI MORT PAR MAILLET - TO DO LATER ON
func play_death_animation() -> void:
	pass
	
#ANIMATION SI DISPARITION APRES TIMEOUT - TO DO LATER ON
func play_timeout_animation() -> void:
	pass
