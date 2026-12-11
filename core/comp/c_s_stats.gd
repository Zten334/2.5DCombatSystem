extends Node
class_name StatsComp


#信号
signal death

#------------------------------------------------

#数值
@export var chara_data : CharacterStats

#生命值，最大不超过一
var hp : float = 0 :
	set(value):
		if value <= 0:
			death.emit()
			hp = 0
		else:
			hp = value

#攻击力
var attack : float = 0

#防御力
var defense : float = 0
#------------------------------------------------


#buff字典
var effects : Dictionary[EffectData,float]

#------------------------------------------------


#效果处理函数
func apply_instant(effect_attr:StatsLib.EffectAttri,effect_value:StatsLib.EffectValue,value:float) -> void:
	match effect_attr:
		StatsLib.EffectAttri.ATTACK:
			attack += StatsLib.get_effect_value(attack,effect_value,value)
		StatsLib.EffectAttri.DEFENSE:
			defense += StatsLib.get_effect_value(defense,effect_value,value)
		StatsLib.EffectAttri.HP:
			hp += StatsLib.get_effect_value(hp,effect_value,value)


func add_effect(effect:EffectData,duration:float) -> void:
	match effect.type:
		StatsLib.EffectType.INSTANT:
			apply_instant(effect.attri,effect.value_type,effect.value)
		StatsLib.EffectType.CONTAIN:
			pass

		



#------------------------------------------------

#向UI开放的接口

#获取hp条的锚点
func get_hp_anchor() -> Marker3D:
	return null

#获取当前hp的百分比
func get_hp_ratio() -> float:
	#最大生命值必须大于零才有意义
	if chara_data.max_hp <= 0:
		return 0
	return (hp/chara_data.max_hp * 100)
#------------------------------------------------



#基础函数
func _ready() -> void:
	#初始化生命值、攻击、防御
	hp = chara_data.max_hp
	attack = chara_data.base_attack
	defense = chara_data.base_defense
	

#------------------------------------------------
