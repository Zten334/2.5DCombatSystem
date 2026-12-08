extends Node
class_name AIStateBase

#用于子类声明自己的状态
const AIState = AISM.AIState
var state : AIState
#------------------------------------------------

#要操控的角色，已经所需要的数据黑板
var owning_chara : BattleChara
var black_board : AIBlackBoardBase
#------------------------------------------------

#转换条件，其中有一组判断函数，用于状态间的切换
#后续还可以专门写一个类来作为数据结构
var transitions : Dictionary[AIState,Callable]
#------------------------------------------------


#状态通用函数

func _start() -> void:
	#在状态最开始初始化的时候调用一次
	pass

func _enter() -> void:
	#进入静止状态时，将速度归零
	pass
	
func _update(delta) -> void:
	pass

func _physics_update(delta) -> void:
	pass

func _exit() -> void:
	pass

#------------------------------------------------
