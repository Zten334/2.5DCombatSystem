extends Node3D
class_name Scene


@export var current_player : BattleChara
#主角控制相关参数
var player_motion_body : MotionBody
var player_attack_comp : AttackComp




func _ready() -> void:
	if !current_player:
		print("ERROR")
		return
	
	#获取运动组件和攻击组件
	player_motion_body = current_player.get_motion_body()
	player_attack_comp = current_player.get_combat_comp().get_attack_comp()
	#将当前玩家的AI控制标志设为false
	current_player.is_ai_controlling = false
	
	

func _process(delta: float) -> void:
	pass


func _physics_process(delta: float) -> void:
	var input = Input.get_vector("left","right","up","down")
	var forward = Vector3(input.x,0,input.y)
	
	player_motion_body.accelerate(forward,delta)
	
	if Input.is_action_just_pressed("attack"):
		player_attack_comp.attack()
	
	elif Input.is_action_just_pressed("jump"):
		player_motion_body.jump()
