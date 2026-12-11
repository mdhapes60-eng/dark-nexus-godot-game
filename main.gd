extends Node3D
@onready var wolf=$Wolf
@onready var cam=$Camera3D
@onready var joy=$HUD/Joystick
@onready var hp_lbl=$HUD/TopBar/HP
@onready var xp_lbl=$HUD/TopBar/XP
var xp:=0
var hp:=100
var speed:=8.5
func _physics_process(delta):
	var dir=Vector3(joy.output.x,0,joy.output.y)
	if Input.is_action_pressed("ui_left"): dir.x-=1
	if Input.is_action_pressed("ui_right"): dir.x+=1
	if Input.is_action_pressed("ui_up"): dir.z-=1
	if Input.is_action_pressed("ui_down"): dir.z+=1
	if dir.length()>0.1:
		dir=dir.normalized()
		wolf.position+=dir*speed*delta
		wolf.look_at(wolf.position+dir,Vector3.UP)
	cam.position=cam.position.lerp(wolf.position+Vector3(0,6,10),6.0*delta)
	cam.look_at(wolf.position+Vector3(0,1,0))
func _on_attack_pressed():
	xp+=25
	xp_lbl.text="XP: "+str(xp)
	hp_lbl.text="HP: "+str(hp)+"%"
