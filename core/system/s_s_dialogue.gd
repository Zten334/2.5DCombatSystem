extends Node
class_name DialogueSystem

#对话库
@export_multiline var dialogues : Array[String]

#当前位置
var current_pos : int = 0
#------------------------------------------------


#对话子窗口
@onready var dialogue_label : DialogueBase = $".."

#------------------------------------------------

#基本函数
func _ready() -> void:
	pass

func _process(delta: float) -> void:
	#读取UI输入然后设置一次dialogue
	if Input.is_action_just_pressed("ui_click"):
		if current_pos >= len(dialogues):
			print("dialog end!")
		else:
			dialogue_label.set_and_begin(dialogues[current_pos])
		current_pos += 1
			
#------------------------------------------------
