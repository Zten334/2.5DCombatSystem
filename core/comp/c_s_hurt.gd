extends Area3D
class_name HurtComp


#参数与信号
#阵营信息
@export var faction : int

#受击信号
signal start_hurt(Vector3)
#------------------------------------------------


#受击函数，接受一个击退时速度增量
func hurt(delta_vel : Vector3) -> void:
	start_hurt.emit(delta_vel)
#------------------------------------------------


#基本函数
func _ready() -> void:
	pass 
func _process(delta: float) -> void:
	pass
#------------------------------------------------
