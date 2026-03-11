shader_type canvas_item;

// Turns target sprite into a grayscale color hue using a proper grayscaling
// algorithm and maintaining original alpha

void fragment() {
	
	vec4 color = texture(TEXTURE, UV);
	// grayscale color according to BT.601 (Standard Definition): 0.299, 0.587, 0.114
	// to take into account the relative luminosities
	float grayscale = color.r*0.299 + color.g*0.587 + color.g*0.114;
	COLOR = vec4( vec3(grayscale), color.a);
}
