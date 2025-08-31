extends CharacterBody3D

var health = 100
const SPEED = 10.0

@export var DAMAGE_RATE : int

@onready var spell_range := $"spell-range"
@onready var animated_sprite_3d: AnimatedSprite3D = $Node3D/AnimatedSprite3D
var flip_speed : float = 17.0
var face_right : bool = true

@onready var kills: Label = $Label
var current_score: int = 0


signal isshooting
signal game_over



var currently_shooting = false


func _ready() -> void:
	spell_range.isshooting.connect(_on_spell_range_shooting)
	spell_range.shooting_stopped.connect(_on_spell_range_shooting_stopped)
	%TextureProgressBar.value = health
	update_score_display()
	
	for enemy in get_tree().get_nodes_in_group("Enemy"):
		_connect_enemy(enemy)

	get_tree().node_added.connect(_on_node_added)


func _on_node_added(node: Node) -> void:
	if node.is_in_group("Enemy"):
		_connect_enemy(node)


func _connect_enemy(enemy) -> void:
	if not enemy.ADD_KILL.is_connected(_more_kills):
		enemy.ADD_KILL.connect(_more_kills)
	

func _physics_process(delta: float) -> void:
	
	
	if face_right:
		animated_sprite_3d.flip_h = true
		animated_sprite_3d.rotation_degrees.y = move_toward(animated_sprite_3d.rotation_degrees.y, 0.0, flip_speed)
	else:
		animated_sprite_3d.rotation_degrees.y = move_toward(animated_sprite_3d.rotation_degrees.y, 180.0, flip_speed)
	

	
	# Add the gravity.
	if not is_on_floor():
		velocity += get_gravity() * delta

	# Get the input direction and handle the movement/deceleration.
	# As good practice, you should replace UI actions with custom gameplay actions.
	var input_dir := Input.get_vector("LEFT", "RIGHT", "UP", "DOWN")
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if input_dir.x > 0.0:
		face_right = true
	if input_dir.x < 0.0:
		face_right = false
		
		
	
	if direction:
		velocity.x = direction.x * SPEED
		velocity.z = direction.z * SPEED
		animated_sprite_3d.play("walk")
	else:
		velocity.x = move_toward(velocity.x, 0, SPEED)
		velocity.z = move_toward(velocity.z, 0, SPEED)
		animated_sprite_3d.play("idle")
	
	move_and_slide()

#para que me puedan matar
	var overlapping_enemies = $HurtBox.get_overlapping_bodies().filter(func(b): return b.is_in_group("Enemy"))
	if overlapping_enemies.size() > 0:
		health -= DAMAGE_RATE * delta * overlapping_enemies.size()
		%TextureProgressBar.value = health
		if health <= 0:
			game_over.emit()
			
	
	
func _on_spell_range_shooting() -> void:   
	if not currently_shooting:
		animated_sprite_3d.play("to attk")
		currently_shooting = true
	else:
		animated_sprite_3d.play("attk ing")

func _on_spell_range_shooting_stopped() -> void:   
	currently_shooting = false
	animated_sprite_3d.play("idle")
	

func update_score_display():
	kills.text = "KILLS: " + str(current_score)
	
	
func _more_kills():
	print("waaaa")
	current_score += 1
	update_score_display()
	
