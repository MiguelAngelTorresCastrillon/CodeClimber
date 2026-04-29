extends Area2D

func _ready() -> void:
	$AnimatedSprite2D.play("idle")

func _on_body_entered(body: Node) -> void:
	if body.is_in_group("player"):
		GameManager.trigger_win()
