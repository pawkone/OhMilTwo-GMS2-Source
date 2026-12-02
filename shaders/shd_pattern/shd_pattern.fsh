precision highp float;
varying vec2 v_vTexcoord;
varying vec4 v_vColour;
uniform sampler2D uni_a;
uniform vec4 uni_b;
uniform float uni_c;
void main()
{
	vec4 base = v_vColour * texture2D(gm_BaseTexture, v_vTexcoord);
	gl_FragColor = vec4(0.0);
	if (base.a <= 0.01) return;
	for (float y = uni_b.y + uni_c * 0.5; y < uni_b.w; y += uni_c)
	{
		vec4 col = texture2D(uni_a, vec2(uni_b.x, y));
		if (col.a > 0.01 && distance(col.rgb, base.rgb) < 0.01)
		{
			gl_FragColor = vec4(1.0, 1.0, 1.0, base.a);
			return;
		}
	}
}
