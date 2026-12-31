extends Area2D

#TODO: Use TAU instead of PI for readibility.
@export_category("Bullet Stats")
@export var speed: int = 250

@onready var bullet: Area2D = $"."
@onready var visible_on_screen_notifier_2d: VisibleOnScreenNotifier2D = $VisibleOnScreenNotifier2D

func _ready() -> void:
	bullet.area_entered.connect(_on_bullet_area_entered)
	visible_on_screen_notifier_2d.screen_exited.connect(_on_visible_on_screen_notifier_2d_screen_exited)

func _process(delta: float) -> void:
	position.y += -speed * delta

func set_starting_position(starting_position: Vector2) -> void:
	position = starting_position

func _on_bullet_area_entered(area: Area2D) -> void:
	if area.is_in_group("enemies"):
		area.explode()
		queue_free()

func _on_visible_on_screen_notifier_2d_screen_exited() -> void:
	queue_free()
