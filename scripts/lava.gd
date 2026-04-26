extends Node2D

@export var rise_speed: float = 20.0

func _process(delta: float) -> void:
	position.y -= rise_speed * delta

func _on_kill_zone_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		body.die()
