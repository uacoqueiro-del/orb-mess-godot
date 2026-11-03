class_name SelectionMenuUI
extends CanvasLayer

@export var title:Label
@export var menu_button:Button
@export var win_lose_button:Button
var current_scene: LevelScene

func _ready() -> void:
	current_scene = get_tree().current_scene as LevelScene
	menu_button.pressed.connect(menu_pressed)
	win_lose_button.pressed.connect(win_lose_pressed)

func win_lose_pressed():
	if not current_scene: return
	if Global.game_state == Global.GAME_STATE.Win:
		change_to_next_scene()
	else:
		Global.reset()

func change_to_next_scene():
	if not current_scene or not current_scene.continue_scene_uid:
		menu_pressed()
	else:
		get_tree().change_scene_to_file(current_scene.continue_scene_uid)

func menu_pressed():
	get_tree().change_scene_to_file("uid://d0th6ldob5i3x")
