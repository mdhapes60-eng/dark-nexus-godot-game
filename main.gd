extends CharacterBody3D

const SPEED = 8.0
const JUMP_VELOCITY = 5.0
const GRAVITY = ProjectSettings.get_setting("physics/3d/default_gravity")

var velocity: Vector3 = Vector3.ZERO

onready var anim_player: AnimationPlayer = $AnimationPlayer

func _physics_process(delta: float) -> void:
    var direction: float = 0.0
    if Input.is_action_pressed("move_left"):
        direction -= 1.0
    if Input.is_action_pressed("move_right"):
        direction += 1.0

    # Horizontal movement
    velocity.x = direction * SPEED

    # Apply gravity
    if not is_on_floor():
        velocity.y -= GRAVITY * delta
    else:
        if Input.is_action_just_pressed("jump"):
            velocity.y = JUMP_VELOCITY
            if anim_player.has_animation("jump"):
                anim_player.play("jump")
        else:
            # Play run or idle
            if direction != 0.0:
                if anim_player.has_animation("run"):
                    anim_player.play("run")
            else:
                if anim_player.has_animation("idle"):
                    anim_player.play("idle")

    # Attack
    if Input.is_action_just_pressed("attack"):
        if anim_player.has_animation("attack"):
            anim_player.play("attack")

    # Move the character
    velocity = move_and_slide(velocity, Vector3.UP)

    # Face the movement direction (flip mesh on X)
    if direction != 0.0:
        var mesh: MeshInstance3D = $MeshInstance3D
        var current_scale: Vector3 = mesh.scale
        current_scale.x = abs(current_scale.x) * sign(direction)
        mesh.scale = current_scale