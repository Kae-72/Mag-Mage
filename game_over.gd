extends Control

signal restart_game
signal quit_game

func _ready():
	$retry.pressed.connect(_on_retry_pressed)
	$exit.pressed.connect(_on_exit_pressed)

func _on_retry_pressed():
	print("Restart pressed")
	emit_signal("restart_game")

func _on_exit_pressed():
	print("Quit pressed")
	emit_signal("quit_game")
