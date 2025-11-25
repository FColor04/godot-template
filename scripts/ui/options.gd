extends Button

@export var target_scene : PackedScene

func _ready() -> void:
	pressed.connect(show_options)

func show_options() -> void:
	pass
