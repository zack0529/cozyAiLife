extends State
# Move
@export var idle_state:State
@export var midair_state:State

func enter_state(actor:NPC):
	anim_travel_to('Move')


func update(delta: float) -> void:
	if this_actor.velocity.y>0 || !this_actor.is_on_floor():
		switch_state.emit(midair_state)
		return
	if this_actor.velocity == Vector3.ZERO :
		switch_state.emit(idle_state)

func physics_update(delta: float) -> void:
	move_blend()

func move_blend():
	var current_point = this_anim_controller().get_move_blend_pos()
	this_anim_controller().set_move_blend_pos( lerp(current_point,float(this_actor.actor_is_sprinting),0.1) )
