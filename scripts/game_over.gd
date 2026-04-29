extends CanvasLayer

func _on_button_pressed() -> void:
	GameManager.play_click()
	get_tree().change_scene_to_file("res://scenes/test_scene.tscn")
