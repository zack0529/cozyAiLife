class_name ActorController extends Node

# This will handle NPC schedules and other behavior
# It must revolve around on one global clock(timer)

# nodes
@onready var statemachine:StateMachine = %StateMachine
@onready var navagent:NavigationAgent3D = %NavigationAgent3D
@onready var thisNPC:NPC = get_parent()
@onready var nav_point:Array[Area3D]=thisNPC.destination_points
#Autoloaded GlobalTimer
@onready var global_timer:Timer = GlobalTimer.timer

var navigation_point:Node
# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	global_timer.timeout.connect(global_timeout)
	navagent.target_reached.connect(clearnav)
	pass
	
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	pass

func clearnav():
	navagent.target_position = thisNPC.global_position
	
func navto():
	navagent.target_position = navigation_point.position

func global_timeout():
	if nav_point.size() < 1 : return
	navigation_point = nav_point[0]
	navto()
	pass



func act():
	statemachine.active_state.act()

func react(level:int=0):
	statemachine.active_state.react(level)
