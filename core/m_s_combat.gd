extends Node


@export var charas : Dictionary[BattleChara,bool]

func _ready() -> void:
	pass 

func _process(delta: float) -> void:
	pass

func player_input_excute(delta: float) -> void:
	#if input == 'left'|'right'..:
	#player.move_forward()
	#else input == 'attack'
	#if character.is_hurt or ?? : can not attack
	#运动
	pass


func hit_excute(attacker: BattleChara,skill_used,defender: BattleChara) -> void:
	pass
	
	
	#假设这里是在调用attacker中的组件进行判断
	#if attacker.status > 0:
	#defender.hurt = 1;    #不同hurt之间的打断
	#animation_manager.play_hurt(attacker)   让其播放动画
	#
	
	pass

func apply_skill() -> void:
	#使用技能，进入前摇后摇等等一系列操作
	#处理模块：判断CD，查看优先级等等
	pass
	
