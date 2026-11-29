extends Area2D

# INITIAL SCORE
var Eye = -3
var Sea = -4
var Heart = 2
var Magic = 4

# Write the initial stats on the scoreboard
func _ready() -> void:
	%Eye_label.text = str(Eye)
	%Sea_label.text = str(Sea)
	%Heart_label.text = str(Heart)
	%Magic_label.text = str(Magic)


# Called every frame. 'delta' is the elapsed time since the previous frame.
func _process(delta: float) -> void:
	pass


func _on_body_entered(body: Node2D) -> void:
	Eye += body.Eye
	%Eye_label.text = str(Eye)
	Sea += body.Sea
	%Sea_label.text = str(Sea)
	Heart += body.Heart
	%Heart_label.text = str(Heart)
	Magic += body.Magic
	%Magic_label.text = str(Magic)
	body.queue_free()
