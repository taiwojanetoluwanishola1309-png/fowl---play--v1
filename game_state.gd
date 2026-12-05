extends Node
var warnings = 0
var max_warnings = 3
var goal = 30
var message = ""
var eaten = 0
var outrage = 0
var bird_home = false
var score = 0
var blower_used = false
var card_seen = false




func reset(): 
	warnings = 0
	card_seen = false
