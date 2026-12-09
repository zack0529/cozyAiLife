class_name HairParent extends Node3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func ret_children():
	var t = %GeneralSkeleton
	var hairmesh_arr = []
	for i in t.get_children():
		if i is HairMesh:
			hairmesh_arr.append(i)
	return hairmesh_arr
