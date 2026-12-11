extends Object
class_name StateLib

#运动状态
enum MovementState{
	STOP = 0,
	RUNING = 1,
	JUMP = 2
}

#战斗状态
enum CombatState{
	IDLE = 0,
	ATTACK = 1,
	HURT = 2,
	DEATH = 3
}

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
