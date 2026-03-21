shader_type canvas_item;

// Give a noise texture and a color gradients creates a fire effect
// Creates general fire is sprite is a noise texture itself or otherwise
// has a sort of flame effect mask on sprite

uniform sampler2D texture_2: repeat_enable;
uniform sampler2D color_texture;

uniform vec2 scroll_1 = vec2(0.03,0.1);
uniform vec2 scroll_2 = vec2(0.06,0.2);

void fragment() {
	float texture_color_1 = texture(TEXTURE,UV + scroll_1 * TIME).r;
	float texture_color_2 = texture(texture_2,UV + scroll_2 * TIME).r;
	float energy = texture_color_1 * texture_color_2 - (1.0 - UV.y) * 0.5;
	
	vec4 color = texture(color_texture, vec2(energy));
	COLOR = color;
}

