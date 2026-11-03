class_name OrbProjectile
extends Node3D

@export var orb_mesh:MeshInstance3D

func set_material(material:StandardMaterial3D):
	orb_mesh.mesh.material = material
