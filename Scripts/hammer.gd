extends Area2D
class_name Hammer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

#Parameters
@export var life: int = 3
@export var damage: int = 1

#Signals

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 

func _unhandled_input(event: InputEvent) -> void:
	if event.is_action_pressed("hammer_click"):
		audio_stream_player_2d.play()
		for overlapping_area in get_overlapping_areas():
			if overlapping_area.name == "Hippo":
				overlapping_area.take_damage(1)
	

func _process(delta: float) -> void:
	global_position = get_global_mouse_position()
