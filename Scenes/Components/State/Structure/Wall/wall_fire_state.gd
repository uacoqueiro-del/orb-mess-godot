@tool
class_name WallFireState
extends WallDefaultState

@export var fsm: FSM
@export var fire_sprite: AnimatedSprite3D
#@export var fire_vfxs:Array[GPUParticles3D] = []

func enter():
	SoundSystem.play_global_sound(SoundSystem.SOUND_ID.FireExplosion,-30,1.2)
	fsm.can_change_state = false
	if wall_mesh:
		wall_mesh.use_collision = false
		wall_mesh.hide()
	fire_sprite.show()
	fire_sprite.play("default")
	await fire_sprite.animation_finished
	fire_sprite.hide()
	#for vfx in fire_vfxs:
		#vfx.emitting = true

func exit():
	if wall_mesh:
		wall_mesh.use_collision = true
		wall_mesh.show()
	fire_sprite.hide()
	fire_sprite.stop()
	#for vfx in fire_vfxs:
		#vfx.emitting = false
