extends Node3D
class_name EnemyEntity

# Simple enemy dummy for testing spells

var is_targeted: bool = false:
	set(value):
		is_targeted = value
		update_target_indicator()

func _ready():
	# Connect to health component death signal
	var health = get_node_or_null("ComponentHandler/C_Health")
	if health:
		health.connect("died", _on_died)
		health.connect("health_changed", _on_health_changed)

func _on_died() -> void:
	print("[Enemy] ", name, " has been defeated!")
	# Could play death animation, respawn, etc.
	# For now just disable
	visible = false
	set_process(false)

func _on_health_changed(current: float, maximum: float) -> void:
	var percent = (current / maximum) * 100.0
	print("[Enemy] ", name, " HP: ", current, "/", maximum, " (", snapped(percent, 0.1), "%)")

func update_target_indicator() -> void:
	# Show/hide target indicator if you have one
	var indicator = get_node_or_null("TargetIndicator")
	if indicator:
		indicator.visible = is_targeted
