extends CanvasLayer

@onready var portrait: TextureRect = %Portrait
@onready var label: Label = %Label
@onready var rich_text_label: RichTextLabel = %RichTextLabel
@onready var close: Button = %Close
@onready var next: Button = %Next
@onready var choices_box: VBoxContainer = %Choices

var line_index := 0
var current_dialog: Dialog

func _ready() -> void:
	hide()
	close.pressed.connect(hide)
	next.pressed.connect(next_line)

func start(dialog: Dialog) -> void:
	if dialog == null:
		return

	# Reset anything left over from last time (e.g. Close pressed while choices were up).
	clear_choices()
	next.show()

	current_dialog = dialog
	line_index = 0

	if dialog.speaker:
		portrait.texture = dialog.speaker.portrait
		label.text = dialog.speaker.display_name
	else:
		portrait.texture = null
		label.text = ""
	show_line()
	show()

func show_line() -> void:
	rich_text_label.text = current_dialog.lines[line_index]

	# Show the choices on the LAST line, so the player can still read what was said.
	var is_last := line_index == current_dialog.lines.size() - 1
	if is_last and not current_dialog.choices.is_empty():
		show_choices()

func next_line() -> void:
	line_index += 1
	if line_index >= current_dialog.lines.size():
		hide()
	else:
		show_line()

func show_choices() -> void:
	next.hide()
	for choice in current_dialog.choices:
		var button := Button.new()
		button.text = choice.text
		# Long player lines wrap onto more lines instead of stretching the box.
		button.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
		# Use the same font as the Next button so it matches.
		button.add_theme_font_override("font", next.get_theme_font("font"))
		# bind() attaches THIS choice to the signal, so one function can handle every button.
		button.pressed.connect(_on_choice_picked.bind(choice))
		choices_box.add_child(button)

func _on_choice_picked(choice: DialogChoice) -> void:
	if choice.next == null:
		hide()
	else:
		start(choice.next)

func clear_choices() -> void:
	for child in choices_box.get_children():
		child.queue_free()
