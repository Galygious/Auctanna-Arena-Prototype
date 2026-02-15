extends Node
class_name C_StatusEffectHandler

# Handles active status effects (DoTs, buffs, debuffs)

signal effect_added(effect_data: Dictionary)
signal effect_removed(effect_name: String)

var active_effects: Array = []
var owner_entity: Node = null

func _ready():
	owner_entity = get_parent().get_parent()  # ComponentHandler -> Entity

func _process(delta: float) -> void:
	var expired = []
	
	for effect in active_effects:
		effect["elapsed"] += delta
		effect["tick_timer"] += delta
		
		# Check if should tick
		if effect["tick_timer"] >= effect["interval"]:
			effect["tick_timer"] = 0.0
			apply_tick(effect)
		
		# Check if expired
		if effect["elapsed"] >= effect["duration"]:
			expired.append(effect)
	
	# Remove expired effects
	for effect in expired:
		remove_effect(effect["name"])

func add_effect(effect_data: Dictionary) -> void:
	# Check if already has this effect - refresh duration
	for existing in active_effects:
		if existing["name"] == effect_data["name"]:
			existing["elapsed"] = 0.0
			print("[StatusEffect] Refreshed ", effect_data["name"])
			return
	
	# Add new effect
	var new_effect = {
		"name": effect_data.get("name", "Unknown"),
		"type": effect_data.get("type", "dot"),
		"damage": effect_data.get("damage", 0),
		"interval": effect_data.get("interval", 1.0),
		"duration": effect_data.get("duration", 5.0),
		"caster": effect_data.get("caster", null),
		"elapsed": 0.0,
		"tick_timer": 0.0
	}
	
	active_effects.append(new_effect)
	emit_signal("effect_added", new_effect)
	print("[StatusEffect] Added ", new_effect["name"], " to ", owner_entity.name)

func remove_effect(effect_name: String) -> void:
	for i in range(active_effects.size() - 1, -1, -1):
		if active_effects[i]["name"] == effect_name:
			active_effects.remove_at(i)
			emit_signal("effect_removed", effect_name)
			print("[StatusEffect] Removed ", effect_name, " from ", owner_entity.name)
			break

func apply_tick(effect: Dictionary) -> void:
	if effect["type"] == "dot":
		var health_comp = find_health_component()
		if health_comp:
			health_comp.take_damage(effect["damage"], effect["caster"])
			print("[StatusEffect] ", effect["name"], " tick: ", effect["damage"], " damage")

func find_health_component() -> C_Health:
	if owner_entity == null:
		return null
	for child in owner_entity.get_children():
		if child is C_Health:
			return child
		if child.name == "ComponentHandler" or child.name == "Component_Handler":
			for comp in child.get_children():
				if comp is C_Health:
					return comp
	return null

func has_effect(effect_name: String) -> bool:
	for effect in active_effects:
		if effect["name"] == effect_name:
			return true
	return false

func clear_all_effects() -> void:
	active_effects.clear()
