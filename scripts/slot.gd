extends PanelContainer

class_name Slot

# get a piece variable here
func _drop_data(at_position: Vector2, data: Variant) -> void:
	data.reparent(self) 
	
func _can_drop_data(at_position: Vector2, data: Variant) -> bool:
	if data is Piece and get_child_count() == 0:
		return true 
	else:
		return false 
