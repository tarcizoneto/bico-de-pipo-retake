extends TextureRect


var spin = 0
var velocity = Vector2.ZERO

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	print('voando')
	self.position = Vector2(896, 540)
	self.scale = Vector2.ONE * randf_range(0.8,2)
	
	velocity = Vector2(randf_range(-960, 960), randf_range(-1080, -420))
	spin = randf_range(-4.0, 4.0)
	
	var tweenModulate = create_tween()
	tweenModulate.tween_property(self, "modulate:a", 0.0, randf_range(.5,1.5))
	tweenModulate.tween_callback(queue_free)
	
	
	
	
	


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	velocity.y += 1000 * delta
	position += velocity * delta
	rotation += spin * delta
