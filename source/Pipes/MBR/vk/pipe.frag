#version 460
#extension GL_GOOGLE_include_directive : require
#ifdef RT
#extension GL_EXT_ray_query : require
#extension GL_EXT_buffer_reference : require
#extension GL_EXT_buffer_reference_uvec2 : require
#extension GL_EXT_nonuniform_qualifier : require
#endif
// vulkan version of s_pipeFragSrc in CustomPipelinesCommon.cpp
#include "pipe.glsl"
#include "header.frag"
#ifdef STOCHASTIC
#include "../../../Renderer/shaders/stochastic.glsl"
#endif
#ifdef RT
// librw's sets of the render state's pipeline layout
#define RT_REFLECT_SET 2
#define RT_TEXTURE_SET 3
#include "rtreflect.glsl"
#endif

layout(location = 0) in vec4 v_color;
layout(location = 1) in vec2 v_tex0;
layout(location = 2) in vec3 v_tex1;
layout(location = 3) in vec3 v_spec;
layout(location = 4) in float v_fog;
layout(location = 5) in vec3 v_worldPos;
layout(location = 6) in vec3 v_worldNormal;

// the screen space reflections (env mode 4): tex1 is the last frame's scene, its alpha how far each pixel was from
// the camera then (rw::vk::sceneCopy). the reflected ray is marched in the world with steps that grow, each point
// seen from the last frame's camera, until it's behind what that camera saw there
const int SSR_STEPS = 40;
const float SSR_FIRST_STEP = 0.2;
const float SSR_STEP_GROWTH = 1.2;
const int SSR_REFINE_STEPS = 8;
// how far behind what was seen a point may be and still hit it: this, and this much of the step
const float SSR_THICKNESS = 0.25;
const float SSR_STEP_THICKNESS = 1.5;
// a refined hit this much of its distance behind what was seen went past an edge, the march goes on
const float SSR_HIT_TOLERANCE = 0.03;
// the copy's sky is 10000 away
const float SSR_SKY = 9000.0;
// the hits fade out this close to the copy's edges, in uv
const float SSR_EDGE_FADE = 0.08;
// what reflects where the ray finds nothing: the sky's colours, darker below the horizon
const float SSR_GROUND_DARKEN = 0.4;
// texels with an alpha under 1 / this reflect less, the cut out ones not at all
const float SSR_ALPHA_CUTOUT = 10.0;

// the ray traced reflections (env mode 5, RT): u_pipeEnv z how strong, w the fresnel's head on reflectance.
// u_pipeRtFade xy the distances they fade out between, z 1 where the env map (as mode 1) takes over past them.
// the rays start this far off the surface, more further away where it's less precise
const float RT_OFFSET = 0.01;
const float RT_OFFSET_SCALE = 0.0005;
// the reflected ray is kept this far above the triangle, the smooth normal may point it in
const float RT_MIN_ELEVATION = 0.02;

// the point's uv in the copy, outside 0 to 1 if it's off the screen or behind the camera
vec2
SsrProject(vec3 p)
{
	vec4 clip = u_pipeSsrViewProj * vec4(p - u_pipeSsrCamPos.xyz, 1.0);
	if(clip.w <= 0.01)
		return vec2(-1.0);
	// gl's ndc y is up, the copy's top row is first
	vec2 ndc = clip.xy / clip.w;
	return vec2(0.5 + 0.5 * ndc.x, 0.5 - 0.5 * ndc.y);
}

bool
SsrInside(vec2 uv)
{
	return all(greaterThanEqual(uv, vec2(0.0))) && all(lessThan(uv, vec2(1.0)));
}

float
SsrDistance(vec2 uv)
{
	ivec2 size = textureSize(tex1, 0);
	return texelFetch(tex1, clamp(ivec2(uv * vec2(size)), ivec2(0), size - 1), 0).a;
}

// how far the point at t is behind what the last frame's camera saw there, negative in front
float
SsrBehind(vec3 P, vec3 R, float t, out vec2 uv)
{
	vec3 p = P + R * t;
	uv = SsrProject(p);
	if(!SsrInside(uv))
		return -1.0;
	return length(p - u_pipeSsrCamPos.xyz) - SsrDistance(uv);
}

vec3
SsrSky(vec3 R)
{
	vec3 sky = mix(u_pipeSkyBottom.rgb, u_pipeSkyTop.rgb, smoothstep(0.0, 0.6, R.z));
	return R.z < 0.0 ? sky * mix(1.0, SSR_GROUND_DARKEN, smoothstep(0.0, 0.3, -R.z)) : sky;
}

float
SsrEdgeFade(vec2 uv)
{
	vec2 e = min(uv, 1.0 - uv);
	return smoothstep(0.0, SSR_EDGE_FADE, min(e.x, e.y));
}

vec3
SsrReflect(vec3 P, vec3 R)
{
	vec3 miss = SsrSky(R);
	float t = 0.0;
	float lastT = 0.0;
	float stepLen = SSR_FIRST_STEP;
	vec2 uv = vec2(-1.0);
	vec2 lastUv = vec2(-1.0);
	for(int i = 0; i < SSR_STEPS; i++){
		t += stepLen;
		vec3 p = P + R * t;
		uv = SsrProject(p);
		if(!SsrInside(uv))
			break;
		float behind = length(p - u_pipeSsrCamPos.xyz) - SsrDistance(uv);
		if(behind > 0.0 && behind < SSR_THICKNESS + SSR_STEP_THICKNESS * stepLen){
			// between the last point in front and this one
			float a = lastT;
			float b = t;
			float hitBehind = behind;
			vec2 hitUv = uv;
			for(int j = 0; j < SSR_REFINE_STEPS; j++){
				float m = 0.5 * (a + b);
				vec2 muv;
				float mb = SsrBehind(P, R, m, muv);
				if(mb > 0.0){
					b = m;
					hitBehind = mb;
					hitUv = muv;
				}else
					a = m;
			}
			// what the ray passed behind was in front of something further, not where it hits
			if(hitBehind < SSR_THICKNESS + SSR_HIT_TOLERANCE * b)
				return mix(miss, texture(tex1, hitUv).rgb, SsrEdgeFade(hitUv));
		}
		lastT = t;
		lastUv = uv;
		stepLen *= SSR_STEP_GROWTH;
	}
	// the sky the ray last went past, or what it would be
	if(SsrInside(lastUv) && SsrDistance(lastUv) >= SSR_SKY)
		return mix(miss, texture(tex1, lastUv).rgb, SsrEdgeFade(lastUv));
	return miss;
}

void
main(void)
{
#ifdef STOCHASTIC
	// skygfx extended samples it 1.2 times as dense
	vec4 color = v_color * StochasticTexture(tex0, v_tex0 * 1.2);
#else
	vec4 color = v_color * texture(tex0, TEXCOORD(v_tex0));
#endif
	float alpha = color.a;
	int mode = int(u_pipeEnv.x);
	if(mode == 4){
		// the camera's position from its view matrix, a rotation and the position turned by it
		vec3 camPos = -transpose(mat3(u_view)) * u_view[3].xyz;
		vec3 V = normalize(v_worldPos - camPos);
		vec3 N = normalize(v_worldNormal);
		if(dot(N, V) > 0.0)
			N = -N;
		vec3 R = reflect(V, N);
		// schlick's fresnel, factor g is how much it reflects head on, r how strong it is at all
		float f0 = u_pipeEnvFactor.g;
		float fresnel = f0 + (1.0 - f0) * pow(1.0 - clamp(-dot(V, N), 0.0, 1.0), 5.0);
		// cut out texels (alpha near 0) don't reflect
		float k = clamp(fresnel * u_pipeEnvFactor.r, 0.0, 1.0) * clamp(color.a * SSR_ALPHA_CUTOUT, 0.0, 1.0);
		if(k > 0.0){
			vec3 refl = SsrReflect(v_worldPos, R);
			// over what's blended in front of it the reflection isn't seen through: the alpha grows with it
			float a = color.a + k - color.a * k;
			if(a > 0.0)
				color.rgb = (color.rgb * color.a * (1.0 - k) + refl * k) / a;
			color.a = a;
		}
	}
#ifdef RT
	else if(mode == 5){
		vec3 camPos = -transpose(mat3(u_view)) * u_view[3].xyz;
		vec3 toPos = v_worldPos - camPos;
		float dist = length(toPos);
		vec3 V = toPos / dist;
		vec3 N = normalize(v_worldNormal);
		if(dot(N, V) > 0.0)
			N = -N;
		// the triangle's own normal, towards the camera
		vec3 Ng = normalize(cross(dFdx(v_worldPos), dFdy(v_worldPos)));
		if(dot(Ng, V) > 0.0)
			Ng = -Ng;
		float near = 1.0 - smoothstep(u_pipeRtFade.x, u_pipeRtFade.y, dist);
		// the env map further away
		if(near < 1.0 && u_pipeRtFade.z > 0.5){
			vec4 env = texture(tex1, TEXCOORD(v_tex1.xy));
			color.rgb = clamp(color.rgb + env.rgb * (u_pipeEnv.y > 0.5 ? v_color.rgb : u_pipeEnvFactor.rgb) * (1.0 - near), 0.0, 1.0);
		}
		float f0 = u_pipeEnv.w;
		float fresnel = f0 + (1.0 - f0) * pow(1.0 - clamp(-dot(V, N), 0.0, 1.0), 5.0);
		float k = clamp(fresnel * u_pipeEnv.z, 0.0, 1.0) * clamp(color.a * SSR_ALPHA_CUTOUT, 0.0, 1.0) * near;
		if(k > 0.0){
			vec3 R = reflect(V, N);
			float above = dot(R, Ng);
			if(above < RT_MIN_ELEVATION)
				R = normalize(R + Ng * (RT_MIN_ELEVATION - above));
			vec3 refl = RtReflect(v_worldPos + Ng * (RT_OFFSET + dist * RT_OFFSET_SCALE), R, dist, 0xFFu);
			float a = color.a + k - color.a * k;
			if(a > 0.0)
				color.rgb = (color.rgb * color.a * (1.0 - k) + refl * k) / a;
			color.a = a;
		}
	}
#endif
	else if(mode != 0){
		vec2 uv = mode == 2 ? v_tex1.xy / v_tex1.z : v_tex1.xy;
		vec4 env = texture(tex1, TEXCOORD(uv));
		if(mode == 3)
			color.rgb = mix(color.rgb, env.rgb, u_pipeEnvFactor.a);
		else
			color.rgb = clamp(color.rgb + env.rgb * (u_pipeEnv.y > 0.5 ? v_color.rgb : u_pipeEnvFactor.rgb), 0.0, 1.0);
	}
	color.rgb = clamp(color.rgb + v_spec, 0.0, 1.0);
	color.rgb = mix(u_fogColor.rgb, color.rgb, v_fog);
	// the alpha test is the texture's, not the reflection's
	DoAlphaTest(alpha);
	fragColor = color;
}
