extends Node2D

const ENEMY_SCENE: PackedScene = preload("res://scenes/enemy.tscn")

var score: int = 0

@onready var ui: MarginContainer = $CanvasLayer/UI
@onready var start_button: TextureButton = $CanvasLayer/CenterContainer/StartButton
@onready var player: Area2D = $Player
@onready var game_over: TextureRect = $CanvasLayer/CenterContainer/GameOver

func _ready() -> void:
	start_button.pressed.connect(_on_start_button_pressed)
	player.died.connect(_on_player_died)
	start_button.show()
	game_over.hide()
	
func spawn_enemies() -> void:
	for x in range(9):
		for y in range (3):
			var enemy: Node = ENEMY_SCENE.instantiate()
			#var enemy_position: Vector2 = Vector2(x * (16 + 8) + 24, 16 * 4 + y * 16) 24x64 24x80 
			var enemy_sprite_width: int = enemy.get_node("Sprite2D").texture.get_width() / enemy.get_node("Sprite2D").hframes
			var enemy_sprite_height: int = enemy.get_node("Sprite2D").texture.get_height() / enemy.get_node("Sprite2D").vframes
			var enemy_position: Vector2 = Vector2(x * (enemy_sprite_width + (enemy_sprite_width / 2)) + 
												  (enemy_sprite_width + (enemy_sprite_width / 2)),
			 									  enemy_sprite_height * 4 + y * enemy_sprite_height)
			add_child(enemy)
			enemy.setup_enemy(enemy_position)
			enemy.died.connect(_on_enemy_died)
			
func new_game() -> void:
	score = 0
	ui.update_score(score)
	player.setup_player()
	spawn_enemies()

func _on_enemy_died(value: int) -> void:
	score += value
	ui.update_score(score)

func _on_start_button_pressed() -> void:
	start_button.hide()
	new_game()
	
func _on_player_died() -> void:
	get_tree().call_group("enemies", "queue_free")
	game_over.show()
	await get_tree().create_timer(2).timeout
	game_over.hide()
	start_button.show()
