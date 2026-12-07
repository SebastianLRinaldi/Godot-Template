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
		get_tree().change_scene_to_packed(scene_to_load_after_splash) ### BASIC WAY
	
	
		# get_tree().change_scene_to_packed(scene_to_load_after_splash) #Old way, just jumps into the next scene
		# Might change it so that the scene on_load/on_ready or like when in view does the transition instead of being managed here
		#var tween = create_tween()
		#tween.tween_property(current_splash_screen, "modulate:a", 0.0, fade_out_time)
		#tween.tween_interval (out_time)
		#await tween.finished
		
		
		#GlobalTransition.change_scene(scene_to_load_after_splash)
		#var new_scene = scene_to_load_after_splash.instantiate()

		#new_scene.modulate.a = 0.0
#
		#var tree = get_tree()
		#var old_scene = tree.current_scene
#
		#tree.root.add_child(new_scene)
		#tree.current_scene = new_scene
#
		#old_scene.queue_free()
#
		#var tween = new_scene.create_tween()
		#tween.tween_interval(in_time)
		#tween.tween_property(new_scene, "modulate:a", 1.0, in_time)
		##print(new_scene, " alpha: ", new_scene.modulate.a)
		#await tween.finished


func _unhandled_input(event: InputEvent) -> void:
	#if event.is_pressed():
		#get_tree().change_scene_to_packed(scene_to_load_after_splash)
		
	# WARNING if root node hase "mouse_filter"=Stop then mouse events will be consumed but not trigger
	# key presses will be the only thing that triggers the skip
	if event.is_pressed(): 
		scene_load_transfer()
