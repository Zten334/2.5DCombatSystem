extends Area3D
class_name VersionComp


#当前目标
var target : Node3D
#------------------------------------------------

#物体进入与退出函数
func _on_body_entered(body:Node3D):
	#如果碰撞体是玩家，就将目标设为它
	if body.is_in_group(&"player"):
		target = body
		print("find player",body.name)

func _on_body_exited(body:Node3D):
	#如果离开的是当前的目标，就将目标设为空
	if body == target:
		target = null
		print(body.name,"has left!")
#------------------------------------------------



#基础函数
func _ready() -> void:
	#目标设为空
	target = null
	#注册物体进入信号
	body_entered.connect(_on_body_entered)
	body_exited.connect(_on_body_exited)

func _process(delta: float) -> void:
	pass
#------------------------------------------------
