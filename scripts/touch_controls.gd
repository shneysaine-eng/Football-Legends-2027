
extends CanvasLayer
class_name TouchControls

var joystick_active := false
var joystick_origin := Vector2.ZERO
var joystick_direction := Vector2.ZERO
var joystick_radius := 65.0
var joystick_id := -1

func _ready():
    create_button("PASSER", Vector2(-230, -145), "pass")
    create_button("TIRER", Vector2(-110, -90), "shoot")
    create_button("SPRINT", Vector2(-110, -210), "sprint")

func create_button(label_text, offset, action):
    var button = Button.new()
    button.text = label_text
    button.custom_minimum_size = Vector2(105, 65)
    button.anchor_left = 1
    button.anchor_right = 1
    button.anchor_top = 1
    button.anchor_bottom = 1
    button.offset_left = offset.x
    button.offset_right = offset.x + 105
    button.offset_top = offset.y
    button.offset_bottom = offset.y + 65

    button.button_down.connect(func():
        Input.action_press(action)
    )

    button.button_up.connect(func():
        Input.action_release(action)
    )

    add_child(button)

func _input(event):
    if event is InputEventScreenTouch:
        if event.pressed and event.position.x < 260 and not joystick_active:
            joystick_active = true
            joystick_id = event.index
            joystick_origin = event.position
            update_joystick(event.position)

        elif not event.pressed and event.index == joystick_id:
            release_joystick()

    elif event is InputEventScreenDrag:
        if joystick_active and event.index == joystick_id:
            update_joystick(event.position)

func update_joystick(pos):
    joystick_direction = (pos - joystick_origin).limit_length(joystick_radius) / joystick_radius

    set_action("move_left", joystick_direction.x < -0.2)
    set_action("move_right", joystick_direction.x > 0.2)
    set_action("move_up", joystick_direction.y < -0.2)
    set_action("move_down", joystick_direction.y > 0.2)

func set_action(action, active):
    if active:
        if not Input.is_action_pressed(action):
            Input.action_press(action)
    else:
        Input.action_release(action)

func release_joystick():
    joystick_active = false
    joystick_id = -1
    joystick_direction = Vector2.ZERO

    for action in ["move_left", "move_right", "move_up", "move_down"]:
        Input.action_release(action)
