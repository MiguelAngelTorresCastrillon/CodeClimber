extends Node2D

func _ready() -> void:
	var player_scene = load(GameManager.get_player_scene())
	var player = player_scene.instantiate()
	player.position = Vector2(96, 800)
	add_child(player)
