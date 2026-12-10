#version 450
#extension GL_GOOGLE_include_directive : require
#include "header.frag"

// the sun's glow, added over sa's sky above the horizon: its colours and its clouds stay as they are. the haze makes a
// halo round the sun and the low sun a glow along the horizon under it, tinted by the light reddened through the air
// and the time cycle's fog. smooth all over, no noise

layout(location = 0) in vec3 v_dir;
layout(location = 1) flat in vec3 v_toSun;
layout(location = 2) flat in vec2 v_strength;

// the air's thickness at the horizon is 1/HORIZON_AIR of the zenith's
const float HORIZON_AIR = 0.03;
// the haze's halo round the sun: a tight lobe and a broad one, how much of the broad one
const float HALO_TIGHT = 0.85;
const float HALO_BROAD = 0.5;
const float HALO_BROAD_SHARE = 0.35;
// how much more of the halo low down where the haze is, at the horizon, and how high that reaches
const float HALO_LOW = 1.0;
const float HALO_LOW_HEIGHT = 0.3;
// the air's extinction of the sun's light through the zenith, per colour: the low sun's reddened
const vec3 EXTINCTION = vec3(0.02, 0.05, 0.11);
// how much the light's tinted by the fog's colour, the time cycle's mood
const float TINT = 0.5;
// the low sun's glow: how high it reaches, and how narrow it is round the sun's side
const float GLOW_HEIGHT = 0.12;
const float GLOW_SPREAD = 3.0;
// under the horizon it fades out over this much of the direction's height
const float HORIZON_FADE = 0.05;

// henyey greenstein, 1 towards the sun
float
Phase(float mu, float g)
{
	return pow(1.0 - g, 3.0) / pow(1.0 + g*g - 2.0*g*mu, 1.5);
}

void
main(void)
{
	vec3 dir = normalize(v_dir);
	vec3 toSun = normalize(v_toSun);
	float h = max(dir.z, 0.0);
	float mu = dot(dir, toSun);

	// the sun's light through the air, its brightest colour 1, and the time cycle's tint
	float sunAir = (1.0 + HORIZON_AIR) / (max(toSun.z, 0.0) + HORIZON_AIR);
	vec3 light = exp(-EXTINCTION * sunAir);
	light /= max(max(light.r, light.g), max(light.b, 1.0e-4));
	vec3 fog = u_fogColor.rgb;
	vec3 tint = fog / max(max(fog.r, fog.g), max(fog.b, 1.0e-4));
	light *= mix(vec3(1.0), tint, TINT);

	// the haze's halo, more of it low down
	float halo = mix(Phase(mu, HALO_TIGHT), Phase(mu, HALO_BROAD), HALO_BROAD_SHARE);
	vec3 glow = light * (v_strength.x * halo * (1.0 + HALO_LOW * exp(-h / HALO_LOW_HEIGHT)));

	// the low sun's glow along the horizon on its side, from under it too as it sets
	vec2 across = dir.xy / max(length(dir.xy), 1.0e-4);
	vec2 toSunAcross = toSun.xy / max(length(toSun.xy), 1.0e-4);
	float side = pow(max(0.5 + 0.5*dot(across, toSunAcross), 0.0), GLOW_SPREAD);
	glow += light * (v_strength.y * side * exp(-h / GLOW_HEIGHT));

	// added to what's there
	float fade = 1.0 - smoothstep(0.0, HORIZON_FADE, -dir.z);
	fragColor = vec4(glow * fade, 1.0);
}
