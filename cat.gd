extends AnimatedSprite2D


# Called when the node enters the scene tree for the first time.
func _ready():
	pass # Replace with function body.


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta):
	pass

const spinning_cat = preload("res://spriteframes/spinning-maxwell-spriteframe.tres")
const tilting_cat = preload("res://spriteframes/tilting-maxwell-spriteframe.tres")

func change_cat(cat_mode):
	if cat_mode == "spin":
		sprite_frames = spinning_cat
		offset = Vector2(0,0)
	elif cat_mode == "tilt":
		sprite_frames = tilting_cat
		offset = Vector2(0,-40)
