extends Area2D

signal clicked

func _input_event(viewport, event, shape_idx):
	if event.is_action_pressed("click"):
		clicked.emit()
		print("computer clicked")
