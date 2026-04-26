extends Node2D

@onready var tile_map: TileMapLayer = $TileMapLayer

const GROUND_TILE = Vector2i(0, 0)
const WORLD_RADIUS = 100

func _ready() -> void:
	_setup_tile(GROUND_TILE)
	_generate_ground()

func _setup_tile(coords: Vector2i) -> void:
	var source = tile_map.tile_set.get_source(0) as TileSetAtlasSource
	if not source.has_tile(coords):
		source.create_tile(coords)

func _generate_ground() -> void:
	for x in range(-WORLD_RADIUS, WORLD_RADIUS):
		for y in range(-WORLD_RADIUS, WORLD_RADIUS):
			tile_map.set_cell(Vector2i(x, y), 0, GROUND_TILE)
