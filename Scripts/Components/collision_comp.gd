extends Node
class_name CollisionComp

var parent : Area2D
var collision_shape: CollisionShape2D

var is_mouse_hover : bool = false
var grabbable : bool = false
var is_mouse_grabbing : bool = false

signal object_grabbed(object : Area2D)


# Called when the node enters the scene tree for the first time.
func setup():
	parent = get_parent()
	
	print(self, " parent is ", parent)
	
	parent.mouse_entered.connect(mouse_collision)
	parent.mouse_exited.connect(disable_mouse_collision)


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
