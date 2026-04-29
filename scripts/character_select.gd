extends CanvasLayer

func _on_select_hero_pressed() -> void:
	GameManager.play_click()
	GameManager.selected_character = "hero"
	get_tree().change_scene_to_file("res://scenes/test_scene.tscn")

func _on_select_hero_blue_pressed() -> void:
	GameManager.play_click()
	GameManager.selected_character = "goose"
	get_tree().change_scene_to_file("res://scenes/test_scene.tscn")
