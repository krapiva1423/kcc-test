extends Area2D

signal died

const BULLET_SCENE: PackedScene = preload("res://scenes/enemy_bullet.tscn")

@export_group("Stats")
@export var speed: float = 0

var starting_position: Vector2 = Vector2.ZERO

@onready var screensize: Vector2 = get_viewport_rect().size
@onready var move_timer: Timer = $MoveTimer
@onready var shoot_timer: Timer = $ShootTimer
@onready var animation_player: AnimationPlayer = $AnimationPlayer

func _ready() -> void:
	self.add_to_group("enemies")
	move_timer.timeout.connect(_on_move_timer_timeout)
	shoot_timer.timeout.connect(_on_shoot_timer_timeout)
	
func _process(delta: float) -> void:
	position.y += speed * delta
	if position.y > screensize.y + 32:
		setup_enemy(starting_position)

func setup_enemy(new_position: Vector2) -> void:
	speed = 0
	self.position = Vector2(new_position.x, -new_position.y)
	starting_position = new_position
	await get_tree().create_timer(randf_range(0.25, 0.55)).timeout
	var tween: Tween = create_tween().set_trans(Tween.TRANS_BACK)
	tween.tween_property(self, "position:y", starting_position.y, 1.4)
	await tween.finished
	move_timer.wait_time = randf_range(5, 20)
	move_timer.start()
	shoot_timer.wait_time = randf_range(4, 20)
	shoot_timer.start()

func explode() -> void:
	speed = 0
	animation_player.play("explode")
	set_deferred("monitoring", false)
	died.emit(5)
	await animation_player.animation_finished
	queue_free()

func _on_move_timer_timeout() -> void:
	speed = randf_range(75, 100)

func _on_shoot_timer_timeout() -> void:
	var bullet: Node = BULLET_SCENE.instantiate()
	get_tree().root.add_child(bullet)
	bullet.set_starting_position(position)
	shoot_timer.wait_time = randf_range(4, 20)
	shoot_timer.start()
