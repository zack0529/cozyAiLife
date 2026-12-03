extends Node

# global timer that all schedulers will rely on

var timer = Timer.new()

var ingame_hour
var ingame_minute
var ingame_day

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_child(timer) 
	timer.start(2)
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
