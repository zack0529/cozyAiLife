extends State
# Idle
@export var move_state:State
@export var midair_state:State
@export var interact_state:State

func enter_state(actor:NPC):
	anim_travel_to('Idle')

func exit_state():
	pass
	

func update(delta: float) -> void:
	if this_actor.actor_is_interacting:
		switch_state.emit(interact_state)
		return
	if this_actor.velocity.y>0 || !this_actor.is_on_floor(): 
		switch_state.emit(midair_state)
		return
	if this_actor.velocity != Vector3.ZERO :
		switch_state.emit(move_state)
		return

func physics_update(delta: float) -> void:
	pass
