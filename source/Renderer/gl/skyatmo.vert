// the sun's glow over the sky polys, see skyatmo.frag. their vertices carry the frame's sun: the normal the direction
// to it, u the haze's halo round it and v the low sun's glow on the horizon
VSIN(ATTRIB_POS) vec3 in_pos;
VSOUT vec3 v_dir;
VSOUT vec3 v_toSun;
VSOUT vec2 v_strength;
void main(void)
{
    vec4 Vertex = u_world * vec4(in_pos, 1.0);
    gl_Position = u_proj * u_view * Vertex;
    // the camera's position: the view's rotation (a reflection of x too) is orthonormal
    vec3 camPos = -(transpose(mat3(u_view)) * u_view[3].xyz);
    v_dir = Vertex.xyz - camPos;
    v_toSun = in_normal;
    v_strength = in_tex0;
}
