extends Node


enum SOUND_ID { 
	CollectedKey, UsingOrb, DoorOpening, 
	FireExplosion, FireLavaSound, FireHit,
	PlantSpawn, PlantHit, PlantRoot,
	WaterFlow, WaterSplash , WaterGeyser,
	WindBlow, WindGuts, WindBlowwing
	}
const SOUND_INSTANCE := {
	SOUND_ID.CollectedKey : preload("uid://dma6j1a1egdvd"),
	SOUND_ID.UsingOrb : preload("uid://cjmx0bjx0h60k"),
	SOUND_ID.DoorOpening : preload("uid://ds8rpoy5nnpfy"),
	
	SOUND_ID.FireExplosion : preload("uid://d22pieruxxfrw"),
	SOUND_ID.FireLavaSound : preload("uid://bt3jey2cbkstp"),
	SOUND_ID.FireHit : preload("uid://b65di1xe5ov0b"),

	SOUND_ID.PlantSpawn : preload("uid://dfnq5alptqva6"),
	SOUND_ID.PlantHit : preload("uid://cu0x681gvy21c"),
	SOUND_ID.PlantRoot : preload("uid://l28mus38uhoc"),
	
	SOUND_ID.WaterGeyser : preload("uid://cd7wd8qpxg3i6"),
	SOUND_ID.WaterFlow : preload("uid://or2ktdxhor4c"),
	SOUND_ID.WaterSplash : preload("uid://od3tns7ldeo1"),
	
	SOUND_ID.WindBlow : preload("uid://dbxacr1qpl0ar"),
	SOUND_ID.WindBlowwing : preload("uid://c6xqe155fr1wo"),
	SOUND_ID.WindGuts : preload("uid://c53segq5qeoqd")
	
}

func play_3d_sound(at:Node3D,id:SOUND_ID,loop:bool = false,volume:float = 0.0, pitch:float = 1.0,bus_id:String = "Vfx") -> AudioStreamPlayer3D:
	var audio := AudioStreamPlayer3D.new()
	audio.bus = bus_id
	get_tree().current_scene.call_deferred("add_child",audio)
	if loop:
		var sound = SOUND_INSTANCE[id] as AudioStreamMP3
		if not sound: return
		sound.loop = true
		audio.stream = sound.duplicate_deep()
	else:
		audio.stream = SOUND_INSTANCE[id]
	audio.volume_db = volume
	audio.pitch_scale = pitch
	if not audio.is_inside_tree():
		await audio.tree_entered
	audio.play()
	if not loop:
		await audio.finished
		audio.call_deferred("queue_free")
	return audio

func play_global_sound(id:SOUND_ID,volume:float = -7.5, pitch:float = 1.0,bus_id:String = "Vfx"):
	var audio := AudioStreamPlayer.new()
	audio.bus = bus_id
	get_tree().current_scene.call_deferred("add_child",audio)
	audio.stream = SOUND_INSTANCE[id]
	audio.volume_db = volume
	audio.pitch_scale = pitch
	if not audio.is_inside_tree():
		await audio.tree_entered
	audio.play()
	await audio.finished
	audio.call_deferred("queue_free")
