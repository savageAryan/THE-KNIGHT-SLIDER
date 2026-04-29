
extends CharacterBody2D
@onready var wallsliding: AudioStreamPlayer = $wallsliding

@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D
var health := 5
const SPEED = 300.0
const JUMP_VELOCITY = -400.0
var is_wall_sliding = false
var friction = 130

# Slope slide settings
const SLIDE_ACCEL = 35.0
const SLIDE_FRICTION = 8.0
const MAX_SLIDE_SPEED = 450.0
@onready var slidingaudio: AudioStreamPlayer = $slidingaudio


var slide_velocity = 0.0
var sliding = false
func get_damage(damage: int):
	health -= damage

func wall_slide():

	if is_on_wall() and not is_on_floor() and velocity.y > 0:

		is_wall_sliding = true
		

		
		velocity.y = friction
		
		var wall_normal = get_wall_normal()

		velocity.x = -wall_normal.x * 5

	else:
		is_wall_sliding = false

func _physics_process(delta: float) -> void:
	
	wall_slide()

	
	if not is_on_floor():
		velocity += get_gravity() * delta

	
	var direction := Input.get_axis("left", "right")

	
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		sliding = false
		slide_velocity = 0

	
	if direction > 0:
		animated_sprite_2d.flip_h = false
	elif direction < 0:
		animated_sprite_2d.flip_h = true

	
	if is_on_floor():

		var floor_normal = get_floor_normal()

		
		if abs(floor_normal.x) > 0.05 and direction == 0:

			sliding = true
			

			var slope_dir = sign(floor_normal.x)

			slide_velocity = move_toward(
				slide_velocity,
				slope_dir * MAX_SLIDE_SPEED,
				SLIDE_ACCEL
			)

		
		elif abs(floor_normal.x) > 0.05 and direction != 0:
			sliding = false

		
		elif sliding:

			slide_velocity = move_toward(
				slide_velocity,
				0,
				SLIDE_FRICTION
			)

			if abs(slide_velocity) < 5:
				sliding = false
				slide_velocity = 0

	
	if not is_on_floor():

		sliding = false
		if direction != 0:
			velocity.x = direction * SPEED

	
	if is_on_floor():

		if sliding:
			velocity.x = slide_velocity

		else:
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

	if is_wall_sliding:
		animated_sprite_2d.play("slide_1")
		wallsliding.play()
	else:
		if sliding:

			if animated_sprite_2d.animation != "slide":
				animated_sprite_2d.play("slide")
				slidingaudio.play()

			animated_sprite_2d.frame = 2

		else:

			if is_on_floor():

				if direction == 0:
					animated_sprite_2d.play("idel")
				else:
					animated_sprite_2d.play("run")

			else:
				animated_sprite_2d.play("jump")
