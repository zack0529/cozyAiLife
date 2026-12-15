class_name NPC extends CharacterBody3D

# main purpose

# nodes
@export var visual_actor:BodyBase
@onready var visualroot:Node3D = %visualroot
@onready var actorcontroller:ActorController = %ActorController
@onready var navagent:NavigationAgent3D = %NavigationAgent3D
@onready var statemachine:StateMachine = %StateMachine

# variables
@export var SPEED := 5.0
@export var JUMP_VELOCITY := 4.5
@export var random_appearance:bool = true
@export var destination_points:Array[Area3D]
# 0 is male, # 1 is female
@export var bodybaseArray:Array[BodyBase_Resource]=[]

# when inputs needs to be paused
var hold_input:bool:
	get(): 
		return actor_is_interacting

var hold_jump:bool = false
# speed of movement
var current_speed = 0.0
var RUN_SPEED := SPEED * 1.6
# for different states
var actor_is_jumping = false
var actor_is_sprinting = false
var actor_is_interacting = false

func _ready() -> void:
	is_random()

func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	pass
	interact()
	move(delta)
	jump(delta)
	move_and_slide()

# common funcs
func interact():
	interact_target_NPC()

func move(delta:float):
	move_NPC(delta)

func jump(delta:float):
	jump_NPC(delta)

# maybe when I figure out
func jump_NPC(delta:float): pass
	#if Input.is_action_just_pressed("ui_accept") and is_on_floor():
		#velocity.y = JUMP_VELOCITY
		#actor_is_jumping=true

# NPC will move to nav target	
func move_NPC(delta:float):
	
	# Add the gravity. We always want this.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if hold_input:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)
		return
	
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

# turn to face target
func face_target(target:NPC):
	if !target:return
	var dest := target.global_position
	var loc_pos := dest - global_position
	var input_dir = loc_pos.normalized()
	var direction := (transform.basis * Vector3(input_dir.x, 0, input_dir.z)).normalized()
	var current_deg = visualroot.rotation.y
	var offset_deg = deg_to_rad(270)
	var target_deg = Vector2(direction.x,-direction.z).angle() + offset_deg
	visualroot.rotation.y = clamp360(current_deg,target_deg)

func engage_target(target:NPC):
	target.actor_is_interacting = true
	target.current_target = self

signal freetarget

func lock_target(target:NPC):
	target.freetarget.connect(free_target)
	target.actor_is_interacting = true
	target.current_target = self

func free_target():
	#freetarget.emit()
	current_target.freetarget.disconnect(free_target)
	current_target=null
	actor_is_interacting=false

signal targetnametohud(target_name:String)
	
func interact_target_NPC():
	if !is_on_floor():return
	if !current_target:
		current_target = actorcontroller.ret_interact_target()
		if !current_target: return
		actor_is_interacting=true
		freetarget.connect(current_target.free_target)
		lock_target(current_target)
	if current_target:
		face_target(current_target)
	

# is this character supposed to be randomly made
func is_random():
	if random_appearance:
		visual_actor.generate()
	else:
		visual_actor.premade()

# clamp 
func clamp360(current_deg,target_deg)->float:
	var full_spin = deg_to_rad(360)
	var val = lerp_angle(current_deg,target_deg,0.3)
	if val<0:	val+=full_spin
	elif val>=full_spin:	val-=full_spin
	return val

# lerp between walk and sprint speed
func walk_sprint():
	if actor_is_sprinting:
		current_speed = lerp(current_speed,RUN_SPEED,0.5)
	else:
		current_speed = lerp(current_speed,SPEED,0.5)

# why can't they just implement a simple wait code
func wait(i:float=0.3)->void:
	if i<=0: i=0.3
	await get_tree().create_timer(i).timeout

func hold_jump_timer():
	await get_tree().create_timer(0.3).timeout
	hold_jump=false

func bodyswap(i:int): # 0 for male, #1 for female
	if i<0 || i>=bodybaseArray.size():return
	var oldbody:BodyBase = visual_actor
	var newbody:BodyBase = bodybaseArray[i].body.instantiate()
	visualroot.add_child(newbody)
	visual_actor = newbody
	oldbody.queue_free()
	pass

var current_interactable_npc:Array[NPC]	
var current_target:NPC
func npc_detection(npc:Array[NPC]) -> void:
	current_interactable_npc = npc

func _on_detect_npc_body_entered(body: Node3D) -> void:
	pass # Replace with function body.	
