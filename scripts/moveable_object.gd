extends Node2D

@onready var clickable_area: Area2D = $ClickableArea

func _ready() -> void:
	clickable_area.click.connect(_on_click_event)

func _on_click_event() -> void:
	print("test")
