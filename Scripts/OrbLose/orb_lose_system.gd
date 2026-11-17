class_name OrbLoseSystem
extends Node

@export var countdown_lose_timer:= 20
var countdown_ui:CountdownUI = null
var player : Player
var player_orb_state:PLAYER_ORB_STATE = PLAYER_ORB_STATE.Default

enum PLAYER_ORB_STATE {
	Default,
	NoOrbs
}

const COUNTDOWN_SCENE:= preload("uid://ba0uibfjwk1fb")

func _ready() -> void:
	await get_player()
	connect_signals()

func get_player():
	player = get_tree().get_first_node_in_group("Player") as Player
	if not player:
		await get_tree().create_timer(1.0).timeout
		player = get_tree().get_first_node_in_group("Player") as Player
		if not player:
			push_warning("Player dont exist in this Scene!")

func connect_signals():
	if player:
		player.on_keys_changed.connect(player_key_changed)
		#player.on_elements_inventory_changed.connect(player_orb_changed)
	Global.on_state_changed.connect(game_state_changed)

func game_state_changed(state:Global.GAME_STATE):
	pass

func player_key_changed():
	var total = get_tree().get_nodes_in_group("Key").size()
	var current = player.keys
	if current == total:
		start_losing_countdown()

#func player_orb_changed():
	#var total := 0
	#for element_type in player.elements_inventory:
		#var amount = player.elements_inventory.get(element_type)
		#total += amount
	#if total <= 0:
		#start_losing_countdown()

func start_losing_countdown():
	if player_orb_state == PLAYER_ORB_STATE.NoOrbs: return
	if Global.game_state == Global.GAME_STATE.Win or Global.game_state == Global.GAME_STATE.Lose: return
	if countdown_ui: return
	player_orb_state = PLAYER_ORB_STATE.NoOrbs
	countdown_ui = COUNTDOWN_SCENE.instantiate() as CountdownUI
	get_tree().current_scene.call_deferred("add_child",countdown_ui)
	if not countdown_ui.is_inside_tree():
		await countdown_ui.tree_entered
	countdown_ui.set_timer_label(countdown_lose_timer,0.0)
	for i in countdown_lose_timer:
		if Global.game_state == Global.GAME_STATE.Win or Global.game_state == Global.GAME_STATE.Lose:
			countdown_ui.set_audio(false)
			return
		var current_countdown = abs(i-countdown_lose_timer)
		var countdown_value = float(current_countdown)/float(countdown_lose_timer)
		countdown_ui.timer_label.text = str(current_countdown)
		countdown_ui.set_timer_label(current_countdown,countdown_value)
		countdown_ui.play_pulse_animation()
		await get_tree().create_timer(1).timeout
	if Global.game_state == Global.GAME_STATE.Win or Global.game_state == Global.GAME_STATE.Lose: 
		countdown_ui.set_audio(false)
		return
	countdown_ui.set_timer_label(0,0)
	Global.lose()
	
