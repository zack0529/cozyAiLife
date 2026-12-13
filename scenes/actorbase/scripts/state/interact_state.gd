extends State

@export var idle_state:State

#var current_target:NPC
func enter_state(actor:NPC):
	anim_travel_to('Interact')
	interact_travel("Idle")
	#current_target= this_actor.current_target

func exit_state():
	this_actor.free_target()

# per frame
func update(delta: float) -> void:
	pass # Replace with function body.

# per physic update
func physics_update(delta: float) -> void:
	pass

func interact_travel(anim:String):
	this_anim_controller.interact_travel(anim)

# animations need to ping pong between actors to simulate dialog
func act(readtext:String=""):
	interact_travel("Talk")
	#wait for reaction
	#await test_wait(3.0)
	# make target react
	
func react(reactlevel:int=0):
	match reactlevel:
		2:interact_travel("Laugh")
		1:interact_travel("Yes")
		0:interact_travel("Talk")
		-1:interact_travel("FoldArms")
		-2:interact_travel("No")
		_:interact_travel("Talk")

func to_idle_state():
	switch_state.emit(idle_state)

var testwait	
func test_wait(time:float=2.0):
	testwait=false
	if time<=0: time = 0.1
	await get_tree().create_timer(time).timeout
	testwait=true
