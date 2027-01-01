extends RigidBody2D
signal shoot

@export var shot_power = 800.0

var can_shoot = false
var holding_ball = false

func _physics_process(delta):
	if holding_ball and %player.velocity.x > 0:
		global_position = Vector2(%player.global_position.x + 75, %player.global_position.y - 75)
	elif holding_ball and %player.velocity.x < 0:
		global_position = Vector2(%player.global_position.x - 75, %player.global_position.y - 75)
		
	if Input.is_action_just_pressed("shoot")  and can_shoot:
		holding_ball = false
		can_shoot = false
		
		reparent(get_tree().current_scene, true)
		freeze = false
		set_collision_layer_value(1, false)
		%collision_timer.start()
		
		var direction = (get_global_mouse_position() - global_position).normalized()
		linear_velocity = direction * shot_power
		shoot.emit()
		
	if global_position.x < 25:
		linear_velocity *= -0.75
		
	if global_position.y > 600:
		linear_velocity.y *= -0.75

		
		
		

func pick_up_ball():
	holding_ball = true
	freeze = true
	linear_velocity = Vector2.ZERO
	angular_velocity = 0.0
	
	reparent(%player, true)
	
	position = Vector2(75, 75)
	can_shoot = true
	
func remove_ball():
	queue_free()
	
	


func _on_collision_timer_timeout() -> void:
	set_collision_layer_value(1, true)
	%collision_timer.stop()
	
	
