extends Node
class_name AISM

#状态枚举
enum AIState{
	IDLE = 0,
	CHASE = 1,
	ATTACK = 2,
	RESET = 3
}
#------------------------------------------------

#记录当前状态，以及所有已经注册了的状态
var current_state : AIState = AIState.IDLE
var states : Dictionary[AIState,AIStateBase] = {}
#------------------------------------------------

#要操控的角色，已经所需要的数据黑板
@export var owning_chara : BattleChara
@export var black_board : AIBlackBoardBase
#------------------------------------------------


#状态切换函数
func transit(next_state : AIState) -> void:
	if next_state == current_state:
		return
	#执行当前状态的退出函数，切换状态并执行新状态的进入函数
	states[current_state]._exit()
	current_state = next_state
	states[current_state]._enter()
#------------------------------------------------

#基础函数
func _ready() -> void:
	#根据子节点上的脚本自动进行初始化
	var children = get_children()
	for child in children:
		if child is AIStateBase:
			#收集所有状态
			states[child.state] = child
			
			
	#开始时执行一次
	#等待其他节点初始化完成
	await get_tree().process_frame
	
	#将所控制角色的AI控制标志设为true
	owning_chara.is_ai_controlling = true
	
	#让状态进行初始化
	for child in states.values():
		#对传给它们要控制的角色信息
		child.owning_chara = owning_chara
		#以及数据黑板
		child.black_board = black_board
		#执行相关函数
		child._start()
	states[current_state]._enter()


func _process(delta: float) -> void:
	#根据当前的状态的节点进行更新
	states[current_state]._update(delta)
	#根据当前状态的状态转换函数进行更新
	var next_states = states[current_state].transitions.keys()
	for next_state in next_states:
		#调用状态函数，返回值是bool变量
		if states[current_state].transitions[next_state].call():
			#如果满足条件，即进行跳转
			transit(next_state)
			#并重新开始下一帧
			return
	

func _physics_process(delta: float) -> void:
	states[current_state]._physics_update(delta)
#------------------------------------------------
