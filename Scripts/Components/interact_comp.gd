extends Node
class_name InteractComp

var parent : Area2D
var collision_comp: CollisionComp

var is_mouse_hover : bool = false
var grabbable : bool = false
var is_mouse_grabbing : bool = false

var mousePos : Vector2

signal object_grabbed(object : Area2D)
signal object_released(object : Area2D)

# Called when the node enters the scene tree for the first time.
func setup():
	parent = get_parent()
	
	print(self, " parent is ", parent)
	
	parent.mouse_entered.connect(mouse_collision)
	parent.mouse_exited.connect(disable_mouse_collision)
	
	object_grabbed.connect(grabbed_handler)

func mouse_collision():
	is_mouse_hover = true
	grabbable = true


func disable_mouse_collision():
	is_mouse_hover = false
	grabbable = false

# Grab handler
func _input(event: InputEvent) -> void:
	if not grabbable:
		return

	if event.is_action_pressed("click"):
		is_mouse_grabbing = true
		print("You have picked up a ", parent.name)
		object_grabbed.emit(parent)

	if event.is_action_released("click") and is_mouse_grabbing == true:
		is_mouse_grabbing = false
		print("You let go of your favourite ", parent.name)
		object_released.emit(parent)

func grabbed_handler(area : Area2D):
	if is_mouse_grabbing == false:
		return
		
	if is_mouse_grabbing == true:
		area.position = mousePos


func _process(delta: float) -> void:
	# Track mouse pos
	mousePos = get_viewport().get_mouse_position()

	
	grabbed_handler(parent)
