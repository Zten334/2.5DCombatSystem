extends Label3D
class_name DialogueBase


#要显示的文字
var txt : String
#当前打印到的位置
var current_len : int = 1

#打字计时器
@onready var type_timer : Timer = $TypeTimer
#------------------------------------------------


#配置文本函数
func set_and_begin(text:String) -> void:
	#配置并刷新位置
	txt = text
	type_timer.paused = 0
	current_len = 1
#------------------------------------------------

#打字函数
func type() -> void:
	#从0开始显示
	text = txt.substr(0,current_len)
	#当前长度加一
	current_len += 1
	#如果加完之后达到长度上限，就停止计时
	if current_len > txt.length():
		type_timer.paused = 1
	
#------------------------------------------------

#基本函数
func _ready() -> void:
	current_len = 1
	type_timer.timeout.connect(type)
	type_timer.paused = 1
	
func _process(delta: float) -> void:
	pass
#------------------------------------------------
