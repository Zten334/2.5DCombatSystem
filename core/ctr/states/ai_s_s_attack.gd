extends AIStateBase


#需要用到的组件 
var combat_comp : CombatComp
var attack_comp : AttackComp
#------------------------------------------------

#状态切换函数
func to_reset() -> bool:
	#如果当前角色的战斗状态不再是攻击，则离开状态
	if combat_comp.combat_state != StateLib.CombatState.ATTACK:
		return true
	return false
#------------------------------------------------

#状态通用函数
func _start() -> void:
	#将转移函数加入到transitions字典里
	transitions[AIState.RESET] = to_reset
	#获取需要的组件
	combat_comp = owning_chara.get_combat_comp()
	attack_comp = combat_comp.get_attack_comp()

func _enter() -> void:
	
	
	print(owner.name," Is Attack!")
	#进行一次攻击
	attack_comp.attack()
	
	
func _update(delta) -> void:
	pass

func _physics_update(delta) -> void:
	pass

func _exit() -> void:
	pass
#------------------------------------------------


#基础函数
func _ready() -> void:
	#确定自己的状态类型
	state = AIState.ATTACK
#------------------------------------------------
