extends CharacterBody3D
class_name MotionBody

@export var motion_res : Resource

#重力、加速度、跳跃速度
var acceleration : float = 40.0
@export var max_speed_x : float = 6.0
@export var max_speed_z : float = 4.0

var jump_speed : float = 5.0

#region STATE 状态标签
#是否可以自主加速或减速
var can_acce : bool = true
#判断是否朝向右侧
var is_right : bool = true

var movement_state : StateLib.MovementState = 0  #移动状态：静止、跑步、跳跃
#endregion


#判断当前方向
func define_dir() -> void:
	#如果当前不能自主减速或加速，那么不判断朝向
	if not can_acce:
		return
	if velocity.x > 0:
		is_right = true
	elif velocity.x < 0:
		is_right = false
#------------------------------------------------

#跳跃函数
func jump() -> void:
	if is_on_floor():
		velocity.y += jump_speed
#------------------------------------------------

#xz方向速度归零函数
func reset_velocity2d() -> void:
	velocity.x = 0
	velocity.z = 0
#------------------------------------------------


#加速函数,需要提前归一化
func accelerate(forward: Vector3,delta: float) -> void:
	#如果不允许加速，则不执行
	if !can_acce:
		return
	#get_vector的时候已经归一化了
	#这里使用的是move_toward，匀加速运动
	velocity.x = move_toward(velocity.x,forward.x * max_speed_x,delta * acceleration)
	velocity.z = move_toward(velocity.z,forward.z * max_speed_z,delta * acceleration)
#------------------------------------------------
	


#应用摩擦力
func apply_fraction(delta: float) -> void:
	var fraction = 20.0
	if velocity.x != 0 or velocity.z != 0:
		velocity.x = move_toward(velocity.x, 0, delta * fraction)
		velocity.z = move_toward(velocity.z, 0, delta * fraction)
	if abs(velocity.x) < delta * fraction:
		velocity.x = 0
	if abs(velocity.z) < delta * fraction:
		velocity.z = 0
#------------------------------------------------


#应用重力
func apply_grivity(delta: float) -> void:
	#获取物理库中的基本重力
	var grivity = PhysicsLib.base_gravity
	#如果角色不处在地面上，则应用重力使其下落
	if !is_on_floor():
		velocity.y -= grivity * delta
#------------------------------------------------


func _ready() -> void:
	#读取res中的数据
	pass

func _process(delta: float) -> void:
	#确定朝向
	define_dir()
	
	#处理标签
	if !is_on_floor():
		movement_state = StateLib.MovementState.JUMP
	elif velocity.x != 0 or velocity.z != 0:
		movement_state = StateLib.MovementState.RUNING
	else:
		movement_state = StateLib.MovementState.STOP

func _physics_process(delta: float) -> void:
	apply_grivity(delta)
	
	apply_fraction(delta)
	move_and_slide()
