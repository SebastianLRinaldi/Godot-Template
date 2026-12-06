extends Control
@onready var transition_player: AnimationPlayer = %TransitionPlayer
@onready var color_rect: ColorRect = %ColorRect


func _ready() -> void:
	pass
	### WARNING Need to set this manually but just in case we run into the issue
	#self.mouse_filter = Control.MOUSE_FILTER_IGNORE
	#color_rect.mouse_filter = Control.MOUSE_FILTER_IGNORE # This is the one that needs the fiter changed

func change_scene(scene_to_load_after_transition: PackedScene):
	change_scene_3d(scene_to_load_after_transition)
	
	
	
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
	
func change_scene_3d(scene_to_load_after_transition: PackedScene):
	print("Transition requested")
	print("Scene: ", scene_to_load_after_transition)

	if scene_to_load_after_transition == null:
		print("ERROR: Scene is null")
		return

	print("Scene resource path: ", scene_to_load_after_transition.resource_path)
	
	get_tree().change_scene_to_packed(scene_to_load_after_transition)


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
	
