extends CanvasLayer

signal start_game
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(_delta: float) -> void:
	pass

func show_message(text):
	$Message2.text = text
	$Message2.show()
	$MessageTimer.start()
	
func show_game_over():
	show_message("Game Over")
	
	await $MessageTimer.timeout
	
	$Message2.text = "Dodge The Creeps"
	$Message2.show()
	
	await get_tree().create_timer(1.0).timeout
	$StartButton.show()

	
	


func _on_start_button_pressed() -> void:
	$StartButton.hide()
	start_game.emit()


func _on_message_timer_timeout() -> void:
	$Message2.hide()
	
func update_score(score):
	$ScoreLabel.text = str(score)
	
	
