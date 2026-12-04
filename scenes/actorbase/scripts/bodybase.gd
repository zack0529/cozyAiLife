class_name BodyBase extends Node3D

# A collection of properties to be accessed when needed
@onready var anim_controller:AnimController = %AnimController
@onready var hair_manager:HairManager = %HairManager
@export var hair_array:Array[HairMesh]

#randomly generate hair and color
func generate():
	hair_manager.generate()

func premade():
	hair_manager.premade(hair_array)

# debug	
func hairmanager_test_event(event: InputEvent) -> void:
	hair_manager.test_event(event)
