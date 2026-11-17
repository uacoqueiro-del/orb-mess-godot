class_name CountdownUI
extends CanvasLayer

@export var timer_label: Label
@export var animation: AnimationPlayer
@export var audio: AudioStreamPlayer



func play_pulse_animation() -> void:
	animation.play("pulse")

func set_timer_label(timer:int,value:float) -> void:
	print(value)
	timer_label.text = str(timer)
	timer_label.modulate = Color.RED.lerp(Color.WHITE,value)

func set_audio(value:bool):
	if value:
		audio.play()
	else:
		audio.stop()
