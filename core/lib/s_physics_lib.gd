extends Object
class_name PhysicsLib


static func _pos_bias_to_loco(cur_pos,last_pos,delta) -> Vector3:
	return (cur_pos - last_pos)/delta

#加速函数
static func _accelerate(
	chara: CharacterBody3D,forward: Vector3,acce : float
	) -> void:
	#给定一个Character，改变其速度
	pass


static var base_gravity : float = 9.8
#应用重力函数
static func _apply_gravity(chara: CharacterBody3D,rate: float) -> void:
	pass
	
	
