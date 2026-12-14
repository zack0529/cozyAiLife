extends Node

# global timer that all schedulers will rely on

var timer:Timer = Timer.new()

# every 
var ingame_hour := 0
# every 10 real life second
var ingame_minute := 0
# 0 ~ 6, mon~sun
var ingame_day := 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	add_child(timer) 
	timer.start(2)
	pass # Replace with function body.

# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass
