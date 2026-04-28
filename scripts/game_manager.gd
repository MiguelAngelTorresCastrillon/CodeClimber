extends Node
var selected_character: String = "hero"

func trigger_game_over():
	get_tree().change_scene_to_file("res://scenes/game_over.tscn")

func trigger_win():
	get_tree().change_scene_to_file("res://scenes/win.tscn")
