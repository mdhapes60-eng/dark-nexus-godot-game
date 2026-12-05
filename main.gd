extends Node2D

var player_pos = Vector2(576, 324)
var player_rot = 0.0
var player_speed = 250.0
var score = 0

var bullets = []
var pedestrians = []
var bullet_speed = 600.0

func _ready():
	_spawn_pedestrians()

func _process(delta):
	# Player Movement (Top-down GTA style)
	var dir = Vector2.ZERO
	if Input.is_key_pressed(KEY_W) or Input.is_key_pressed(KEY_UP):
		dir.y -= 1
	if Input.is_key_pressed(KEY_S) or Input.is_key_pressed(KEY_DOWN):
		dir.y += 1
	if Input.is_key_pressed(KEY_A) or Input.is_key_pressed(KEY_LEFT):
		dir.x -= 1
	if Input.is_key_pressed(KEY_D) or Input.is_key_pressed(KEY_RIGHT):
		dir.x += 1
	
	if dir != Vector2.ZERO:
		dir = dir.normalized()
		player_pos += dir * player_speed * delta
		# Keep player in screen bounds
		player_pos.x = clamp(player_pos.x, 20, 1132)
		player_pos.y = clamp(player_pos.y, 20, 628)

	# Look at mouse
	var mouse_pos = get_global_mouse_position()
	player_rot = (mouse_pos - player_pos).angle()

	# Shoot
	if Input.is_action_just_pressed("ui_text_submit") or Input.is_mouse_button_pressed(MOUSE_BUTTON_LEFT):
		# Cooldown or simple single shot limit can be added, but let's fire instantly
		var b_dir = Vector2(cos(player_rot), sin(player_rot))
		bullets.append({"pos": player_pos + b_dir * 25, "dir": b_dir})

	# Update Bullets
	for i in range(bullets.size() - 1, -1, -1):
		bullets[i].pos += bullets[i].dir * bullet_speed * delta
		# Remove if out of bounds
		if bullets[i].pos.x < 0 or bullets[i].pos.x > 1152 or bullets[i].pos.y < 0 or bullets[i].pos.y > 648:
			bullets.remove_at(i)
			continue
		
		# Check collision with pedestrians
		var hit = false
		for j in range(pedestrians.size() - 1, -1, -1):
			if bullets[i].pos.distance_to(pedestrians[j]) < 15:
				pedestrians.remove_at(j)
				score += 100
				$UILayer/ScoreLabel.text = "SCORE: " + str(score)
				hit = true
				break
				
		# Respawn pedestrian if needed to keep game alive
		if pedestrians.size() < 5:
			pedestrians.append(Vector2(randf_range(100, 1052), randf_range(100, 548)))
			
		if hit:
			bullets.remove_at(i)

	queue_redraw()

func _spawn_pedestrians():
	for i in range(8):
		pedestrians.append(Vector2(randf_range(100, 1052), randf_range(100, 548)))

func _draw():
	# Draw Pedestrians (GTA 1 style tiny circles/squares)
	for p in pedestrians:
		draw_circle(p, 10, Color(0.8, 0.2, 0.2))
		# Draw tiny head direction
		draw_circle(p + Vector2(5, 0), 3, Color(0.9, 0.7, 0.5))

	# Draw Bullets
	for b in bullets:
		draw_circle(b.pos, 3, Color(1, 1, 0))

	# Draw Player (GTA 1 top-down character)
	var p_matrix = Transform2D()
	p_matrix.origin = player_pos
	p_matrix = p_matrix.rotated(player_rot)
	
	draw_set_transform_matrix(p_matrix)
	# Body (Blue shirt, beige pants)
	draw_rect(Rect2(-12, -10, 24, 20), Color(0.2, 0.4, 0.8))
	# Head
	draw_circle(Vector2(4, 0), 6, Color(0.9, 0.7, 0.5))
	# Gun barrel
	draw_rect(Rect2(4, -3, 12, 4), Color(0.3, 0.3, 0.3))
	draw_set_transform_matrix(Transform2D())