extends Area2D

@export var target_platform: Node2D
var pressed := false
var player_on_button: CharacterBody2D = null

func _on_body_entered(body):
	if body is CharacterBody2D and not pressed:
		pressed = true
		player_on_button = body
		$Sprite2D.texture = load("res://button_down.png")
		if target_platform:
			target_platform.hide()
			target_platform.get_node("CollisionShape2D").set_deferred("disabled", true)

func _on_body_exited(body):
	if body is CharacterBody2D and body == player_on_button:
		pressed = false
		player_on_button = null
		$Sprite2D.texture = load("res://button_up.png")
		if target_platform:
			target_platform.show()
			target_platform.get_node("CollisionShape2D").set_deferred("disabled", false)
