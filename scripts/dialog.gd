extends Resource

class_name Dialog

# One chunk of conversation: who is talking, what they say,
# and (optionally) what the player can answer at the end.
@export var speaker : Character
@export var lines: Array[String]
@export var choices: Array[DialogChoice]
