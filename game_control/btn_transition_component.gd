class_name TransitionComponent extends Node

@export var btn_trigger: Button
@export var scene_to_transition_to: PackedScene

signal change_scene

func _ready() -> void:
	btn_trigger.pressed.connect(_on_triggered)

func _on_triggered():
	pass
	#GlobalTransition.change_scene(scene_to_transition_to)
	
	#print("INPUT RECEIVED")
#
	#var scene = load("res://root/root_scene.tscn") as PackedScene
#
	#print("SCENE LOADED: ", scene != null)
#
	#if scene:
		#get_tree().change_scene_to_packed(scene)

#func _input(event: InputEvent) -> void:
	#if event.is_action_pressed("ui_accept"):
		#print("INPUT RECEIVED")
#
		#var scene = load("res://root/root_scene.tscn") as PackedScene
#
		#print("SCENE LOADED: ", scene != null)
#
		#if scene:
			#get_tree().change_scene_to_packed(scene)
