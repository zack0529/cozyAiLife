extends State

@export var idle_state:State

func enter_state(actor:NPC):
	anim_travel_to('Interact')
	interact_travel("Talk")
	await test_wait()

func exit_state():
	this_actor.free_target()
	this_actor.actor_is_interacting=false

# per frame
func update(delta: float) -> void:
	pass # Replace with function body.

# per physic update
func physics_update(delta: float) -> void:
	if testwait:
		switch_state.emit(idle_state)
	pass

func interact_travel(anim:String):
	this_anim_controller.interact_travel(anim)

var testwait	
func test_wait():
	testwait=false
	await get_tree().create_timer(2.0).timeout
	testwait=true
