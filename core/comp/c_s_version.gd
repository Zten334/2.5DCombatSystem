extends Area3D
class_name VersionComp


#当前目标
var target : Node3D
#------------------------------------------------

#子组件
#攻击组件，用于判断对方是否是自己的敌人
@onready var attack_comp : AttackComp = $"../AttackComp"

#------------------------------------------------


#受击组件进入与退出函数

func _on_area_entered(area:Area3D) -> void:
	if area is HurtComp:
		#如果看到的hurtcomp与自身attackcomp的阵营不同，就将其设为目标
		if area.faction != attack_comp.faction:
			target = area as Node3D
			print("find enemy ",area.owner.name)
			
func _on_area_exited(area:Area3D) -> void:
	if area == target:
		target == null
		print(area.owner.name," has left!")
#------------------------------------------------



#基础函数
func _ready() -> void:
	#目标设为空
	target = null
	#注册区域进入信号
	area_entered.connect(_on_area_entered)
	area_exited.connect(_on_area_exited)

func _process(delta: float) -> void:
	pass
#------------------------------------------------
