class_name HairManager extends Node

@onready var gen_skeleton:Skeleton3D = %GeneralSkeleton
@onready var eyebrows:MeshInstance3D = %Eyebrows
@onready var hair_tint:StandardMaterial3D = StandardMaterial3D.new()
@onready var eyebrow_tint:StandardMaterial3D = StandardMaterial3D.new()
@export var hairstyles:Array[Hairstyle] = []

var hairstyle_name:String = ''
var hair_color:Color = Color()
#var isPlayer:bool = false

# this destroys current hair mesh
signal hairswap
# swaps current hair mesh material color
signal colorswap(new_color:Color)

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	hair_tint.transparency = StandardMaterial3D.TRANSPARENCY_ALPHA
	eyebrow_tint.transparency = StandardMaterial3D.TRANSPARENCY_ALPHA

# for randomly generated hairstyle and color
func generate():
	var value = [0,0,0]
	for i in range(3):
		value[i] = randi()%257
		value[i] /= 256.0
	hair_color = Color(value[0],value[1],value[2],0.5)	
	hair_tint.albedo_color = hair_color
	eyebrow_tint.albedo_color = hair_color
	display_hair_random()
	eyebrows.material_overlay = eyebrow_tint

func setup_hair(hair:Array[HairMesh],color:Color):
	if hair.size()<1:return
	hair_color = color
	hair_tint.albedo_color = hair_color
	for i:HairMesh in hair:
		if i.get_parent() != gen_skeleton:
			i.reparent(gen_skeleton)
		i.signal_connect(self)
		i.material_overlay=hair_tint
	eyebrows.material_overlay = eyebrow_tint
		
func hair_swap_by_name(new_hair:String ='')->void:
	if new_hair == hairstyle_name:return
	hairswap.emit()
	display_hair_by_name(new_hair)

func display_hair_random() -> bool :
	var i = randi() % hairstyles.size()
	var hair:Hairstyle = hairstyles[i]
	if !hair:
		return false
	hairstyle_name = hair.name
	var thishair = hair.model.instantiate()
	var hairstyle = thishair.ret_children()
	gen_skeleton.add_child(thishair)
	#print(hairstyle)
	for j:HairMesh in hairstyle:
		#print(i.get_parent())
		j.reparent(gen_skeleton)
		j.signal_connect(self)
		j.material_overlay = hair_tint
	thishair.queue_free()
	return true

func display_hair_by_index(i:int) -> bool :
	if i<0 || i> hairstyles.size(): return false
	var hair:Hairstyle = hairstyles[i]
	if !hair:
		return false
	hairstyle_name = hair.name
	var thishair = hair.model.instantiate()
	var hairstyle = thishair.ret_children()
	gen_skeleton.add_child(thishair)
	#print(hairstyle)
	for j:HairMesh in hairstyle:
		#print(i.get_parent())
		j.reparent(gen_skeleton)
		j.signal_connect(self)
		j.material_overlay = hair_tint
	thishair.queue_free()
	return true

func display_hair_by_name(dispname:String = '') -> bool :
	var thishair:HairParent = null
	for i:Hairstyle in hairstyles:
		if i.name == dispname :
			thishair = i.model.instantiate()
			hairstyle_name = i.name
			break
	if !thishair:
		if !dispname: dispname='none'
		print('no hair called ',dispname)
		return false
	# everything in the new hair node
	var hairstyle = thishair.ret_children()
	gen_skeleton.add_child(thishair)
	# we only want the mesh
	for i:HairMesh in hairstyle:
		#print(i.get_parent())
		i.reparent(gen_skeleton)
		i.signal_connect(self)
		i.material_overlay = hair_tint
	thishair.queue_free()
	return true

func color_swap(new_color:Color=Color()):
	if hair_color==new_color:return
	eyebrow_tint.albedo_color = new_color
	colorswap.emit(new_color)

func generate_hair_tint(new_color:Color):
	hair_tint = StandardMaterial3D.new()
	hair_tint.transparency = StandardMaterial3D.TRANSPARENCY_ALPHA
	hair_tint.albedo_color = new_color

func premade(hair_array:Array[HairMesh]):
	for i:HairMesh in hair_array:
		i.signal_connect(self)
		if !i.material_overlay:
			i.material_overlay = hair_tint
		else:
			hair_tint = i.material_overlay
	if !eyebrows.material_overlay:
		eyebrows.material_overlay = eyebrow_tint
	else:
		eyebrow_tint = eyebrows.material_overlay
	
# debug
func test_event(event: InputEvent) -> void:
	if event.is_action_pressed("hair_swap"):
		color_swap(Color(1.0,1.0,1.0,1.0))
		hair_swap_by_name('hair_buns')
	pass
