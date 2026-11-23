extends Area3D

@onready var prompt_label : Label3D = $InteractText
@onready var sprite : Sprite3D = $".."

func interact():
	print("you picked up this yellow flower!!")
	InventoryHandler._add_item("yellowflowerr")
	sprite.queue_free() # TO DELETE
	get_parent().get_parent().numOfFlowers += 1
	
	
	
func show_prompt():
	prompt_label.visible = true
	
func hide_prompt():
	prompt_label.visible = false

# inventar (aka the freakishly bad inventory system)
	#@export var item_name: String = "weird box"
	#@onready var icon = preload("res://* FILES/Art/eyehover.png")
	#@export var is_stackable: bool = false
