extends Sprite2D

func _process(delta: float) -> void:
	position.x = 1205 - get_global_mouse_position().x
	position.y = get_global_mouse_position().y + 75

func _input(event):
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_LEFT:
			if event.pressed:
				self.visible = true
			else:
				self.visible = false
