class_name DetectNPC extends Area3D

func _physics_process(delta: float) -> void:
	pass

func _process(delta: float) -> void:
	pass

func _on_body_entered(body: Node3D) -> void:
	if get_parent() == body:return
	print(body.name)
