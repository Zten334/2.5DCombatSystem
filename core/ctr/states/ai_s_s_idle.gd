extends AIStateBase


#需要用到的组件 
var motion_body : MotionBody
var version_comp : VersionComp
#------------------------------------------------

#闲逛计时器和静止计时器
@onready var wander_timer : Timer = $WanderTimer
@onready var stay_timer : Timer = $StayTimer
#------------------------------------------------

#状态切换函数
func to_chase() -> bool:
	#如果当前角色的视觉组件检测到了目标且目标未死，就进入追逐状态
	if (version_comp.target != null
	and !version_comp.target.is_in_group("death")
	) :
		return true
	return false
#------------------------------------------------

#状态通用函数
func _start() -> void:
	#将转移函数加入到transitions字典里
	transitions[AIState.CHASE] = to_chase
	#获取需要的组件
	motion_body = owning_chara.get_motion_body()
	version_comp = owning_chara.get_version_comp()

func _enter() -> void:
	
	
	#进入静止状态时，将速度归零
	motion_body.velocity.x = 0
	motion_body.velocity.z = 0
	
	#打开视觉组件
	version_comp.monitoring = true
	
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
	state = AIState.IDLE
#------------------------------------------------
