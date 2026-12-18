extends Animal

func _ready() -> void:
	max_health = 1
	health = max_health
	animal_type = "snake"
	super._ready()
