@tool
class_name Generator
extends Structure


const TOTAL_CHARGE := 60.0
var gen_value:= 1
@export var consume_rate:= 1.0
@export_range(0,TOTAL_CHARGE,1) var current_charge:= 0.0:
	set(value):
		current_charge = clampf(value,0,TOTAL_CHARGE)
		if current_charge == 0:
			on_charge_changed.emit(-1)
			update_generator()
		elif current_charge == TOTAL_CHARGE:
			update_generator()
		notify_property_list_changed()
		update_progress()

signal on_charge_changed(b:bool)

func _ready() -> void:
	start()
	update_progress()
	update_generator()

func _physics_process(delta: float) -> void:
	if current_charge > 0:
		current_charge -= delta * consume_rate

func start():
	current_charge = 0
	%Light.mesh.material = %Light.mesh.material.duplicate_deep()
	if not Engine.is_editor_hint():
		%Detec.body_entered.connect(on_body_detected)

func update_progress():
	%ProgressBar.value = current_charge/TOTAL_CHARGE

func update_generator():
	if not %Light: return
	if current_charge > 0:
		%Light.mesh.material.set("albedo_color",Color(0.0, 1.0, 0.017, 1.0))
	else:
		%Light.mesh.material.set("albedo_color",Color(1.0, 0.0, 0.0, 1.0))

func on_body_detected(body:Node3D):
	if body is Player:
		current_charge = TOTAL_CHARGE
		on_charge_changed.emit(gen_value)
