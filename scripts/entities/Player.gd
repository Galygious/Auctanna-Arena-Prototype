extends CharacterBody3D
class_name PlayerEntity

# Player entity - local movement, spellbar

@export var move_speed: float = 5.0
@export var jump_velocity: float = 4.5

var spellbar: Array = [null, null, null]
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _physics_process(delta: float) -> void:
	# Gravity
	if not is_on_floor():
		velocity.y -= gravity * delta
	
	# Movement input
	var input_dir = Input.get_vector("move_left", "move_right", "move_forward", "move_back")
	var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
	
	if direction:
		velocity.x = direction.x * move_speed
		velocity.z = direction.z * move_speed
	else:
		velocity.x = move_toward(velocity.x, 0, move_speed)
		velocity.z = move_toward(velocity.z, 0, move_speed)
	
	move_and_slide()

func cast_slot(slot_index: int) -> void:
	if slot_index < 0 or slot_index >= spellbar.size():
		return
	
	var caster = get_node_or_null("ComponentHandler/C_Caster")
	if caster == null:
		push_warning("Player has no C_Caster component!")
		return
	
	var spell_scene = spellbar[slot_index]
	if spell_scene:
		# Get target from arena
		var arena = get_parent()
		if arena and arena.has_method("get") and arena.get("current_target"):
			caster.cast_spell(spell_scene, arena.current_target)
