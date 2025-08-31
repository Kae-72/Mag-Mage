extends CharacterBody3D

@export var move_speed : float 

@onready var player : CharacterBody3D = get_tree().get_first_node_in_group("Mage!")

signal ADD_KILL

var flip_speed : float = 17.0
var face_right : bool = true
@onready var animated_sprite_3d: AnimatedSprite3D = $AnimatedSprite3D

var health = 3

func _physics_process(delta):
		if player == null:
			return
		var dir = player.global_position - global_position
		dir.y = 0.0
		dir = dir.normalized()
		
		velocity.y = -9.8 * delta
		velocity = dir * move_speed
		move_and_slide()
		
		
		if face_right:
			animated_sprite_3d.flip_h = true
			animated_sprite_3d.rotation_degrees.y = move_toward(animated_sprite_3d.rotation_degrees.y, 0.0, flip_speed)
		else:
			animated_sprite_3d.rotation_degrees.y = move_toward(animated_sprite_3d.rotation_degrees.y, 180.0, flip_speed)


func _process(delta):
	if player == null:
		return 
	
	if player.global_position.x < global_position.x:
		face_right = false
	else: 
		face_right = true
		

func take_damage():
	health -= 1
	$AudioStreamPlayer3D.play()
	if health <= 0: 
		ADD_KILL.emit()
		queue_free()
