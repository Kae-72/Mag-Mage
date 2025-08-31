extends Area3D

@export var SPEED : float
@export var RANGE : float
var how_far = 0

var target: Node3D = null  # enemy reference

func _physics_process(delta):
	if target == null or not is_instance_valid(target):
		queue_free()
		return
	
	# Recalculate direction toward target every frame
	var direction = (target.global_position - global_position).normalized()
	position += direction * SPEED * delta
	
	how_far += SPEED * delta
	if how_far > RANGE:
		queue_free()


func _on_body_entered(body: Node3D) -> void:
	if body.is_in_group("Enemy") and body.has_method("take_damage"): 
		body.take_damage()
		queue_free()
