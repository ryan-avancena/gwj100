extends CanvasLayer

@onready var portrait: TextureRect = %Portrait
@onready var label: Label = %Label
@onready var rich_text_label: RichTextLabel = %RichTextLabel
@onready var close: Button = %Close
@onready var next: Button = %Next

var line_index := 0
var current_dialog: Dialog

func _ready() -> void:
	hide()
	close.pressed.connect(hide)
	#next.pressed.connect(next_line)
	
func start(dialog: Dialog) -> void:
	if dialog == null:
		return
	
	current_dialog = dialog 
	line_index = 0
	
	portrait.texture = dialog.portrait
	label.text = dialog.speaker_name
	show_line()
	show()
	
func show_line() -> void:
	rich_text_label.text = "\n\n".join(current_dialog.lines)

	#rich_text_label.text = current_dialog.lines[line_index]
	
#func next_line() -> void:
	#line_index += 1
	#if line_index >= current_dialog.lines.size():
		#hide()
	#else:
		#show_line()
	
	
