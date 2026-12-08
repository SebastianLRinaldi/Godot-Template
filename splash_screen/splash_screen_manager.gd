class_name SplashScreenManager
extends Control


@export var in_time: float = 0.5
@export var fade_in_time: float = 1.5
@export var on_screen_hold: float = 1.5
@export var fade_out_time: float = 1.5
@export var out_time: float = 0.5
#@export var splash_screen : TextureRect
@export var splash_screen_container: Node

var splash_screens: Array
var current_splash_screen

signal change_scene()

func _ready() -> void:
	get_screens()
	fade()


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
	



func scene_load_transfer():
	print("pre-emit")
	change_scene.emit()
	
	#debug_scene_load()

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
		print("pressed: ", event)
		scene_load_transfer()
