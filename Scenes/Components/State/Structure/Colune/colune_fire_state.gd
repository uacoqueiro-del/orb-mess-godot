@tool
class_name ColuneFireState
extends ColuneDefaultState

@export var fsm:FSM
@export var fire_vfxs:Array[GPUParticles3D] = []
@export var colune_mesh:CSGBox3D
@export var ramp_mesh:CSGMesh3D

func enter():
	fsm.can_change_state = false
	for vfx in fire_vfxs:
		vfx.emitting = true
	colune_mesh.hide()
	ramp_mesh.use_collision = true
	colune_mesh.use_collision = false
	ramp_mesh.show()

func exit():
	for vfx in fire_vfxs:
		vfx.emitting = false
	colune_mesh.show()
	ramp_mesh.use_collision = false
	colune_mesh.use_collision = true
	ramp_mesh.hide()
