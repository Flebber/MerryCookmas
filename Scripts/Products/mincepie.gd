extends Area2D

@export var collision_comp: CollisionComp
@export var interact_comp: InteractComp
@export var animation_comp: AnimComp

@export var collision_shape_2d: CollisionShape2D
@export var sprite_2d: Sprite2D
@export var animation_player: AnimationPlayer


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	collision_comp.setup()
	interact_comp.setup()
	animation_comp.setup()
