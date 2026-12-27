extends Area2D

@export_category("Bullet Stats")
@export var speed: int = 250

func _process(delta: float) -> void:
	position.y += -speed * delta

func set_starting_position(starting_position: Vector2):
	position = starting_position
