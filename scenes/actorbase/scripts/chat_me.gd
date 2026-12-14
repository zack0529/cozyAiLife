class_name ChatMe extends Node

# these values range between 4~0 as int values
@export var extrovert_introvert:int
@export var fun_serious:int
const social:Array[String] = ["very introverted", "introverted", "socially neutral", "extroverted", "very extroverted"]
const personality:Array[String] = ["very serious", "serious", "neutral", "fun", "very fun"]
# history and favor
var historypoints:int = 0
var favorpoints:int = 0

# this downloads Qwen from huggingface
# const download := "hf://NobodyWho/Qwen_Qwen3-0.6B-GGUF/Qwen_Qwen3-0.6B-Q4_K_M.gguf"
const download := "hf://NobodyWho/Google_Gemma3-4B-GGUF/gemma-3-4b-it-Q4_K_M.gguf"

# downloaded model will be in %localappdata% NobodyWho folder
# move it to folder
const modelDir := "res://addons/nobodywho/models/gemma-3-4b-it-Q4_K_M.gguf"

# NobodyWho
var chat:NobodyWhoChat
func _ready():
	extrovert_introvert = clampi(extrovert_introvert,0,4)
	fun_serious = clampi(fun_serious,0,4)
	pass
	
# when working on project on new system so I have to download the model again
func install():
	chat = await NobodyWhoChat.create(download, {})
	
# creating chat model per actor on load is too taxing
# need to generate on interaction	
func generate():
	var sysprompt = sys_prompt()
	chat = await NobodyWhoChat.create(modelDir, {
		"system_prompt": sysprompt,
		"template_variables":{"verbose_mode":false}
	})

func react_text(readtext:String) -> String:
	if !chat:
		await generate()
	if !chat:return "problem with chat model"
	var finaltext = await chat.ask(readtext).completed()
	# some models require splicing text to skip unimportant dialogue
	#finaltext = finaltext.split("</think>",false,1)
	return finaltext
	
func pos_or_neg() -> int:
	historypoints+=1
	historypoints = clampi(historypoints,0,100)
	if !chat: print("no chat model");return 0
	var ret = await chat.ask("give me an integer between -2 to 2 based on how negative or positive the last interaction was").completed()
	var retval = ret.to_int()
	if retval>=0:
		favorpoints+=1
	else:
		favorpoints-=1
	favorpoints = clampi(favorpoints,-50,50)
	return retval
	
func sys_prompt() -> String:
	
	var sysprompt = "Limit response to 100 characters.
					You are %s when it comes to introversion/extroversion. 
					You are %s when it comes to seriousness/fun.
					Talk like a person."
	sysprompt = sysprompt % [social[extrovert_introvert],personality[fun_serious]]
	return sysprompt

func history_favor() -> String:
	
	return ""
