extends CanvasLayer

@onready var flash_overlay = $FlashOverlay
@onready var question_label = $PanelContainer/VBoxContainer/question_label
@onready var feedback_label = $PanelContainer/VBoxContainer/feedback_label
@onready var timer_label = $PanelContainer/VBoxContainer/timer_label
@onready var btns = [
	$PanelContainer/VBoxContainer/btn_a,
	$PanelContainer/VBoxContainer/btn_b,
	$PanelContainer/VBoxContainer/btn_c,
	$PanelContainer/VBoxContainer/btn_d,
]

var time_left: float = 15.0
var counting: bool = false

func load_question(q: Dictionary) -> void:
	question_label.text = q["text"]
	feedback_label.text = ""
	time_left = 15.0
	timer_label.text = "⏱ 15"
	counting = true
	for i in 4:
		btns[i].text = ["A","B","C","D"][i] + ") " + q["options"][i]

func _process(delta: float) -> void:
	if not counting:
		return
	time_left -= delta
	timer_label.text = "⏱ " + str(ceil(time_left))
	if time_left <= 0:
		counting = false
		QuizManager.time_expired()

func show_feedback(msg: String) -> void:
	feedback_label.text = msg
	_flash()

func _flash() -> void:
	var tween = create_tween()
	tween.tween_property(flash_overlay, "color", Color(1, 0, 0, 0.5), 0.1)
	tween.tween_property(flash_overlay, "color", Color(1, 0, 0, 0.0), 0.3)

func stop_timer() -> void:
	counting = false

func _on_btn_a_pressed():
	GameManager.play_click()
	QuizManager.submit_answer(0)

func _on_btn_b_pressed():
	GameManager.play_click()
	QuizManager.submit_answer(1)

func _on_btn_c_pressed():
	GameManager.play_click()
	QuizManager.submit_answer(2)

func _on_btn_d_pressed():
	GameManager.play_click()
	QuizManager.submit_answer(3)
