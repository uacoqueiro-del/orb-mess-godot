@tool
class_name WallWindState
extends WallDefaultState

@export var wind_vfx:GPUParticles3D
@export var wind_vfx_circle:GPUParticles3D
@export var wind_area:KnockArea

func enter():
	if wind_area:
		wind_area.collision.disabled = false
	if wind_vfx:
		wind_vfx.emitting = true
	if wind_vfx_circle:
		wind_vfx_circle.emitting = true

func exit():
	if wind_area:
		wind_area.collision.disabled = true
	if wind_vfx:
		wind_vfx.emitting = false
	if wind_vfx_circle:
		wind_vfx_circle.emitting = false
