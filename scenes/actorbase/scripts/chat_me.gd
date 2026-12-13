class_name ChatMe extends Node

# these values range between 4~0 as int values
@export var extrovert_introvert:int
@export var fun_serious:int

# this downloads Qwen
const download := "hf://NobodyWho/Qwen_Qwen3-0.6B-GGUF/Qwen_Qwen3-0.6B-Q4_K_M.gguf"
# downloaded model will be in %localappdata% NobodyWho folder
# move it to here
const modelDir := "res://addons/nobodywho/models/Qwen_Qwen3-0.6B-Q4_K_M.gguf"

# NobodyWho
var chat:NobodyWhoChat
func _ready():
	pass
	
# when working on project on new system so I have to download the model again
func install():
	chat = await NobodyWhoChat.create(download, {})
	
# creating chat model per actor on load is too taxing
# need to generate on interaction	
func generate():
	chat = await NobodyWhoChat.create(modelDir, {
		"system_prompt": "Limit response to 200 characters.",
		"template_variables":{"verbose_mode":false}
	})

func react_text(readtext:String) -> String:
	if !chat:
		await generate()
	if !chat:return "problem with chat model"
	var finaltext = await chat.ask(readtext).completed()
	finaltext = finaltext.split("</think>",false,1)
	return finaltext[1]
	
	
