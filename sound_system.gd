extends Node


enum SOUND_ID {CollectedKey, UsingOrb, DoorOpening }
const SOUND_INSTANCE := {
	SOUND_ID.CollectedKey : preload("uid://dma6j1a1egdvd"),
	SOUND_ID.UsingOrb : preload("uid://cjmx0bjx0h60k"),
	SOUND_ID.DoorOpening : preload("uid://ds8rpoy5nnpfy"),
}

func play_global_sound(id:SOUND_ID):
	var audio := AudioStreamPlayer.new()
	get_tree().current_scene.call_deferred("add_child",audio)
	audio.stream = SOUND_INSTANCE[id]
	audio.volume_db = -7.5
	if not audio.is_inside_tree():
		await  audio.tree_entered
	audio.play()
	await audio.finished
	audio.call_deferred("queue_free")
