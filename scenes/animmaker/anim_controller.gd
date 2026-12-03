class_name AnimController extends AnimationTree

@onready var anim_playback:AnimationNodeStateMachinePlayback = get("parameters/playback")
@onready var anim_move_blend_position = get("parameters/Move/blend_position")
@onready var anim_midair_playback:AnimationNodeStateMachinePlayback = get("parameters/MidAir/playback")
