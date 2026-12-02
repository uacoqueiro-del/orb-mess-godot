@tool
class_name ColuneFireState
extends ColuneDefaultState

@export var fsm:FSM
@export var fire_sprite: AnimatedSprite3D
#@export var fire_vfxs:Array[GPUParticles3D] = []
@export var colune_mesh:CSGBox3D
@export var ramp_mesh:CSGMesh3D

func enter():
	SoundSystem.play_global_sound(SoundSystem.SOUND_ID.FireExplosion,-25,1,"Ambient")
	fsm.can_change_state = false
	colune_mesh.hide()
	ramp_mesh.use_collision = true
	colune_mesh.use_collision = false
	ramp_mesh.show()
	fire_sprite.show()
	fire_sprite.play("default")
	await fire_sprite.animation_finished
	fire_sprite.hide()
	#for vfx in fire_vfxs:
		#vfx.emitting = true
	

func exit():
	fire_sprite.stop()
	fire_sprite.show()
	#for vfx in fire_vfxs:
		#vfx.emitting = false
	colune_mesh.show()
	ramp_mesh.use_collision = false
	colune_mesh.use_collision = true
	ramp_mesh.hide()
