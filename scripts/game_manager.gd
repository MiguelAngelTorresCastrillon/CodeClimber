extends Node

var selected_character: String = "hero"
var click_sound: AudioStreamPlayer

func _ready() -> void:
	click_sound = AudioStreamPlayer.new()
	click_sound.stream = load("res://Assets/sounds/universfield-computer-mouse-click-02-383961.mp3")
	click_sound.volume_db = 20.0
	add_child(click_sound)

func play_click() -> void:
	click_sound.play()

func trigger_game_over():
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")

func trigger_win():
	get_tree().change_scene_to_file("res://scenes/win.tscn")

func get_player_scene() -> String:
	if selected_character == "goose":
		return "res://scenes/goose.tscn"
	return "res://scenes/player.tscn"
