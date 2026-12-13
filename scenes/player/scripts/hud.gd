extends Control

@onready var actor:NPC = get_parent()
@onready var visualroot:Node3D = %visualroot #actor.get_node('visualroot')
@onready var cameraroot:Node3D = %cameraroot #actor.get_node('cameraroot')
@onready var statemachine:StateMachine = %StateMachine
@onready var actorcontroller:ActorController = %ActorController
@onready var XYZ = %XYZ
@onready var Rot = %Rot
@onready var activestate = %ActiveState
@onready var npcarray = %NPCArray
@onready var chatbotentry = %ChatBotEntry
@onready var enteredtext = %EnteredText
@onready var npcdialog = %NPCDialog

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	if !actor:queue_free()
	if !(visualroot || cameraroot):queue_free()
	if !statemachine:queue_free()
	if !actorcontroller:queue_free()
	chatbotentry.text_submitted.connect(entered_text)
	actor.targetnametohud.connect(npc_name_set)
	#chatbotentry.text_submitted.connect(actorcontroller.act)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	disp_global_location()
	disp_model_rotation()
	disp_active_state()
	disp_interactable_NPCArray()

func disp_global_location():
	XYZ.text = str(
		'X: ', snap_to(actor.global_position.x),'\n',
		'Y: ', snap_to(actor.global_position.y),'\n',
		'Z: ', snap_to(actor.global_position.z),'\n'
	)
	
func disp_model_rotation():
	Rot.text = str(
		'visualRot: ', snap_to(visualroot.rotation_degrees.y), '\n',
		'cameraRot: ', snap_to(cameraroot.rotation_degrees.y)
	)
	
func disp_active_state():
	activestate.text = str(
		statemachine.active_state.name
	)

func disp_interactable_NPCArray():
	var names = []
	var t = actor.current_interactable_npc
	for i in t:
		names.append(i.name)
	npcarray.text = str(
		names
	)

func entered_text(new_text:String):
	enteredtext.text = new_text
	chatbotentry.text= ""
	actorcontroller.act(new_text)
	var response = await actor.current_target.actorcontroller.process_playertext(new_text)
	npcdialog.text = response

func npc_name_set(target_name:String):
	npcdialog.get_parent().text = target_name

func snap_to(val):
	return snapped(val,0.001)
