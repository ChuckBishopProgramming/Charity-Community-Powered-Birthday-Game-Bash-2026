extends CanvasLayer

# Notifies `Main` node that the button has been pressed
signal start_game

func show_message(text):
	$Message.text = text
	$Message.show()
	$MessageTimer.start()
	
func show_game_over():
	show_message("Game Over")
	# Wait until the MessageTimer has counted down.
	await $MessageTimer.timeout

	$Message.text = "Dodge the Socks!"
	$Message.show()
	# Make a one-shot timer and wait for it to finish.
	await get_tree().create_timer(1.0).timeout
	$StartButton.show()

func update_score(score):
	$ScoreLabel.text = str(score)


func _on_start_button_pressed():
	$StartButton.hide()	
	start_game.emit()


func _on_message_timer_timeout():
	$Message.hide()

func _on_pause_pressed():
	$ExitPause.show()
	$PausePopup.show()
	if get_tree().paused == true:
		get_tree().paused = false
		$ExitPause.hide()
		$PausePopup.hide()
	elif get_tree().paused == false:
		get_tree().paused = true
		$ExitPause.show()
		$PausePopup.show()

func _on_exit_pause_pressed():
	$ExitPause.hide()
	$PausePopup.hide()
	get_tree().paused = false
