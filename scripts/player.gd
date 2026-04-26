extends CharacterBody2D

const SPEED = 100.0

const FRAME_W = 96
const FRAME_H = 80
const FRAMES_PER_ANIM = 8

@onready var sprite: AnimatedSprite2D = $AnimatedSprite2D

var last_direction: String = "down"

func _ready() -> void:
	_setup_animations()

func _physics_process(_delta: float) -> void:
	var direction := Input.get_vector("move_left", "move_right", "move_up", "move_down")
	velocity = direction * SPEED
	move_and_slide()
	_update_animation(direction)

func _update_animation(direction: Vector2) -> void:
	if direction.length() > 0.1:
		last_direction = _direction_name(direction)
		sprite.play("run_" + last_direction)
	else:
		sprite.play("idle_" + last_direction)

func _direction_name(direction: Vector2) -> String:
	if abs(direction.x) >= abs(direction.y):
		return "right" if direction.x > 0 else "left"
	else:
		return "down" if direction.y > 0 else "up"

func _setup_animations() -> void:
	var frames := SpriteFrames.new()

	var states := {
		"idle": {"speed": 6, "folder": "idle"},
		"run":  {"speed": 12, "folder": "run"},
	}

	for state_name in states:
		var state = states[state_name]
		for dir_name in ["up", "down", "left", "right"]:
			var anim_name = state_name + "_" + dir_name
			var path = "res://assets/adventurer/%s/%s_%s.png" % [state["folder"], state_name, dir_name]
			var texture = load(path)

			frames.add_animation(anim_name)
			frames.set_animation_speed(anim_name, state["speed"])
			frames.set_animation_loop(anim_name, true)

			for i in range(FRAMES_PER_ANIM):
				var frame_tex = AtlasTexture.new()
				frame_tex.atlas = texture
				frame_tex.region = Rect2(i * FRAME_W, 0, FRAME_W, FRAME_H)
				frames.add_frame(anim_name, frame_tex)

	sprite.sprite_frames = frames
	sprite.play("idle_down")
