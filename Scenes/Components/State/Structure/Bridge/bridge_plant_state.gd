@tool
class_name BridgePlantState
extends BridgeDefaultState

@export var plant_mesh:MeshInstance3D
@export var plant_collision:CollisionShape3D


func enter():
	SoundSystem.play_global_sound(SoundSystem.SOUND_ID.PlantSpawn,0,.9)
	if plant_mesh:
		plant_mesh.show()
	if plant_collision:
		plant_collision.disabled = false
	
func exit():
	if plant_mesh:
		plant_mesh.hide()
	if plant_collision:
		plant_collision.disabled = true
