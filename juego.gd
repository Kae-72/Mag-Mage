extends Node3D

func spawn_enemy():
	var new_enemy = preload("res://SCENES/enemy.tscn").instantiate()
	%PathFollow3D.progress_ratio = randf()
	new_enemy.global_position = %PathFollow3D.global_position
	add_child(new_enemy)


func _ready():
	%"game over".hide()

func _on_timer_x_timeout() -> void:
	spawn_enemy()


func _on_mage_game_over() -> void:
	var game_over = preload("res://SCENES/game_over.tscn").instantiate()
	add_child(game_over)

	game_over.restart_game.connect(_on_retry_game)
	game_over.quit_game.connect(_on_exit_game)

	get_tree().call_group("Audio", "stop")

func _on_retry_game():
	get_tree().reload_current_scene()

func _on_exit_game():
	get_tree().quit()


func _input(event: InputEvent) -> void:
	if Input.is_action_pressed("escape game"):
		get_tree().quit()
