extends Node2D

@onready var reference_rect: ReferenceRect = $MovementBoundary
@onready var player: CharacterBody2D = $Player

@onready var computer: Area2D = $Computer
@onready var computer_screen: CanvasLayer = $UI/ComputerScreen

@onready var npc: Area2D = $NPC
@onready var npc_dialog: CanvasLayer = $UI/NPCDialog

var _area_rect: Rect2

func _ready() -> void:
	_area_rect = reference_rect.get_global_rect()	
	player.movement_bounds = _area_rect 		# this is how player receives the area
	computer.clicked.connect(computer_screen.show)
	npc.clicked.connect(npc_dialog.start)
 
func _process(delta: float) -> void:
	pass
