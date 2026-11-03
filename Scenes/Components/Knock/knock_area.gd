@tool
class_name KnockArea
extends Area3D

@export var direction:Vector3:
	set(value):
		direction = value.normalized()
		notify_property_list_changed()
@export var size:Vector3 = Vector3.ONE:
	set(value):
		size = value
		if collision:
			collision.position.y = size.y/2
			collision.shape.set("size",size)
		notify_property_list_changed()
@export var force:float = 100.0
@export var collision:CollisionShape3D
var player:Player
var delay:= .1

func _ready() -> void:
	if Engine.is_editor_hint(): return
	body_entered.connect(on_body_entered)
	body_exited.connect(on_body_exited)

func _physics_process(delta: float) -> void:
	if player and delay <= .1:
		delay = .1
		player.velocity.y = force * delta
	delay -= delta

func on_body_entered(body:Node3D):
	if body is Player:
		player = body
	
func on_body_exited(body:Node3D):
	if body is Player and player:
		player = null
