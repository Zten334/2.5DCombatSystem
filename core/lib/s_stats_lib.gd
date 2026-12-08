extends Node
class_name StatsLib

#输入伤害和防御，返回实际伤害
static func caculate_damage(demage,defense) -> float:
	return demage * (100/(defense + 100))
