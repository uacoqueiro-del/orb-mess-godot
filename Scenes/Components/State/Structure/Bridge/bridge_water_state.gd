@tool
class_name BridgeWaterState
extends BridgeDefaultState

@export var water_mesh:CSGBox3D
var audio: AudioStreamPlayer3D = null

func enter():
	set_audio(true)
	if water_mesh:
		water_mesh.use_collision = true
		water_mesh.show()
	
func exit():
	set_audio(false)
	if water_mesh:
		water_mesh.use_collision = false
		water_mesh.hide()

func set_audio(value:bool = true):
	if value:
		audio = await SoundSystem.play_3d_sound(water_mesh,SoundSystem.SOUND_ID.WaterFlow,true,-15,1,"Ambient")
	else:
		if audio:
			audio.call_deferred("queue_free")
