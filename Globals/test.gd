@tool
class_name HitboxComponent
extends Area2D

# Attach a setter that updates warnings whenever this value changes in the Inspector
@export var damage: int = 10:
	set(value):
		damage = value
		if Engine.is_editor_hint():
			update_configuration_warnings()

@export var stats_resource: Resource:
	set(value):
		stats_resource = value
		if Engine.is_editor_hint():
			update_configuration_warnings()

func _get_configuration_warnings() -> PackedStringArray:
	var warnings: PackedStringArray = []
	
	if damage <= 0:
		warnings.append("Damage should be greater than 0.")
		
	if stats_resource == null:
		warnings.append("Assign a Stats resource in the Inspector.")
		
	return warnings
