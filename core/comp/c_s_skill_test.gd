extends AnimationPlayer


@export var li : AnimationLibrary

@export var anima : Animation


func _ready() -> void:
	self.get_animation_library("player_anim").remove_animation("Attack_1")
	self.get_animation_library("player_anim").add_animation("Attack_1",anima)
	pass 



func _process(delta: float) -> void:
	pass


func test() -> void:
	print("test has been trigger!")
