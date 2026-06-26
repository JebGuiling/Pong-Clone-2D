extends CharacterBody2D


const speed = 400.0


func get_input():
	var input_dir = Input.get_axis("move_up2", "move_down2", )
	velocity = Vector2(0, input_dir * speed )
	
func _physics_process(delta: float) -> void:
	get_input()
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.slide(collision.get_normal())
