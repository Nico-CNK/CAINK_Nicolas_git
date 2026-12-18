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
var max_life: int = 3
var life: int:
	set(value):
		life = clampi(value, 0, max_life)

func _ready() -> void:
	#Score initialization
	life = max_life
	hud.update_score(score)
	animal_spawner.on_animal_created.connect(init_animal)
	animal_spawner.dead_animal.connect(on_animal_died)
	
	
func _process(delta: float) -> void:
	#Countdown updating on screen:
	hud.update_timer(game_over_timer.get_time_left())

func init_animal(animal_to_init: Animal):
	animal_to_init.died.connect(on_animal_died)
	
func on_animal_died(animal) -> void:
	audio_stream_player_2d.play()
	score += 1
	hud.update_score(score)
	if animal.animal_type == "snake":
		life -= 1
		print("vie restante: ", life)
	hud.update_life(life, max_life)
