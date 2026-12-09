class_name AnimController extends AnimationTree

@onready var anim_playback:AnimationNodeStateMachinePlayback = self.get("parameters/playback")
@onready var midair_playback:AnimationNodeStateMachinePlayback = self.get('parameters/MidAir/playback')
@onready var interact_playback:AnimationNodeStateMachinePlayback = self.get('parameters/Interact/playback')
# sprint walking blend position
var move_blend:= "parameters/Move/blend_position"

func travel_state(anim:String):
	anim_playback.travel(anim)
func travel_start(anim:String):
	anim_playback.start(anim)

func set_move_blend_pos(val:float):
	self.set(move_blend,val)
func get_move_blend_pos()->float:
	return self[move_blend]

func midair_travel(anim:String):
	midair_playback.travel(anim)

func midair_start(anim:String):
	midair_playback.start(anim)
	
func interact_travel(anim:String):
	interact_playback.travel(anim)

#debug
func midair_current_node():
	print( midair_playback.get_current_node() )
