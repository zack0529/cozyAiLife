extends State
# MidAir
@export var move_state:State
@export var idle_state:State

func enter_state(actor:NPC):
	#print(this_actor.name,' midair')
	#midair_start("Start")
	anim_travel_to('MidAir2')
	if this_actor.actor_is_jumping:
		#print(this_actor.name,' jump')
		midair_travel("Jump_Start")
	else:
		#print(this_actor.name,' fall')
		midair_travel("Jump")
	this_actor.actor_is_jumping=false
	this_actor.hold_jump=true

func exit_state():
	midair_travel("End")
	this_actor.hold_jump_timer()

func update(delta: float) -> void:
	# midair_current_node()
	if this_actor.is_on_floor():
		if this_actor.velocity == Vector3.ZERO :
			switch_state.emit(idle_state)
		else:
			switch_state.emit(move_state)

func midair_travel(anim:String):
	this_anim_controller.midair_travel(anim)
func midair_start(anim:String):
	this_anim_controller.midair_start(anim)	
#debug func	
func midair_current_node():
	this_anim_controller.midair_current_node()
