extends Node2D

@export var question_id: int = 0
@export var wall_cells: Array[Vector2i] = []
var is_open: bool = false

func open_door() -> void:
	is_open = true
	var walls = get_tree().get_first_node_in_group("walls")
	if walls:
		for cell in wall_cells:
			walls.erase_cell(0, cell)

func _on_proximity_trigger_body_entered(body: Node) -> void:
	if body.is_in_group("player") and not is_open:
		QuizManager.show_question(question_id, self)

func _on_proximity_trigger_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		QuizManager.hide_quiz()
