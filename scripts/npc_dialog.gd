extends CanvasLayer

@onready var portrait: TextureRect = %Portrait
@onready var label: Label = %Label
@onready var rich_text_label: RichTextLabel = %RichTextLabel
@onready var close: Button = $PanelContainer/MarginContainer/HBoxContainer/VBoxContainer/Close

func _ready() -> void:
	hide()
	close.pressed.connect(hide)
	
func start(dialog: Dialog) -> void:
	portrait.texture = dialog.portrait
	label.text = dialog.speaker_name
	rich_text_label.text = dialog.lines[0]
	show()
	
	
