extends Node
class_name StatsLib



#某个效果所影响的属性
enum EffectAttri{
	ATTACK = 0,
	DEFENSE = 1,
	HP = 2,
	MAX_HP = 3
}
#效果生效类型
enum EffectType{
	INSTANT = 0,  #瞬发
	CONTAIN = 1,  #维持	
}

#效果的value类型
enum EffectValue{
	CONST = 0,   #常量
	PROPOTION = 1 #比例
}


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
