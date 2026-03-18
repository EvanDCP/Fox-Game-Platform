extends CanvasLayer

@onready var life_label = $Control/Life
@onready var status_label = $Control/GameStatus
@onready var restart_button = $Control/RestartButton

func set_life (life: int):
	life_label.text = str(life)
	
func show_win_screen ():
	status_label.text = "YOU WIN !!!"
	status_label.show()
	restart_button.show()
	
	
func show_lose_screen ():
	status_label.text = "GAME OVER"
	status_label.show()
	restart_button.show()
	
func _on_restart_button_pressed() -> void:
	print("RESTART")
	get_tree().reload_current_scene() 
	
	
