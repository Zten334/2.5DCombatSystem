extends HPBarUI
class_name CharaUI


#需要的生命条
@onready var hp_bar_progre : TextureProgressBar  = $SubViewport/TextureProgressBar
#------------------------------------------------
#自身的Node3D
@onready var sprite : Node3D = $Sprite3D
#------------------------------------------------

#更新UI
func _ui_update(delta) -> void:
	#配置血量
	hp_bar_progre.value = owner_stats_comp.get_hp_ratio()
	
	#对其自身与数值组件的锚点
	sprite.global_position = owner_stats_comp.get_hp_anchor_pos()

#------------------------------------------------

func _on_hp_change(old:float,new:float) -> void:
	var hp_number = HPNumber.new()
	add_child(hp_number)
	hp_number.global_position = owner_stats_comp.get_hp_change_anchor_pos()
	hp_number.text = String.num(abs(old - new),2)
	hp_number.create(0.2,Vector3(0.1,0.6,0))


#基本函数
func _ready() -> void:
	super()
func _process(delta: float) -> void:
	super(delta)
#------------------------------------------------
