extends Node
class_name CombatSystem

#一些提前预定的参数
#基础的后退速度
@export var back_vel_base : float

#角色数组
@export var combat_charas: Array[BattleChara]

#------------------------------------------------

#执行一次攻击时的击退效果
func _excute_hit_loco(attacker : MotionBody,hitter: MotionBody,strength:float) -> Vector3:
	var back_forward : Vector3 = \
		attacker.global_position.direction_to\
		(hitter.global_position)
	#计算强度
	back_forward *= strength
	#输入乘上基础速度后的最终速度
	return(back_forward * back_vel_base)
	
#------------------------------------------------

#执行一次攻击的伤害判定
func _excute_damage(attacker : AttackComp,hitter : HurtComp,is_const:bool,value:float) -> void:
	
	#获取数值组件
	var attacker_stats : StatsComp = StatsLib.get_stats_comp(attacker)
	var hitter_stats : StatsComp = StatsLib.get_stats_comp(hitter)
	
	#获取攻击者的攻击数值和被攻击者的防御数值
	var damage = attacker_stats.attack
	var defense = hitter_stats.defense
	
	#计算伤害
	damage = StatsLib.caculate_damage(damage,defense)
	#打印伤害
	print("damage is ",damage)
	#应用伤害
	hitter_stats.hp -= damage
#------------------------------------------------

#执行一次效果应用
func _excute_effect(attacker : AttackComp,hitter : HurtComp,effect : EffectData,duration : float) -> void:
	
	#获取数值组件
	var attacker_stats : StatsComp = StatsLib.get_stats_comp(attacker)
	var hitter_stats : StatsComp = StatsLib.get_stats_comp(hitter)
	
	hitter_stats.add_effect(effect,duration)
	
	
	
#------------------------------------------------

#执行一次攻击检测
func _excute_hit(attacker:AttackComp,hitter:HurtComp,strength:float) -> void:
	#获取组件对应的角色
	var attacker_chara : BattleChara = attacker.owner
	var hitter_chara : BattleChara = hitter.owner
	
	if !attacker_chara or !hitter_chara:
		return
		
	#执行运动逻辑
	hitter.hurt(
		_excute_hit_loco(
		attacker_chara.get_motion_body(),
		hitter_chara.get_motion_body(),
		strength)
	)
	
#------------------------------------------------

#基本函数
func _ready() -> void:
	#连接信号
	var attack_comp : AttackComp
	
	#获取角色数组中角色的攻击组件
	for chara in combat_charas:
		attack_comp = chara.get_combat_comp().get_attack_comp()
		#连接攻击检测信号
		attack_comp.hit_check.connect(_excute_hit)
		#连接效果应用信号
		attack_comp.effect_apply.connect(_excute_effect)
		#连接伤害运用信号
		attack_comp.damage_apply.connect(_excute_damage)
		


func _process(delta: float) -> void:
	pass
#------------------------------------------------
