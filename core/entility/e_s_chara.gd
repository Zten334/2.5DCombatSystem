extends Node3D
class_name BattleChara




#子组件
@onready var combat_comp : CombatComp = $CombatComp
@onready var motion_body : MotionBody= $MotionBody
@onready var version_comp : VersionComp = $MotionBody/VersionComp
#------------------------------------------------



#自身状态
var is_ai_controlling : bool = false
#------------------------------------------------


#外部获取内部组件接口
func get_motion_body() -> MotionBody:
	return motion_body

func get_combat_comp() -> CombatComp:
	return combat_comp
	
func get_version_comp() -> VersionComp:
	return version_comp
	
#------------------------------------------------


#调整视觉组件方向与是否启用
func define_version() -> void:
	#如果启用ai，再打开视觉组件
	version_comp.monitoring = is_ai_controlling
	#控制方向
	if motion_body.velocity.x > 0:
		version_comp.scale.x = 1
	elif motion_body.velocity.x < 0:
		version_comp.scale.x = -1

#------------------------------------------------


#基本函数
func _ready() -> void:
	pass 


func _process(delta: float) -> void:
	define_version()
#------------------------------------------------
