
extends Control

@export var trigger_node: Node
@export var scene_to_change_to: PackedScene
#@onready var transition_player: AnimationPlayer = %TransitionPlayer
#@onready var transition_view: ColorRect = %TransitionView
#@onready var debug_label: Label = %DebugLabel
#
#var tween: Tween 
"""
Scene (w/ children) Component needs to be dragged from the FileSystem
	- if its a scene without children will just be the root and script 
	- if its added with ctrl+A will get null errors
Script Only Components can be added with ctrl+A
"""

func _enter_tree() -> void:
	print("ENTER TREE: ", name)


func _ready() -> void:
	print("COMPONENT READY")
	print("Trigger node: ", trigger_node)
	print("Scene: ", scene_to_change_to)

	if trigger_node == null:
		print("ERROR: Trigger node is null")
		return

	print("Trigger class: ", trigger_node.get_class())
	print("Has pressed signal: ", trigger_node.has_signal("pressed"))
	
	
	print("READY: ", name)
	print("PARENT: ", get_parent())
	print("PARENT TYPE: ", get_parent().get_class())

	if get_parent().has_signal("pressed"):
		print("FOUND PRESSED SIGNAL")

		get_parent().pressed.connect(_on_parent_pressed)
		print("CONNECTED TO PARENT")
	_check_and_connect_parent()


func _on_parent_pressed() -> void:
	print("PARENT BUTTON PRESSED")


#func _ready():
	#debug_label.text = "READY"
	#tween = create_tween()
	#_check_and_connect_parent()
	##transition_view.visible = true
	#print("PRE_Start")
	#tween.tween_interval(5)
	#print("Start")
	#debug_label.text = "PLAY"
	#transition_player.play("Fade In")
	#await transition_player.animation_finished
	#debug_label.text = "DONE"
	#transition_view.visible = false

func _check_and_connect_parent():
	print("connected: ", trigger_node)
	if trigger_node.has_signal("change_scene"):
		trigger_node.change_scene.connect(_change_scene)
	elif trigger_node is Button:
		trigger_node.pressed.connect(_change_scene)
	else:
		push_warning("Parent is missing the 'change_scene' signal and not a btn.")

func _change_scene():
	print("Changing scene")
	#debug_label.text = "CHANGED"
	#print("Scene Changed")
	##transition_view.visible = true
#
	#transition_player.play("Fade Out")
	#await transition_player.animation_finished
	#print("Finished")
	#debug_label.text = "DONE - 2"

	get_tree().change_scene_to_packed(scene_to_change_to)






#func _ready() -> void:
	#pass
	### WARNING Need to set this manually but just in case we run into the issue
	#self.mouse_filter = Control.MOUSE_FILTER_IGNORE
	#color_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE # This is the one that needs the fiter changed

#func change_scene(scene_to_load_after_transition: PackedScene):
	#change_scene_global(scene_to_load_after_transition)
	
	
	
	#### FADE OUT OF PREV SCENE
	#transition_player.play("Fade Out")
	#await transition_player.animation_finished
	#
	#
	#### Change out old scene for new Scene
	#get_tree().change_scene_to_packed(scene_to_load_after_transition)
	#
	#
	#### FADE IN NEW SCENE
	#transition_player.play("Fade In")
	#await transition_player.animation_finished
	
#func change_scene_global(scene_to_load_after_transition: PackedScene):
	#print("GlobalTransition called")
#
	#print("Scene: ", scene_to_load_after_transition)
#
	#print("Valid: ", is_instance_valid(scene_to_load_after_transition))
#
	#if not is_instance_valid(scene_to_load_after_transition):
		#push_error("GlobalTransition received an invalid PackedScene")
		#return
#
	#var error = get_tree().change_scene_to_packed(
		#scene_to_load_after_transition
	#)
#
	#print("Scene change error: ", error)


#func change_scene_to(scene_path: String) -> void:
	#scene_to_load = scene_path
	#transition_player.play("Fade Out")
	#get_tree().paused = true
	#print("closed")
	#
#
#func _load_new_scene() -> void:
	#print("OPEN")
	#transition_player.play("Fade In")
	#get_tree().call_deferred("change_scene_to_file", scene_to_load)
	#var tween = create_tween()
	#tween.tween_interval(1.0)
	#await tween.finished
	#get_tree().paused = false
	
