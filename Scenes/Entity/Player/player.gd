class_name Player
extends CharacterBody3D

@export var plant_ray_cast_node:Node3D
@export var ground_ray:RayCast3D
@export var selection_element_ui:Control
@export var speed:= 10.0
@export var acel:= 50.0
@export var dcel:= 50.0

@onready var animation_player: AnimationPlayer = %AnimationPlayer

@export var elements_inventory:Dictionary[Global.ELEMENTAL_STATE,int] = {
	Global.ELEMENTAL_STATE.Plant: 1,
	Global.ELEMENTAL_STATE.Fire: 1,
	Global.ELEMENTAL_STATE.Water: 1,
	Global.ELEMENTAL_STATE.Wind: 1,
}

signal on_keys_changed
signal on_elements_inventory_changed

var mobile_mode:= false:
	set(value):
		Global.player_in_mobile_mode = value
		mobile_mode = value

var touched_lava_iframe:= false:
	set(value):
		touched_lava_iframe = value
		if touched_lava_iframe:
			await get_tree().create_timer(.22).timeout
			touched_lava_iframe = false
var touched_lava:= false:
	set(value):
		touched_lava = value
		if touched_lava:
			await get_tree().create_timer(3.5).timeout
			touched_lava = false
		else:
			Global.lose()

var keys:= 0:
	set(value):
		keys = value
		on_keys_changed.emit()
var is_colliding_with_vine:= false
var all_plant_ray_cast:Array[RayCast3D]= []

var water_force:= Vector3.ZERO
var input_dir := Vector2.ZERO

func _ready() -> void:
	mobile_mode = Global.player_in_mobile_mode
	Global.on_state_changed.connect(on_game_state_changed)
	for ray in plant_ray_cast_node.get_children():
		if ray is RayCast3D:
			all_plant_ray_cast.append(ray)

func _physics_process(delta: float) -> void:
	input_dir = Input.get_vector("A", "D", "W", "S")
	detec_plant_vine()
	gravity_logic(delta)
	moviment_logic(delta)
	detec_ground(delta)
	move_and_slide()

func moviment_logic(delta:float):
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if Global.game_state == Global.GAME_STATE.Default:
		if direction:
			velocity.x = move_toward(velocity.x, direction.x * speed, acel * delta) 
			velocity.z = move_toward(velocity.z, direction.z * speed, acel * delta)
				
		else:
			velocity.x = move_toward(velocity.x, 0, dcel * delta)
			velocity.z = move_toward(velocity.z, 0, dcel * delta)
	else:
		velocity.x = move_toward(velocity.x, 0, dcel * delta)
		velocity.z = move_toward(velocity.z, 0, dcel * delta)

func gravity_logic(delta:float):
	if not is_colliding_with_vine:
		if not is_on_floor():
			velocity += get_gravity() * 2.5 * delta
	else:
		if input_dir.is_zero_approx():
			if not is_on_floor():
				velocity.y = speed * 40 * delta * -1
		else:
			velocity.y = speed * 80 * delta

func detec_ground(delta:float):
	if ground_ray.is_colliding():
		var collider = ground_ray.get_collider() as Node3D
		var groups := collider.get_groups()
		if groups.has('Water'):
			if collider is WaterLogic:
				water_force = collider.direction.normalized() * collider.force * delta
				velocity += water_force * .7
			else:
				water_force = Vector3.ZERO
		if groups.has('Lava'):
			if touched_lava and not touched_lava_iframe:
				Global.lose()
			else:
				touched_lava_iframe = true
				touched_lava = true
				velocity.y += 300 * delta

func detec_plant_vine():
	for ray in all_plant_ray_cast:
		ray.force_raycast_update()
		if ray.is_colliding():
			is_colliding_with_vine = true
			return
	is_colliding_with_vine = false

func has_elements(type:Global.ELEMENTAL_STATE) -> bool:
	return elements_inventory.has(type) and elements_inventory.get(type) > 0

func reduce_elements(type:Global.ELEMENTAL_STATE):
	var value:int= elements_inventory.get(type)
	elements_inventory.set(type,value - 1)
	on_elements_inventory_changed.emit()

func on_game_state_changed(state):
	var state_name:= Global.get_game_state_string().to_lower() as String
	if not animation_player.has_animation(state_name): return
	animation_player.play(state_name)
