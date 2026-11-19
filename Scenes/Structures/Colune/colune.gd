@tool
class_name Colune
extends Structure

@export var size:Vector3 = Vector3.ONE:
	set(value):
		size = value
		update_mesh()
@export var colune_mesh:CSGBox3D
@export var ramp_mesh:CSGMesh3D
@export var plant_mesh:CSGBox3D
@export var fire_vfx:GPUParticles3D
@export var water_mesh:CSGBox3D
@export var wind_area:KnockArea


func update_mesh():
	if not colune_mesh: return
	ramp_mesh.use_collision = false
	visual.size.y = size.y
	visual.size.x = size.x * .8
	visual.size.z = size.x * 1.2
	colune_mesh.size = size
	var ramp_size := size
	ramp_size.x = size.z
	ramp_size.z = size.x
	ramp_mesh.mesh.set("size",ramp_size)
	colune_mesh.position.y = size.y/2
	ramp_mesh.position.y = size.y/2
	if plant_mesh:
		plant_mesh.size = Vector3(size.x*.6,size.y+.1,.2)
		plant_mesh.position = Vector3(0,plant_mesh.size.y/2,size.z/2)
	#if fire_vfx:
		#fire_vfx.position.y = size.y/2
		#fire_vfx.set(&"emission_shape_scale",size)
	if water_mesh:
		water_mesh.size = Vector3(size.x*.6,size.y+.1,.5)
		water_mesh.position = Vector3(0,water_mesh.size.y/2,size.z/2)
	if wind_area:
		wind_area.size.y = size.y + 1
