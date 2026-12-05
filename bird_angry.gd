extends CharacterBody2D

var direction: Vector2 = Vector2 (1, 0)
var speed: int = 80
var alarm_ready = true
var decoy_ready = true
var blower_ready = true

func _physics_process(_delta: float) -> void:
	direction = Input. get_vector("left", "right","up", "down" )
	velocity = direction * speed 
	move_and_slide()
	if Input.is_action_just_pressed("decoy") and decoy_ready:
		drop_decoy()
	if Input.is_action_just_pressed("blower") and not GameState.blower_used:
		use_blower()
	for i in get_slide_collision_count():
		var hit = get_slide_collision(i).get_collider()
		if hit and hit.get_parent().name == "borders": 
			ring_alarm()
			
			
func ring_alarm():
	if not alarm_ready:
		return
	alarm_ready = false
	$FenceSound.play()
	GameState.outrage +=2
	get_tree().get_first_node_in_group("toast").show_message("How dear you touch my fence!")
	get_tree().get_first_node_in_group("farmer").hear_alarm(global_position)
	await get_tree().create_timer(3.0).timeout
	alarm_ready = true
	
func drop_decoy():
	decoy_ready = false
	GameState.outrage +=2
	var cardboard = Sprite2D.new()
	cardboard.texture =  $Bird.texture
	cardboard.scale = $Bird.scale
	cardboard.modulate = Color(0.75,0.55, 0.3)
	cardboard.texture_filter = CanvasItem. TEXTURE_FILTER_NEAREST
	cardboard.global_position = global_position
	get_parent().add_child(cardboard)
	get_tree(). get_first_node_in_group("farmer").fooled(global_position)
	get_tree(). get_first_node_in_group("toast").show_message("Is that the bird ?!")
	await get_tree().create_timer(5.0).timeout
	cardboard.queue_free()
	
func use_blower():
	GameState.blower_used = true
	GameState.outrage +=2
	speed = 150
	get_tree().get_first_node_in_group("toast").show_message ("That's MY leaf blower!")
	await get_tree(). create_timer(2.0).timeout
	speed = 80
	
	
	
	
