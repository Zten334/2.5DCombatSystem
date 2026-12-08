extends AIStateBase


#计时器
@onready var reset_timer : Timer = $ResetTimer
#------------------------------------------------

#状态切换函数
func to_idle() -> bool:
	#如果计时器到时限了，就进入空闲状态
	if reset_timer.time_left <= 0:
		return true
	return false
#------------------------------------------------

#状态通用函数
func _start() -> void:
	#将计时器的一次性开关打开
	reset_timer.one_shot = true
	#将转移函数加入到transitions字典里
	transitions[AIState.IDLE] = to_idle
	


func _enter() -> void:
	#开始一次休眠计时
	reset_timer.start(black_board.restore_time)
	print(owner,' is resetting...')
	
func _update(delta) -> void:
	pass

func _physics_update(delta) -> void:
	pass

func _exit() -> void:
	pass
	print(owner,' get its enegy again!')
#------------------------------------------------


#基础函数
func _ready() -> void:
	#确定自己的状态类型
	state = AIState.RESET
#------------------------------------------------
