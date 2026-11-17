@tool
class_name WallWaterState
extends WallDefaultState

@export var water_vfx:GPUParticles3D
@export var water_area:KnockArea
var audio = null

func enter():
	if water_area:
		water_area.collision.disabled = false
	if water_vfx:
		water_vfx.emitting = true

func exit():
	if water_area:
		water_area.collision.disabled = true
	if water_vfx:
		water_vfx.emitting = false
