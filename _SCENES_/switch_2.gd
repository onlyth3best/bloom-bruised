extends Area3D
@onready var light : AreaLight3D = $"../temp2"
@onready var prompt_label : Label3D = $InteractText
var IsOn = false

func interact():
	print("you picked up this box!!")
	# InventoryHandler._add_item("A Mysterious Box")
	if !IsOn:
		light.visible = true
		IsOn = true
	elif IsOn:
		light.visible = false
		IsOn = false
	
func show_prompt():
	prompt_label.visible = true
	
func hide_prompt():
	prompt_label.visible = false
