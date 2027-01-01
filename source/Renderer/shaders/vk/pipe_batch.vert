#version 460
#extension GL_GOOGLE_include_directive : require
#ifndef BOUND
#extension GL_EXT_buffer_reference : require
#extension GL_EXT_buffer_reference_uvec2 : require
#endif
// pipe.vert's opaque draws without specular light or wind, env mapped as PIPE_ENV_NORMAL at most, batched: the world matrix, material and
// lights are the draw's record (rw::vk::batchAtomic). CAR: the vehicles', also env mapped as PIPE_ENV_NORMAL_XFORM and
// PIPE_ENV_UV1_BLEND and with specular light (rw::vk::batchMesh). DEPTH: only what pipe_batch_depth.frag needs
// BOUND: without descriptor indexing, the textures and lights are bound for the draws and the record is the instance's
// attributes (rw::vk::batchBindsTextures). MERGED: BOUND's, a vehicle's meshes are one draw, the record is the vertex's
// (rw::vk::batchGroup)
#ifdef MERGED
#define NO_BONES
#endif
#include "pipe.glsl"
#ifdef BOUND
#define DIRECTIONALS
#define POINTLIGHTS
#define SPOTLIGHTS
#endif
#include "header.vert"

layout(location = ATTRIB_POS) in vec3 in_pos;

layout(location = 0) out vec4 v_color;
layout(location = 1) out vec2 v_tex0;
#ifdef DEPTH
// the texture's and the sampler's slots
layout(location = 2) flat out uvec2 v_slots;
#else
#ifdef CAR
layout(location = 2) out vec3 v_tex1;
layout(location = 3) out vec3 v_spec;
#else
layout(location = 2) out vec2 v_tex1;
#endif
layout(location = 4) out float v_fog;
// the texture's, the samplers' (the env map's <<16) and the env map's slots, BATCH_* flags
#ifdef BOUND
layout(location = 7) flat out uint v_flags;
#else
layout(location = 7) flat out uvec4 v_texture;
#endif
layout(location = 8) flat out vec4 v_envFactor;
#endif

// keep in sync with librw's vkstate.cpp
struct BatchDraw
{
	mat4 world;	// CAR: the last row is the env map's scale and offset
	vec4 matColor;
	vec4 surfProps;	// ambient, diffuse in z. CAR: the specular light and its power in y and w
	uvec4 slots;	// light set (BATCH_* flags <<24), texture, samplers, env map
	vec4 envFactor;	// rgb, a: 1 the lit colour's. 0 no env map
};
#ifdef MERGED
struct MergeRecord
{
	vec4 world[3];	// right, up and at, the position in w
	uint color;
	uint surfProps0, surfProps1;	// halves: ambient, specular, diffuse, its power
	uint flags;	// BATCH_*, the textures' places in the draw's set from bits 8 and 12
	uvec2 envFactor;
	uvec2 envXform;
};
// in the bones' place, as many as fit in 16 kb
layout(std140, set = 0, binding = 3) uniform Merged
{
	MergeRecord u_merged[204];
};
#define BATCH_AMBIENT u_ambLight
#elif defined(BOUND)
layout(location = 8) in mat4 i_world;
layout(location = 12) in vec4 i_matColor;
layout(location = 13) in vec4 i_surfProps;
layout(location = 14) in uvec4 i_slots;
layout(location = 15) in vec4 i_envFactor;
#define BATCH_DRAW BatchDraw(i_world, i_matColor, i_surfProps, i_slots, i_envFactor)
#define BATCH_AMBIENT u_ambLight
#else
layout(buffer_reference, std430, buffer_reference_align = 16) readonly buffer BatchDraws
{
	BatchDraw d[];
};
#define BATCH_DRAW BatchDraws(u_batchAddr.xy).d[gl_InstanceIndex]
#define BATCH_AMBIENT BATCH_LIGHTS(s).ambLight
struct BatchLights
{
	vec4 ambLight;
	vec4 params[MAX_LIGHTS];
	vec4 position[MAX_LIGHTS];
	vec4 direction[MAX_LIGHTS];
	vec4 color[MAX_LIGHTS];
};
layout(buffer_reference, std430, buffer_reference_align = 16) readonly buffer BatchLightSets
{
	BatchLights l[];
};
#define BATCH_LIGHTS(i) BatchLightSets(u_batchAddr.zw).l[i]
#endif

#ifdef DEPTH
void
main(void)
{
	BatchDraw d = BATCH_DRAW;
	v_tex0 = in_tex0;
	v_color = in_color * d.matColor;
	v_slots = d.slots.yz;
	gl_Position = ToVulkanClip(u_proj * u_view * (d.world * vec4(in_pos, 1.0)));
}
#else
#ifndef BOUND
// header.vert's DoDynamicLight with all the lights
vec3
BatchLight(uint s, vec3 V, vec3 N)
{
	float nlen = length(N);
	if(nlen > 0.0)
		N /= nlen;
	vec3 color = vec3(0.0);
	for(int i = 0; i < MAX_LIGHTS; i++){
		vec4 params = BATCH_LIGHTS(s).params[i];
		if(params.x == 0.0)
			break;
		if(params.x == 1.0){
			float l = max(0.0, dot(N, -BATCH_LIGHTS(s).direction[i].xyz));
			color += l*BATCH_LIGHTS(s).color[i].rgb;
		}else if(params.x == 2.0){
			vec3 dir = V - BATCH_LIGHTS(s).position[i].xyz;
			float dist = length(dir);
			float atten = max(0.0, (1.0 - dist/params.y));
			float l = max(0.0, dot(N, -normalize(dir)));
			color += l*BATCH_LIGHTS(s).color[i].rgb*atten;
		}else if(params.x == 3.0){
			vec3 dir = V - BATCH_LIGHTS(s).position[i].xyz;
			float dist = length(dir);
			float atten = max(0.0, (1.0 - dist/params.y));
			dir /= dist;
			float l = max(0.0, dot(N, -dir));
			float pcos = dot(dir, BATCH_LIGHTS(s).direction[i].xyz);
			float ccos = -params.z;
			float falloff = (pcos-ccos)/(1.0-ccos);
			if(falloff < 0.0)
				l = 0.0;
			l *= max(falloff, params.w);
			return l*BATCH_LIGHTS(s).color[i].rgb*atten;
		}
	}
	return color;
}
#endif

void
main(void)
{
#ifdef MERGED
	MergeRecord r = u_merged[in_indices.x];
	BatchDraw d;
	d.world = mat4(vec4(r.world[0].xyz, 0.0), vec4(r.world[1].xyz, 0.0), vec4(r.world[2].xyz, 0.0),
		vec4(r.world[0].w, r.world[1].w, r.world[2].w, 1.0));
	d.matColor = unpackUnorm4x8(r.color);
	d.surfProps = vec4(unpackHalf2x16(r.surfProps0), unpackHalf2x16(r.surfProps1));
	d.slots = uvec4(r.flags << 24, 0u, 0u, 0u);
	d.envFactor = vec4(unpackHalf2x16(r.envFactor.x), unpackHalf2x16(r.envFactor.y));
#else
	BatchDraw d = BATCH_DRAW;
#endif
#ifndef BOUND
	uint s = d.slots.x & 0xFFFFFFu;
#endif
	mat4 world = d.world;
#ifdef CAR
#ifdef MERGED
	vec4 envXform = vec4(unpackHalf2x16(r.envXform.x), unpackHalf2x16(r.envXform.y));
#else
	vec4 envXform = vec4(world[0].w, world[1].w, world[2].w, world[3].w);
	world[0].w = world[1].w = world[2].w = 0.0;
	world[3].w = 1.0;
#endif
#endif
	// precise as pipe.vert's, the unbatched draws of the same geometry get the same depth
	precise vec4 Vertex = world * vec4(in_pos, 1.0);
	gl_Position = u_proj * u_view * Vertex;
	precise vec3 Normal = mat3(world) * in_normal;
	v_tex0 = in_tex0;
	v_color = in_color;
	v_color.rgb += BATCH_AMBIENT.rgb * d.surfProps.x;
#ifdef BOUND
	v_color.rgb += DoDynamicLight(Vertex.xyz, Normal) * d.surfProps.z;
#else
	v_color.rgb += BatchLight(s, Vertex.xyz, Normal) * d.surfProps.z;
#endif
#ifdef CAR
	v_spec = vec3(0.0);
	if(d.surfProps.y > 0.0){
		// as pipe.vert's
		vec3 N = normalize(Normal);
		vec3 L = -u_pipeSpecDir.xyz;
		vec3 E = -vec3(u_pipeCamNormal[0][2], u_pipeCamNormal[1][2], u_pipeCamNormal[2][2]);
		v_color.rgb += 0.25 * max(dot(N, L), 0.0) * d.surfProps.z;
		v_color.rgb += 0.75 * BATCH_AMBIENT.rgb * d.surfProps.x;
		float sp = max(dot(N, normalize(L + E)), 0.0);
		if(dot(N, L) > 0.0)
			v_spec = vec3(0.65 * d.surfProps.y * pow(sp, max(d.surfProps.w, 1.0)));
	}
#endif
	v_color = clamp(v_color, 0.0, 1.0);
	v_color *= d.matColor;
#ifdef MERGED
	v_flags = r.flags;
#elif defined(BOUND)
	v_flags = d.slots.x >> 24;
#else
	v_texture = uvec4(d.slots.yzw, d.slots.x >> 24);
#endif
	v_envFactor = d.envFactor;
#ifdef CAR
	vec3 cn = (u_pipeCamNormal * vec4(Normal, 0.0)).xyz;
	uint mode = (d.slots.x >> 25) & 3u;
	if(mode == 2u)
		v_tex1 = vec3(cn.x * envXform.x + cn.z * envXform.z, cn.y * envXform.y + cn.z * envXform.w, cn.z);
	else if(mode == 3u)
		v_tex1 = vec3(in_tex1 + envXform.zw, 1.0);
	else
		v_tex1 = vec3(cn.xy, 1.0);
#else
	v_tex1 = (u_pipeCamNormal * vec4(Normal, 0.0)).xy;
#endif
	v_fog = DoFog(gl_Position.w);
	gl_Position = ToVulkanClip(gl_Position);
}
#endif
