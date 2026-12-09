#version 450
#extension GL_GOOGLE_include_directive : require
#include "header.frag"
#include "../shaders/stochastic.glsl"

layout(location = 0) in vec4 v_color;
layout(location = 1) in vec2 v_tex0;
layout(location = 2) in float v_fog;

// the water's stochastic sampling, 1.2 times as dense as skygfx extended's
void
main(void)
{
	vec4 color = v_color*StochasticTexture(tex0, v_tex0 * 1.2);
	color.rgb = mix(u_fogColor.rgb, color.rgb, v_fog);
	DoAlphaTest(color.a);
	fragColor = color;
}
