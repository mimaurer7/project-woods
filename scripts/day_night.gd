extends CanvasModulate

@export var day_length_seconds: float = 120.0

const COLOR_NIGHT = Color(0.2, 0.25, 0.45)
const COLOR_SUNRISE = Color(1.0, 0.7, 0.5)
const COLOR_NOON = Color(1.0, 1.0, 1.0)
const COLOR_SUNSET = Color(1.0, 0.5, 0.4)

var time_of_day: float = 0.5

func _process(delta: float) -> void:
	time_of_day = fmod(time_of_day + delta / day_length_seconds, 1.0)
	color = _color_for_time(time_of_day)

func _color_for_time(t: float) -> Color:
	if t < 0.25:
		return COLOR_NIGHT.lerp(COLOR_SUNRISE, t / 0.25)
	elif t < 0.5:
		return COLOR_SUNRISE.lerp(COLOR_NOON, (t - 0.25) / 0.25)
	elif t < 0.75:
		return COLOR_NOON.lerp(COLOR_SUNSET, (t - 0.5) / 0.25)
	else:
		return COLOR_SUNSET.lerp(COLOR_NIGHT, (t - 0.75) / 0.25)
