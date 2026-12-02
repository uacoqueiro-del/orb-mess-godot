extends Node

@export var player : PackedScene
enum ELEMENTAL_STATE { Default, Plant, Fire, Water, Wind }
enum GAME_STATE { Default, Win, Lose}
var game_state := GAME_STATE.Default:
	set(value):
		game_state = value
		on_state_changed.emit(game_state)
const ELEMENT_TEXTURE := {
	Plant = "uid://cb22esfglcnl4",
	Fire = "uid://nbp3epk8jsen",
	Water = "uid://b3rw3x1kuxieo",
	Wind = "uid://dfq7k2fgncqpf",
}
const ELEMENT_COLOR := {
	Plant = Color(0.0, 0.863, 0.133, 1.0),
	Fire = Color(1.0, 0.251, 0.0, 1.0),
	Water = Color(0.0, 0.384, 1.0, 1.0),
	Wind = Color(0.478, 0.478, 0.478, 1.0),
}
const SELECTION_MENU_UI_SCN := preload("uid://c17wdaea3dpf6")

var sound_cofig := {
	Vfx = .5,
	Ambient = .5
}
var levels_unlock:Array[int] = [1] 
var player_in_mobile_mode:= false

signal on_state_changed(state:GAME_STATE)

func _ready() -> void:
	push_warning("LEMBRETE:\n- As funções WIN e LOSE não voltam o game state no Default naturalmente;
	- Os Scripts dos Level agoram setam o jogo para Default;
	- Se não fizer isso o player não vai conseguir se mover por que ele só se move em Default!")

func get_game_state_string() -> String:
	return Global.GAME_STATE.keys()[Global.game_state]

func reset() -> void:
	get_tree().reload_current_scene()
	game_state = GAME_STATE.Default

func win() -> void:
	game_state = GAME_STATE.Win
	show_selection_menu_ui()

func lose() -> void:
	game_state = GAME_STATE.Lose
	show_selection_menu_ui()

func show_selection_menu_ui() -> void:
	var selection_menu_ui := SELECTION_MENU_UI_SCN.instantiate() as SelectionMenuUI
	if not selection_menu_ui:
		push_error("SelectionMenuUI dont exist!")
		return
	get_tree().current_scene.call_deferred("add_child",selection_menu_ui)
	if game_state == GAME_STATE.Win:
		selection_menu_ui.title.text = "YOU WIN!"
		selection_menu_ui.title.modulate = Color(1.0, 0.916, 0.16, 1.0)
		selection_menu_ui.win_lose_button.text = "Continue"
	elif game_state == GAME_STATE.Lose:
		selection_menu_ui.title.text = "YOU LOSE!"
		selection_menu_ui.title.modulate = Color(1.0, 0.39, 0.39, 1.0)
		selection_menu_ui.win_lose_button.text = "Restart"
	else:
		push_error("SelectionMenuUI its invalid to Game State: Default")

func is_element_counter(element_user:ELEMENTAL_STATE,element_target:ELEMENTAL_STATE) -> bool:
	if element_user == ELEMENTAL_STATE.Default:
		return false
	else:
		if element_user == ELEMENTAL_STATE.Plant and element_target == ELEMENTAL_STATE.Fire:
			return true
		elif element_user == ELEMENTAL_STATE.Fire and element_target == ELEMENTAL_STATE.Water:
			return true
		elif element_user == ELEMENTAL_STATE.Water and element_target == ELEMENTAL_STATE.Plant:
			return true
		else:
			return false
		

func get_texture_by_element(element:ELEMENTAL_STATE) -> Texture2D:
	match element:
		ELEMENTAL_STATE.Plant:
			return load(ELEMENT_TEXTURE.Plant) as Texture2D
		ELEMENTAL_STATE.Fire:
			return load(ELEMENT_TEXTURE.Fire) as Texture2D
		ELEMENTAL_STATE.Water:
			return load(ELEMENT_TEXTURE.Water) as Texture2D
		ELEMENTAL_STATE.Wind:
			return load(ELEMENT_TEXTURE.Wind) as Texture2D
		_:
			return null

func unlock_level(level:int):
	if not levels_unlock.has(level):
		levels_unlock.append(level)
