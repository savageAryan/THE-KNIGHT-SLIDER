
extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var is_wall_sliding = false
var friction = 130

# Slope slide settings
const SLIDE_ACCEL = 35.0
const SLIDE_FRICTION = 8.0
const MAX_SLIDE_SPEED = 450.0

var slide_velocity = 0.0
var sliding = false


func wall_slide():

	if is_on_wall() and not is_on_floor() and velocity.y > 0:

		is_wall_sliding = true

		# slow fall
		velocity.y = friction

		# stick to wall
		var wall_normal = get_wall_normal()

		velocity.x = -wall_normal.x * 5

	else:
		is_wall_sliding = false

func _physics_process(delta: float) -> void:
	
	wall_slide()

	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Input
	var direction := Input.get_axis("left", "right")

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		sliding = false
		slide_velocity = 0

	# Flip sprite
	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true

	# Detect slope
	if is_on_floor():

		var floor_normal = get_floor_normal()

		# slide only when not pressing movement
		if abs(floor_normal.x) > 0.05 and direction == 0:

			sliding = true

			var slope_dir = sign(floor_normal.x)

			slide_velocity = move_toward(
				slide_velocity,
				slope_dir * MAX_SLIDE_SPEED,
				SLIDE_ACCEL
			)

		# walking uphill/downhill
		elif abs(floor_normal.x) > 0.05 and direction != 0:
			sliding = false

		# flat ground momentum
		elif sliding:

			slide_velocity = move_toward(
				slide_velocity,
				0,
				SLIDE_FRICTION
			)

			if abs(slide_velocity) < 5:
				sliding = false
				slide_velocity = 0

	# Air movement
	if not is_on_floor():

		sliding = false
		if direction != 0:
			velocity.x = direction * SPEED

	# Ground movement
	if is_on_floor():

		if sliding:
			velocity.x = slide_velocity

		else:
			if direction != 0:
				velocity.x = direction * SPEED
			else:
				velocity.x = move_toward(velocity.x, 0, 20)

	# Move
	move_and_slide()

	# Rotation to match slope
	if is_on_floor():

		var floor_normal = get_floor_normal()
		var slope_angle = floor_normal.angle() + deg_to_rad(90)

		animated_sprite_2d.rotation = lerp_angle(
			animated_sprite_2d.rotation,
			slope_angle,
			0.15
		)

	else:

		animated_sprite_2d.rotation = lerp_angle(
			animated_sprite_2d.rotation,
			0.0,
			0.15
		)

	if is_wall_sliding:
		animated_sprite_2d.play("slide_1")
	else:
		if sliding:

			if animated_sprite_2d.animation != "slide":
				animated_sprite_2d.play("slide")

			animated_sprite_2d.frame = 2

		else:

			if is_on_floor():

				if direction == 0:
					animated_sprite_2d.play("idel")
				else:
					animated_sprite_2d.play("run")

			else:
				animated_sprite_2d.play("jump")
