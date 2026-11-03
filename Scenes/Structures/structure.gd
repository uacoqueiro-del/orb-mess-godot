class_name Structure
extends Node3D

@export var fsm:FSM
@export var visual:CSGBox3D
@export var visuals: Array[Node3D]
@export var current_element:Global.ELEMENTAL_STATE = Global.ELEMENTAL_STATE.Default:
	set(value):
		current_element = value
		if fsm:
			fsm.change_state_by_element(current_element)
@export var remnant_element:Global.ELEMENTAL_STATE = Global.ELEMENTAL_STATE.Default:
	set(value):
		remnant_element = value
		update_remnant_element()
@export var remnant_sprite: Sprite3D = null

func _ready() -> void:
	if not Engine.is_editor_hint():
		hide_visuals()

func hide_visuals():
	visual.hide()
	for node3d in visuals:
		node3d.hide()
	
func show_visuals():
	visual.show()
	for node3d in visuals:
		node3d.show()

func update_remnant_element() -> void:
	if not remnant_sprite: return
	match remnant_element:
		Global.ELEMENTAL_STATE.Default:
			remnant_sprite.hide()
		Global.ELEMENTAL_STATE.Plant:
			remnant_sprite.show()
			remnant_sprite.modulate = Global.ELEMENT_COLOR.Plant
		Global.ELEMENTAL_STATE.Fire:
			remnant_sprite.show()
			remnant_sprite.modulate = Global.ELEMENT_COLOR.Fire
		Global.ELEMENTAL_STATE.Water:
			remnant_sprite.show()
			remnant_sprite.modulate = Global.ELEMENT_COLOR.Water
		Global.ELEMENTAL_STATE.Wind:
			remnant_sprite.show()
			remnant_sprite.modulate = Global.ELEMENT_COLOR.Wind
	remnant_sprite.modulate.a = .6
