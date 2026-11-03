@tool
class_name Door
extends Intective

@export var keys_needed:= 0
@export var open:= false:
	set(value):
		open = value
		if open:
			animation.play("open")
		else:
			animation.play("close")
@export var animation:AnimationPlayer
@export var detec_area:Area3D

func _ready() -> void:
	detec_area.body_entered.connect(body_entered)
	keys_needed = get_tree().get_nodes_in_group('Key').size()
	print("Total keys needed: %s"%keys_needed)

func body_entered(body:Node3D):
	if body is Player:
		if body.keys >= keys_needed:
			open = true
			body.keys -= keys_needed
			SoundSystem.play_global_sound(SoundSystem.SOUND_ID.DoorOpening)
