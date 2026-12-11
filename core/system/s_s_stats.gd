extends Node
class_name StatsSystem


#角色数组
var combat_charas: Array[BattleChara]

#------------------------------------------------


#执行一次攻击的伤害判定
func _excute_damage(attacker : StatsComp,hitter : StatsComp) -> void:
	#获取攻击者的攻击数值和被攻击者的防御数值
	var damage = attacker.attack
	var defense = hitter.defense
	
	#计算伤害
	damage = StatsLib.caculate_damage(damage,defense)
	#打印伤害
	print("damage is ",damage)
	#应用伤害
	hitter.hp -= damage
#------------------------------------------------


#基本函数
func _ready() -> void:
	pass


func _process(delta: float) -> void:
	pass
#------------------------------------------------
