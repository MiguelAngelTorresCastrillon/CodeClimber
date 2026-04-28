extends Node2D

@export var question_id: int = 0
@export var wall_cells: Array[Vector2i] = []
var is_open: bool = false

@onready var audio = AudioStreamPlayer.new()

func _ready() -> void:
	add_child(audio)
	audio.stream = load("res://Assets/sounds/yodguard-wind-magic-2-378627.mp3")
	audio.volume_db = -15.0

func open_door() -> void:
	is_open = true
	audio.play()
	var walls = get_tree().get_first_node_in_group("walls")
	if walls:
		var shader_material = ShaderMaterial.new()
		shader_material.shader = load("res://shaders/wall_dissolve.gdshader")
		walls.material = shader_material
		var tween = create_tween()
		tween.tween_method(
			func(v): shader_material.set_shader_parameter("dissolve", v),
			0.0, 1.0, 0.8
		)
		await tween.finished
		for cell in wall_cells:
			walls.erase_cell(0, cell)
		walls.material = null

func _on_proximity_trigger_body_entered(body: Node) -> void:
	if body.is_in_group("player") and not is_open:
		QuizManager.show_question(question_id, self)

func _on_proximity_trigger_body_exited(body: Node) -> void:
	if body.is_in_group("player"):
		QuizManager.hide_quiz()
