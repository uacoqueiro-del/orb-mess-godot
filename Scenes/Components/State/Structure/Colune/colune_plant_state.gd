@tool
class_name ColunePlantState
extends ColuneDefaultState

@export var plant_mesh:CSGBox3D
@export var vine_mesh: Node3D

func enter():
	SoundSystem.play_global_sound(SoundSystem.SOUND_ID.PlantHit,0)
	vine_mesh.show()
	plant_mesh.use_collision = true

func exit():
	vine_mesh.hide()
	plant_mesh.use_collision = false
