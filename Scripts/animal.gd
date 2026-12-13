extends Area2D
class_name Animal

enum AnimalType {R_RABBIT, S_RABBIT, SNAKE, HIPPO}
@export var health: int:
	set(value):
		match AnimalType:
			AnimalType.R_RABBIT:
				value = 1
			AnimalType.S_RABBIT:
				value = 2
			AnimalType.SNAKE:
				value = 1
			AnimalType.HIPPO:
				value = 3
	

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
