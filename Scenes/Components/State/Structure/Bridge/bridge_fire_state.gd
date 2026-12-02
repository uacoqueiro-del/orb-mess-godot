@tool
class_name BridgeFireState
extends BridgeDefaultState

#@export var fire_vfx:GPUParticles3D
@export var fire_mesh:CSGBox3D


func enter():
	SoundSystem.play_3d_sound(fire_mesh,SoundSystem.SOUND_ID.FireLavaSound,true,0,1,"Ambient")
	#if fire_vfx:
		#fire_vfx.emitting = true
	if fire_mesh:
		fire_mesh.show()
		fire_mesh.use_collision = true
	
func exit():
	#if fire_vfx:
		#fire_vfx.emitting = false
	if fire_mesh:
		fire_mesh.use_collision = false
		fire_mesh.hide()
