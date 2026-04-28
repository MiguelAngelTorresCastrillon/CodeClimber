extends CanvasLayer

@onready var how_to_play_panel = $HowToPlayPanel
@onready var credits_panel = $CreditsPanel

func _on_play_button_pressed() -> void:
	get_tree().change_scene_to_file("res://scenes/character_select.tscn")

func _on_how_to_play_button_pressed() -> void:
	how_to_play_panel.visible = true

func _on_credits_button_pressed() -> void:
	credits_panel.visible = true

func _on_close_how_to_pressed() -> void:
	how_to_play_panel.visible = false

func _on_close_credits_pressed() -> void:
	credits_panel.visible = false
