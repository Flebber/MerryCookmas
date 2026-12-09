extends Node
class_name InteractComp

var parent : Area2D
var collision_comp: CollisionComp

var is_mouse_hover : bool = false
var grabbable : bool = false
var is_mouse_grabbing : bool = false


# Signals which emit the object that user is trying to grab/release
signal object_grabbed(object : Area2D)
signal object_released(object : Area2D)

# Signals/Failsafes
func setup():
	parent = get_parent()
	
	print(self, " parent is ", parent)
	
	parent.mouse_entered.connect(mouse_collision)
	parent.mouse_exited.connect(disable_mouse_collision)
	
	object_grabbed.connect(grabbed_handler)
	object_released.connect(release_handler)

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
		GameManager.currentGrabbedObj = parent
		object_grabbed.emit(parent)

		

	if event.is_action_released("click") and is_mouse_grabbing == true:
		is_mouse_grabbing = false
		object_released.emit(parent)

		

func grabbed_handler(area : Area2D):
	if is_mouse_grabbing == false:
		return
		
	if is_mouse_grabbing == true:
		GameManager.currentGrabbedObj.z_index = 10
		area.position = GameManager.mousePos
		
func release_handler(area : Area2D):
	if is_mouse_grabbing == true:
		return
		
	if is_mouse_grabbing == false:
		var lastMousePos : Vector2 = GameManager.mousePos
		GameManager.currentGrabbedObj.z_index = 1
		area.position = lastMousePos
		

func _process(delta: float) -> void:

	# Track mouse pos
	GameManager.mousePos = get_viewport().get_mouse_position()

	grabbed_handler(parent)
