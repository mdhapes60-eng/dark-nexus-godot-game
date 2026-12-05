extends Node2D

# GTA 6 (Alpha Demo in Godot 4.3)
# Controls: WASD to Move, SPACE to 'Steal Car', M to open 'Mini-Map'.

var in_vehicle = false
var speed = 300.0

@onready var player = $Player
@onready var rect = $Player/ColorRect

func _ready():
	print("Loading Vice City... Welcome to GTA 6 (Godot Edition)!")
	print("Controls: WASD to walk, SPACE to enter/exit car mode.")

func _process(delta):
	var direction = Vector2.ZERO
	if Input.is_action_pressed("ui_right") or Input.is_key_pressed(KEY_D):
		direction.x += 1
	if Input.is_action_pressed("ui_left") or Input.is_key_pressed(KEY_A):
		direction.x -= 1
	if Input.is_action_pressed("ui_down") or Input.is_key_pressed(KEY_S):
		direction.y += 1
	if Input.is_action_pressed("ui_up") or Input.is_key_pressed(KEY_W):
		direction.y -= 1
	
	direction = direction.normalized()
	player.position += direction * speed * delta
	
	# Toggle Vehicle Mode (GTA Carjacking feature mockup)
	if Input.is_key_pressed(KEY_SPACE):
		in_vehicle = !in_vehicle
		if in_vehicle:
			speed = 700.0
			rect.color = Color(0.2, 0.2, 0.9, 1) # Sports car blue
			print("Stole a whip! Speed increased.")
		else:
			speed = 300.0
			rect.color = Color(0.8, 0.2, 0.2, 1) # Back to walking
			print("Exited vehicle.")

func _draw():
	# Draw some fake city roads and neon lights
	draw_rect(Rect2(100, 100, 400, 300), Color(0.15, 0.15, 0.15))
	draw_string(ThemeDB.get_default_font(), Vector2(50, 50), "GTA VI: Godot Edition - Press SPACE to Carjack", HORIZONTAL_ALIGNMENT_LEFT, -1, 20, Color.WHITE)