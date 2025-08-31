extends Area3D

signal isshooting      
signal shooting_stopped
var has_target := false

@onready var timer = $Timer

func _physics_process(_delta: float) -> void:
	var enemies_detected := get_overlapping_bodies()
	enemies_detected = enemies_detected.filter(func(b): return b.is_in_group("Enemy"))

	if enemies_detected.size() > 0:
		if not has_target:
			has_target = true
			timer.start()        
		emit_signal("isshooting") 
	else:
		if has_target:
			has_target = false
			timer.stop()                 
			emit_signal("shooting_stopped") 

func shoot():
	const BULLET = preload("res://SCENES/spell.tscn")
	var new_bullet = BULLET.instantiate()
	new_bullet.global_position = %ShootingPoint.global_position
	var enemies := get_overlapping_bodies().filter(func(b): return b.is_in_group("Enemy"))
	if enemies.is_empty():
		return 

	var target : CharacterBody3D = enemies.front()

	new_bullet.target = target 


	get_tree().current_scene.add_child(new_bullet)
	



func _on_timer_timeout() -> void:
	shoot()
