extends State
# Talk
@export var idle_state:State

func enter_state(actor:CharacterBody3D):
	this_actor = actor
	anim_travel_to('Idle')

func update(delta: float) -> void:
	#if Input.get_vector(
			#"move_left","move_right","move_down","move_up"
		#).normalized() != Vector2.ZERO:
		#switch_state.emit(move_state)
		#pass
	switch_state.emit(idle_state)
