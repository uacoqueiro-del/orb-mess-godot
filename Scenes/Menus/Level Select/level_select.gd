class_name LevelSelect
extends Control

@export var ui_manager:UIManager
@export var unlock_all: Button
@export var grid: VBoxContainer

func _ready() -> void:
	unlock_all.pressed.connect(func():
		for i in 6:
			Global.unlock_level(i)
		update_levels_buttons()
		unlock_all.call_deferred("queue_free")
	)
	update_levels_buttons()

func update_levels_buttons():
	for list in grid.get_children():
		for button in list.get_children():
			if button is LevelButton:
				if not button.unlock:
					button.disabled = true
					for level in Global.levels_unlock:
						var button_name := "Lv%s"%level
						print(button_name)
						if button_name == button.name:
							button.unlock = true
							button.disabled = false
							break
				if not button.pressed.is_connected(level_button_pressed):
					button.pressed.connect(level_button_pressed.bind(button))

func level_button_pressed(button:LevelButton):
	if not button.unlock: return
	if not button.level_scene_uid or button.level_scene_uid == "": return
	get_tree().change_scene_to_file(button.level_scene_uid)
