extends Area2D

var pressed := false
var player_on_button: CharacterBody2D = null

func _on_body_entered(body):
	if body is CharacterBody2D and not pressed:
		pressed = true
		player_on_button = body
		get_parent().get_node("Sprite2D").texture = load("res://button_down.png")
		var platform = get_tree().current_scene.get_node("GhostPlatform")
		if platform:
			platform.hide()
			platform.get_node("CollisionShape2D").set_deferred("disabled", true)

func _on_body_exited(body):
	if body is CharacterBody2D and body == player_on_button:
		pressed = false
		player_on_button = null
		get_parent().get_node("Sprite2D").texture = load("res://button_up.png")
		var platform = get_tree().current_scene.get_node("GhostPlatform")
		if platform:
			platform.show()
			platform.get_node("CollisionShape2D").set_deferred("disabled", false)
