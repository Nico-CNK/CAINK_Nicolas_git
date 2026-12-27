extends CanvasLayer
class_name HUD

#HUD items
@onready var score_label: Label = %Score_Label
@onready var life_label: Label = %Life_Label
@onready var countdown_label: Label = %Countdown_Label
@onready var game_over: Label = %"GAME OVER"
@onready var restart_button: Button = %Restart_Button

#Screen variables:
var screen_size_x: float = 1920
var screen_size_y: float = 1080
var screen_size: Vector2 = Vector2(screen_size_x, screen_size_y)
@onready var game_over_starting_position: Vector2 = Vector2(
	screen_size_x*0.5-game_over.size.x*0.5, 
	screen_size_y*0.15-game_over.size.y*0.5)

#Variables
var is_game_over: bool = false

#Signaux
signal restart_button_pressed

#Fonctions
func _ready() -> void:
	is_game_over = false

func _process(delta: float) -> void:
	if is_game_over == true:
		move_game_over_label(delta)
	
func update_score(new_score:int):
	score_label.text = "Score: %d" %new_score

func update_timer(new_timer:float):
	countdown_label.text = "Timer: %d" %new_timer

func update_life(new_life:float, max_life):
	life_label.text = "Life: %d/%d" % [new_life, max_life]

func on_game_over():
	restart_button.visible = true
	game_over.visible = true
	#Je place le texte GAME OVER centré horizontalement par rapport à la taille de l'écran :
	game_over.global_position = game_over_starting_position
	is_game_over = true

func move_game_over_label(delta):
	var target_position: Vector2 = Vector2(
		screen_size_x*0.5-game_over.size.x*0.5,
		screen_size_y*0.4-game_over.size.y*0.5)
	if game_over.position.y < target_position.y:
		game_over.position += Vector2(0, 10) * delta * 10
	else:
		return
func _on_restart_button_pressed():
	restart_button_pressed.emit()
