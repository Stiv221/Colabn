extends CharacterBody3D

const SPEED = 5.0
const JUMP_VELOCITY = 4.5
const SENSITIVITY = 0.003

# Referencias
@onready var head = $Head
@onready var camera = $Head/Camera3D

# Gravedad del proyecto
var gravity = ProjectSettings.get_setting("physics/3d/default_gravity")

func _ready():
    # Capturar el ratón para comodidad en pruebas de escritorio/navegador
    Input.set_mouse_mode(Input.MOUSE_MODE_CAPTURED)

func _unhandled_input(event):
    # Control de la cámara con el mouse/movimiento táctil
    if event is InputEventMouseMotion:
        rotate_y(-event.relative.x * SENSITIVITY)
        head.rotate_x(-event.relative.y * SENSITIVITY)
        head.rotation.x = clamp(head.rotation.x, deg_to_rad(-89), deg_to_rad(89))

func _physics_process(delta):
    # Aplicar Gravedad
    if not is_on_floor():
        velocity.y -= gravity * delta

    # Manejar Salto
    if Input.is_action_just_pressed("ui_accept") and is_on_floor():
        velocity.y = JUMP_VELOCITY

    # Obtener dirección de entrada
    var input_dir = Input.get_vector("ui_left", "ui_right", "ui_up", "ui_down")
    var direction = (transform.basis * Vector3(input_dir.x, 0, input_dir.y)).normalized()
    
    if direction:
        velocity.x = direction.x * SPEED
        velocity.z = direction.z * SPEED
    else:
        velocity.x = move_toward(velocity.x, 0, SPEED)
        velocity.z = move_toward(velocity.z, 0, SPEED)

    move_and_slide()
