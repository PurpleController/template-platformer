extends CharacterBody2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0

func _ready() -> void:
	$"../FinishLine/uwin".visible = false
	$Screenshot20261217191233_829.visible = false
	$Screenshot20261220154113_865.visible = false
	if Global.die >= 100:
		$"Screenshot20261217191233_829".visible = true
		print("dro dsdkx")
	if Global.restart >= 100:
		$Screenshot20261220154113_865.visible = true

func _physics_process(delta: float) -> void:
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Handle jump.
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var direction := Input.get_axis("move_left", "move_right")
	if direction:
		velocity.x = direction * SPEED
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)

	move_and_slide()

func _input(_event: InputEvent) -> void:
	if Input.is_action_just_pressed("restart"):
		Global.restart += 1
		get_tree().reload_current_scene()

func _on_killzone_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		print("died")
		Global.die += 1
		get_tree().call_deferred("reload_current_scene")

func _on_finish_line_body_entered(body: Node2D) -> void:
	if body is CharacterBody2D:
		$"../FinishLine/uwin".visible = true
