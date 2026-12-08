extends CombatComp
class_name EnemyCombat

#管理动画(包括朝向)
func define_anim() -> void:
	#根据运动速度调整flip
	if chara_body.velocity.x > 0:
		sprite.flip_h = false
		attack_comp.scale.x = 1
	elif chara_body.velocity.x < 0:
		sprite.flip_h = true
		attack_comp.scale.x = -1
	
	if combat_state == 0:
		match  chara_body.movement_state:
			StateLib.MovementState.STOP:
				play("enemy_anim/Idle")
			StateLib.MovementState.RUNING:
				play("enemy_anim/Walk")
			StateLib.MovementState.JUMP:
				return
				if chara_body.velocity.y > 0:
					play("enemy_anim/Jump_Start")
				else:
					play("enemy_anim/Jump_Fall")
	else:
		match  combat_state:
			StateLib.CombatState.ATTACK:
				play("enemy_anim/Attack")
			StateLib.CombatState.HURT:
				play("enemy_anim/Hurt")
#------------------------------------------------




#基本函数,从父类中继承
func _ready() -> void:
	super()
	pass 


func _process(delta: float) -> void:
	super(delta)
	pass
	
#------------------------------------------------
