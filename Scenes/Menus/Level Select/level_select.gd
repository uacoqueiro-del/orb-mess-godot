class_name LevelSelect
extends Control

@export var ui_manager:UIManager
@export var grid: GridContainer

func _ready() -> void:
	for button in grid.get_children():
		if button is LevelButton:
			button.pressed.connect(level_button_pressed.bind(button))

func level_button_pressed(button:LevelButton):
	if not button.level_scene_uid or button.level_scene_uid == "": return
	get_tree().change_scene_to_file(button.level_scene_uid)
