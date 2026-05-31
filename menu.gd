extends Node2D

var sound_on := true
var stats_visible := false

func _ready():
	update_stats()
	$RichTextLabel.visible = false
	if has_node("BackButton"):
		$BackButton.visible = false

func _input(event):
	if event.is_action_pressed("ui_cancel"):
		if stats_visible:
			_on_back_pressed()

func update_stats():
	var fire = GameManager.gems_fireboy
	var water = GameManager.gems_watergirl
	var total = GameManager.get_total_gems()
	var max_gems = GameManager.total_gems_in_game
	$RichTextLabel.text = "[center][color=white]Алмазов собрано[/color]\n\n[color=#ed2c03]Огонь: " + str(fire) + "[/color]\n[color=#4488FF]Вода: " + str(water) + "[/color]\n\n[color=white]Всего: " + str(total) + "/" + str(max_gems) + "[/color][/center]"

func _on_play_pressed():
	GameManager.reset_game()
	get_tree().change_scene_to_file("res://level1.tscn")

func _on_stats_pressed():
	stats_visible = true

	$Button.visible = false
	$Button2.visible = false
	$Button3.visible = false
	if has_node("Button4"):
		$Button4.visible = false

	update_stats()  # ← обновляет данные перед показом
	$RichTextLabel.visible = true
	if has_node("BackButton"):
		$BackButton.visible = true

func _on_back_pressed():
	stats_visible = false

	$Button.visible = true
	$Button2.visible = true
	$Button3.visible = true
	if has_node("Button4"):
		$Button4.visible = true

	$RichTextLabel.visible = false
	if has_node("BackButton"):
		$BackButton.visible = false

func _on_sound_pressed():
	sound_on = not sound_on
	if sound_on:
		$Button3.text = "Звук: ВКЛ"
		AudioServer.set_bus_mute(0, false)
	else:
		$Button3.text = "Звук: ВЫКЛ"
		AudioServer.set_bus_mute(0, true)

func _on_exit_pressed():
	get_tree().quit()
