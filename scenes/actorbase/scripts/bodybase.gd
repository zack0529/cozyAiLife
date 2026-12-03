extends Node3D

# A collection of properties to be accessed when needed
@onready var anim_controller:AnimController = %AnimController
@onready var hair_manager:HairManager = %HairManager
@export var hair:Array[MeshInstance3D]
@export var hair_color:Color
#create actor based on values sent from parent()
func generate():
	hair_manager.generate()

func setup_hair():
	hair_manager.setup_hair(hair,hair_color)
	
