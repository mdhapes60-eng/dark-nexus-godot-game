extends Control
var output:=Vector2.ZERO
var dragging:=false
func _gui_input(e):
	if e is InputEventScreenTouch:
		dragging=e.pressed
		if not dragging: output=Vector2.ZERO
	elif e is InputEventScreenDrag and dragging:
		output=((e.position-size*0.5)/50.0).limit_length(1.0)
