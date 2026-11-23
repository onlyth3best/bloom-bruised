extends Area3D
@onready var anim : AnimationPlayer = $"../../house/wall10THISONE/AnimationPlayer"
@onready var prompt_label : Label3D = $InteractText
@onready var creak : AudioStreamPlayer3D = $"../../door_creak"
var IsOpen = false
func interact():
	print("you picked up this box!!")
	# InventoryHandler._add_item("A Mysterious Box")
	if !IsOpen:
		anim.play("move")
		creak.play()
		IsOpen = true
		
	elif IsOpen:
		anim.play_backwards("move")
		creak.play()
		IsOpen = false
	
	
func show_prompt():
	prompt_label.visible = true
	
func hide_prompt():
	prompt_label.visible = false
