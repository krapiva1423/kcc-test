extends HBoxContainer

var digit_coords: Dictionary = {
	1: Vector2(0, 0),
	2: Vector2(8, 0),
	3: Vector2(16, 0),
	4: Vector2(24, 0),
	5: Vector2(32, 0),
	6: Vector2(0, 8),
	7: Vector2(8, 8),
	8: Vector2(16, 8),
	9: Vector2(24, 8),
	0: Vector2(32, 8)
}

func display_digits(number: int) -> void:
	var score: String = "%08d" % number
	for child_node_index in range(8):
		get_child(child_node_index).texture.region = Rect2(digit_coords[int(score[child_node_index])], Vector2(8, 8))
