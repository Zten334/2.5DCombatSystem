extends Node
class_name HPBarUI
#需要对其的组件

#数值组件
var owner_stats_comp : StatsComp
#------------------------------------------------

#更新UI
func _ui_update(delta) -> void:
	pass

#------------------------------------------------


#基本函数
#后于所有其他节点
func _ready() -> void:
	await get_tree().process_frame
	
func _process(delta: float) -> void:
	_ui_update(delta)
#------------------------------------------------
