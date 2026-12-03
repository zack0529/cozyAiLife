class_name NPC extends CharacterBody3D

# main purpose
# hold node/information to pass down to children
# execute functions in appropriate moments

# nodes
@export var visual_actor:Node3D
@onready var visualroot:Node3D = %visualroot
@onready var actorcontroller:ActorController = %ActorController
@onready var navagent:NavigationAgent3D = %NavigationAgent3D

# variables
@export var SPEED := 5.0
@export var RUN_SPEED := 10.0
@export var JUMP_VELOCITY := 4.5
@export var random_appearance:bool = true
@export var destination_points:Array[Area3D]

# when movement needs to be paused to match animation
var time_to_wait=0	
# when inputs needs to be paused
var hold_up:bool = false
var current_speed = 0.0
var actor_is_sprinting = false

func _ready() -> void:
	if random_appearance:
		visual_actor.generate()
	else: pass
	

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	move(delta)
	await wait(time_to_wait)
	move_and_slide()

# NPC will move to nav target	
func move(delta:float):
	# Add the gravity. We always want this.
	if not is_on_floor():
		velocity += get_gravity() * delta
	# inputs need to be paused
	if hold_up:
		return
	# Handle jump.
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
	
	var dest := navagent.get_next_path_position()
	var loc_pos := dest - global_position
	var input_dir = loc_pos.normalized()
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.z)).normalized()
	if direction:
		walk_sprint()
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
		# rotate to where they are heading
		# need to be done in rads
		var offset_deg = deg_to_rad(270)
		var current_deg = visualroot.rotation.y
		var target_deg = Vector2(direction.x,-direction.z).angle() + offset_deg
		visualroot.rotation.y = clamp360(current_deg,target_deg)
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)

# clamp 
func clamp360(current_deg,target_deg)->float:
	var full_spin = deg_to_rad(360)
	var val = lerp_angle(current_deg,target_deg,0.3)
	if val<0:	val+=full_spin
	elif val>=full_spin:	val-=full_spin
	return val

func walk_sprint():
	if actor_is_sprinting:
		current_speed = lerp(current_speed,RUN_SPEED,0.5)
	else:
		current_speed = lerp(current_speed,SPEED,0.5)

func wait(i)->void:
	if i<=0: return
	await get_tree().create_timer(i).timeout
	time_to_wait=0
