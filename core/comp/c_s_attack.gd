extends Area3D
class_name AttackComp


#参数与信号

#阵营信息
@export var faction : int

#攻击强度
@export_range(0,1) var strength : float

#攻击检测和攻击开始的信号
signal hit_check(AttackComp,HurtComp,float)

signal attack_start

#效果应用信号
signal effect_apply(AttackComp,HurtComp,EffectData,float)
signal damage_apply(AttackComp,HurtComp,bool,float)

#------------------------------------------------


#攻击函数
func attack() -> void:
	attack_start.emit()
#------------------------------------------------

#攻击检测函数
func _check_hit() -> void:
	for body in get_overlapping_areas():
		#如果是hurtcomp且二者阵营不同，则进行伤害判定
		if body is HurtComp:
			if body.faction != faction:
				print('check hurtcomp! ',body.owner.name)
				hit_check.emit(self,body,strength)

#运用效果，同时提供时长参数
func _apply_effect(
	effect : EffectData,duration : float,
	is_self : bool = false,all_apply : bool = true
	) -> void:
	for area in get_overlapping_areas():
		#如果是hurtcomp且二者阵营不同，则进行伤害判定
		if area is HurtComp:
			if area.faction != faction:
				print('apply effect! ',area.owner.name)
				effect_apply.emit(self,area,effect,duration)
		pass

#运用伤害，默认根据攻击进行缩放
func _apply_demage(
	is_const :bool,value : float
) -> void:
	for area in get_overlapping_areas():
		#如果是hurtcomp且二者阵营不同，则进行伤害判定
		if area is HurtComp:
			if area.faction != faction:
				print('apply effect! ',area.owner.name)
				damage_apply.emit(self,area,is_const,value)
	pass

#------------------------------------------------

#基本函数
func _ready() -> void:
	pass


func _process(delta: float) -> void:
	pass
#------------------------------------------------
