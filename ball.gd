extends RigidBody2D

var SPEED = 350.0

	
func _integrate_forces(state: PhysicsDirectBodyState2D) -> void:
	var velocity = state.linear_velocity
	if velocity.length() != SPEED:
		state.linear_velocity = velocity.normalized() * SPEED
