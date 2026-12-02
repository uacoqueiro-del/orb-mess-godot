class_name ConfigPanelUI
extends PanelContainer

@export var close_button: Button
@export var config_button: Button
@export var menu_button: Button
@export var vfx_slider : Slider
@export var ambient_slider : Slider
@export var slider_sound_curve : Curve

func _ready() -> void:
	sound_init()
	close_button.pressed.connect(func():
		hide()
		)
	config_button.pressed.connect(func():
		visible = not visible
		)
	menu_button.pressed.connect(func():
		get_tree().change_scene_to_file("uid://d0th6ldob5i3x")
		)
	vfx_slider.value_changed.connect(func(amount:float):
		Global.sound_cofig.Vfx = amount
		var bus_index = AudioServer.get_bus_index("Vfx")
		var volume_curve = slider_sound_curve.sample(amount)
		AudioServer.set_bus_volume_db(bus_index,volume_curve)
		)
	ambient_slider.value_changed.connect(func(amount:float):
		Global.sound_cofig.Ambient = amount
		var bus_index = AudioServer.get_bus_index("Ambient")
		var volume_curve = slider_sound_curve.sample(amount)
		AudioServer.set_bus_volume_db(bus_index,volume_curve)
	)

func sound_init():
	var layout = load("uid://b65k7sys75yxn") as AudioBusLayout
	if layout:
		AudioServer.set_bus_layout(layout)
	else:
		push_error("Não foi possível carregar o AudioBusLayout!")
	for i in range(AudioServer.get_bus_count()):
		print(AudioServer.get_bus_name(i))
	var ambient_sound_amount = Global.sound_cofig.Ambient
	var ambient_bus_index = AudioServer.get_bus_index("Ambient")
	var ambient_sound_curve = slider_sound_curve.sample(ambient_sound_amount)
	AudioServer.set_bus_volume_db(ambient_bus_index,ambient_sound_curve)
	
	var vfx_sound_amount = Global.sound_cofig.Vfx
	var vfx_bus_index = AudioServer.get_bus_index("Vfx")
	var vfx_sound_curve = slider_sound_curve.sample(vfx_sound_amount)
	AudioServer.set_bus_volume_db(vfx_bus_index,vfx_sound_curve)
