extends Node2D

@onready var exit_tent: Area2D = $ExitTent
@onready var computer_screen: CanvasLayer = $UI/ComputerScreen
@onready var computer: Area2D = $Computer

func _ready() -> void:
	exit_tent.clicked.connect(_on_exit_clicked)
	computer.clicked.connect(computer_screen.show)

func _on_exit_clicked() -> void:
	get_tree().change_scene_to_file("res://scenes/main.tscn")
