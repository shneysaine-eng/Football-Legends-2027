
extends Node3D

var grass: StandardMaterial3D
var white: StandardMaterial3D
var ball_material: StandardMaterial3D

func _ready():
    grass = StandardMaterial3D.new()
    grass.albedo_color = Color(0.08, 0.38, 0.12)

    white = StandardMaterial3D.new()
    white.albedo_color = Color.WHITE

    ball_material = StandardMaterial3D.new()
    ball_material.albedo_color = Color.WHITE

    create_pitch()
    create_ball()
    create_goals()
    create_player()
    create_camera()
    create_light()
    create_touch_controls()

func add_box(label, size, pos, material):
    var obj = MeshInstance3D.new()
    obj.name = label
    var mesh = BoxMesh.new()
    mesh.size = size
    obj.mesh = mesh
    obj.position = pos
    obj.material_override = material
    add_child(obj)

func create_pitch():
    add_box("Football Field", Vector3(60, 0.2, 40),
        Vector3(0, -0.1, 0), grass)

    add_box("Top Line", Vector3(60, 0.05, 0.15),
        Vector3(0, 0.02, -20), white)
    add_box("Bottom Line", Vector3(60, 0.05, 0.15),
        Vector3(0, 0.02, 20), white)
    add_box("Left Line", Vector3(0.15, 0.05, 40),
        Vector3(-30, 0.02, 0), white)
    add_box("Right Line", Vector3(0.15, 0.05, 40),
        Vector3(30, 0.02, 0), white)
    add_box("Center Line", Vector3(0.15, 0.05, 40),
        Vector3(0, 0.02, 0), white)

func create_ball():
    var obj = MeshInstance3D.new()
    obj.name = "Football"
    var sphere = SphereMesh.new()
    sphere.radius = 0.45
    sphere.height = 0.9
    obj.mesh = sphere
    obj.position = Vector3(0, 0.55, 0)
    obj.material_override = ball_material
    add_child(obj)

func create_goals():
    for side in [-1, 1]:
        var x = side * 30.0
        for z in [-3.5, 3.5]:
            add_box("Goal Post", Vector3(0.2, 3, 0.2),
                Vector3(x, 1.5, z), white)
        add_box("Goal Crossbar", Vector3(0.2, 0.2, 7),
            Vector3(x, 3, 0), white)

func create_player():
    var player_script = load("res://scripts/player.gd")
    var player = CharacterBody3D.new()
    player.set_script(player_script)
    player.position = Vector3(-5, 0, 0)
    add_child(player)

func create_camera():
    var camera = Camera3D.new()
    camera.position = Vector3(0, 25, 35)
    camera.look_at(Vector3.ZERO, Vector3.UP)
    camera.current = true
    add_child(camera)

func create_light():
    var light = DirectionalLight3D.new()
    light.rotation_degrees = Vector3(-55, -25, 0)
    light.shadow_enabled = true
    add_child(light)

func create_touch_controls():
    var controls_script = load("res://scripts/touch_controls.gd")
    var controls = CanvasLayer.new()
    controls.set_script(controls_script)
    add_child(controls)
