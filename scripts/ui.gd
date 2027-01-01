extends MarginContainer

@onready var shield_bar: TextureProgressBar = $HBoxContainer/ShieldBar
@onready var score_counter: HBoxContainer = $HBoxContainer/ScoreCounter
@onready var player: Area2D = $"../../Player"

func _ready() -> void:
	player.shield_changed.connect(update_shield)

func update_score(value: int) -> void:
	score_counter.display_digits(value)
	
func update_shield(max_value: float, value: float) -> void:
	shield_bar.max_value = max_value
	shield_bar.value = value
