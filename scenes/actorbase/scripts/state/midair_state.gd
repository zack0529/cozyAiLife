extends State
# MidAir
@export var move_state:State
@export var idle_state:State

func enter_state(actor:NPC):
	print('midair')
	anim_travel_to('MidAir')
	#this_anim_controller.anim_midair_playback.travel("Jump_Start")

func exit_state():
	pass
	#this_anim_controller.anim_midair_playback.travel("Jump_Land")

func update(delta: float) -> void:
	#if Input.get_vector(
			#"move_left","move_right","move_down","move_up"
		#).normalized() != Vector2.ZERO:
		#switch_state.emit(move_state)
		#pass
	if this_actor.is_on_floor():
		switch_state.emit(idle_state)
