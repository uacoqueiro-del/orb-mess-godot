class_name Player
extends CharacterBody3D

@export var show_ui_tutorial:= false
@export var plant_ray_cast_node:Node3D
@export var pivot: Node3D
@export var model_pivot:Node3D
@export var ground_ray:RayCast3D
@export var selection_element_ui:Control
@export var animation_player: AnimationPlayer 
@export var ui_animation: AnimationPlayer

@export var elements_inventory:Dictionary[Global.ELEMENTAL_STATE,int] = {
	Global.ELEMENTAL_STATE.Plant: 1,
	Global.ELEMENTAL_STATE.Fire: 1,
	Global.ELEMENTAL_STATE.Water: 1,
	Global.ELEMENTAL_STATE.Wind: 1,
}

const speed:= 250.0
const water_impulse:= 375.0
const lava_impulse:= 450.0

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

var can_move:= true
@export var rotation_speed: float = 10.0

func _ready() -> void:
	start_ui_tutorial()
	mobile_mode = Global.player_in_mobile_mode
	Global.on_state_changed.connect(on_game_state_changed)
	for ray in plant_ray_cast_node.get_children():
		if ray is RayCast3D:
			all_plant_ray_cast.append(ray)

func _physics_process(delta: float) -> void:
	if can_move:
		input_dir = Input.get_vector("A", "D", "W", "S")
	detec_plant_vine()
	gravity_logic(delta)
	moviment_logic(delta)
	rotate_pivot(delta)
	detec_ground(delta)
	move_and_slide()

func start_ui_tutorial():
	if show_ui_tutorial:
		ui_animation.play("start")
	else:
		ui_animation.play("hide")

func rotate_pivot(delta:float):
	var dir = Vector3(velocity.x, 0, velocity.z)

	if dir.length() > 0.1:
		var target = global_position + dir.normalized()
		var target_transform = global_transform.looking_at(target, Vector3.UP)
		var target_rotation = target_transform.basis.get_euler().y + PI
		
		pivot.global_rotation.y = lerp_angle(
			pivot.global_rotation.y,
			target_rotation,
			12.0 * delta
		)

func moviment_logic(delta:float):
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if Global.game_state == Global.GAME_STATE.Default and direction:
		velocity.x = direction.x * speed * delta
		velocity.z = direction.z * speed * delta
		if not animation_player.is_playing():
			animation_player.play("walk")
	else:
		if animation_player.current_animation == "walk":
			animation_player.stop()
		velocity.x = 0
		velocity.z = 0

func gravity_logic(delta:float):
	if not is_colliding_with_vine:
		if not is_on_floor():
			velocity += get_gravity() * 2.5 * delta
	else:
		if input_dir.is_zero_approx():
			if not is_on_floor():
				velocity.y = speed * delta * -1
		else:
			velocity.y = speed * delta

func detec_ground(delta:float):
	if Global.game_state == Global.GAME_STATE.Lose: return
	if ground_ray.is_colliding():
		var collider = ground_ray.get_collider() as Node3D
		if collider.is_in_group('Water'):
			water_force = water_force.move_toward(collider.direction.normalized() * water_impulse * delta,water_impulse * delta * .1)
			velocity += water_force
		elif collider.is_in_group('Lava'):
			if touched_lava and not touched_lava_iframe:
				touched_lava_iframe = true
				if ui_animation.current_animation == "fire_hit":
					ui_animation.stop()
					ui_animation.play("fire_hit")
					SoundSystem.play_global_sound(SoundSystem.SOUND_ID.FireHit,-7.5,1,"Vfx")
				Global.lose()
			else:
				if ui_animation.current_animation != "fire_hit":
					ui_animation.play("fire_hit")
					SoundSystem.play_global_sound(SoundSystem.SOUND_ID.FireHit,-7.5,1,"Vfx")
				touched_lava_iframe = true
				touched_lava = true
				velocity.y += lava_impulse * delta
		else:
			water_force = water_force.move_toward(Vector3.ZERO,water_impulse * delta * .05)
			velocity += water_force
	else:
		water_force = water_force.move_toward(Vector3.ZERO,water_impulse * delta * .05)
		velocity += water_force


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
	if animation_player.current_animation == state_name: return
	animation_player.play(state_name)

func set_move(value:bool):
	can_move = value
