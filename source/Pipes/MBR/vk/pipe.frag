#version 450
#extension GL_GOOGLE_include_directive : require
// vulkan version of s_pipeFragSrc in CustomPipelinesCommon.cpp
#include "pipe.glsl"
#include "header.frag"
#ifdef STOCHASTIC
#include "../../../Renderer/shaders/stochastic.glsl"
#endif

layout(location = 0) in vec4 v_color;
layout(location = 1) in vec2 v_tex0;
layout(location = 2) in vec3 v_tex1;
layout(location = 3) in vec3 v_spec;
layout(location = 4) in float v_fog;

void
main(void)
{
#ifdef STOCHASTIC
	// skygfx extended samples it 1.2 times as dense
	vec4 color = v_color * StochasticTexture(tex0, v_tex0 * 1.2);
#else
	vec4 color = v_color * texture(tex0, TEXCOORD(v_tex0));
#endif
	int mode = int(u_pipeEnv.x);
	if(mode != 0){
		vec2 uv = mode == 2 ? v_tex1.xy / v_tex1.z : v_tex1.xy;
		vec4 env = texture(tex1, TEXCOORD(uv));
		if(mode == 3)
			color.rgb = mix(color.rgb, env.rgb, u_pipeEnvFactor.a);
		else
			color.rgb = clamp(color.rgb + env.rgb * (u_pipeEnv.y > 0.5 ? v_color.rgb : u_pipeEnvFactor.rgb), 0.0, 1.0);
	}
	color.rgb = clamp(color.rgb + v_spec, 0.0, 1.0);
	color.rgb = mix(u_fogColor.rgb, color.rgb, v_fog);
	DoAlphaTest(color.a);
	fragColor = color;
}
