extends CanvasLayer

@onready var CloseButton: Button = %Close

func _ready() -> void:
	hide()
	CloseButton.pressed.connect(hide)
