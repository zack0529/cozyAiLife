extends NPC

@onready var cameraroot:Node3D = %cameraroot
var player_in_control:bool = true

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

# override
func move(delta:float):
	if player_in_control:
		move_player(delta)
	else:
		move_NPC(delta)

func jump(delta:float):
	if player_in_control:
		jump_player(delta)
	else:
		jump_NPC(delta)

func interact():
	if player_in_control:
		interact_target_player()
	else:
		interact_target_NPC()

# player variants	
func jump_player(delta:float):
	# Handle jump.
	if hold_jump || hold_input:
		return
	if Input.is_action_just_pressed("move_jump") and is_on_floor():
		velocity.y = JUMP_VELOCITY
		actor_is_jumping=true
		hold_jump=true

func move_player(delta:float):
	# Add the gravity. We always want this.
	if not is_on_floor():
		velocity += get_gravity() * delta
	
	if hold_input:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)
		return
	
	# Get the input direction and handle the movement/deceleration.
	var input_dir := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	
	# move relative to camera's rotation, not itself
	var direction := (cameraroot.transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	if direction && !hold_input:
		
		actor_is_sprinting = Input.is_action_pressed("sprint")
		
		walk_sprint()
		
		velocity.x = direction.x * current_speed
		velocity.z = direction.z * current_speed
		
		# rotate in direction relative to camera
		# target rotation needs to be offset by input and extra
		# need to be done in rads
		var offset_deg = deg_to_rad(270)
		var target_deg = cameraroot.rotation.y - input_dir.angle() + offset_deg
		var current_deg = visualroot.rotation.y
		visualroot.rotation.y = clamp360(current_deg,target_deg)
	else:
		velocity.x = move_toward(velocity.x, 0, current_speed)
		velocity.z = move_toward(velocity.z, 0, current_speed)

func interact_target_player():
	if !is_on_floor():return
	if Input.is_action_just_pressed("interact") && !current_target:
		if current_interactable_npc.size() < 1:return
		# first in array for now. need to create an algorithm for it
		current_target = current_interactable_npc[0]
		# look at me
		current_target.actor_is_interacting = true
		current_target.current_target = self
		actor_is_interacting=true
		Input.mouse_mode = Input.MOUSE_MODE_VISIBLE
		targetnametohud.emit(current_target.name)
	if current_target:
		face_target(current_target)
	
# debug test

func _input(event:InputEvent):
	visual_actor.hairmanager_test_event(event)

func _on_detect_npc_body_entered(body: Node3D) -> void:
	pass
	#if get_parent() == body:return
	#print(body.name)
	
	
