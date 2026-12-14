extends Node2D
class_name AnimalSpawner

@export var scenes_to_spawn: Array[PackedScene]
@export var spawning_markers: Array[Marker2D]


signal on_animal_created(new_animal: Animal)

func _on_timer_timeout() -> void:
	spawn_one_animal(scenes_to_spawn.pick_random())

func spawn_one_animal(scene_to_spawn: PackedScene):
	var new_animal: Animal = scene_to_spawn.instantiate() as Animal
	new_animal.position = spawning_markers.pick_random().position
	on_animal_created.emit(new_animal)
	add_child(new_animal)
