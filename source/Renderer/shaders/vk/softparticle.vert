#version 450
#extension GL_GOOGLE_include_directive : require
#include "header.vert"

// librw's im3d.vert for the soft particles, see softparticle.frag

layout(location = ATTRIB_POS)	in vec3 in_pos;

layout(location = 0) out vec4 v_color;
layout(location = 1) out vec2 v_tex0;
layout(location = 2) out vec2 v_fogCover;	// y 0 where it adds to what's behind it
layout(location = 3) out vec4 v_clip;	// gl's clip xy and w, w one over how deep it fades in

// for those that don't fade in, a hard edge
const float HARD = 1000.0;

void
main(void)
{
	vec4 Vertex = u_world * vec4(in_pos, 1.0);
	gl_Position = u_proj * u_view * Vertex;
	v_color = in_color;
	v_tex0 = in_tex0;
	v_fogCover = vec2(DoFog(gl_Position.w), in_normal.y > 0.0 ? 0.0 : 1.0);
	// the vertices' normal x is how deep it fades in
	v_clip = vec4(gl_Position.xyw, in_normal.x > 0.0 ? 1.0/in_normal.x : HARD);
	gl_Position = ToVulkanClip(gl_Position);
}
