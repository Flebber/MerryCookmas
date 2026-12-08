extends Node
class_name CollisionComp

var parent : Area2D
var collision_shape: CollisionShape2D

var is_mouse_hover : bool
var is_mouse_grabbing : bool


# Called when the node enters the scene tree for the first time.
func setup():
	parent = get_parent()
	
	print(self, " parent is ", parent)
	
	parent.mouse_entered.connect(mouse_collision)
	parent.mouse_exited.connect(disable_mouse_collision)
	
func mouse_collision():
	is_mouse_hover = true
	if is_mouse_hover == true:
		print("mouse hover = ", is_mouse_hover)
	
func disable_mouse_collision():
	is_mouse_hover = false
	if is_mouse_hover == false:
		print("mouse hover = ", is_mouse_hover)
