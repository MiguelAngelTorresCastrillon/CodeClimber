extends Node

var current_door = null
var ui = null
var quiz_scene = preload("res://scenes/quiz_ui.tscn")

func show_question(qid: int, door):
	current_door = door
	if ui == null:
		ui = quiz_scene.instantiate()
		get_tree().root.add_child(ui)
	ui.load_question(Questions.BANK[qid])
	ui.visible = true

func hide_quiz():
	if ui:
		ui.stop_timer()
		ui.visible = false
	current_door = null

func submit_answer(idx: int):
	if not current_door:
		return
	var q = Questions.BANK[current_door.question_id]
	if idx == q["correct"]:
		current_door.open_door()
		hide_quiz()
	else:
		ui.show_feedback("❌ Incorrecto — la lava sigue subiendo...")

func time_expired():
	if ui:
		ui.show_feedback("⏰ ¡Tiempo agotado! La lava sube más rápido...")
	if current_door:
		current_door.speed_penalty()
