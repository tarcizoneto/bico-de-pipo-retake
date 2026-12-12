extends Node2D


# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	var map_limits = $TileMapLayer.get_used_rect()
	var map_cellsize = $TileMapLayer.tile_set.tile_size
	$Pipo/Camera2D.limit_left = map_limits.position.x * map_cellsize.x
	$Pipo/Camera2D.limit_right = map_limits.end.x * map_cellsize.x
	$Pipo/Camera2D.limit_top = map_limits.position.y * map_cellsize.y
	$Pipo/Camera2D.limit_bottom = map_limits.end.y * map_cellsize.y


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if visible:
		pass
	else:
		$Pipo/Camera2D.enabled = true
