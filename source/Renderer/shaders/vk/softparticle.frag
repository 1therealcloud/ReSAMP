#version 450
#extension GL_GOOGLE_include_directive : require
#define TEX1_PRECISION highp
#include "header.frag"

// librw's simple.frag for the particles that fade in where they meet what's behind them (soft particles).
// tex1 is the scene's depth along the view in its red, rw::vk::sceneDistance: the camera's viewport, top row first.
// the smoke's drawn over itself many times, so it's as cheap as it gets: reading gl_FragCoord alone doubles it on adreno.
// with HALF_RES for a camera texture of half the size without a depth of its own: the colour comes out multiplied by
// the alpha, which stays 0 for what only adds

layout(location = 0) in mediump vec4 v_color;
layout(location = 1) in vec2 v_tex0;
layout(location = 2) in mediump vec2 v_fogCover;
layout(location = 3) in vec4 v_clip;

void
main(void)
{
	mediump vec4 color = v_color*texture(tex0, TEXCOORD(v_tex0));
	DoAlphaTest(color.a);
	float behind = texture(tex1, v_clip.xy/v_clip.z*vec2(0.5, -0.5) + 0.5).r;
	mediump float fade = clamp((behind - v_clip.z)*v_clip.w, 0.0, 1.0);
	color.a *= fade;
	color.rgb = mix(u_fogColor.rgb, color.rgb, v_fogCover.x);
#ifdef HALF_RES
	color.rgb *= color.a;
	color.a *= v_fogCover.y;
#endif
	fragColor = color;
}
