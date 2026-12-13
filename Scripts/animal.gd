extends Area2D
class_name Animal

signal animal_health(health)

enum AnimalType {R_RABBIT, S_RABBIT, SNAKE, HIPPO}
@export var animal_type: AnimalType

@export var health: int:
	set(value):
		match animal_type:
				AnimalType.R_RABBIT:
					health = 1
				AnimalType.S_RABBIT:
					health = 2
				AnimalType.SNAKE:
					health = 1
				AnimalType.HIPPO:
					health = 3

#func _init(_animal_type: AnimalType):
	#match _animal_type:
		#AnimalType.R_RABBIT:
			#health = 1
		#AnimalType.S_RABBIT:
			#health = 2
		#AnimalType.SNAKE:
			#health = 1
		#AnimalType.HIPPO:
			#health = 3
