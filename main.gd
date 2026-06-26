extends Node
@export var ball_scene: PackedScene

signal hit

func _ready() -> void:
	pass

func _process(delta: float) -> void:
	
	pass
	

func launch_ball():
	var ball = $ball
	
	var ball_spawn_location = $BallPath/BallSpawnLocation
	ball_spawn_location.progress_ratio = randf()
	
	
	ball.position = ball_spawn_location.position
	
	var direction = ball_spawn_location.rotation + PI / 2
	
	
	direction += randf_range(-PI / 4, PI / 4)
	ball.rotation = direction
	
	var ball_speed = Vector2(250, 0)
	ball.linear_velocity = ball_speed.rotated(direction)
	ball.linear_damp = 0

	add_child(ball)



func _on_ball_body_entered(body: Node) -> void:
	if body.name == "Wall":
		$HUD.show_message("Game Over")
		$HUD.show()	
		hit.emit()
	if body.name == "Wall2":
		$HUD.show_message("Game Over")
		$HUD.show()	
	
func _on_hud_start_game() -> void:
	var ball_spawn_location = $BallPath/BallSpawnLocation
	$HUD.show_message("Game Start")
	$HUD.show()
	await get_tree().create_timer(1.0).timeout
	$HUD.hide()
	launch_ball() 	


func _on_hit() -> void:
	pass # Replace with function body.
