extends Node3D

#exported var
@export var mouse_sensitivity:float
@export var controller_sensitivity:float
@export var maximum_vertical_rotation:float
@export var minimum_vertical_rotation:float
@export var invert_x:bool
@export var invert_y:bool

#internal var
var m_sens:float
var c_sens:float
var min_limit_x:float
var max_limit_x:float
var inv_x:bool
var inv_y:bool

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	m_sens = mouse_sensitivity
	c_sens = controller_sensitivity
	min_limit_x = minimum_vertical_rotation
	max_limit_x = maximum_vertical_rotation
	inv_x = invert_x
	inv_y = invert_y
	Input.mouse_mode = Input.MOUSE_MODE_CAPTURED


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	controller_control()
	
	
func _physics_process(delta: float) -> void:
	pass

func _input(event: InputEvent) -> void:
	mouse_control(event)

func mouse_control(event:InputEvent):
	var free_mouse = Input.mouse_mode != Input.MOUSE_MODE_CAPTURED
	var lmb_free = Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT)
	if free_mouse && !lmb_free: return
	if event is InputEventMouseMotion:
		var viewport_transform: Transform2D = get_tree().root.get_final_transform()
		var mouse_motion = event.xformed_by(viewport_transform).relative
		rotate_from_vector(mouse_motion * m_sens)

func controller_control():
	var input_dir := Input.get_vector("camera_left", "camera_right", "camera_up", "camera_down")
	input_dir = input_dir.normalized()
	rotate_from_vector(input_dir*c_sens)	

func rotate_from_vector(vector : Vector2) -> void:
	#rotate cam by the vector's amount, and clamp the rotation between max up and max down values
	#(to avoid doing 360 degree turn with the cam for example)
	if vector.length() == 0: return
	rotation_degrees.y -= vector.x * (-1 ** int(inv_x)) 
	rotation_degrees.y = clamp_cam_y(rotation_degrees.y)
	rotation_degrees.x -= vector.y * (-1 ** int(inv_y)) 
	rotation_degrees.x = clamp(rotation_degrees.x, min_limit_x, max_limit_x)

func clamp_cam_y(val)->float:
	var full_spin=360
	if val<0:	val+=full_spin
	elif val>=full_spin:	val-=full_spin
	return val
