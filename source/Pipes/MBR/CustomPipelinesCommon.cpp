// the librw render code the three custom pipelines share: CCustomCarEnvMapPipeline's, CCustomBuildingPipeline's and
// CCustomBuildingDNPipeline's render callbacks call CustomPipeRender. The original's file (5da640-5daae0) has PC's d3d9
// helpers here: a fixed-function material with an extra specular light and the texture stages of the env map passes.
// The shader below does the same sums per vertex and per pixel
#include "CustomPipelinesCommon.h"

#include "CustomCarEnvMapPipeline.h"

// deviation: lighting goes through librw's lights (u_ambLight and the dynamic lights), not d3d9's fixed function
#ifdef RW_VULKAN
// built from vk/pipe.vert and vk/pipe.frag by vk/gen.py
#include "vk/spv/pipe_vert.spv.inc"
#include "vk/spv/pipe_fullLight_vert.spv.inc"
#include "vk/spv/pipe_frag.spv.inc"
#include "vk/spv/pipe_noAT_frag.spv.inc"
#else
static const char* s_pipeVertSrc =
    "uniform vec4 u_pipeEnv;\n"       // x: env mode, y: the env factor is the lit colour
    "uniform vec4 u_pipeEnvXform;\n"  // scale x, scale y, offset x, offset y
    "uniform vec4 u_pipeSpec;\n"      // x: specular term, y: power
    "uniform vec4 u_pipeSpecDir;\n"   // xyz: the specular light's direction
    "uniform mat4 u_pipeCamNormal;\n" // world normal to d3d camera space
    "VSIN(ATTRIB_POS) vec3 in_pos;\n"
    "VSOUT vec4 v_color;\n"
    "VSOUT vec2 v_tex0;\n"
    "VSOUT vec3 v_tex1;\n"
    "VSOUT vec3 v_spec;\n"
    "VSOUT float v_fog;\n"
    "void main(void)\n"
    "{\n"
    "    vec4 Vertex = u_world * vec4(in_pos, 1.0);\n"
    "    gl_Position = u_proj * u_view * Vertex;\n"
    "    vec3 Normal = mat3(u_world) * in_normal;\n"
    "    v_tex0 = in_tex0;\n"
    "    v_color = in_color;\n"
    "    v_color.rgb += u_ambLight.rgb * surfAmbient;\n"
    "    v_color.rgb += DoDynamicLight(Vertex.xyz, Normal) * surfDiffuse;\n"
    "    v_spec = vec3(0.0);\n"
    "    if (u_pipeSpec.x > 0.0) {\n"
    // the original's specular light: diffuse 0.25, ambient 0.75, specular 0.65, non-local viewer
    "        vec3 N = normalize(Normal);\n"
    "        vec3 L = -u_pipeSpecDir.xyz;\n"
    "        vec3 E = -vec3(u_pipeCamNormal[0][2], u_pipeCamNormal[1][2], u_pipeCamNormal[2][2]);\n"
    "        v_color.rgb += 0.25 * max(dot(N, L), 0.0) * surfDiffuse;\n"
    "        v_color.rgb += 0.75 * u_ambLight.rgb * surfAmbient;\n"
    "        float s = max(dot(N, normalize(L + E)), 0.0);\n"
    "        if (dot(N, L) > 0.0)\n"
    "            v_spec = vec3(0.65 * u_pipeSpec.x * pow(s, max(u_pipeSpec.y, 1.0)));\n"
    "    }\n"
    "    v_color = clamp(v_color, 0.0, 1.0);\n"
    "    v_color *= u_matColor;\n"
    "    int mode = int(u_pipeEnv.x);\n"
    "    vec3 cn = (u_pipeCamNormal * vec4(Normal, 0.0)).xyz;\n"
    "    if (mode == 2)\n"
    "        v_tex1 = vec3(cn.x * u_pipeEnvXform.x + cn.z * u_pipeEnvXform.z, cn.y * u_pipeEnvXform.y + cn.z * u_pipeEnvXform.w, cn.z);\n"
    "    else if (mode == 3)\n"
    "        v_tex1 = vec3(in_tex1 + u_pipeEnvXform.zw, 1.0);\n"
    "    else\n"
    "        v_tex1 = vec3(cn.xy, 1.0);\n"
    "    v_fog = DoFog(gl_Position.w);\n"
    "}\n";

static const char* s_pipeFragSrc =
    "uniform sampler2D tex0;\n"
    "uniform sampler2D tex1;\n"
    "uniform vec4 u_pipeEnv;\n"
    "uniform vec4 u_pipeEnvFactor;\n"
    "FSIN vec4 v_color;\n"
    "FSIN vec2 v_tex0;\n"
    "FSIN vec3 v_tex1;\n"
    "FSIN vec3 v_spec;\n"
    "FSIN float v_fog;\n"
    "void main(void)\n"
    "{\n"
    "    vec4 color = v_color * texture(tex0, vec2(v_tex0.x, 1.0 - v_tex0.y));\n"
    "    int mode = int(u_pipeEnv.x);\n"
    "    if (mode != 0) {\n"
    "        vec2 uv = mode == 2 ? v_tex1.xy / v_tex1.z : v_tex1.xy;\n"
    "        vec4 env = texture(tex1, vec2(uv.x, 1.0 - uv.y));\n"
    "        if (mode == 3)\n"
    "            color.rgb = mix(color.rgb, env.rgb, u_pipeEnvFactor.a);\n"
    "        else\n"
    "            color.rgb = clamp(color.rgb + env.rgb * (u_pipeEnv.y > 0.5 ? v_color.rgb : u_pipeEnvFactor.rgb), 0.0, 1.0);\n"
    "    }\n"
    "    color.rgb = clamp(color.rgb + v_spec, 0.0, 1.0);\n"
    "    color.rgb = mix(u_fogColor.rgb, color.rgb, v_fog);\n"
    "    DoAlphaTest(color.a);\n"
    "    FRAGCOLOR(color);\n"
    "}\n";

#endif

static rwpipe::Shader* s_pipeShader;
static rwpipe::Shader* s_pipeShaderNoAT;
static rwpipe::Shader* s_pipeShaderFullLight;
static rwpipe::Shader* s_pipeShaderFullLightNoAT;
static int32 s_pipeOpenCount;

static int32 u_pipeEnv = -1;
static int32 u_pipeEnvFactor = -1;
static int32 u_pipeEnvXform = -1;
static int32 u_pipeSpec = -1;
static int32 u_pipeSpecDir = -1;
static int32 u_pipeCamNormal = -1;

// the specular light's direction (the original's specularLight, a D3DLIGHT9)
static float s_specularDir[4];

void CustomPipeRegisterUniforms()
{
    if (u_pipeEnv >= 0)
        return;

    u_pipeEnv = rwpipe::registerUniform("u_pipeEnv", rwpipe::UNIFORM_VEC4);
    u_pipeEnvFactor = rwpipe::registerUniform("u_pipeEnvFactor", rwpipe::UNIFORM_VEC4);
    u_pipeEnvXform = rwpipe::registerUniform("u_pipeEnvXform", rwpipe::UNIFORM_VEC4);
    u_pipeSpec = rwpipe::registerUniform("u_pipeSpec", rwpipe::UNIFORM_VEC4);
    u_pipeSpecDir = rwpipe::registerUniform("u_pipeSpecDir", rwpipe::UNIFORM_VEC4);
    u_pipeCamNormal = rwpipe::registerUniform("u_pipeCamNormal", rwpipe::UNIFORM_MAT4);
}

bool CustomPipeOpen()
{
    if (s_pipeOpenCount++ > 0)
        return true;

    CustomPipeRegisterUniforms();

#ifdef RW_VULKAN
    s_pipeShader = rwpipe::Shader::create(pipe_vert_spv, sizeof(pipe_vert_spv), pipe_frag_spv, sizeof(pipe_frag_spv));
    s_pipeShaderNoAT = rwpipe::Shader::create(pipe_vert_spv, sizeof(pipe_vert_spv), pipe_noAT_frag_spv, sizeof(pipe_noAT_frag_spv));
    s_pipeShaderFullLight = rwpipe::Shader::create(pipe_fullLight_vert_spv, sizeof(pipe_fullLight_vert_spv), pipe_frag_spv, sizeof(pipe_frag_spv));
    s_pipeShaderFullLightNoAT = rwpipe::Shader::create(pipe_fullLight_vert_spv, sizeof(pipe_fullLight_vert_spv), pipe_noAT_frag_spv, sizeof(pipe_noAT_frag_spv));
#else
    const char* vs[] = {rwpipe::shaderDecl, rwpipe::header_vert_src, s_pipeVertSrc, NULL};
    const char* vsFullLight[] = {rwpipe::shaderDecl, "#define DIRECTIONALS\n#define POINTLIGHTS\n#define SPOTLIGHTS\n", rwpipe::header_vert_src, s_pipeVertSrc, NULL};
    const char* fs[] = {rwpipe::shaderDecl, rwpipe::header_frag_src, s_pipeFragSrc, NULL};
    const char* fsNoAT[] = {rwpipe::shaderDecl, "#define NO_ALPHATEST\n", rwpipe::header_frag_src, s_pipeFragSrc, NULL};

    s_pipeShader = rwpipe::Shader::create(vs, fs);
    s_pipeShaderNoAT = rwpipe::Shader::create(vs, fsNoAT);
    s_pipeShaderFullLight = rwpipe::Shader::create(vsFullLight, fs);
    s_pipeShaderFullLightNoAT = rwpipe::Shader::create(vsFullLight, fsNoAT);
#endif

    return s_pipeShader && s_pipeShaderNoAT && s_pipeShaderFullLight && s_pipeShaderFullLightNoAT;
}

void CustomPipeClose()
{
    if (s_pipeOpenCount <= 0 || --s_pipeOpenCount > 0)
        return;

    rwpipe::Shader** shaders[] = {&s_pipeShader, &s_pipeShaderNoAT, &s_pipeShaderFullLight, &s_pipeShaderFullLightNoAT};
    for (rwpipe::Shader** ppShader : shaders)
    {
        if (*ppShader)
        {
            (*ppShader)->destroy();
            *ppShader = NULL;
        }
    }
}

void CustomPipeSetSpecularLight(const rw::V3d& dir)
{
    s_specularDir[0] = dir.x;
    s_specularDir[1] = dir.y;
    s_specularDir[2] = dir.z;
    s_specularDir[3] = 0.0f;
}

// world normals to d3d's camera space: x = -right, y = up, z = at (rw's camera looks down at, its right points left)
static void SetCameraNormalMatrix()
{
    float m[16] = {0.0f};
    rw::Camera* pCamera = rw::engine->currentCamera;
    if (pCamera)
    {
        const rw::Matrix* pLtm = pCamera->getFrame()->getLTM();
        m[0] = -pLtm->right.x;
        m[4] = -pLtm->right.y;
        m[8] = -pLtm->right.z;
        m[1] = pLtm->up.x;
        m[5] = pLtm->up.y;
        m[9] = pLtm->up.z;
        m[2] = pLtm->at.x;
        m[6] = pLtm->at.y;
        m[10] = pLtm->at.z;
    }
    m[15] = 1.0f;
    rwpipe::setUniform(u_pipeCamNormal, m);
}

void CustomPipeRender(rw::Atomic* pAtomic, rwpipe::InstanceDataHeader* pHeader, CustomPipeMeshParamsCB getParams)
{
    static const rw::RGBA black = {0, 0, 0, 255};

    const uint32 flags = pAtomic->geometry->flags;
    rwpipe::setWorldMatrix(pAtomic->getFrame()->getLTM());
    const int32 vsBits = rwpipe::lightingCB(pAtomic);
    // the original reads d3d's lighting state, which rw's lighting callback turns on for geometry with normals and lights
    const bool lighting = (flags & rw::Geometry::LIGHT) != 0;
    const bool noLighting = !lighting && !(flags & rw::Geometry::PRELIT);

    SetCameraNormalMatrix();
    rwpipe::setUniform(u_pipeSpecDir, s_specularDir);

    rwpipe::setupVertexInput(pHeader);

    rwpipe::InstanceData* pInst = pHeader->inst;
    for (int32 n = pHeader->numMeshes; n > 0; n--, pInst++)
    {
        rw::Material* pMaterial = pInst->material;

        CPipeMeshParams params;
        memset(&params, 0, sizeof(params));
        rw::RGBA colour = pMaterial->color;
        getParams(pAtomic, pInst, &params, &colour);

        if (!lighting)
        {
            params.fSpecular = 0.0f;
            params.fSpecPower = 0.0f;
        }

        if (noLighting)
        {
            // the original draws these black, with no texture
            rwpipe::setMaterial(black, pMaterial->surfaceProps);
            rwpipe::setTexture(0, NULL);
            params.envMode = PIPE_ENV_NONE;
        }
        else
        {
            rwpipe::setMaterial(flags, colour, pMaterial->surfaceProps);
            rwpipe::setTexture(0, (flags & (rw::Geometry::TEXTURED | rw::Geometry::TEXTURED2)) ? pMaterial->texture : NULL);
        }

        float env[4] = {(float)params.envMode, params.envFactorDiffuse ? 1.0f : 0.0f, 0.0f, 0.0f};
        float spec[4] = {params.fSpecular, params.fSpecPower, 0.0f, 0.0f};
        rwpipe::setUniform(u_pipeEnv, env);
        rwpipe::setUniform(u_pipeEnvFactor, params.envFactor);
        rwpipe::setUniform(u_pipeEnvXform, params.envXform);
        rwpipe::setUniform(u_pipeSpec, spec);
        if (params.envMode != PIPE_ENV_NONE)
        {
            rw::SetRenderState(rw::TEXTUREADDRESS, rw::Texture::WRAP);
            rwpipe::setTexture(1, params.pEnvTexture);
        }

        rw::SetRenderState(rw::VERTEXALPHA, pInst->vertexAlpha || pMaterial->color.alpha != 0xFF);

        // the specular light is a directional, so it needs the shader with all lights
        if ((vsBits & rwpipe::VSLIGHT_MASK) == 0 && params.fSpecular <= 0.0f)
        {
            if (rwpipe::getAlphaTest())
                s_pipeShader->use();
            else
                s_pipeShaderNoAT->use();
        }
        else
        {
            if (rwpipe::getAlphaTest())
                s_pipeShaderFullLight->use();
            else
                s_pipeShaderFullLightNoAT->use();
        }

        rwpipe::drawInst(pHeader, pInst);

        if (params.envMode != PIPE_ENV_NONE)
            rwpipe::setTexture(1, NULL);
    }

    rwpipe::teardownVertexInput(pHeader);
}

rwpipe::ObjPipeline* CustomPipeCreate(uint32 pipeId, void (*renderCB)(rw::Atomic*, rwpipe::InstanceDataHeader*))
{
    if (!CustomPipeOpen())
        return NULL;

    rwpipe::ObjPipeline* pipe = rwpipe::ObjPipeline::create();
    if (!pipe)
        return NULL;

    pipe->instanceCB = rwpipe::defaultInstanceCB;
    pipe->uninstanceCB = rwpipe::defaultUninstanceCB;
    pipe->renderCB = renderCB;
    pipe->pluginID = pipeId;
    pipe->pluginData = pipeId;
    return pipe;
}

rw::Texture* GetFXMatEnvTexture(rw::Material* pMaterial)
{
    if (!pMaterial)
        return NULL;

    rw::MatFX* pMatFX = rw::MatFX::get(pMaterial);
    if (!pMatFX)
        return NULL;

    return pMatFX->getEnvTexture();
}
