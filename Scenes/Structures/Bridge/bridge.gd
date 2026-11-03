@tool
class_name Bridge
extends Structure


@export_category("Varibles")
@export_range(1,50,1) var distance:= 5:
	set(value):
		distance = value
		update_value()
@export_range(1,10,.5) var width:= 2:
	set(value):
		width = value
		update_value()
@export_category("Nodes")
@export var start:CSGBox3D
@export var end:CSGBox3D
@export var connection:Node3D
@export_group("Elemental Nodes")
@export var plant_mesh:MeshInstance3D
@export var plant_collision:CollisionShape3D
@export var fire_vfx:GPUParticles3D
@export var fire_mesh:CSGBox3D
@export var water_mesh:CSGBox3D
@export var wind_vfx:GPUParticles3D
@export var wind_area:KnockArea

func _ready() -> void:
	super._ready()
	update_value()
	update_remnant_element()

func update_value():
	if not start or not end: return
	start.position.z = distance
	end.position.z = -distance
	var new_size = Vector3(width,1,distance*2-1)
	visual.size = new_size
	var vfx_size = new_size/2
	vfx_size.z -= .25
	if plant_mesh:
		new_size.y = .5
		plant_mesh.mesh.set("size",new_size)
		plant_collision.shape.set("size",new_size)
	if water_mesh:
		new_size.y = 1
		water_mesh.size = new_size
	if fire_mesh:
		new_size.y = 1
		fire_mesh.size = new_size
	if fire_vfx:
		fire_vfx.process_material.set("emission_shape_scale",vfx_size)
	if wind_vfx:
		wind_vfx.process_material.set("emission_shape_scale",vfx_size)
	if wind_area:
		var collision = wind_area.collision as CollisionShape3D
		if collision:
			var wind_size = new_size
			wind_size.y = 2
			collision.shape.set("size",wind_size)
 		
