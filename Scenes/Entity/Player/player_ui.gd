class_name PlayerUI
extends Control

@export var player:Player
@export var reset_button:Button
@export var debug_orbs_button:Button
@export var key_label:Label
@export var selection_element_ui :Control

@export var joystick:VirtualJoystick
@onready var mobile_mode: CheckButton = %MobileMode
@onready var state_label: Label = %StateLabel

const BUTTON_TO_VECTOR := {
	"Front" = Vector2(0,-1),
	"Back" = Vector2(0,1),
	"Right" = Vector2(1,0),
	"Left" = Vector2(-1,0),
	"RightFront" = Vector2(1,1),
	"LeftFront" = Vector2(-1,1),
	"RightBack" = Vector2(1,-1),
	"LeftBack" = Vector2(-1,-1),
	"Mid" = Vector2.ZERO
}

var pressed_buttons_direction:Array[Vector2] = []

func _ready() -> void:
	update_mobile_mode(Global.player_in_mobile_mode)
	Global.on_state_changed.connect(on_game_state_changed)
	on_elements_changed()
	update_keys()
	#connect_moviment_buttons()
	reset_button.pressed.connect(func():
		Global.reset()
	)
	debug_orbs_button.pressed.connect(func():
		for orbs in player.elements_inventory:
			player.elements_inventory.set(orbs,999)
		player.on_elements_inventory_changed.emit()
	)
	player.on_keys_changed.connect(update_keys)
	player.on_elements_inventory_changed.connect(on_elements_changed)
	for buttons in selection_element_ui.get_children():
		if buttons is ElementButton:
			buttons.modulate = Color(0.32, 0.32, 0.32, 1.0)
	
	if OS.has_feature("web_android") or OS.has_feature("web_ios"):
		mobile_mode.set_pressed_no_signal(true)
		joystick.visible = true
		player.mobile_mode = true

func _process(delta: float) -> void:
	if player:
		if player.mobile_mode:
			pass

func update_keys():
	var total_keys := get_tree().get_nodes_in_group('Key').size()
	if total_keys > 0:
		key_label.text = "Keys %s/%s"%[player.keys,total_keys]
	else:
		key_label.hide()

func on_elements_changed():
	for elements in player.elements_inventory:
		var amount :int= player.elements_inventory.get(elements)
		var key_name :String= Global.ELEMENTAL_STATE.keys()[elements]
		var element_node = selection_element_ui.get_node_or_null(key_name) as Button
		if element_node:
			var quantity_node = element_node.get_node_or_null("Quantity") as Label
			if not element_node: continue
			quantity_node.text = str(amount)

func on_game_state_changed(state:Global.GAME_STATE):
	match state:
		Global.GAME_STATE.Default:
			state_label.text = ""
		Global.GAME_STATE.Win:
			state_label.text = "You Win!"
		Global.GAME_STATE.Lose:
			state_label.text = "You Lose..."

func _on_mobile_mode_toggled(toggled_on: bool) -> void:
	update_mobile_mode(toggled_on)

func update_mobile_mode(value:bool) -> void:
	mobile_mode.set_pressed_no_signal(value)
	joystick.visible = value
	player.mobile_mode = value
