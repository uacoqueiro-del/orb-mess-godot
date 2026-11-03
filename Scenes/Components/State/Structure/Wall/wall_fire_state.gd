@tool
class_name WallFireState
extends WallDefaultState

@export var fsm: FSM
@export var fire_vfxs:Array[GPUParticles3D] = []

func enter():
	fsm.can_change_state = false
	if wall_mesh:
		wall_mesh.use_collision = false
		wall_mesh.hide()
	for vfx in fire_vfxs:
		vfx.emitting = true

func exit():
	if wall_mesh:
		wall_mesh.use_collision = true
		wall_mesh.show()
	for vfx in fire_vfxs:
		vfx.emitting = false
