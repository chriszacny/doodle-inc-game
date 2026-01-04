extends CharacterBody2D

@export var speed: float = 240.0
@export var jump_velocity: float = -520.0
@export var gravity: float = 1200.0

@onready var sprite: Sprite2D = $Visual/Body

@onready var interact_area: Area2D = $InteractArea
var interact_target: Area2D = null


func _physics_process(delta: float) -> void:
	# Apply gravity when not grounded
	if not is_on_floor():
		velocity.y += gravity * delta
	else:
		# Small stabilization (optional)
		if velocity.y > 0:
			velocity.y = 0

	# Horizontal input
	var dir := Input.get_axis("move_left", "move_right") # -1..1
	velocity.x = dir * speed

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = jump_velocity

	# Flip sprite based on direction (optional)
	if dir != 0 and sprite:
		sprite.flip_h = dir > 0

	move_and_slide()


func _process(_delta: float) -> void:
	if Input.is_action_just_pressed("interact") and interact_target != null:
		print("open")


func _on_interact_area_area_entered(area: Area2D) -> void:
	if area.is_in_group("interactable"):
		interact_target = area


func _on_interact_area_area_exited(area: Area2D) -> void:
	if interact_target == area:
		interact_target = null
