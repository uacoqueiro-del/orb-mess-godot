@tool
class_name ColunePlantState
extends ColuneDefaultState

@export var plant_mesh:CSGBox3D

func enter():
	if plant_mesh:
		plant_mesh.show()
		plant_mesh.use_collision = true

func exit():
	if plant_mesh:
		plant_mesh.hide()
		plant_mesh.use_collision = false
