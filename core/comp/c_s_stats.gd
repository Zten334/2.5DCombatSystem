extends Node
class_name StatsComp


#信号

#死亡信号
signal death
#血量改变信号
signal hp_change(float)
#------------------------------------------------



#数值
@export var chara_data : CharacterStats

#生命值，最大不超过一
var hp : float = 0 :
	set(value):
		if value <= 0:
			death.emit()
		#如果血量发生了改变，就发送信号
		elif value != hp:
			hp_change.emit(hp,value)
		
		hp = clamp(value,0,chara_data.max_hp)
		
		

#攻击力
var attack : float = 0

#防御力
var defense : float = 0


#------------------------------------------------


#effect字典
@export var effects : Dictionary[EffectData,float]

#------------------------------------------------
#子组件
@onready var effect_timer : Timer = $EffectTimer
@onready var hp_bar_anchor : Marker3D = $"../../MotionBody/HPAnchor"
@onready var hp_change_anchor : Marker3D = $"../../MotionBody/HPChangeAnchor"
#------------------------------------------------

#效果处理函数

func add_effect(effect:EffectData,duration:float) -> void:
	if effect == null:
		print("no effect data!")
		return
	
	match effect.type:
		#瞬间改变血量，如治疗
		StatsLib.EffectType.HP_INSTANT:
			hp += StatsLib.get_effect_value(
				hp,effect.value_type,effect.value
				)
		#持续更改血量的话，将effect加入到效果字典中
		StatsLib.EffectType.HP_OVERTIME:
			effects[effect] = duration
		
		#改变其他属性，如攻击或者防御
		StatsLib.EffectType.ATTACK_CHANGE:
			#先改变一次
			attack += StatsLib.get_effect_value(
				chara_data.base_attack,effect.value_type,effect.value
				)
			#加入到效果字典里，时间到期时可以重新改回来
			effects[effect] = duration
			print(owner.name," has enhance his attack!")
		

#效果判断的函数
func _on_effect_timeout() -> void:
	for effect in effects.keys():
		effects[effect] -= StatsLib.effect_time
		match effect.type:
			StatsLib.EffectType.HP_OVERTIME:
				#持续扣血，默认流失最大生命值的血量
				hp += StatsLib.get_effect_value(
				chara_data.max_hp,
				effect.value_type,
				effect.value
				)
			StatsLib.EffectType.ATTACK_CHANGE:
				#如果持续时间到了，就减去要叠加的效果
				if effects[effect] <= 0:
					attack -= StatsLib.get_effect_value(
				chara_data.base_attack,effect.value_type,effect.value
				)
					
		#将到时间的抹去
		if effects[effect] <= 0:
			effects.erase(effect)
			print(owner.name," has end the effect ",effect.name)


#------------------------------------------------

#向UI开放的接口

#获取hp条的锚点
func get_hp_anchor_pos() -> Vector3:
	return hp_bar_anchor.global_position

#获取受伤数字显示的锚点
func get_hp_change_anchor_pos() -> Vector3:
	return hp_change_anchor.global_position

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
	
	#配置计时器,自动重启
	effect_timer.timeout.connect(_on_effect_timeout)
	effect_timer.wait_time = StatsLib.effect_time
	effect_timer.one_shot = false
	effect_timer.start()
	

#------------------------------------------------
