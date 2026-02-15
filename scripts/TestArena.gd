extends Node3D

# TestArena - First playable loop
# Press 1/2/3 to cast spells on enemy

@onready var player = $Player
@onready var enemy = $EnemyDummy

var current_target: Node = null

func _ready():
	# Setup player spellbar
	player.spellbar[0] = preload("res://scenes/spells/Fireball.tscn")
	player.spellbar[1] = preload("res://scenes/spells/Poison.tscn")
	player.spellbar[2] = preload("res://scenes/spells/Smite.tscn")
	
	# Default target is enemy
	current_target = enemy
	
	print("=== AUCTANNA ARENA PROTOTYPE ===")
	print("Controls:")
	print("  WASD - Move")
	print("  Tab - Cycle target")
	print("  1 - Fireball")
	print("  2 - Poison")
	print("  3 - Smite")
	print("================================")

func _input(event: InputEvent) -> void:
	if event.is_action_pressed("spell_1"):
		cast_player_spell(0)
	elif event.is_action_pressed("spell_2"):
		cast_player_spell(1)
	elif event.is_action_pressed("spell_3"):
		cast_player_spell(2)
	elif event.is_action_pressed("target_cycle"):
		cycle_target()

func cast_player_spell(slot: int) -> void:
	if slot < 0 or slot >= player.spellbar.size():
		return
	
	var spell_scene = player.spellbar[slot]
	if spell_scene == null:
		print("No spell in slot ", slot)
		return
	
	if current_target == null:
		print("No target selected!")
		return
	
	var caster_comp = player.get_node_or_null("ComponentHandler/C_Caster")
	if caster_comp:
		caster_comp.cast_spell(spell_scene, current_target)
	else:
		# Fallback direct cast
		var spell = spell_scene.instantiate()
		add_child(spell)
		if spell.has_method("cast"):
			spell.cast(current_target, player)

func cycle_target() -> void:
	# Simple toggle for now
	if current_target == enemy:
		current_target = player  # Self-target (for heals)
	else:
		current_target = enemy
	
	print("Target: ", current_target.name)
