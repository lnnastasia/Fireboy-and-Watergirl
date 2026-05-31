extends Area2D

@export var hazard_type := "lava"
var time := 0.0
var base_y := 1.0

func _ready():
	base_y = $Sprite2D.scale.y

	if hazard_type == "lava":
		var tex = ResourceLoader.load("res://lava.png")
		if tex:
			$Sprite2D.texture = tex
	elif hazard_type == "water":
		var tex = ResourceLoader.load("res://water.png")
		if tex:
			$Sprite2D.texture = tex
	elif hazard_type == "death":
		var tex = ResourceLoader.load("res://both.png")
		if tex:
			$Sprite2D.texture = tex

func _process(delta):
	time += delta * 2
	if $Sprite2D.texture:
		$Sprite2D.scale.y = base_y + sin(time) * 0.06 * base_y
		$Sprite2D.offset.y = sin(time) * 2

func _on_body_entered(body):
	if body is CharacterBody2D:
		if hazard_type == "death":
			body.die()
		elif hazard_type == "lava" and body.player_id == 2:
			body.die()
		elif hazard_type == "water" and body.player_id == 1:
			body.die()
