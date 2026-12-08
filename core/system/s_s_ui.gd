extends Node
class_name UIManager


#玩家UI
@export var player_ui : PlayerUI
#当前主角
@export var player : BattleChara
#普通角色UI
@export var normal_ui : Array[UIBase]



#------------------------------------------------

#基本函数
func _ready() -> void:
	#等待其他角色初始化
	await get_tree().process_frame
	player_ui.owner_stats_comp = player.get_combat_comp().get_stats_comp()


func _process(delta: float) -> void:
	pass
#------------------------------------------------
