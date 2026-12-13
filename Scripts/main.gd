extends Node
@onready var hammer: Hammer = $Hammer
@onready var hippo: Animal = $Hippo

#Variables
var score: int = 0:
	set(value):
		score = value

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hippo.health = 3
	print(hippo.health)

func _unhandled_input(event: InputEvent) -> void:
	hammer_smash()

func hammer_smash():
	if Input.is_action_just_pressed("hammer_click"):
		hippo.health -= hammer.damage
		print(hippo.health)
		
