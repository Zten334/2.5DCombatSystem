extends AnimationTree
class_name CombatComp

# 需要依赖的组件
@onready var chara_body : MotionBody = $"../MotionBody"
@onready var stats_comp : StatsComp = $StatsComp
@onready var attack_comp : AttackComp = $"../MotionBody/AttackComp"
@onready var hurt_comp : HurtComp = $"../MotionBody/HurtComp"
@onready var sprite : AnimatedSprite3D = $"../MotionBody/AnimatedSprite3D"
#------------------------------------------------

#向外部提供子组件接口
func get_stats_comp() -> StatsComp:
	return stats_comp
func get_attack_comp() -> AttackComp:
	return attack_comp
func get_hurt_comp() -> HurtComp:
	return hurt_comp
#------------------------------------------------

# 内置变量与函数
#战斗状态：待机、攻击、受击
var combat_state : StateLib.CombatState = 0  
#------------------------------------------------

# 动画库中状态变更
func to_idle() -> void:
	combat_state = StateLib.CombatState.IDLE
#------------------------------------------------

# 内部控制函数 

#钳制子组件的运动
func define_movement() -> void:
	if combat_state != StateLib.CombatState.IDLE:
		chara_body.can_acce = false
	else:
		chara_body.can_acce = true
#管理朝向
func define_anim() -> void:
	#根据运动速度调整flip
	if chara_body.is_right:
		sprite.flip_h = false
		attack_comp.scale.x = 1
	else:
		sprite.flip_h = true
		attack_comp.scale.x = -1
#------------------------------------------------

#处理战斗逻辑

#发起攻击
func excute_attack() -> void:
	if combat_state == StateLib.CombatState.IDLE:
		combat_state = StateLib.CombatState.ATTACK

#执行受击
func excute_hurt(back_vel : Vector3) -> void:
	#如果已经死亡，则不会再执行hurt
	if combat_state == StateLib.CombatState.DEATH:
		return
	
	#应用击退速度，但是等状态设置好后再运用
	var apply_vel = func():chara_body.velocity += back_vel
	apply_vel.call_deferred()
	
	if combat_state == StateLib.CombatState.IDLE:
		combat_state = StateLib.CombatState.HURT
		
	

#执行死亡逻辑
func excute_death() -> void:
	#直接死亡
	combat_state = StateLib.CombatState.DEATH
	#重新分配组
	chara_body.add_to_group("death")
#------------------------------------------------


#基本函数
func _ready() -> void:
	
	#连接攻击和受击信号
	attack_comp.attack_start.connect(excute_attack)
	hurt_comp.start_hurt.connect(excute_hurt)
	stats_comp.death.connect(excute_death)
	
	pass 

func _process(delta: float) -> void:
	define_anim()
	define_movement()
	pass
#------------------------------------------------
