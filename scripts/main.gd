extends Node2D

@onready var player = get_node("Player")
@onready var playerArea = get_node("Player/shipArea")
@onready var obstacle = get_node("Obstacle/asteroidArea")
@onready var enemy = get_node("Enemy")

func _ready() -> void:
	obstacle.damaged.connect(player.damage)
	
	# enemy.apply_force(Vector2(-300, 500))
	
func _process(_delta: float) -> void:
	#enemy.flee(playerArea.global_position)
	enemy.seek(playerArea.global_position)
