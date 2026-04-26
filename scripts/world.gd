extends Node2D

@onready var tile_map: TileMapLayer = $TileMapLayer

const GROUND_TILE = Vector2i(0, 0)
const WORLD_RADIUS = 100
const TREE_SCENE = preload("res://scenes/tree.tscn")
const TREE_COUNT = 300

func _ready() -> void:
	_setup_tile(GROUND_TILE)
	_generate_ground()
	_spawn_trees()

func _setup_tile(coords: Vector2i) -> void:
	var source = tile_map.tile_set.get_source(0) as TileSetAtlasSource
	if not source.has_tile(coords):
		source.create_tile(coords)

func _generate_ground() -> void:
	for x in range(-WORLD_RADIUS, WORLD_RADIUS):
		for y in range(-WORLD_RADIUS, WORLD_RADIUS):
			tile_map.set_cell(Vector2i(x, y), 0, GROUND_TILE)

func _spawn_trees() -> void:
	var rng = RandomNumberGenerator.new()
	rng.seed = 42
	for i in range(TREE_COUNT):
		var gx = rng.randi_range(-WORLD_RADIUS + 5, WORLD_RADIUS - 5)
		var gy = rng.randi_range(-WORLD_RADIUS + 5, WORLD_RADIUS - 5)
		if abs(gx) < 10 and abs(gy) < 10:
			continue
		var pos = tile_map.map_to_local(Vector2i(gx, gy))
		var tree = TREE_SCENE.instantiate()
		tree.position = pos
		add_child(tree)
