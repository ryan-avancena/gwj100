extends CanvasLayer

@onready var CloseButton: Button = $PanelContainer/VBoxContainer/Close

func _ready() -> void:
	hide()
	CloseButton.pressed.connect(hide)
