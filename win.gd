extends Node2D

func _ready():
	await get_tree().process_frame
	var fade = $Fade
	if fade:
		fade.fade_in()

	update_stats()

func update_stats():
	var fire = GameManager.gems_fireboy
	var water = GameManager.gems_watergirl
	var total = GameManager.get_total_gems()
	var max_gems = GameManager.total_gems_in_game
	$RichTextLabel.text = "[center][color=white]Алмазов собрано[/color]\n\n[color=#ed2c03]Огонь: " + str(fire) + "[/color]\n[color=#4488FF]Вода: " + str(water) + "[/color]\n\n[color=white]Всего: " + str(total) + "/" + str(max_gems) + "[/color][/center]"

func _on_menu_pressed():
	get_tree().change_scene_to_file("res://menu.tscn")
