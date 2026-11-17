@tool
class_name WallPlantState
extends WallDefaultState

@export var plant_mesh:CSGBox3D

func enter():
	SoundSystem.play_global_sound(SoundSystem.SOUND_ID.PlantSpawn,0,1)
	if plant_mesh:
		plant_mesh.use_collision = true
		plant_mesh.show()

func exit():
	if plant_mesh:
		plant_mesh.use_collision = false
		plant_mesh.hide()
