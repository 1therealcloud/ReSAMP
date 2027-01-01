#version 460
#extension GL_GOOGLE_include_directive : require
#ifndef BOUND
#extension GL_EXT_nonuniform_qualifier : require
#endif
// pipe.frag's opaque draws without specular light, env mapped as PIPE_ENV_NORMAL at most, batched (pipe_batch.vert).
// CAR: the vehicles'. BOUND: the textures are tex0 and tex1, white if there's none
#include "pipe.glsl"
#include "header.frag"
#include "../stochastic.glsl"

// the records' flags, keep in sync with CustomPipelinesCommon.cpp
#define BATCH_STOCHASTIC 1u
// CAR: PIPE_ENV_*'s mode from this bit
#define BATCH_ENV_SHIFT 1
// CAR: another mesh's texture may be bound
#define BATCH_NO_TEXTURE 8u

layout(location = 0) in mediump vec4 v_color;
layout(location = 1) in vec2 v_tex0;
#ifdef CAR
layout(location = 2) in vec3 v_tex1;
layout(location = 3) in mediump vec3 v_spec;
#else
layout(location = 2) in vec2 v_tex1;
#endif
layout(location = 4) in mediump float v_fog;
#ifdef BOUND
layout(location = 7) flat in uint v_flags;
#else
layout(location = 7) flat in uvec4 v_texture;
#endif
layout(location = 8) flat in mediump vec4 v_envFactor;

#ifndef BOUND
// librw's set of the ray traced casters' textures, the batched draws' samplers next to them
layout(set = 3, binding = 0) uniform texture2D u_batchTextures[];
layout(set = 3, binding = 1) uniform sampler u_batchSamplers[64];
#endif

void
main(void)
{
	mediump vec4 color = v_color;
#ifdef BOUND
	uint flags = v_flags;
	// skygfx extended samples it 1.2 times as dense
	if((flags & BATCH_STOCHASTIC) != 0u)
		color *= StochasticTexture(tex0, v_tex0 * 1.2);
	else if((flags & BATCH_NO_TEXTURE) == 0u)
		color *= texture(tex0, TEXCOORD(v_tex0));
#else
	// no texture is white
	uint flags = v_texture.w;
	uint t = v_texture.x;
	uint s = v_texture.y & 0xFFFFu;
	if(t != 0xFFFFFFFFu && (flags & BATCH_STOCHASTIC) != 0u){
		// pipe.frag's StochasticTexture, a sampler made here can't be passed. skygfx extended samples it 1.2 times as dense
		vec2 uv = v_tex0 * 1.2;
		vec2 o0, o1, o2;
		vec3 w;
		StochasticGrid(uv, o0, o1, o2, w);
		vec2 dx = vec2(dFdx(uv).x, -dFdx(uv).y);
		vec2 dy = vec2(dFdy(uv).x, -dFdy(uv).y);
		color *= textureGrad(sampler2D(u_batchTextures[nonuniformEXT(t)], u_batchSamplers[nonuniformEXT(s)]),
				vec2(uv.x + o0.x, 1.0 - uv.y - o0.y), dx, dy) * w.x +
			textureGrad(sampler2D(u_batchTextures[nonuniformEXT(t)], u_batchSamplers[nonuniformEXT(s)]),
				vec2(uv.x + o1.x, 1.0 - uv.y - o1.y), dx, dy) * w.y +
			textureGrad(sampler2D(u_batchTextures[nonuniformEXT(t)], u_batchSamplers[nonuniformEXT(s)]),
				vec2(uv.x + o2.x, 1.0 - uv.y - o2.y), dx, dy) * w.z;
	}else if(t != 0xFFFFFFFFu)
		color *= texture(sampler2D(u_batchTextures[nonuniformEXT(t)], u_batchSamplers[nonuniformEXT(s)]), TEXCOORD(v_tex0));
#endif
	mediump float alpha = color.a;
#ifdef CAR
	uint mode = (flags >> BATCH_ENV_SHIFT) & 3u;
	if(mode != 0u){
		vec2 uv = mode == 2u ? v_tex1.xy / v_tex1.z : v_tex1.xy;
#ifdef BOUND
		mediump vec4 env = texture(tex1, TEXCOORD(uv));
#else
		mediump vec4 env = vec4(1.0);
		if(v_texture.z != 0xFFFFFFFFu)
			env = texture(sampler2D(u_batchTextures[nonuniformEXT(v_texture.z)],
				u_batchSamplers[nonuniformEXT(v_texture.y >> 16)]), TEXCOORD(uv));
#endif
		if(mode == 3u)
			color.rgb = mix(color.rgb, env.rgb, v_envFactor.a);
		else
			color.rgb = clamp(color.rgb + env.rgb * v_envFactor.rgb, 0.0, 1.0);
	}
	color.rgb = clamp(color.rgb + v_spec, 0.0, 1.0);
#else
	if(v_envFactor != vec4(0.0)){
#ifdef BOUND
		mediump vec4 env = texture(tex1, TEXCOORD(v_tex1));
#else
		mediump vec4 env = vec4(1.0);
		if(v_texture.z != 0xFFFFFFFFu)
			env = texture(sampler2D(u_batchTextures[nonuniformEXT(v_texture.z)],
				u_batchSamplers[nonuniformEXT(v_texture.y >> 16)]), TEXCOORD(v_tex1));
#endif
		color.rgb = clamp(color.rgb + env.rgb * (v_envFactor.a > 0.5 ? v_color.rgb : v_envFactor.rgb), 0.0, 1.0);
	}
#endif
	color.rgb = mix(u_fogColor.rgb, color.rgb, v_fog);
	DoAlphaTest(alpha);
	fragColor = color;
}
