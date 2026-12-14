extends TextureRect
class_name Piece

func _get_drag_data(at_position: Vector2) -> Variant:
	
	# ai did this
	var preview := TextureRect.new()
	preview.texture = texture
	preview.expand_mode = expand_mode
	preview.stretch_mode = stretch_mode
	preview.custom_minimum_size = size
	set_drag_preview(preview)
	return self
