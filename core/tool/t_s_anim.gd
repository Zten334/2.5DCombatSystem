@tool
extends Node

@export_category("CHARACTER")
@export var target_chara : CharacterBody3D

@export_category("TOOL")
@export var vel : Vector3:
	set(value):
		vel = value
		if start_pre:
			target_chara.position += vel * get_process_delta_time()

@export var start_pre : bool


func _ready() -> void:
	pass

func _process(delta):
	pass


func _physics_process(delta: float) -> void:
	if not Engine.is_editor_hint():
		pass
	elif not start_pre:
		target_chara.position = Vector3.ZERO
