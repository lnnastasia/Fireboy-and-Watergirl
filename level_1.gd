extends Node2D

func _ready():
	var fade = $Fade
	if fade:
		fade.fade_in()
