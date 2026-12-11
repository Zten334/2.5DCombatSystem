extends AIStateBase


#需要用到的组件 
var motion_body : MotionBody
var version_comp : VersionComp
#------------------------------------------------
#当前状态要追逐的目标
var target : Node3D
#------------------------------------------------

#状态切换函数
func to_idle() -> bool:
	#如果当前角色的视觉组件丢失了目标，就进入空闲状态
	if version_comp.target == null:
		return true
	##如果当前角色已死，清除目标并进入空闲
	#if target.is_in_group("death"):
		#version_comp.target = null
		#return true
	return false
	
func to_attack() -> bool:
	#当目标距离自身足够近的时候，进入攻击状态
	var dis = motion_body.global_position - target.global_position
	
	if dis.length() <= 1:
		return (motion_body.is_right == (dis.x <= 0))
	return false
#------------------------------------------------

#状态通用函数
func _start() -> void:
	#将转移函数加入到transitions字典里
	transitions[AIState.IDLE] = to_idle
	transitions[AIState.ATTACK] = to_attack
	#获取需要的组件
	motion_body = owning_chara.get_motion_body()
	version_comp = owning_chara.get_version_comp()

func _enter() -> void:
	target = version_comp.target
	
func _update(delta) -> void:
	pass
	
func _physics_update(delta) -> void:
	#target必须存在
	if !target:
		return
	#获取朝向目标的方向
	var forward = motion_body.global_position.direction_to(target.global_position)
	forward.y = 0
	#加速
	motion_body.accelerate(forward,delta)

func _exit() -> void:
	#将target重置
	target = null
#------------------------------------------------


#基础函数
func _ready() -> void:
	#确定自己的状态类型
	state = AIState.CHASE
#------------------------------------------------
