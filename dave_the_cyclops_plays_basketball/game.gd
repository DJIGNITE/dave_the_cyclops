extends Node2D

var score = 0

func _process(delta: float) -> void:
	pass
		

func _ready():
	pass


func spawn_ball():
	const BALL = preload("res://ball.tscn")
	var ball = BALL.instantiate()
	%PathFollow2D.progress_ratio = randf()
	ball.global_position = %PathFollow2D.global_position
	add_child(ball)
	
	
func _on_ball_shoot() -> void:
	pass # Replace with function body.
	
func increase_score():
	var score_text: String = ""
	score += 1
	print(score)
	if score < 10:
		score_text = "0" + str(score) + " : 00"
	else:
		score_text = str(score) + " : 00"
	%score_label.text = score_text
	if score >= 2:
		game_over()
		
func game_over():
	score = 0
	%score_label.text = "You win!"
	%restart_timer.start()
	%ball.hide()
	


func _on_restart_timer_timeout() -> void:
	%restart_timer.stop()
	%score_label.text = "00 : 00"
	%PathFollow2D.progress_ratio = randf()
	%ball.global_position = %PathFollow2D.global_position
	%ball.show()
	
