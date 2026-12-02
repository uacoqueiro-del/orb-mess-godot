@tool
class_name ColuneWindState
extends ColuneDefaultState

@export var colune: Colune
@export var wind_vfxs:Array[GPUParticles3D]
@export var wind_area:KnockArea

var audio : AudioStreamPlayer3D
func set_audio(value:bool):
	if value:
		audio = await SoundSystem.play_3d_sound(wind_area,SoundSystem.SOUND_ID.WindBlow,true,-10,1,"Ambient")
	else:
		audio.call_deferred("queue_free")

func enter():
	set_audio(true)
	if wind_area:
		wind_area.collision.disabled = false
	for vfx in wind_vfxs:
		vfx.emitting = true
	if not colune.remnant_element == Global.ELEMENTAL_STATE.Wind:
		await get_tree().create_timer(7.5).timeout
		get_parent().change_state_by_element(Global.ELEMENTAL_STATE.Default)

func exit():
	set_audio(false)
	if wind_area:
		wind_area.collision.disabled = true
	for vfx in wind_vfxs:
		vfx.emitting = false
