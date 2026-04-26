extends CharacterBody2D

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var collision_shape_2d_2: CollisionShape2D = $CollisionShape2D2
const WALL_SLIDE_SPEED = 20
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var wall_sliding = false
var wall_stick_time = 0.12
var wall_stick_timer = 0.0
const SLIDE_SPEED = 320.0
const SLIDE_ACCEL = 35.0

func _physics_process(delta: float) -> void:
	
	if not is_on_floor():
		
		if is_on_wall() and velocity.y > 0:
			wall_sliding = true
			wall_stick_timer = wall_stick_time
		if wall_stick_timer > 0:
			wall_stick_timer -= delta
			wall_sliding = true
			velocity.y = min(velocity.y, 20)
			velocity.x = 0
	

	# Gravity
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	# Input
	var direction := Input.get_axis("left", "right")

	# Jump
	if Input.is_action_just_pressed("jump") and is_on_floor():
		if is_on_floor():
			velocity.y = JUMP_VELOCITY
			
		elif wall_sliding:
			velocity.y = JUMP_VELOCITY
			if get_wall_normal().x > 0:
				velocity.x = 350
			else:
				velocity.x = -350

	# Flip sprite
	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true

	# Sliding check
	var sliding = false

	if is_on_floor():

		var floor_normal = get_floor_normal()

		if abs(floor_normal.x) > 0.05 and direction == 0:

			sliding = true

			var slope_dir = sign(floor_normal.x)

			velocity.x = move_toward(
				velocity.x,
				slope_dir * SLIDE_SPEED,
				SLIDE_ACCEL
			)

	
	if not sliding:

		if direction != 0:
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, 20)

	
	move_and_slide()

	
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
	
	
	if is_on_floor() and not wall_sliding:
		if velocity.y > 0:
			wall_sliding = true
			
			velocity.y = min(velocity.y, 80)
			
	if wall_sliding:
		if is_on_wall():
			if velocity.x > 0:
				wall_sliding = true
				velocity.y = min(velocity.y, 80)
				velocity.x = 0

	if sliding:

		if animated_sprite_2d.animation != "slide":
			animated_sprite_2d.play("slide")

		animated_sprite_2d.frame = 2

	

	else:

		collision_shape_2d.disabled = false
		#collision_shape_2d_2.disabled = true

		if is_on_floor():

			if direction == 0:
				animated_sprite_2d.play("idel")
			else:
				animated_sprite_2d.play("run")

		else:
			
			if wall_sliding:
				animated_sprite_2d.play("slide")
				
				if get_floor_normal().x > 0:
					animated_sprite_2d.rotation = deg_to_rad(90)
				
				else:
					animated_sprite_2d.rotation = deg_to_rad(-90)
				
				
			else:
				animated_sprite_2d.play("jump")
				animated_sprite_2d.rotation = lerp_angle(animated_sprite_2d.rotation,0.0 , 0.2)
