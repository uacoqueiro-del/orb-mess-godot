class_name MainMenu
extends Control

@export var level_1_uid:= ""
@export var ui_manager:UIManager

func _on_start_pressed() -> void:
	get_tree().change_scene_to_file(level_1_uid)

func _on_credits_pressed() -> void:
	ui_manager.credits()

func _on_level_select_pressed() -> void:
	ui_manager.lv_select()
	
