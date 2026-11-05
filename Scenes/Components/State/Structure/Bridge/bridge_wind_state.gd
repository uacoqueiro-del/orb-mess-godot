@tool
class_name BridgeWindState
extends BridgeDefaultState

@export var bridge: Bridge
@export var wind_vfx:GPUParticles3D
@export var wind_area:KnockArea


func enter():
	if wind_vfx:
		wind_vfx.emitting = true
	if wind_area:
		wind_area.collision.disabled = false
	if not bridge.remnant_element == Global.ELEMENTAL_STATE.Wind:
		await get_tree().create_timer(5+bridge.distance/2).timeout
		get_parent().change_state_by_element(Global.ELEMENTAL_STATE.Default)
	
func exit():
	if wind_vfx:
		wind_vfx.emitting = false
	if wind_area:
		wind_area.collision.disabled = true
