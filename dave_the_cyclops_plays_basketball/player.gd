extends CharacterBody2D

signal pickup_ball_sig
var score = 0

func _physics_process(delta):
	var direction = Input.get_axis("move_left","move_right")
	
	velocity.x = direction * 600
	
	if global_position.x < 40:
		global_position.x += 5 
		if global_position.x < 35:
			velocity.x = 0
		else:
			velocity.x = direction * 600
			
	if velocity.x < 0:
		$AnimatedSprite2D.play("turn_left")
	
	if velocity.x > 0:
		$AnimatedSprite2D.play("turn_right")
		
	if Input.is_action_just_pressed("jump") and is_on_floor():
		velocity.y = -400
		
	if not is_on_floor():
		velocity.y += 980 * delta
		
	if Input.is_action_pressed("crouch"):
		velocity.x *= 0.7
		$AnimatedSprite2D.play("crouch")
		
	move_and_slide()
	check_ball_pickup()
	
func check_ball_pickup():
	var overlapping_ball = %pickup_radius.get_overlapping_bodies()
	if %ball in overlapping_ball:
		pickup_ball()
			
func pickup_ball():
	pickup_ball_sig.emit()
	
	
