extends Node
@onready var hammer: Hammer = $Hammer
@onready var hippo: Animal = $Hippo


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass

func _unhandled_input(event: InputEvent) -> void:
	if Input.is_action_just_pressed("hammer_click"):
		print("Vie de l'hippo avant clic : ", hippo.health)
		print("Je clique et j'inflige ", hammer.damage, " dégats")
		#deal_damage.emit(damage)
		hippo.health -= hammer.damage
		print("Vie de l'hippo après avoir cliqué : ", hippo.health)


#func hammer_smash():
	#print("Vie de l'hippo après avoir cliqué : ", hippo.health)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
