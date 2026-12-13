class_name State extends Node

signal switch_state(state:State)

var this_actor:NPC
var this_anim_controller:AnimController

func enter_state(actor:NPC):
	pass

func exit_state():
	pass

# per frame
func update(delta: float) -> void:
	pass # Replace with function body.

# per physic update
func physics_update(delta: float) -> void:
	pass

# override just in case
func act(readtext:String=""):pass
func react(reactlevel:int=0):pass

# shouldn't be overridden in most cases
func prep_state(actor:NPC):
	this_actor = actor
	this_anim_controller = this_actor.visual_actor.anim_controller

func anim_travel_to(anim:String):
	this_anim_controller.travel_state(anim)
		
