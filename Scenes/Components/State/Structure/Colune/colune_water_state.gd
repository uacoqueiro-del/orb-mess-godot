@tool
class_name ColuneWaterState
extends ColuneDefaultState

@export var fsm: FSM
@export var water_mesh:CSGBox3D
@export var water_area:KnockArea
@export var water_vfx:Array[GPUParticles3D] = []
var audio: AudioStreamPlayer3D = null

func enter():
	set_audio(true)
	water_area.collision.disabled = false
	for vfx in water_vfx:
		vfx.restart()
		vfx.emitting = true
	await get_tree().create_timer(.4).timeout
	fsm.change_state_by_element(Global.ELEMENTAL_STATE.Default)
	

func exit():
	water_area.collision.disabled = true
	for vfx in water_vfx:
		vfx.emitting = false
	set_audio(false)

func set_audio(value:bool = true):
	if value:
		audio = await SoundSystem.play_3d_sound(water_mesh,SoundSystem.SOUND_ID.WaterSplash,false,0,1,"Ambient")
	else:
		if audio:
			audio.call_deferred("queue_free")
