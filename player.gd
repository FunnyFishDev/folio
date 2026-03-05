extends CharacterBody2D

@onready var _animation = $AnimatedSprite2D
@onready var _collision = $CollisionShape2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	
	if is_on_floor():
		if Input.is_action_just_pressed("ui_up"):
			velocity.y = JUMP_VELOCITY
			
		var direction := Input.get_axis("ui_left", "ui_right")
		if direction:
			velocity.x = direction * SPEED
			_animation.flip_h = direction < 0.0
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)
			
		if abs(velocity.x) >= 300.0:
			_animation.play("run")
		elif abs(velocity.x) > 0.0:
			_animation.play("walk")

	else:
		if velocity.y < 0.0:
			_animation.play("jump")
		elif velocity.y > 0.0:
			_animation.play("fall")
			
		velocity += get_gravity() * delta
		
	print(position)
	print(_animation.position)
	if velocity.is_zero_approx():
		_animation.play("default")
		if Input.is_action_pressed("ui_crouch"):
			_animation.rotation = -PI/2.0
			_animation.position = Vector2(0.0, 50.0)
			_animation.modulate = Color(1,0,0)
		else:
			_animation.rotation = 0.0
			_animation.position = Vector2(0.0, 0.0)
			_animation.modulate = Color(1,1,1)
			
	

	move_and_slide()
	
