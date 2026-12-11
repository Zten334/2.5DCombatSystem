extends Node
class_name StatsLib



#效果生效类型
enum EffectType{
	HP_INSTANT = 0,     #瞬间改变血量
	HP_OVERTIME = 1,    #持续改变血量
	MAX_HP_CHANGE = 2,  #最大生命值改变
	ATTACK_CHANGE = 3,  #攻击力改变
	DEFENSE_CHANGE = 4, #防御力改变
}

#效果的value类型
enum EffectValue{
	CONST = 0,   #常量
	PROPOTION = 1 #比例
}

#效果结算的时间间隔
static var effect_time : float = 0.1

#获取一个子组件的数值组件
static func get_stats_comp(comp) -> StatsComp:
	var chara : BattleChara = comp.owner
	return chara.get_combat_comp().get_stats_comp()

#根据给出的value类型和基础值，得到最终数值
static func get_effect_value(base:float,effect_value:EffectValue,value:float) -> float:
	match effect_value:
		EffectValue.CONST:
			return value
		EffectValue.PROPOTION:
			return base * value
	return base


#输入伤害和防御，返回实际伤害
static func caculate_damage(demage,defense) -> float:
	return demage * (100/(defense + 100))
