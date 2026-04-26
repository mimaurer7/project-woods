extends StaticBody2D

const VARIANTS = [
	{texture = preload("res://assets/trees/tree_pine.tres"),  offset = Vector2(0, -43)},
	{texture = preload("res://assets/trees/tree_round.tres"), offset = Vector2(0, -44)},
	{texture = preload("res://assets/trees/tree_apple.tres"), offset = Vector2(0, -44)},
]

func _ready() -> void:
	var v = VARIANTS[randi() % VARIANTS.size()]
	$Sprite2D.texture = v.texture
	$Sprite2D.offset = v.offset
	var shape = RectangleShape2D.new()
	shape.size = Vector2(28, 16)
	$CollisionShape2D.shape = shape
	$CollisionShape2D.position = Vector2(0, -12)
