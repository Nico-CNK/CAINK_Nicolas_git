extends Node
@onready var hammer: Hammer = $Hammer
@onready var audio_stream_player_2d: AudioStreamPlayer2D = $AudioStreamPlayer2D
@onready var animal_spawner: AnimalSpawner = $AnimalSpawner
@onready var hud: HUD = $HUD
@onready var game_over_timer: Timer = $GameOverTimer


#Variables
var score: int = 0:
	set(value):
		score = value


func _ready() -> void:
	#Score initialization
	hud.update_score(score)
	animal_spawner.on_animal_created.connect(init_animal)
	
func _process(delta: float) -> void:	
	hud.update_timer(game_over_timer.get_time_left())

func init_animal(animal_to_init: Animal):
	animal_to_init.died.connect(on_animal_died)
	
func on_animal_died() -> void:
	audio_stream_player_2d.play()
	score += 1
	hud.update_score(score)
