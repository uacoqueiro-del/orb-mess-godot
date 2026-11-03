@tool
class_name ColuneWindState
extends ColuneDefaultState

@export var wind_vfxs:Array[GPUParticles3D]
@export var wind_area:KnockArea

func enter():
	if wind_area:
		wind_area.collision.disabled = false
	for vfx in wind_vfxs:
		vfx.emitting = true
	await get_tree().create_timer(5).timeout
	get_parent().change_state_by_element(Global.ELEMENTAL_STATE.Default)

func exit():
	if wind_area:
		wind_area.collision.disabled = true
	for vfx in wind_vfxs:
		vfx.emitting = false
