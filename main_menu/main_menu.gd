extends Node

##@export var scene_to_load_after_splash: PackedScene
#@export var in_time: float = 0.5
#@export var fade_in_time: float = 1.5
#@export var on_screen_hold: float = 1.5
#@export var fade_out_time: float = 1.5
#@export var out_time: float = 0.5
#@export var menu_screen_container: Node

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	pass
	#menu_screen_container.modulate.a = 0.0
	#var tween = create_tween()
	#tween.tween_interval(in_time)
	#tween.tween_property(menu_screen_container, "modulate:a", 1.0, in_time)
	#await tween.finished
