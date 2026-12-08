extends UIBase
class_name PlayerUI


#内部组件

#血量槽
@onready var hp_bar_progre : TextureProgressBar = $HpBar/HPBarProgress

#------------------------------------------------


#更新UI
func _ui_update(delta) -> void:
	#将当前UI的hp百分比给UI
	hp_bar_progre.value = owner_stats_comp.get_hp_ratio()

#------------------------------------------------


#基本函数
func _ready() -> void:
	super()
func _process(delta: float) -> void:
	super(delta)
#------------------------------------------------
