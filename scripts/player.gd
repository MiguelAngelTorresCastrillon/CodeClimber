extends CharacterBody2D

const SPEED = 180.0
const JUMP_VELOCITY = -420.0
const GRAVITY = 900.0

@onready var sprite = $AnimatedSprite2D
@onready var jump_sound = $JumpSound

func _physics_process(delta: float) -> void:
	if QuizManager.ui != null and QuizManager.ui.visible:
		velocity.x = 0
		return

	if not is_on_floor():
		velocity.y += GRAVITY * delta

	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		jump_sound.play()

	var direction = Input.get_axis("move_left", "move_right")
	velocity.x = direction * SPEED

	move_and_slide()
	_update_animation(direction)

func _update_animation(direction: float) -> void:
	if not is_on_floor():
		sprite.play("jump")
	elif direction != 0:
		sprite.play("run")
		sprite.flip_h = direction < 0
	else:
		sprite.play("idle")

func die() -> void:
	sprite.play("death")
	set_physics_process(false)
	await sprite.animation_finished
	GameManager.trigger_game_over()
