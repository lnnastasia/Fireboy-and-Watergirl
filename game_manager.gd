extends Node

var doors_opened := 0
var total_doors := 2
var gems_fireboy := 0
var gems_watergirl := 0
var gems_fireboy_level := 0
var gems_watergirl_level := 0
var total_gems_in_game := 14
var music_player: AudioStreamPlayer

var red_door_opened := false
var blue_door_opened := false

func _ready():
	music_player = AudioStreamPlayer.new()
	var music = load("res://music.mp3")
	music_player.stream = music
	music_player.volume_db = -10
	music_player.finished.connect(_on_music_finished)
	add_child(music_player)
	music_player.play()

func _on_music_finished():
	music_player.play()

func check_doors():
	if red_door_opened and blue_door_opened:
		red_door_opened = false
		blue_door_opened = false
		gems_fireboy_level = 0
		gems_watergirl_level = 0
		var current_scene = get_tree().current_scene.scene_file_path
		if current_scene == "res://level1.tscn":
			get_tree().call_deferred("change_scene_to_file", "res://level2.tscn")
		elif current_scene == "res://level2.tscn":
			get_tree().call_deferred("change_scene_to_file", "res://win.tscn")

func gem_collected(player_id: int):
	if player_id == 1:
		gems_fireboy += 1
		gems_fireboy_level += 1
	elif player_id == 2:
		gems_watergirl += 1
		gems_watergirl_level += 1

func get_total_gems() -> int:
	return gems_fireboy + gems_watergirl

func reset_level_gems():
	gems_fireboy -= gems_fireboy_level
	gems_watergirl -= gems_watergirl_level
	gems_fireboy_level = 0
	gems_watergirl_level = 0

func reset_game():
	doors_opened = 0
	gems_fireboy = 0
	gems_watergirl = 0
	gems_fireboy_level = 0
	gems_watergirl_level = 0
	red_door_opened = false
	blue_door_opened = false
