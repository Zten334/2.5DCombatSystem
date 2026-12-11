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

func apply_effect(delta : float) -> void:
	for effect in effects.keys():
		effects[effect] -= delta
		if effects[effect] <= 0:
			effects.erase(effect)
			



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
