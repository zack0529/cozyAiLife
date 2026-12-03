class_name HairMesh extends MeshInstance3D

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass

func signal_connect(hairmanager:HairManager):
	hairmanager.hairswap.connect(on_hair_swap)
	hairmanager.colorswap.connect(on_color_swap)
	
func on_hair_swap():
	queue_free()
	
func on_color_swap(haircolor:Color):
	self.material_overlay.albedo_color = haircolor
