extends Control

@export var scene_to_load_after_splash: PackedScene
@export var in_time: float = 0.5
@export var fade_in_time: float = 1.5
@export var on_screen_hold: float = 1.5
@export var fade_out_time: float = 1.5
@export var out_time: float = 0.5
#@export var splash_screen : TextureRect
@export var splash_screen_container: Node

var splash_screens: Array
var current_splash_screen

func _ready() -> void:
	_debug()
	get_screens()
	fade()

func _debug():
	var script_resource = load(
        "res://globals/global_scenees_transition.gd"
	)

	print("SCRIPT RESOURCE: ", script_resource)

	if script_resource != null:
		print("SCRIPT PATH: ",
			script_resource.resource_path)

		print("SCRIPT METHODS: ",
			script_resource.get_script_method_list())



func get_screens() -> void:
	splash_screens = splash_screen_container.get_children()
	for screen in splash_screens:
		screen.modulate.a = 0.0


func fade() -> void:
	for screen in splash_screens:
		var tween = self.create_tween()
		current_splash_screen = screen
		tween.tween_interval(in_time)
		tween.tween_property(screen, "modulate:a", 1.0, fade_in_time)
		tween.tween_interval(on_screen_hold)
		tween.tween_property(screen, "modulate:a", 0.0, fade_out_time)
		tween.tween_interval (out_time)
		await tween.finished
	scene_load_transfer()
	

func debug_scene_load():
	print("1. scene_load_transfer reached")

	var global_transition = get_node_or_null("/root/GlobalScenesTransition")
	var autoload_script = GlobalScenesTransition.get_script()
	var node_script = global_transition.get_script()
	
	if global_transition == null:
		push_error("GlobalScenesTransition Autoload not found")
		return

	print("Node: ", global_transition)
	print("Node valid: ", is_instance_valid(global_transition))

	print("Same instance: ",
		global_transition == GlobalScenesTransition)

	print("Node script: ", node_script)
	print("Autoload script: ", autoload_script)

	if node_script != null:
		print("Node script path: ",
			node_script.resource_path)
		print("Node script methods: ",
			node_script.get_script_method_list())
	
	print("3. Has method: ", global_transition.has_method("change_scene_global"))

func scene_load_transfer():
	debug_scene_load()

	#global_transition.change_scene_global(scene_to_load_after_splash)
	
	
	
	
	
	
	#print("Splash: calling GlobalTransition")
#
	#print(get_node_or_null("/root/GlobalTransition"))
	#
	#GlobalTransition.change_scene_global(scene_to_load_after_splash)
	
	#get_tree().change_scene_to_packed(scene_to_load_after_splash) ### BASIC WAY
	
	


func _unhandled_input(event: InputEvent) -> void:
	#if event.is_pressed():
		#get_tree().change_scene_to_packed(scene_to_load_after_splash)
		
	# WARNING if root node hase "mouse_filter"=Stop then mouse events will be consumed but not trigger
	# key presses will be the only thing that triggers the skip
	if event.is_pressed(): 
		scene_load_transfer()
