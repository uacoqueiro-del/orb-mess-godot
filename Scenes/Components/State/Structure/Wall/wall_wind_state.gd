@tool
class_name WallWindState
extends WallDefaultState

@export var wall: Wall
@export var wind_vfx:GPUParticles3D
@export var wind_vfx_circle:GPUParticles3D
@export var wind_area:KnockArea

const WIND_TIMER:= 12.5

var audio : AudioStreamPlayer3D
func set_audio(value:bool):
	if value:
		audio = await SoundSystem.play_3d_sound(wind_area,SoundSystem.SOUND_ID.WindGuts,true,25,1,"Ambient")
	else:
		audio.call_deferred("queue_free")

func enter():
	if wind_area:
		wind_area.collision.disabled = false
	if wind_vfx:
		wind_vfx.emitting = true
	if wind_vfx_circle:
		wind_vfx_circle.emitting = true
	if not wall.remnant_element == Global.ELEMENTAL_STATE.Wind:
		await get_tree().create_timer(WIND_TIMER).timeout
		get_parent().change_state_by_element(Global.ELEMENTAL_STATE.Default)

func exit():
	if wind_area:
		wind_area.collision.disabled = true
	if wind_vfx:
		wind_vfx.emitting = false
	if wind_vfx_circle:
		wind_vfx_circle.emitting = false
