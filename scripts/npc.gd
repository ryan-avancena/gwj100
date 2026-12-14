extends Area2D

signal clicked(dialog: Dialog)
@export var dialog : Dialog


func _input_event(viewport, event, shape_idx):
	if event.is_action_pressed("click"):
		clicked.emit(dialog)
		print("npc clicked")
