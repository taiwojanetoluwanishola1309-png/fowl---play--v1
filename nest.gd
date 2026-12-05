extends Area2D


var calm_timer = 0.0

func _on_body_entered(body: Node2D) -> void:
	if body.name !="player":
		return
	GameState.bird_home = true
	var farmer = get_tree().get_first_node_in_group("farmer")
	if farmer.chasing or farmer.hunting:
		farmer.start_guard()
	if GameState.eaten >= 40:
		$GreedSound.play()
		get_tree().get_first_node_in_group ("health_bar").game_over("The most important thing is I got home safely.")
	elif GameState.eaten >= GameState.goal:
		$WinSound.play()
		get_tree().get_first_node_in_group ("health_bar").game_over("Got what I needed the most!")
		

func _on_body_exited(body: Node2D) -> void:
	if body.name == "player":
		GameState.bird_home = false
		
func _process(delta):
	if GameState.bird_home and GameState.outrage > 0:
		calm_timer += delta
		if calm_timer >= 2.0:
			calm_timer = 0.0
			GameState.outrage -= 1
	
