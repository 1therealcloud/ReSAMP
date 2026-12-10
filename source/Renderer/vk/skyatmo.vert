#version 450
#extension GL_GOOGLE_include_directive : require
#include "header.vert"

// the sun's glow over the sky polys, see skyatmo.frag. their vertices carry the frame's sun: the normal the direction
// to it, u the haze's halo round it and v the low sun's glow on the horizon

layout(location = ATTRIB_POS)	in vec3 in_pos;

layout(location = 0) out vec3 v_dir;
layout(location = 1) flat out vec3 v_toSun;
layout(location = 2) flat out vec2 v_strength;

void
main(void)
{
	vec4 Vertex = u_world * vec4(in_pos, 1.0);
	gl_Position = u_proj * u_view * Vertex;
	// the camera's position: the view's rotation (a reflection of x too) is orthonormal
	vec3 camPos = -(transpose(mat3(u_view)) * u_view[3].xyz);
	v_dir = Vertex.xyz - camPos;
	v_toSun = in_normal;
	v_strength = in_tex0;
	gl_Position = ToVulkanClip(gl_Position);
}
