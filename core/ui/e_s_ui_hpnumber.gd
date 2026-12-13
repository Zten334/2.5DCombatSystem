extends Label3D
class_name HPNumber


#自外部创建
func create(duration:float,dir:Vector3) -> void:

	var tween = get_tree().create_tween()
	
	#根据方向进行位移
	tween.tween_property(self,'global_position',global_position + dir,duration).set_trans(Tween.TRANS_BOUNCE)
	#一定时间之后自动消失
	tween.tween_callback(queue_free).set_delay(duration)
#------------------------------------------------


#初始化自身的属性
func _ready() -> void:
	font_size = 48
	outline_size = 12
	modulate = Color.RED
	print(name,"has been create")

func _process(delta: float) -> void:
	pass
#------------------------------------------------
