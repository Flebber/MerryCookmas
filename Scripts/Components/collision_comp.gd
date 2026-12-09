extends Node
class_name CollisionComp

var parent : Area2D
var collision_shape: CollisionShape2D

signal collided(area : Area2D)

# Called when the node enters the scene tree for the first time.
func setup():
	parent = get_parent()
	
	print(self, " parent is ", parent)
	
	parent.area_entered.connect(collision_activated)


func collision_activated(area):
	if parent ==  GameManager.currentGrabbedObj:
		print(parent, "has collided with " ,area)
		collided.emit(parent)
	else:
		return
