class_name Altar
extends Node3D


@export var visual:Node3D
@export var vfx: GPUParticles3D
@export var connected_structure:Structure
var player:Player
const VALID_COLOR:= Color(1.0, 1.0, 1.0, 1.0)
const INVALID_COLOR:= Color(0.32, 0.32, 0.32, 1.0)

#static var ORBS_MATERIAL:= {
	#"Fire": preload("uid://t01jc4q5r8xg"),
	#"Plant": preload("uid://cihk608rs1gbg"),
	#"Water": preload("uid://bjsq1i5o46txd"),
	#"Wind": preload("uid://b51dq8tpck6r0")
#}

func _ready() -> void:
	visual.hide()
	%Detec.body_entered.connect(on_body_entered)
	%Detec.body_exited.connect(on_body_exited)

func selected_element(state:Global.ELEMENTAL_STATE):
	if not player: return
	if not connected_structure: return
	if not player.has_elements(state): return
	if not connected_structure.fsm: return
	if not connected_structure.fsm.can_change_state: 
		print("Can't change state, structure have invalid formation")
		return
	if Global.is_element_counter(state,connected_structure.remnant_element,): return
	SoundSystem.play_global_sound(SoundSystem.SOUND_ID.UsingOrb)
	OrbSystem.spawm_orb(state,player.global_position,connected_structure.global_position)
	player.reduce_elements(state)
	await get_tree().create_timer(.5).timeout
	connected_structure.fsm.change_state_by_element(state)

func on_body_entered(body:Node3D):
	if body is Player:
		player = body
		enable_buttons()
		enable_connections(player.selection_element_ui)
		print("Player entered")

func on_body_exited(body:Node3D):
	if body is Player:
		disable_buttons()
		disable_conenctions(player.selection_element_ui)
		player = null
		print("Player exited")

func enable_buttons():
	if not player: return
	connected_structure.visual.show()
	for button in player.selection_element_ui.get_children():
		if button is ElementButton:
			if not connected_structure.fsm.can_change_state:
				button.modulate = INVALID_COLOR
			else:
				if connected_structure.remnant_element != Global.ELEMENTAL_STATE.Default:
					if Global.is_element_counter(button.element,connected_structure.remnant_element):
						button.modulate = INVALID_COLOR
					else:
						button.modulate = VALID_COLOR
				else:
					button.modulate = VALID_COLOR

func disable_buttons():
	if not player: return
	connected_structure.visual.hide()
	for buttons in player.selection_element_ui.get_children():
		if buttons is Button:
			buttons.modulate = INVALID_COLOR

func enable_connections(from:Control):
	for c in from.get_children():
		if c is ElementButton:
			c.pressed.connect(on_button_pressed.bind(c))
	
func disable_conenctions(from:Control):
	for c in from.get_children():
		if c is ElementButton:
			if c.pressed.is_connected(on_button_pressed):
				c.pressed.disconnect(on_button_pressed.bind(c))

func on_button_pressed(button:ElementButton):
	selected_element(button.element)


#func generate_orb(type:String):
	#if type == "":
		#%Orb.hide()
		#%Orb.mesh.material = null
	#else:
		#if not Altar.ORBS_MATERIAL.has(type): return
		#%Orb.show()
		#var material = Altar.ORBS_MATERIAL[type]
		#%Orb.mesh.material = material
