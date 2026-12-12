extends CanvasLayer

@onready var button: Button = $PanelContainer/VBoxContainer/Button

func _ready() -> void:
	hide()
	button.pressed.connect(hide)
