extends CharacterBody2D

@export var speed = 100
@onready var animated_sprite_2d: AnimatedSprite2D = $AnimatedSprite2D

var movement_bounds: Rect2 
var target: Vector2
var mouse_pos: Vector2

var facing := "down"
 
func _ready() -> void:
	target = position
	
func _unhandled_input(event):
	if event.is_action_pressed("click"):
		mouse_pos = get_global_mouse_position()
		#print(mouse_pos)
		if movement_bounds.has_area():
			target = mouse_pos.clamp(movement_bounds.position, movement_bounds.end)
		else:
			target = mouse_pos

		
func _physics_process(delta):
	velocity = position.direction_to(target) * speed
	if position.distance_to(target) > 10:
		move_and_slide()
		update_facing(velocity)
		animated_sprite_2d.play(facing)
	else:
		velocity = Vector2.ZERO
		animated_sprite_2d.play("idle_" + facing)

func update_facing(dir: Vector2) -> void:
	if abs(dir.x) > abs(dir.y):			# player moves more horizontally
		facing = "right" if dir.x > 0 else "left"
	else:
		facing = "down" if dir.y > 0 else "up"
			
	
