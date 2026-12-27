extends Node2D
class_name AnimalSpawner

#ÉLÉMENTS DU SPAWNER
@export var scenes_to_spawn: Array[PackedScene]
@export var spawning_markers: Array[SpawnMarker]
@onready var spawn_timer: Timer = %SpawnTimer

#VARIABLES
var rand_timer: float = randf_range(0.5, 1)

#SIGNAUX
signal on_animal_created(new_animal: Animal)
signal dead_animal(animal: Animal)

#FONCTIONS
func _ready() -> void:
	start_spawning()
	
func start_spawning() -> void:
	spawn_timer.set_wait_time(rand_timer)
	spawn_timer.start()

func clear_and_stop() -> void:
	clear_animals()
	stop_timer()
func stop_timer() -> void:
	spawn_timer.stop()
func clear_animals() -> void:
	for child in get_children():
		if (child is Animal):
			child.queue_free()

#CALLBACKS
func _on_timer_timeout() -> void:
	spawn_one_animal(scenes_to_spawn.pick_random())
func spawn_one_animal(scene_to_spawn: PackedScene):
	
	#Système qui empêche les animaux de spawn au même endroit :
	var free_markers: Array[SpawnMarker] = []
	for marker in spawning_markers:
		if marker.is_free:
			free_markers.append(marker)
	if free_markers.is_empty():
		return
	var chosen_marker = free_markers.pick_random()
	var new_animal: Animal = scene_to_spawn.instantiate() as Animal
	chosen_marker.is_free = false
	new_animal.spawn_marker = chosen_marker
	new_animal.position = chosen_marker.position
	
	#Appel des callbacks
	new_animal.dead_animal.connect(_on_animal_killed) #récupère le signal animal
	new_animal.removed.connect(_on_animal_removed)
	
	#L'animal s'instancie:
	add_child(new_animal)
	on_animal_created.emit(new_animal)

#Retransmet le signal à main pour récupérer les paramètres de l'animal:
func _on_animal_killed(animal: Animal):
	dead_animal.emit(animal)

#Quand l'animal disparaît, le marker qui lui était attribué redevient libre:
func _on_animal_removed(animal: Animal):
	if animal.spawn_marker != null:
		animal.spawn_marker.is_free = true
