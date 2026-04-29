extends CanvasLayer

@onready var how_to_play_panel = $HowToPlayPanel
@onready var credits_panel = $CreditsPanel
@onready var vbox = $VBoxContainer
@onready var title = $Title

func _on_play_button_pressed() -> void:
	GameManager.play_click()
	get_tree().change_scene_to_file("res://scenes/character_select.tscn")

func _on_how_to_play_button_pressed() -> void:
	GameManager.play_click()
	vbox.visible = false
	title.visible = false
	how_to_play_panel.visible = true

func _on_credits_button_pressed() -> void:
	GameManager.play_click()
	vbox.visible = false
	title.visible = false
	credits_panel.visible = true

func _on_close_how_to_pressed() -> void:
	GameManager.play_click()
	how_to_play_panel.visible = false
	vbox.visible = true
	title.visible = true

func _on_close_credits_pressed() -> void:
	GameManager.play_click()
	credits_panel.visible = false
	vbox.visible = true
	title.visible = true
