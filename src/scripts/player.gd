extends CharacterBody2D

@export var speed: float = 240.0
@export var jump_velocity: float = -520.0
@export var gravity: float = 1200.0

@onready var sprite: Sprite2D = $Visual/Body

@onready var interact_area: Area2D = $InteractArea
var interact_target: Area2D = null

@export var walk_bob_amount := 2.0
@export var walk_leg_swing_deg := 25.0
@export var walk_speed := 10.0

@onready var visual: Node2D = $Visual
@onready var leg_l: Node2D = $Visual/HipL/LegL
@onready var leg_r: Node2D = $Visual/HipR/LegR

var walk_t := 0.0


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

	var moving: bool = abs(velocity.x) > 1.0 and is_on_floor()

	if moving:
		walk_t += delta * walk_speed * (abs(velocity.x) / speed)
		var swing := deg_to_rad(walk_leg_swing_deg) * sin(walk_t)
		leg_l.rotation = swing
		leg_r.rotation = -swing
		visual.position.y = sin(walk_t * 2.0) * walk_bob_amount
	else:
		# ease back to idle pose
		walk_t = 0.0
		leg_l.rotation = lerp(leg_l.rotation, 0.0, 12.0 * delta)
		leg_r.rotation = lerp(leg_r.rotation, 0.0, 12.0 * delta)
		visual.position.y = lerp(visual.position.y, 0.0, 12.0 * delta)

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
