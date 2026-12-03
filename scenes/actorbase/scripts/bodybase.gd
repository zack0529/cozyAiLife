extends Node3D

# A collection of properties to be accessed when needed
@onready var anim_controller:AnimController = %AnimController
@onready var hair_manager:HairManager = %HairManager

#create actor based on values sent from parent()
func generate():
	hair_manager.generate()
	
#func set_is_player(isPlayer:bool):
	#hair_manager.isPlayer=isPlayer
