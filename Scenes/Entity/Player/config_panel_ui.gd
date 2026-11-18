class_name ConfigPanelUI
extends PanelContainer

@export var close_button: Button
@export var config_button: Button
@export var menu_button: Button

func _ready() -> void:
	close_button.pressed.connect(func():
		hide()
		)
	config_button.pressed.connect(func():
		visible = not visible
		)
	menu_button.pressed.connect(func():
		get_tree().change_scene_to_file("uid://d0th6ldob5i3x")
		)
