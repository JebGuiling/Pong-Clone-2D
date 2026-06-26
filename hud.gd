extends CanvasLayer

signal start_game
var score = 0

func _ready() -> void:
	pass


func _process(delta: float) -> void:
	pass

func show_message(text):
	$Message.text = text
	$Message.show()
	$StartButton.show()
	


func _on_start_button_pressed() -> void:
	$StartButton.hide()
	start_game.emit()


func _on_main_hit() -> void:
	score += 1
	$Score1.text = str(score)
	$Score1.show()
	
