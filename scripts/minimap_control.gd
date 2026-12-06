class_name CircularMinimap
extends Control

var gps_active: bool = true


func _init() -> void:
	custom_minimum_size = Vector2(150, 150)
	mouse_filter = Control.MOUSE_FILTER_STOP


func set_gps_active(active: bool) -> void:
	gps_active = active
	queue_redraw()


func _draw() -> void:
	var center := size * 0.5
	var radius := minf(size.x, size.y) * 0.5 - 3.0
	if radius <= 4.0:
		return

	# Outer dark shadow & ring
	draw_circle(center, radius + 3.0, Color(0.05, 0.08, 0.08, 0.85))
	draw_circle(center, radius, Color(0.39, 0.43, 0.25, 1.0)) # Terrain olive/tan base

	# Coastline / river blue arc clipped inside circle
	var water_pts := PackedVector2Array()
	var steps := 24
	for i in range(steps + 1):
		var ang := lerpf(-0.95, 1.45, float(i) / float(steps))
		water_pts.append(center + Vector2(cos(ang), sin(ang)) * (radius - 2.0))
	water_pts.append(center + Vector2(radius * 0.38, radius * 0.72))
	water_pts.append(center + Vector2(radius * 0.55, 0.0))
	water_pts.append(center + Vector2(radius * 0.25, -radius * 0.68))
	draw_colored_polygon(water_pts, Color(0.09, 0.38, 0.72, 0.95))

	# City blocks / streets
	draw_line(center + Vector2(-radius * 0.75, -radius * 0.15), center + Vector2(radius * 0.35, -radius * 0.15), Color(0.24, 0.25, 0.23, 0.9), 4.0)
	draw_line(center + Vector2(-radius * 0.25, -radius * 0.78), center + Vector2(-radius * 0.12, radius * 0.65), Color(0.24, 0.25, 0.23, 0.9), 4.0)

	# GPS Blue Route Line (like reference)
	if gps_active:
		draw_line(center + Vector2(0, -10), center + Vector2(radius * 0.25, -radius * 0.88), Color(0.18, 0.52, 0.98, 1.0), 5.0, true)

	# Property / Business square blips (brown squares with black border matching print)
	var blips: Array[Vector2] = [
		Vector2(-24, -18), Vector2(-10, -24), Vector2(-42, -6),
		Vector2(-46, 6), Vector2(-38, 18), Vector2(-16, 12), Vector2(14, -4)
	]
	for b in blips:
		var pos: Vector2 = center + b
		draw_rect(Rect2(pos - Vector2(5, 5), Vector2(10, 10)), Color(0.08, 0.08, 0.08, 1.0))
		draw_rect(Rect2(pos - Vector2(3.5, 3.5), Vector2(7, 7)), Color(0.45, 0.25, 0.12, 1.0))

	# Red target triangle on bottom-left rim
	var tri := PackedVector2Array([
		center + Vector2(-radius * 0.58, radius * 0.42),
		center + Vector2(-radius * 0.70, radius * 0.62),
		center + Vector2(-radius * 0.46, radius * 0.62),
	])
	draw_colored_polygon(tri, Color(0.88, 0.16, 0.16, 1.0))

	# Center white player teardrop arrow
	var player_arrow := PackedVector2Array([
		center + Vector2(-2, -10),
		center + Vector2(6, 5),
		center + Vector2(-1, 8),
		center + Vector2(-8, 3),
	])
	draw_colored_polygon(player_arrow, Color(0.1, 0.1, 0.1, 1.0))
	var player_inner := PackedVector2Array([
		center + Vector2(-1.5, -7.5),
		center + Vector2(4.2, 3.8),
		center + Vector2(-1, 6.0),
		center + Vector2(-6.0, 2.5),
	])
	draw_colored_polygon(player_inner, Color(0.98, 0.98, 0.98, 1.0))

	# Crisp outer border ring
	draw_arc(center, radius, 0.0, TAU, 48, Color(0.16, 0.18, 0.18, 0.95), 3.0, true)
	draw_arc(center, radius - 1.5, 0.0, TAU, 48, Color(0.55, 0.60, 0.58, 0.35), 1.0, true)
