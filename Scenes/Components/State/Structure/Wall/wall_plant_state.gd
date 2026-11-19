@tool
class_name WallPlantState
extends WallDefaultState

@export var plant_mesh:CSGBox3D
@export var plant_meshes: Array[Node3D] = []

func enter():
	for mesh in plant_meshes:
		mesh.show()
	SoundSystem.play_global_sound(SoundSystem.SOUND_ID.PlantSpawn,0)
	if plant_mesh:
		plant_mesh.use_collision = true

func exit():
	for mesh in plant_meshes:
		mesh.hide()
	if plant_mesh:
		plant_mesh.use_collision = false
