extends Node

@export var backgroundPNG : Texture2D

func _ready():
	var bg = TextureRect.new()
	bg.texture = backgroundPNG
	bg.stretch_mode = TextureRect.STRETCH_SCALE
	bg.size_flags_horizontal = Control.SIZE_EXPAND_FILL
	bg.size_flags_vertical = Control.SIZE_EXPAND_FILL
	add_child(bg)
