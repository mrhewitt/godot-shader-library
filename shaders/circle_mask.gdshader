shader_type canvas_item;

// Masks a sprite only portion iside the circle radius can be seen
// works best on square textures, non-square will produce elliptical effect

// Radius of visible mask, 0 is nothing visible, 0.5 is a circle that filles entire surface
uniform float mask_radius: hint_range(0.0,1.0) = 0.4;
	
void fragment() {
	float percent = 1.0 - step( mask_radius, distance(UV,vec2(0.5)) );
	COLOR.a *= percent;
}
