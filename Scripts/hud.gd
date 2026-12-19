extends CanvasLayer
class_name HUD

#HUD items
@onready var score_label: Label = %Score_Label
@onready var life_label: Label = %Life_Label
@onready var countdown_label: Label = %Countdown_Label
@onready var game_over: Label = %"GAME OVER"

@onready var restart_button: Button = %Restart_Button

signal restart_button_pressed

func update_score(new_score:int):
	score_label.text = "Score: %d" %new_score

func update_timer(new_timer:float):
	countdown_label.text = "Timer: %d" %new_timer

func update_life(new_life:float, max_life):
	life_label.text = "Life: %d/%d" % [new_life, max_life]

func on_game_over():
	restart_button.visible = true
	game_over.visible = true
	
func _on_restart_button_pressed():
	restart_button_pressed.emit()
