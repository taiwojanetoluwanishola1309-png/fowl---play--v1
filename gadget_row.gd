extends HBoxContainer

func _process(_delta):
	$DecoyButton.disabled = not get_tree().current_scene.get_node("player").decoy_ready
	$BlowerButton.disabled = GameState.blower_used
	
func _on_decoy_button_pressed():
	get_tree().current_scene.get_node("player").drop_decoy()
	
func _on_blower_button_pressed():
	get_tree().current_scene.get_node("player").use_blower()
