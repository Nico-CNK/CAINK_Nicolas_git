extends Node

#Éléments de la scène principale :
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

#Fonctions :
func _ready() -> void:
	#Score initialization
	life = max_life
	init_HUD()
	animal_spawner.dead_animal.connect(_on_animal_died)
	hud.restart_button_pressed.connect(_on_restart_game)
	
func _process(delta: float) -> void:
	#Countdown updating on screen:
	hud.update_timer(game_over_timer.get_time_left())
	
func init_HUD() -> void:
	hud.update_score(score)
	hud.update_life(life, max_life)
	
#CALLBACKS
func _on_animal_died(animal:Animal):
	audio_stream_player_2d.play()
	score += animal.max_health
	hud.update_score(score)
	if animal.animal_type == Animal.AnimalType.SNAKE:
		life -= 1
		print("vie restante: ", life)
	hud.update_life(life, max_life)
	if life <= 0:
		trigger_game_over()

func _on_game_over_timer_timeout() -> void:
	trigger_game_over()

func trigger_game_over():
	hud.on_game_over()
	animal_spawner.clear_and_stop()
	game_over_timer.stop()

func _on_restart_game():
	get_tree().reload_current_scene()
