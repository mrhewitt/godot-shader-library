class_name MaterialHelper
## Set of static methods for doing routine material tasks
##
## A quick/dirty start to keep some of work from First Jam worm
## game in a more common place, will be refactored to suck less in future


## Return a new material 
static func get_texture_material( texture: Texture2D ) -> StandardMaterial3D:
	var material: StandardMaterial3D = StandardMaterial3D.new()
	material.albedo_texture = texture
	return material
