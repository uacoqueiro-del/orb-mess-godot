@tool
class_name BridgeWindState
extends BridgeDefaultState

@export var bridge: Bridge
@export var wind_vfx:GPUParticles3D
@export var wind_area:KnockArea

var audio : AudioStreamPlayer3D
func set_audio(value:bool):
	if value:
		audio = await SoundSystem.play_3d_sound(wind_area,SoundSystem.SOUND_ID.WindBlowwing,true,5,1,"Ambient")
	else:
		audio.call_deferred("queue_free")

func enter():
	set_audio(true)
	if wind_vfx:
		wind_vfx.emitting = true
	if wind_area:
		wind_area.collision.disabled = false
	if not bridge.remnant_element == Global.ELEMENTAL_STATE.Wind:
		await get_tree().create_timer(5+bridge.distance/2).timeout
		get_parent().change_state_by_element(Global.ELEMENTAL_STATE.Default)
	
func exit():
	set_audio(false)
	if wind_vfx:
		wind_vfx.emitting = false
	if wind_area:
		wind_area.collision.disabled = true
