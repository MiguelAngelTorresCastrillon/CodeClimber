extends Node2D

func _ready() -> void:
	var player_scene = load(GameManager.get_player_scene())
	var player = player_scene.instantiate()
	player.position = Vector2(200, 100)
	add_child(player)
	var camera = player.get_node("Camera2D")
	camera.make_current()
