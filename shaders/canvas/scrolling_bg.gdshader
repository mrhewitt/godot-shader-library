shader_type canvas_item;

// On a sprite2D:
// Set Texture | Repeat -> Enabled

// how many times texture repeats itself on X and/or Y axis
uniform vec2 tiling = vec2(1.0,1.0);

// horizontal / vertical shift for the vertices for scroll direction
// 0 means no scroll on axis
uniform vec2 offset;


void vertex() {
	UV = UV * tiling + offset * TIME;
}
