extends Area3D
class_name HurtCompDis


#region HURT_TIMER 受伤逻辑
enum HurtType{
	STUN = 0,
	LAUNCH = 1,
	PO = 2,
}

#测试用，受击时不同状态下的持续时长
@export var hurt_dir : Dictionary[HurtType,float] = {
	HurtType.STUN:0.2
}

var current_hurt_type : HurtType 

var hurt_timer : float #受击计时器

var is_hurting : bool #是否处于受伤状态

func _hurt_timer(delta:float) -> void:
	#每帧倒计时
	hurt_timer -= delta
	#如果计时器小于0，说明当前阶段已经是结束阶段了
	if hurt_timer < 0:
		hurt_timer = 0
		is_hurting = false
	
	
func _hurt_start(attack_type:int) -> StringName:
	current_hurt_type = attack_type
	hurt_timer = hurt_dir[attack_type]
	var anim_name :StringName = &"Hurt"
	is_hurting = true
	return anim_name

#endregion


#region INIT
@export var colli_scale : Vector3
@onready var collision : DynamicBoxCollision = $DynamicBoxCollision

func set_shape_scale() -> void:
	collision.set_shape_scale(colli_scale)


#endregion
func _ready() -> void:
	set_shape_scale()
	
func _process(delta: float) -> void:
	pass

func _physics_process(delta: float) -> void:
	_hurt_timer(delta)
