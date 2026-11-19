@tool
class_name Wall
extends Structure


@export var wall_mesh:CSGBox3D

@export_range(0,360,45) var rotation_fixed:= 0.0:
	set(value):
		rotation_fixed = value
		rotation_degrees.y = rotation_fixed
@export_range(1,10,.5) var wall_x:= 1.0:
	set(value):
		wall_x = value
		update_mesh()
@export_range(1,10,.5) var wall_y:= 1.0:
	set(value):
		wall_y = value
		update_mesh()

@export_category("Elemental Nodes")
@export var plant_mesh:CSGBox3D

@export var fire_vfx_explosion:GPUParticles3D
@export var fire_vfx_debris:GPUParticles3D
@export var fire_vfx_wave:GPUParticles3D

@export var water_area:KnockArea

@export var wind_area:KnockArea


func update_mesh():
	if not wall_mesh: return
	wall_mesh.position.y = wall_y/2 -.5
	wall_mesh.size.x = wall_x
	wall_mesh.size.y = wall_y
	visual.size = wall_mesh.size
	visual.size.x *= .8
	visual.size.z *= 1.2
	visual.size.y *= 1.1
	visual.position.y = visual.size.y/2 - .5
	update_elements()

func update_elements():
	var building_size := Vector3(wall_x,wall_y,1)
	var distance_from_ground := wall_y/2 -.5
	#if fire_vfx_wave:
		#fire_vfx_wave.position.y = distance_from_ground
	#if fire_vfx_debris:
		#fire_vfx_debris.amount = int(wall_x*wall_y*2) 
		#fire_vfx_debris.position.y = distance_from_ground
		#fire_vfx_debris.process_material.set("emission_shape_scale",building_size)
	#if fire_vfx_explosion:
		#fire_vfx_explosion.position.y = distance_from_ground
		#fire_vfx_explosion.process_material.set("emission_shape_scale",building_size)
	if plant_mesh:
		plant_mesh.position.y = (wall_y+.1)/2 -.5
		var size := Vector3(wall_x*.6,wall_y+.1,1+.1)
		plant_mesh.size = size
	if wind_area:
		wind_area.size.y = wall_y + .5
	
