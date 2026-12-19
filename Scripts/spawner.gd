extends Node2D
class_name AnimalSpawner

@export var scenes_to_spawn: Array[PackedScene]
@export var spawning_markers: Array[Marker2D]
@onready var spawn_timer: Timer = %SpawnTimer
var rand_timer: float = randf_range(0.5, 1)


signal on_animal_created(new_animal: Animal)
signal dead_animal(animal)

func _ready() -> void:
	start_spawning()
	
func _on_timer_timeout() -> void:
	spawn_one_animal(scenes_to_spawn.pick_random())

func spawn_one_animal(scene_to_spawn: PackedScene):
	var new_animal: Animal = scene_to_spawn.instantiate() as Animal
	new_animal.dead_animal.connect(on_animal_killed)
	new_animal.position = spawning_markers.pick_random().position
	add_child(new_animal)
	on_animal_created.emit(new_animal)

func on_animal_killed(animal):
	dead_animal.emit(animal)

func start_spawning():
	spawn_timer.set_wait_time(rand_timer)
	spawn_timer.start()
	print(spawn_timer.wait_time)

func clear_and_stop():
	clear_animals()
	stop_timer()
	
func stop_timer():
	spawn_timer.stop()
func clear_animals():
	for child in get_children():
		if (child is Animal):
			child.queue_free()
