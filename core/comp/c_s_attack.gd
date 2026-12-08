extends Area3D
class_name AttackComp


#参数与信号

#阵营信息
@export var faction : int

#攻击强度
@export_range(0,1) var strength : float

#攻击检测和攻击开始的信号
signal hit_check(AttackComp,HurtComp,float)
signal start_attack
#------------------------------------------------


#攻击函数
func attack() -> void:
	start_attack.emit()
#------------------------------------------------

#攻击检测函数
func _check_hit() -> void:
	for body in get_overlapping_areas():
		#如果是hurtcomp且二者阵营不同，则进行伤害判定
		if body is HurtComp:
			if body.faction != faction:
				print('check hurtcomp! ',body.owner.name)
				hit_check.emit(self,body,strength)
#------------------------------------------------

#基本函数
func _ready() -> void:
	pass


func _process(delta: float) -> void:
	pass
#------------------------------------------------
