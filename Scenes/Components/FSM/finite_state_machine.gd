@tool
class_name FSM
extends Node

@export var current_state:State:
	set(value):
		if current_state:
			current_state.exit()
		if value:
			value.enter()
		current_state = value
		notify_property_list_changed()
		#print("Current state is %s"%current_state.name if current_state else "Current state is Null")
var can_change_state:= true
var all_states:Dictionary[String,State]

func _ready() -> void:
	for s in get_children():
		if s is State and not all_states.has(s.name.capitalize()):
			s.setup()
			all_states.set(s.name.capitalize(),s)


func change_state_by_element(state:Global.ELEMENTAL_STATE) -> void:
	if not can_change_state: return
	var state_name = Global.ELEMENTAL_STATE.keys()[state] as String
	if all_states.has(state_name.capitalize()):
		if current_state:
			current_state.exit()
		current_state = all_states.get(state_name.capitalize())
		current_state.enter()
