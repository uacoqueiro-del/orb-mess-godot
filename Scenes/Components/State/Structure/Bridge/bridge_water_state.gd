@tool
class_name BridgeWaterState
extends BridgeDefaultState

@export var water_mesh:CSGBox3D


func enter():
	if water_mesh:
		water_mesh.use_collision = true
		water_mesh.show()
	
func exit():
	if water_mesh:
		water_mesh.use_collision = false
		water_mesh.hide()
