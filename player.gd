extends CharacterBody2D

@export var player_id := 1
@export var element := "fire"
@export var speed := 200.0
@export var jump_force := -400.0

var gravity := 1000.0

func _ready():
	if player_id == 0:
		return
	if player_id == 1:
		collision_layer = 2
		collision_mask = 1
		$AnimatedSprite2D.sprite_frames = load("res://fireboy_frames.tres")
	else:
		collision_layer = 4
		collision_mask = 1
		$AnimatedSprite2D.sprite_frames = load("res://watergirl_frames.tres")

func _physics_process(delta):
	if player_id == 0:
		return

	if Input.is_action_just_pressed("ui_cancel"):
		get_tree().change_scene_to_file("res://menu.tscn")
		return

	velocity.y += gravity * delta

	var direction := 0.0
	if player_id == 1:
		direction = Input.get_axis("p1_left", "p1_right")
	else:
		direction = Input.get_axis("p2_left", "p2_right")

	velocity.x = direction * speed

	if player_id == 1:
		if Input.is_action_just_pressed("p1_jump") and is_on_floor():
			velocity.y = jump_force
	else:
		if Input.is_action_just_pressed("p2_jump") and is_on_floor():
			velocity.y = jump_force

	if not is_on_floor():
		if velocity.y < 0:
			if $AnimatedSprite2D.animation != "jump_up":
				$AnimatedSprite2D.play("jump_up")
		else:
			if $AnimatedSprite2D.animation != "jump_down":
				$AnimatedSprite2D.play("jump_down")
	elif velocity.x > 0:
		$AnimatedSprite2D.flip_h = false
		if $AnimatedSprite2D.animation != "run":
			$AnimatedSprite2D.play("run")
	elif velocity.x < 0:
		$AnimatedSprite2D.flip_h = true
		if $AnimatedSprite2D.animation != "run":
			$AnimatedSprite2D.play("run")
	else:
		if $AnimatedSprite2D.animation != "idle":
			$AnimatedSprite2D.play("idle")

	move_and_slide()

func die():
	GameManager.reset_level_gems()
	get_tree().call_deferred("reload_current_scene")
