extends Node

const ORB_SCN:= preload("uid://cro31qm6l4muc")
const ORB_MATERIAL:= {
	Plant = preload("uid://cihk608rs1gbg"),
	Fire = preload("uid://t01jc4q5r8xg"),
	Water = preload("uid://bjsq1i5o46txd"),
	Wind = preload("uid://b51dq8tpck6r0")
}

func spawm_orb(element:Global.ELEMENTAL_STATE,from:Vector3,to:Vector3):
	var orb = ORB_SCN.instantiate() as OrbProjectile
	if not orb: return
	# Setup Orb
	get_tree().current_scene.call_deferred("add_child",orb)
	# Setup Material
	var key := Global.ELEMENTAL_STATE.keys()[element] as StringName
	var material:= ORB_MATERIAL.get(key) as StandardMaterial3D
	orb.set_material(material)
	# Setup Tween
	var tween = orb.create_tween()
	var distance := from.distance_to(to)
	# Initing
	if not orb.is_inside_tree():
		await orb.tree_entered
	tween.tween_property(orb,"global_position",to,distance/10)
	tween.tween_callback(func():
		orb.call_deferred("queue_free")
		)
	orb.global_position = from
	tween.play()
	
