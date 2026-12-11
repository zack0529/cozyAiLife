class_name DetectNPC extends Area3D

@onready var thisbody:NPC = get_parent()

func _physics_process(delta: float) -> void:
	pass
	return_bodies()

func _process(delta: float) -> void:
	pass

func return_bodies():
	var ret_NPC:Array[NPC] = []
	for i in get_overlapping_bodies():
		if i is NPC:
			ret_NPC.append(i)
	thisbody.npc_detection(ret_NPC)
	#return get_overlapping_bodies()
