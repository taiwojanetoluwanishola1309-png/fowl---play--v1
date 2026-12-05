extends PanelContainer
@onready var dim = get_parent().get_node("Dim")

func _ready():
	if GameState.card_seen:
		hide()
		dim.hide()
		return
	show()
	get_tree().paused = true
	var blink = create_tween().set_loops()
	blink.tween_property($VBoxContainer/StartHint,  "modulate:a", 0.3, 0.6)
	blink.tween_property($VBoxContainer/StartHint,  "modulate:a", 1.0, 0.6)
	
	
func _unhandled_input(event):
	if visible and event. is_action_pressed("ui_accept"):
		GameState.card_seen = true
		hide()
		dim.hide()
		get_tree().paused = false
