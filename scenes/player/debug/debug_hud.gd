extends CanvasLayer

@export var actor:CharacterBody3D
@onready var visualroot:Node3D = actor.get('visualroot')
@onready var cameraroot:Node3D = actor.get('cameraroot')
@onready var XYZ = %XYZ
@onready var Rot = %Rot
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	#print(visual_actor)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	disp_global_location()
	disp_model_rotation()

func disp_global_location():
	XYZ.text = str(
		'X: ', snap_to_4(actor.global_position.x),'\n',
		'Y: ', snap_to_4(actor.global_position.y),'\n',
		'Z: ', snap_to_4(actor.global_position.z),'\n'
	)
func disp_model_rotation():
	Rot.text = str(
		'visualRot: ', snap_to_4(visualroot.rotation_degrees.y), '\n',
		'cameraRot: ', snap_to_4(cameraroot.rotation_degrees.y)
	)

func snap_to_4(val):
	return snapped(val,0.0001)
