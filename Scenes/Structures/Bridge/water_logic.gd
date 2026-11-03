class_name WaterLogic
extends Node3D

@export var start_node:Node3D
@export var end_node:Node3D
@export var force:= 15.0
var direction := Vector3.ZERO

func _ready() -> void:
	direction = start_node.global_position.direction_to(end_node.global_position)
	direction.y = 0
