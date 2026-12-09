extends CharacterBody2D

const SPEED = 70.0
const FLOOR_RAY_DISTANCE = 7.5

@export var use_fixed_patrol: bool = false
@export var patrol_left: float = 24.0
@export var patrol_right: float = 24.0

@onready var ray_cast_left: RayCast2D = $RayCastLeft
@onready var ray_cast_right: RayCast2D = $RayCastRight
@onready var floor_ray_cast: RayCast2D = $FloorRayCast
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var spawn_x: float = global_position.x

var direction: float = 1.0


func _physics_process(delta: float) -> void:
	var grounded := is_on_floor()
	if not grounded:
		velocity += get_gravity() * delta

	var left_limit := spawn_x - patrol_left
	var right_limit := spawn_x + patrol_right

	if use_fixed_patrol:
		if global_position.x >= right_limit:
			direction = -1.0
		elif global_position.x <= left_limit:
			direction = 1.0
	else:
		if direction > 0.0 and ray_cast_right.is_colliding():
			direction = -1.0
		elif direction < 0.0 and ray_cast_left.is_colliding():
			direction = 1.0

	velocity.x = direction * SPEED

	if grounded and not _has_floor_ahead(direction):
		var reverse_direction := -direction
		var reverse_allowed := not use_fixed_patrol or (
			(reverse_direction < 0.0 and global_position.x > left_limit)
			or (reverse_direction > 0.0 and global_position.x < right_limit)
		)

		if reverse_allowed and _has_floor_ahead(reverse_direction):
			direction = reverse_direction
			velocity.x = direction * SPEED
		else:
			velocity.x = 0.0

	animated_sprite_2d.flip_h = direction < 0.0
	move_and_slide()


func _has_floor_ahead(check_direction: float) -> bool:
	floor_ray_cast.position.x = FLOOR_RAY_DISTANCE * check_direction
	floor_ray_cast.force_raycast_update()
	return floor_ray_cast.is_colliding()
