extends CharacterBody2D

var speed = 400



func get_input():
	var input_dir = Input.get_axis("ui_up", "ui_down", )
	velocity = Vector2(0, input_dir * speed )
	
func _physics_process(delta: float) -> void:
	get_input()
	var collision = move_and_collide(velocity * delta)
	if collision:
		velocity = velocity.slide(collision.get_normal())
