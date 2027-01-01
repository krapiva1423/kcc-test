extends Area2D

signal died
signal shield_changed

const BULLET_SCENE: PackedScene = preload("res://scenes/bullet.tscn")	

@export_category("Player Stats")
@export var speed: int = 150
@export var max_shield: float = 10
var shield = max_shield:
	set = set_shield

@export_group("Gun Stats")
@export var gun_cooldown: float = 0.25
@export var can_shoot: bool = true	

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var screen_size: Vector2 = get_viewport_rect().size
@onready var collision_size: Vector2 = collision_shape_2d.shape.get_rect().size
@onready var ship: Sprite2D = $Ship
@onready var boosters: AnimatedSprite2D = $Ship/Boosters
@onready var starting_position: Marker2D = $StartingPosition
@onready var gun_cooldown_timer: Timer = $GunCooldownTimer

func _ready() -> void:
	self.add_to_group("player")
	gun_cooldown_timer.timeout.connect(_on_gun_cooldown_timer_timeout)
	self.area_entered.connect(_on_player_area_entered)
	
func _process(delta: float) -> void:
	var input: Vector2 = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	if input.x < 0:
		ship.frame = 0
		boosters.animation = "left"
	elif input.x > 0:
		ship.frame = 2
		boosters.animation = "right"
	else:
		ship.frame = 1
		boosters.animation = "forward"
	
	position += input * speed * delta
	position = position.clamp(Vector2.ZERO + (collision_size / 2), screen_size - (collision_size / 2))
	
	if Input.is_action_pressed("shoot"):
		shoot()
	
func setup_player() -> void:
	position = starting_position.position
	gun_cooldown_timer.wait_time = gun_cooldown
	
func shoot() -> void:
	if not can_shoot:
		return
	can_shoot = false
	gun_cooldown_timer.start()
	var bullet: Node = BULLET_SCENE.instantiate()
	
	# Set the bullet scene as a child of root instead of the Player scene so the bullet 
	# won't be "attached" to the player and move with it rather then go in a straight line 
	get_tree().root.add_child(bullet)
	
	bullet.set_starting_position(position + Vector2(0, -8))

func _on_gun_cooldown_timer_timeout() -> void:
	can_shoot = true

func set_shield(value: float) -> void:
	shield = min(max_shield, value)
	shield_changed.emit(max_shield, shield)
	if shield <= 0:
		self.hide()
		died.emit()

func _on_player_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemies"):
		area.explode()
		shield -= max_shield / 2
