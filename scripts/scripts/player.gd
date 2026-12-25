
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

    var player_visual = MeshInstance3D.new()
    player_visual.mesh = body_mesh
    player_visual.material_override = material
    player_visual.position.y = 1.0
    add_child(player_visual)

    var collision = CollisionShape3D.new()
    var shape = CapsuleShape3D.new()
    shape.radius = 0.5
    shape.height = 2.0
    collision.shape = shape
    collision.position.y = 1.0
    add_child(collision)

func _physics_process(delta):
    var direction = Vector3.ZERO

    if Input.is_key_pressed(KEY_W):
        direction.z -= 1
    if Input.is_key_pressed(KEY_S):
        direction.z += 1
    if Input.is_key_pressed(KEY_A):
        direction.x -= 1
    if Input.is_key_pressed(KEY_D):
        direction.x += 1

    direction = direction.normalized()

    velocity.x = direction.x * speed
    velocity.z = direction.z * speed

    if direction.length() > 0:
        look_at(global_position + direction, Vector3.UP)

    move_and_slide()
    
