shader_type spatial;

uniform vec4 rarity_color : source_color;

void vertex() {
}

void fragment() {
	float pulse = sin(TIME * 3.0) * 0.5 + 0.5;
	ALBEDO *= rarity_color.rgb;
	EMISSION = rarity_color.rgb * pulse;
}

//void light() {
//	// Called for every pixel for every light affecting the material.
//	// Uncomment to replace the default light processing function with this one.
//}
