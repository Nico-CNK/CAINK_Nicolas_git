extends Area2D
class_name Hammer

#Parameters
@export var life: int = 3
@export var damage: int = 1

#Signals
signal deal_damage(int)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass 


func _process(delta: float) -> void:
	global_position = get_global_mouse_position()

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("hammer_click"):
		print("Je clique et j'inflige ", damage, " dégats")
		deal_damage.emit(damage)
		
