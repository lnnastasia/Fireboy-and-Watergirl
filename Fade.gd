extends CanvasLayer

signal faded_out

func fade_out():
	var tween = create_tween()
	tween.tween_property($ColorRect, "self_modulate:a", 1.0, 0.5)
	tween.tween_callback(func(): faded_out.emit())

func fade_in():
	$ColorRect.self_modulate.a = 1.0
	var tween = create_tween()
	tween.tween_property($ColorRect, "self_modulate:a", 0.0, 0.5)
