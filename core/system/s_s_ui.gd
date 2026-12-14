extends Node
class_name UIManager


#UI字典
@export var ui_dic : Dictionary[BattleChara,HPBarUI]


#------------------------------------------------

#基本函数
func _ready() -> void:
	#等待其他角色初始化
	await get_tree().process_frame
	#对角色进行UI配对
	for chara in ui_dic.keys():
		ui_dic[chara].owner_stats_comp = chara.get_combat_comp().get_stats_comp()
		if ui_dic[chara] is CharaUI:
			ui_dic[chara].owner_stats_comp.hp_change.connect(ui_dic[chara]._on_hp_change)


func _process(delta: float) -> void:
	pass
#------------------------------------------------
