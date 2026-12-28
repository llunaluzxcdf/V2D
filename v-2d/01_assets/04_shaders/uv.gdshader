shader_type canvas_item;
uniform sampler2D mask;

void fragment() {
	COLOR = texture(TEXTURE, UV);

	vec2 muv = UV;
	//muv.y = 1.0 - muv.y; //se da la vuelta
	//COLOR.a = texture(mask, muv).r;
	COLOR.a = in vec3 LIGHT_POSITION

}
