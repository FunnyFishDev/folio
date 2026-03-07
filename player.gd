extends CharacterBody2D

@onready var _animation = $AnimatedSprite2D
@onready var _collision = $CollisionShape2D

const SPEED = 300.0
const JUMP_VELOCITY = -400.0


func _physics_process(delta: float) -> void:
	
	# Check if the player is on the ground
	if is_on_floor():
		
		# If on the ground 
		if Input.is_action_just_pressed("ui_up") && !Input.is_action_pressed("ui_down"):
			velocity.y = JUMP_VELOCITY
			
		var direction := Input.get_axis("ui_left", "ui_right")
		if direction && !Input.is_action_pressed("ui_down"):
			velocity.x = direction * SPEED
		else:
			velocity.x = move_toward(velocity.x, 0, SPEED)

	else:
		velocity += get_gravity() * delta
		
	animation()
		
	move_and_slide()
	
# 
func animation() -> void:
	_animation.rotation = 0.0
	_animation.position = Vector2(0.0, 0.0)
	_animation.modulate = Color(1,1,1)
	# that mean we are falling
	if velocity.y > 0.0:
		_animation.play("fall")
	# that mean we are going up
	elif velocity.y < 0.0:
		_animation.play("jump")
	else:
		if abs(velocity.x) > 0.0:
			_animation.flip_h = velocity.x < 0.0
			_animation.play("walk")
		else:
			_animation.play("default")
			if Input.is_action_pressed("ui_down"):
				_animation.rotation = -PI/2.0 if !_animation.flip_h else PI/2.0
				_animation.position = Vector2(0.0, 50.0)
				_animation.modulate = Color(1,0,0)
