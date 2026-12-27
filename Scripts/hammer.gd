extends Area2D
class_name Hammer

#Son quand on frappe :
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D

#VARIABLES
@export var damage: int = 1

#Le hammer suit la position du curseur.
#En cliquant sur un animal, hammer appelle la fonction take_damage de l'animal.
func _unhandled_input(event: InputEvent) -> void:
	global_position = get_global_mouse_position()
	if event.is_action_pressed("hammer_click"):
		audio_stream_player_2d.play()
		for overlapping_area in get_overlapping_areas():
			overlapping_area.take_damage(damage)
