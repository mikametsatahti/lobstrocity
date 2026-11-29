extends CharacterBody2D

var dragging = false 
var startPos = Vector2(0,0)
var startPeili = Vector2(0,0)
var Eye = 100
var Sea = 0
var Heart = 0
var Magic = 0

# Called when the node enters the scene tree for the first time.
func _ready() -> void:
	startPos = position
	startPeili.x = (1152 + (-2 * position.x))
	startPeili.y = 0
	$Peilipullo.position = startPeili


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	if dragging:
		position = get_global_mouse_position()
		$Peilipullo.position.x = (1152 + (-2 * get_global_mouse_position().x))
		$Peilipullo.position.y = 0
