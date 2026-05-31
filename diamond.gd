extends Area2D

@export var gem_color := "red"
var time := 0.0
var start_y := 0.0

func _ready():
	start_y = $Sprite2D.position.y

	if gem_color == "red":
		$Sprite2D.texture = load("res://gem_red.png")
	elif gem_color == "blue":
		$Sprite2D.texture = load("res://gem_blue.png")

	collision_mask = 6

func _process(delta):
	time += delta * 4
	$Sprite2D.position.y = start_y + sin(time) * 3

func _on_body_entered(body):
	if body is CharacterBody2D:
		if gem_color == "red" and body.player_id == 1:
			GameManager.gem_collected(1)
			queue_free()
		elif gem_color == "blue" and body.player_id == 2:
			GameManager.gem_collected(2)
			queue_free()
