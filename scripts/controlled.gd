extends Node2D

var speed: float = 0
var max_speed: float = 500
@onready var sprite: Sprite2D = get_node("shipArea/ShipSprite/shield")
@onready var fire: Sprite2D = get_node("shipArea/SpriteFire")

func _process(delta):
	var label:Label = get_node("posiotionLaybel")
	var sprite:Area2D = get_node("shipArea")
	label.text = "Position %v" % sprite.position
 
	if Input.is_action_pressed("ui_left"):
		sprite.rotation -= 0.1
	if Input.is_action_pressed("ui_right"):
		sprite.rotation += 0.1
	if Input.is_action_pressed("ui_up"):
		speed += 5
		if speed > max_speed:
			speed = max_speed
	if Input.is_action_pressed("ui_down"):
		speed -= 5
		if speed < 0:
			speed = 0
	var x = 0.1 * cos(sprite.rotation+PI/2)
	var y = 0.1 * sin(sprite.rotation + PI/2)
	sprite.position += speed * delta * Vector2(x,y).normalized()
	if speed == 0:
		fire.visible = 0
	if speed > 0:
		fire.visible = 1
		fire.scale = Vector2(speed/600, speed/600)
		
	
func damage():
	sprite.visible = false
