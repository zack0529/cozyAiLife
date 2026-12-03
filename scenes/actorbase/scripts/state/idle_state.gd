extends State
# Idle
@export var move_state:State
@export var midair_state:State

func enter_state(actor:NPC):
	anim_travel_to('Idle')

func exit_state():
	pass
	

func update(delta: float) -> void:
	#if Input.get_vector(
			#"move_left","move_right","move_down","move_up"
		#).normalized() != Vector2.ZERO:
		#switch_state.emit(move_state)
		#pass
	if this_actor.velocity.y>0 || !this_actor.is_on_floor(): 
		switch_state.emit(midair_state)
		return
	if this_actor.velocity != Vector3.ZERO :
		switch_state.emit(move_state)
		return
