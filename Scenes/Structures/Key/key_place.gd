@tool
class_name KeyPlace
extends Node3D

@export var valid:= true:
	set(value):
		valid = value
		if valid:
			key_model.show()
		else:
			animation.stop()
			key_model.hide()
@export var key_model:Node3D
@export var animation:AnimationPlayer
@export var detec_area:Area3D

func _ready() -> void:
	detec_area.body_entered.connect(body_entered)

func body_entered(body:Node3D):
	if not valid: return
	if body is Player:
		body.keys += 1
		valid = false
		SoundSystem.play_global_sound(SoundSystem.SOUND_ID.CollectedKey)
