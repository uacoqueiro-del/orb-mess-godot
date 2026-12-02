@tool
class_name WallWaterState
extends WallDefaultState

@export var water_vfx:GPUParticles3D
@export var water_area:KnockArea

var audio : AudioStreamPlayer3D
func set_audio(value:bool):
	if value:
		audio = await SoundSystem.play_3d_sound(water_area,SoundSystem.SOUND_ID.WaterGeyser,true,-17.5,1,"Ambient")
	else:
		audio.call_deferred("queue_free")

func enter():
	set_audio(true)
	if water_area:
		water_area.collision.disabled = false
	if water_vfx:
		water_vfx.emitting = true

func exit():
	set_audio(false)
	if water_area:
		water_area.collision.disabled = true
	if water_vfx:
		water_vfx.emitting = false
