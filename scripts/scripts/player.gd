
extends CharacterBody3D

@export var speed: float = 7.0
@export var jersey_color: Color = Color.BLUE

func _ready():
    name = "Football Player"

    var body_mesh = CapsuleMesh.new()
    body_mesh.radius = 0.5
    body_mesh.height = 2.0

    var material = StandardMaterial3D.new()
    material.albedo_color = jersey_color

    var visual = MeshInstance3D.new()
    visual.mesh = body_mesh
    visual.material_override = material
    visual.position.y = 1.0
    add_child(visual)

    var collision = CollisionShape3D.new()
    var shape = CapsuleShape3D.new()
    shape.radius = 0.5
    shape.height = 2.0
    collision.shape = shape
    collision.position.y = 1.0
    add_child(collision)

func _physics_process(delta):
    var direction = Vector3.ZERO

    if Input.is_action_pressed("move_up") or Input.is_key_pressed(KEY_W):
        direction.z -= 1
    if Input.is_action_pressed("move_down") or Input.is_key_pressed(KEY_S):
        direction.z += 1
    if Input.is_action_pressed("move_left") or Input.is_key_pressed(KEY_A):
        direction.x -= 1
    if Input.is_action_pressed("move_right") or Input.is_key_pressed(KEY_D):
        direction.x += 1

    direction = direction.normalized()
    velocity.x = direction.x * speed
    velocity.z = direction.z * speed

    if direction.length() > 0:
        look_at(global_position + direction, Vector3.UP)

    move_and_slide()
