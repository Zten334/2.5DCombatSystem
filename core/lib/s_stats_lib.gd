extends Node
class_name StatsLib



#获取一个子组件的数值组件
static func get_stats_comp(comp) -> StatsComp:
	var chara : BattleChara = comp.owner
	return chara.get_combat_comp().get_stats_comp()


#输入伤害和防御，返回实际伤害
static func caculate_damage(demage,defense) -> float:
	return demage * (100/(defense + 100))
