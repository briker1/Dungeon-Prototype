shader_type spatial;
render_mode unshaded, fog_disabled;

uniform sampler2D screen_texture : hint_screen_texture;
uniform float pixel_size : hint_range(0.0, 20.0, 1.0) = 16.0;



void vertex() {
	POSITION = vec4(VERTEX.xy,1.0,1.0);
}

void fragment() {
	vec2 tex_size = vec2(textureSize(screen_texture,0));
	vec2 pixelcount = tex_size / (pixel_size * 2.0);
	vec2 pixalated_uv = floor(SCREEN_UV * pixelcount) / pixelcount;
	vec4 color = texture(screen_texture, pixalated_uv);
	ALBEDO = color.rgb;
	
}
