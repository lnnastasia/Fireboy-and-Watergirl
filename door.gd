extends Node2D

@export var door_color := "red"
var opened := false

func _ready():
	$DoorFrame.texture = load("res://door_frame.png")
	if door_color == "red":
		$DoorInner.texture = load("res://door_inner_red.png")
	else:
		$DoorInner.texture = load("res://door_inner_blue.png")

func open_door():
	if opened:
		return
	opened = true
	$DoorInner.hide()

	if door_color == "red":
		GameManager.red_door_opened = true
	elif door_color == "blue":
		GameManager.blue_door_opened = true

	GameManager.check_doors()

func close_door():
	if not opened:
		return
	opened = false
	$DoorInner.show()

	if door_color == "red":
		GameManager.red_door_opened = false
	elif door_color == "blue":
		GameManager.blue_door_opened = false
