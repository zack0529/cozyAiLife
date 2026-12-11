class_name ChatMe extends Node

# these values range between 4~0 as int values
@export var extrovert_introvert:int
@export var fun_serious:int

# this downloads Qwen
const download := "hf://NobodyWho/Qwen_Qwen3-0.6B-GGUF/Qwen_Qwen3-0.6B-Q4_K_M.gguf"
# downloaded model will be in %localappdata% NobodyWho folder
# move it to here
const modelDir := "res://addons/nobodywho/models/Qwen_Qwen3-0.6B-Q4_K_M.gguf"

var chat
func _ready():
	pass
	
	
	
# creating chat model per actor on load is too taxing
# need to generate on interaction
func generate():
	chat = await NobodyWhoChat.create(modelDir, {})
