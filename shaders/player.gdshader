shader_type canvas_item;

uniform float glow_intensity : hint_range(0.0, 2.0) = 0.5;
uniform vec4 glow_color : source_color = vec4(0.0, 0.8, 1.0, 1.0);
uniform float pulse_speed : hint_range(0.1, 5.0) = 2.0;

void fragment() {
	vec4 col = texture(TEXTURE, UV);
	if (col.a > 0.0) {
		float pulse = (sin(TIME * pulse_speed) * 0.5 + 0.5) * glow_intensity;
		col.rgb += glow_color.rgb * pulse;
	}
	COLOR = col;
}
