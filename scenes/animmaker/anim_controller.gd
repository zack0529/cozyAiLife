class_name AnimController extends AnimationTree

@onready var anim_playback:AnimationNodeStateMachinePlayback = self.get("parameters/playback")
@onready var midair_playback:AnimationNodeStateMachinePlayback = self.get('parameters/MidAir2/playback')
var test:AnimationNodeBlendSpace1D

func travel_state(anim:String):
	anim_playback.travel(anim)

func set_move_blend_pos(val:float):
	self.set("parameters/Move/blend_position",val)
func get_move_blend_pos()->float:
	return self["parameters/Move/blend_position"]

func set_midair_blend_pos(val:float):
	self.set("parameters/MidAir3/Jump/blend_position",val)

func get_midair_blend_pos()->float:
	return self["parameters/MidAir3/Jump/blend_position"]	

func midair_travel(anim:String):
	midair_playback.travel(anim)

func midair_start(anim:String):
	midair_playback.start(anim)
	
func midair_current_node():
	print( midair_playback.get_current_node() )
