# Script for spell slots in the spell bar
extends Button
var button_scene
var assigned_spell = null
@onready var timer = get_node("Timer")


func _ready():
    timer.timeout.connect(_on_timer_finished)
    if has_node("Spell_Reference"):
        var reference = get_node("Spell_Reference")
        button_scene = reference.Spell_Selection.instantiate()
        reference.texture = button_scene.spell_icon
        get_node("Timer").wait_time = button_scene.cooldown
        
    # Set up the slot, maybe with an empty icon or a default appearance
    pass

func _process(_delta):
    if get_node("TextureProgressBar").visible:
        if timer.time_left > 0 and timer.paused == false:
            get_node("TextureProgressBar").value = timer.time_left*1000
        elif timer.time_left == 0:
            get_node("TextureProgressBar").hide()
        

func _on_SpellSlot_gui_input(event):
    if event is InputEventMouseMotion and event.dragging:
        # Change appearance to indicate a spell can be dropped here
        pass

func _can_drop_data(_at_position, _data):
    return true
    
func _drop_data(_at_position, data):
    for node in get_children():
        if node is Spell_Reference:
            node.queue_free()
    for button in get_parent().get_children():
        for node in button.get_children():
            if node is Spell_Reference and node.Spell_Selection == data.spell:
                node.queue_free()
    var newref = Spell_Reference.new()
    newref.Spell_Selection = data.spell
    button_scene = data.spell.instantiate()
    timer.wait_time = button_scene.cooldown/1000
    get_node("TextureProgressBar").max_value = button_scene.cooldown
    newref.texture = data.texture
    newref.expand_mode = TextureRect.EXPAND_IGNORE_SIZE
    newref.set_anchors_preset(PRESET_FULL_RECT)
    newref.name = "Spell_Reference"
    add_child(newref)
    
        
func update_slot_visuals(_icon_texture):
    # Update this slot's appearance to show the assigned spell's icon
    pass

func cast_assigned_spell():
    if assigned_spell:
        assigned_spell.cast()

func _on_pressed():
    if has_node("Spell_Reference"):
        var body = mp.Players.get_node(str("Player_", mp.my_id, "/Body/"))
        body.get_node("Components/C_Caster").cast_spell(self,body.target_body)

func _on_timer_finished():
    if not timer.paused and timer.time_left <= 0:
        print("timer finished")
        get_node("TextureProgressBar").hide()
        disabled = false
        timer.paused = true
        pass
