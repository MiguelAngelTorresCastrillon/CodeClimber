shader_type canvas_item;

uniform float dissolve : hint_range(0.0, 1.0) = 0.0;

void fragment() {
	vec4 col = texture(TEXTURE, UV);
	float noise = fract(sin(dot(UV, vec2(127.1, 311.7))) * 43758.5453);
	if (noise < dissolve) {
		discard;
	}
	col.a *= 1.0 - dissolve;
	COLOR = col;
}
