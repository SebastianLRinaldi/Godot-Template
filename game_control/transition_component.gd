class_name TransitionComponent extends Node

@export var btn_trigger: Button
@export var scene_to_transition_to: PackedScene

func _ready() -> void:
	btn_trigger.pressed.connect(_on_triggered)

func _on_triggered():
	GlobalTransition.change_scene(scene_to_transition_to)
