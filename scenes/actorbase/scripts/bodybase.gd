class_name BodyBase extends Node3D

# A collection of properties to be accessed when needed
@onready var anim_controller:AnimController = %AnimController
@onready var hair_manager:HairManager = %HairManager
@onready var gen_skeleton:Skeleton3D = %GeneralSkeleton
@onready var hair_array:Array[HairMesh] = get_hair_array()

#randomly generate hair and color
func generate():
	hair_manager.generate()

func premade():
	hair_manager.premade(hair_array)

# debug	
func hairmanager_test_event(event: InputEvent) -> void:
	hair_manager.test_event(event)

func get_hair_array() -> Array[HairMesh]:
	var retArr:Array[HairMesh]
	for i in gen_skeleton.get_children():
		if i is HairMesh:
			retArr.append(i)
	return retArr
