#version 450
#extension GL_GOOGLE_include_directive : require
// vulkan version of s_pipeVertSrc in CustomPipelinesCommon.cpp
#include "pipe.glsl"
#include "header.vert"

layout(location = ATTRIB_POS) in vec3 in_pos;

layout(location = 0) out vec4 v_color;
layout(location = 1) out vec2 v_tex0;
layout(location = 2) out vec3 v_tex1;
layout(location = 3) out vec3 v_spec;
layout(location = 4) out float v_fog;

void
main(void)
{
	vec4 Vertex = u_world * vec4(in_pos, 1.0);
	gl_Position = u_proj * u_view * Vertex;
	vec3 Normal = mat3(u_world) * in_normal;
	v_tex0 = in_tex0;
	v_color = in_color;
	v_color.rgb += u_ambLight.rgb * surfAmbient;
	v_color.rgb += DoDynamicLight(Vertex.xyz, Normal) * surfDiffuse;
	v_spec = vec3(0.0);
	if(u_pipeSpec.x > 0.0){
		// the original's specular light: diffuse 0.25, ambient 0.75, specular 0.65, non-local viewer
		vec3 N = normalize(Normal);
		vec3 L = -u_pipeSpecDir.xyz;
		vec3 E = -vec3(u_pipeCamNormal[0][2], u_pipeCamNormal[1][2], u_pipeCamNormal[2][2]);
		v_color.rgb += 0.25 * max(dot(N, L), 0.0) * surfDiffuse;
		v_color.rgb += 0.75 * u_ambLight.rgb * surfAmbient;
		float s = max(dot(N, normalize(L + E)), 0.0);
		if(dot(N, L) > 0.0)
			v_spec = vec3(0.65 * u_pipeSpec.x * pow(s, max(u_pipeSpec.y, 1.0)));
	}
	v_color = clamp(v_color, 0.0, 1.0);
	v_color *= u_matColor;
	int mode = int(u_pipeEnv.x);
	vec3 cn = (u_pipeCamNormal * vec4(Normal, 0.0)).xyz;
	if(mode == 2)
		v_tex1 = vec3(cn.x * u_pipeEnvXform.x + cn.z * u_pipeEnvXform.z, cn.y * u_pipeEnvXform.y + cn.z * u_pipeEnvXform.w, cn.z);
	else if(mode == 3)
		v_tex1 = vec3(in_tex1 + u_pipeEnvXform.zw, 1.0);
	else
		v_tex1 = vec3(cn.xy, 1.0);
	v_fog = DoFog(gl_Position.w);
	gl_Position = ToVulkanClip(gl_Position);
}
