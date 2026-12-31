extends Area2D

@export_category("Player Stats")
@export var speed: int = 150
@export var shot_cooldown: float = 0.25
const bullet_scene: PackedScene = preload("res://scenes/bullet.tscn")

@onready var collision_shape_2d: CollisionShape2D = $CollisionShape2D
@onready var screen_size: Vector2 = get_viewport_rect().size
@onready var collision_size: Vector2 = collision_shape_2d.shape.get_rect().size
@onready var ship: Sprite2D = $Ship
@onready var boosters: AnimatedSprite2D = $Ship/Boosters

func _ready() -> void:
	print(str(collision_size))

func _process(delta: float) -> void:
	var input = Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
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
