extends CharacterBody2D

signal died

const SPEED := 260.0
const ACCEL := 1800.0
const FRICTION := 2200.0
const JUMP_VELOCITY := -600.0
const GRAVITY := 1500.0
const COYOTE_TIME := 0.1
const JUMP_BUFFER := 0.1

var coyote := 0.0
var jump_buffer := 0.0
var dead := false

func _physics_process(delta):
	if dead:
		return

	if not is_on_floor():
		velocity.y += GRAVITY * delta
		coyote -= delta
	else:
		coyote = COYOTE_TIME

	if Input.is_action_just_pressed("jump"):
		jump_buffer = JUMP_BUFFER
	else:
		jump_buffer -= delta

	if jump_buffer > 0.0 and coyote > 0.0:
		velocity.y = JUMP_VELOCITY
		jump_buffer = 0.0
		coyote = 0.0

	if Input.is_action_just_released("jump") and velocity.y < 0.0:
		velocity.y *= 0.5

	var dir := Input.get_axis("move_left", "move_right")
	if dir != 0.0:
		velocity.x = move_toward(velocity.x, dir * SPEED, ACCEL * delta)
	else:
		velocity.x = move_toward(velocity.x, 0.0, FRICTION * delta)

	move_and_slide()

func die():
	if dead:
		return
	dead = true
	died.emit()
