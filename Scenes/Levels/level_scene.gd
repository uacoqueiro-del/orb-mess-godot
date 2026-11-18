class_name LevelScene
extends Node3D

@export var continue_scene_uid:= ""
@export var level_count:int = 0

func _ready() -> void:
	Global.on_state_changed.connect(func(state:Global.GAME_STATE):
		if state == Global.GAME_STATE.Win:
			Global.unlock_level(level_count)
		)
	Global.game_state = Global.GAME_STATE.Default
