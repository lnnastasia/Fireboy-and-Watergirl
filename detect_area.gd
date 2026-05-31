extends Area2D

func _on_body_entered(body):
	if body is CharacterBody2D:
		var door = get_parent()
		if door.door_color == "red" and body.player_id == 1:
			door.open_door()
		elif door.door_color == "blue" and body.player_id == 2:
			door.open_door()

func _on_body_exited(body):
	if body is CharacterBody2D:
		var door = get_parent()
		if door.door_color == "red" and body.player_id == 1:
			door.close_door()
		elif door.door_color == "blue" and body.player_id == 2:
			door.close_door()
