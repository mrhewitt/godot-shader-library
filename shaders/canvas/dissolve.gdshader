shader_type canvas_item;

// how far dissolve progresses, 0 : fully gome, 1 : normal appearance
// animate this with tween or player to create the effect in real-time
uniform float dissolve_percent: hint_range(0.0,1.0) = 0.0f;

// Noise texture to use as a sample for determing how the dissolve happens
// Try different noise textures to see different effects
uniform sampler2D noise_texture;

void fragment() {
	vec4 original_color = texture(TEXTURE, UV);
	vec4 final_color = original_color;
	vec4 noise = texture(noise_texture, UV);

	final_color.a = step(dissolve_percent, noise.r) * original_color.a;
	COLOR = final_color;
}
