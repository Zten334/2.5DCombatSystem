extends Control
class_name UIBase
#需要对其的组件

#数值组件
var owner_stats_comp : StatsComp
#------------------------------------------------

#更新UI
func _ui_update(delta) -> void:
	pass

#------------------------------------------------


#基本函数
func _ready() -> void:
	pass
func _process(delta: float) -> void:
	_ui_update(delta)
#------------------------------------------------
