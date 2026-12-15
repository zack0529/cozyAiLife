class_name StateMachine extends Node

@export var initial_state:State
@onready var actor:NPC = get_parent()	# NPC/Player

var active_state:State:
	set(new_value):
		active_state = new_value
		#print('change to ',active_state.name)
	get():
		return active_state

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	for child_state:State in get_children():
		child_state.switch_state.connect(change_state)
		child_state.prep_state(actor)
	change_state(initial_state)

func ready():
	for child_state:State in get_children():
		child_state.prep_state(actor)
	change_state(initial_state)

func change_state(next_state:State):
	if next_state == active_state:return		
	if !next_state:return
	if active_state: active_state.exit_state()
	active_state = next_state
	active_state.enter_state(actor)

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if active_state: active_state.update(delta)
	
func _physics_process(delta: float) -> void:
	if active_state: active_state.physics_update(delta)
