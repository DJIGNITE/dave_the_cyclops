extends RigidBody2D

signal scored_goal
signal respawn_ball

var can_score = true

func _physics_process(delta: float) -> void:
	var overlapping_ball = %Area2D.get_overlapping_bodies()
	
	if overlapping_ball.size() > 1 and can_score:
		can_score = false
		
		scored_goal.emit()
		respawn_ball.emit()
		%Timer.start()


func _on_timer_timeout() -> void:
	can_score = true
