
extends CanvasLayer
class_name TouchControls

var joystick_active = false
var joystick_direction = Vector2.ZERO
var joystick_origin = Vector2(130, 500)
var joystick_radius = 65.0

func _ready():
    create_button("PASSER", Vector2(-230, -145), "pass")
    create_button("TIRER", Vector2(-100, -90), "shoot")
    create_button("SPRINT", Vector2(-100, -210), "sprint")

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
        if event.position.x < 260:
            joystick_active = event.pressed
            if joystick_active:
                update_joystick(event.position)
            else:
                release_joystick()

    elif event is InputEventScreenDrag:
        if joystick_active and event.position.x < 260:
            update_joystick(event.position)

func update_joystick(pos):
    joystick_direction = (pos - joystick_origin).limit_length(joystick_radius) / joystick_radius

    Input.action_release("move_left")
    Input.action_release("move_right")
    Input.action_release("move_up")
    Input.action_release("move_down")

    if joystick_direction.x < -0.2:
        Input.action_press("move_left")
    if joystick_direction.x > 0.2:
        Input.action_press("move_right")
    if joystick_direction.y < -0.2:
        Input.action_press("move_up")
    if joystick_direction.y > 0.2:
        Input.action_press("move_down")

func release_joystick():
    joystick_direction = Vector2.ZERO
    for action in ["move_left", "move_right", "move_up", "move_down"]:
        Input.action_release(action)
        
