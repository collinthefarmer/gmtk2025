extends CharacterBody3D
class_name Player

const MAX_SPEED = Vector3(10, 10, 10)
const MAX_SPEED_SQ = 100

@export
var dir_change_factor: float = 100.

@export
var speed: float = 100.

@export_range(0, 1, .01)
var friction: float = 0.7

# ---

var move_direction: Vector3 = Vector3.ZERO

# ---

func _process(delta: float) -> void:
    var input_dir = self._get_input_direction()
    if input_dir != Vector3.ZERO:
        self.move_direction = lerp(
            self.move_direction,
            input_dir,
            min(self.dir_change_factor * delta, 1)
        ).normalized()
    else:
        self.move_direction = Vector3.ZERO

func _physics_process(delta: float) -> void:
    var friction_amt = clamp((
        self.velocity.length_squared() / MAX_SPEED_SQ
    ), 0, 1)

    var next_vel = self.velocity * friction_amt
    if self.move_direction != Vector3.ZERO:
        next_vel += (
            self.move_direction *
            self.speed *
            delta
        )

    self.velocity = next_vel
    self.move_and_slide()

# ---

func _get_input_direction():
    return (
        Vector3.BACK * Input.get_axis("move_up", "move_down") +
        Vector3.RIGHT * Input.get_axis("move_left", "move_right")
    ).normalized()
