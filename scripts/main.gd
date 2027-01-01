extends Node2D

const ENEMY_SCENE: PackedScene = preload("res://scenes/enemy.tscn")

var score: int = 0

@onready var ui: MarginContainer = $CanvasLayer/UI

func _ready() -> void:
	pass
	
func spawn_enemies() -> void:
	for x in range(9):
		for y in range (3):
			var enemy: Node = ENEMY_SCENE.instantiate()
			#var enemy_position: Vector2 = Vector2(x * (16 + 8) + 24, 16 * 4 + y * 16) 24x64 24x80 
			var enemy_sprite_width: int = enemy.texture.get_width() / enemy.hframes
			var enemy_sprite_height: int = enemy.texture.get_height() / enemy.vframes
			var enemy_position: Vector2 = Vector2(x * (enemy_sprite_width + (enemy_sprite_width / 2)) + 
												  (enemy_sprite_width + (enemy_sprite_width / 2)),
			 									  enemy_sprite_height * 4 + y * enemy_sprite_height)
			add_child(enemy)
			enemy.setup_enemy(enemy_position)
			enemy.died.connect(_on_enemy_died)
			
func _on_enemy_died(value: int) -> void:
	score += value
	ui.update_score(score)
