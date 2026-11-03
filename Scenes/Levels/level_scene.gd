class_name LevelScene
extends Node3D

@export var continue_scene_uid:= ""

func _ready() -> void:
	Global.game_state = Global.GAME_STATE.Default
