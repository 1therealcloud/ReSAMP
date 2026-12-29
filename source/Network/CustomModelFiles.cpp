#include "CustomModelFiles.h"

#include <math.h>
#include <string.h>
#include <vector>

// ---- the files' chunks ----

#define MAX_FILE_SIZE (256u * 1024 * 1024)
#define CHUNK_HEADER_SIZE 12
// an older version's structures differ, and the original game turns its files down
#define MIN_VERSION 0x34000

enum eChunkType
{
    CHUNK_STRUCT = 0x1,
    CHUNK_STRING = 0x2,
    CHUNK_EXTENSION = 0x3,
    CHUNK_TEXTURE = 0x6,
    CHUNK_MATERIAL = 0x7,
    CHUNK_MATLIST = 0x8,
    CHUNK_FRAMELIST = 0xE,
    CHUNK_GEOMETRY = 0xF,
    CHUNK_CLUMP = 0x10,
    CHUNK_LIGHT = 0x12,
    CHUNK_ATOMIC = 0x14,
    CHUNK_TEXTURENATIVE = 0x15,
    CHUNK_TEXDICTIONARY = 0x16,
    CHUNK_GEOMETRYLIST = 0x1A,
    CHUNK_ANIMATION = 0x1B,
    CHUNK_RIGHTS = 0x1F,
    CHUNK_UVANIMDICT = 0x2B,
    CHUNK_SKYMIPMAP = 0x110,
    CHUNK_SKIN = 0x116,
    CHUNK_HANIM = 0x11E,
    CHUNK_MATFX = 0x120,
    CHUNK_ANISOTROPY = 0x127,
    CHUNK_UVANIM = 0x135,
    CHUNK_MESH = 0x50E,
    CHUNK_NATIVEDATA = 0x510,
    CHUNK_PIPELINE = 0x253F2F3,
    CHUNK_SPECMAP = 0x253F2F6,
    CHUNK_2DEFFECT = 0x253F2F8,
    CHUNK_NIGHTCOLOURS = 0x253F2F9,
    CHUNK_ENVMAP = 0x253F2FC,
    CHUNK_BREAKABLE = 0x253F2FD,
    CHUNK_NODENAME = 0x253F2FE,
    CHUNK_COLLISION = 0x253F2FF,
};

struct FileChunk
{
    uint32 type;
    uint32 version;
    size_t end; // past its last byte
};

template <class T>
static T Load(const uint8* p)
{
    T value;
    memcpy(&value, p, sizeof(value));
    return value;
}

static uint32 UnpackVersion(uint32 id)
{
    if (id & 0xFFFF0000)
        return ((id >> 14 & 0x3FF00) + 0x30000) | (id >> 16 & 0x3F);
    return id << 8;
}

static bool AreFinite(const uint8* p, size_t count)
{
    for (size_t i = 0; i < count; i++)
        if (!isfinite(Load<float>(p + i * sizeof(float))))
            return false;
    return true;
}

// nan isn't
static bool AreWithin(const uint8* p, size_t count, float limit)
{
    for (size_t i = 0; i < count; i++)
        if (!(fabsf(Load<float>(p + i * sizeof(float))) <= limit))
            return false;
    return true;
}

static bool IsTerminated(const uint8* p, size_t size)
{
    return memchr(p, 0, size) != NULL;
}

// a texture's filter and its addressing across and down: the renderer has tables of 7 and 5
static bool IsFilter(uint32 filter)
{
    return (filter & 0xFF) < 7 && (filter >> 8 & 0xF) < 5 && (filter >> 12 & 0xF) < 5;
}

// goes through the file as the loaders' stream does: one position that every read moves on, and that a chunk's size only
// moves where theirs is used. So what comes after a chunk is looked for where they look for it. Unlike them it never
// leaves the chunk it's in
class CFileWalk
{
protected:
    CFileWalk(const uint8* pData, size_t size, std::string& error) : m_pData(pData), m_size(size), m_pos(0), m_error(error)
    {
        m_error.clear();
    }

    bool Fail(const char* pReason)
    {
        if (m_error.empty())
            m_error = pReason;
        return false;
    }

    size_t GetLeft(size_t end) const
    {
        return end > m_pos ? end - m_pos : 0;
    }

    // the next bytes, NULL when there aren't as many
    const uint8* Take(size_t size, size_t end)
    {
        if (size > GetLeft(end))
        {
            Fail("cut off");
            return NULL;
        }
        const uint8* p = m_pData + m_pos;
        m_pos += size;
        return p;
    }

    template <class T>
    bool Read(T& value, size_t end)
    {
        const uint8* p = Take(sizeof(T), end);
        if (!p)
            return false;
        value = Load<T>(p);
        return true;
    }

    bool ReadHeader(FileChunk& chunk, size_t end)
    {
        const uint8* p = Take(CHUNK_HEADER_SIZE, end);
        if (!p)
            return false;
        uint32 size = Load<uint32>(p + 4);
        if (size > GetLeft(end))
            return Fail("a chunk is longer than what it's in");
        chunk.type = Load<uint32>(p);
        chunk.version = UnpackVersion(Load<uint32>(p + 8));
        chunk.end = m_pos + size;
        return true;
    }

    // librw's findChunk: the others before it are skipped, and one of type 0 ends the search
    bool FindChunk(uint32 type, FileChunk& chunk, size_t end)
    {
        while (GetLeft(end) >= CHUNK_HEADER_SIZE)
        {
            if (!ReadHeader(chunk, end))
                return false;
            if (chunk.type == 0)
                break;
            if (chunk.type == type)
                return true;
            m_pos = chunk.end;
        }
        return Fail("a chunk is missing");
    }

    bool FindStruct(FileChunk& chunk, size_t end)
    {
        if (!FindChunk(CHUNK_STRUCT, chunk, end))
            return false;
        return chunk.version >= MIN_VERSION || Fail("an old version of the format");
    }

    // the loaders go on where their reading stopped, not at the chunk's end
    bool EndChunk(const FileChunk& chunk)
    {
        return m_pos == chunk.end || Fail("a chunk's size doesn't match what's in it");
    }

    const uint8* const m_pData;
    const size_t m_size;
    size_t m_pos;

private:
    std::string& m_error;
};

// ---- the collision in a dff ----

#define COLLISION_MAX_SIZE 0x40000
#define COLLISION_TAG 0x334C4F43 // "COL3"
#define COLLISION_HEADER_SIZE 32
#define COLLISION_MODEL_SIZE 88
#define COLLISION_VOLUMES 0x2
#define COLLISION_SECTIONS 0x8
#define COLLISION_SPHERE_SIZE 20
#define COLLISION_BOX_SIZE 28
#define COLLISION_VERTEX_SIZE 6
#define COLLISION_TRIANGLE_SIZE 8
#define COLLISION_SECTION_SIZE 28
#define NUM_SURFACE_TYPES 179
// an entity goes into the lists of all the world's sectors its bounds touch
#define COLLISION_MAX_REACH 1000.0f

// ColLoader's LoadModelVer2 keeps the record's arrays as they are, so this is also what the collision takes from them
class CCollisionCheck
{
public:
    // the record from its tag on
    CCollisionCheck(const uint8* pRecord, size_t size) : m_pBase(pRecord + 4), m_size(size - 4) {}

    // NULL: nothing's wrong
    const char* Check()
    {
        const uint8* pModel = m_pBase + COLLISION_HEADER_SIZE - 4;
        if (!AreWithin(pModel, 10, COLLISION_MAX_REACH))
            return "the collision's bounds";

        int32 numSpheres = Load<int16>(pModel + 40);
        int32 numBoxes = Load<int16>(pModel + 42);
        int32 numTriangles = Load<int16>(pModel + 44);
        int32 numShadowTriangles = Load<int32>(pModel + 76);
        uint32 flags = pModel[48];
        // the byte is the lines' count, the game's files never have any
        if (numSpheres < 0 || numBoxes < 0 || numTriangles < 0 || numShadowTriangles < 0 || pModel[46] != 0)
            return "the collision's counts";
        // with nothing after the structure the model gets no data at all, not even an empty one
        if (m_size == GetDataStart() && (flags & COLLISION_VOLUMES || numSpheres || numBoxes || numTriangles || numShadowTriangles))
            return "the collision's data is missing";

        if (!CheckVolumes(Load<uint32>(pModel + 52), numSpheres, COLLISION_SPHERE_SIZE, 4))
            return "the collision's spheres";
        if (!CheckVolumes(Load<uint32>(pModel + 56), numBoxes, COLLISION_BOX_SIZE, 6))
            return "the collision's boxes";
        uint32 triangles = Load<uint32>(pModel + 68);
        // CGlass takes a pane's four corners, from two triangles on
        if (!CheckTriangles(triangles, numTriangles, Load<uint32>(pModel + 64), numTriangles >= 2 ? 4 : 1))
            return "the collision's triangles";
        if (flags & COLLISION_SECTIONS && !CheckSections(triangles, numTriangles))
            return "the collision's sections";
        if (!CheckTriangles(Load<uint32>(pModel + 84), numShadowTriangles, Load<uint32>(pModel + 80), 1))
            return "the shadow's triangles";
        return NULL;
    }

private:
    // the offsets count from the size field
    static size_t GetDataStart()
    {
        return COLLISION_HEADER_SIZE - 4 + COLLISION_MODEL_SIZE;
    }

    const uint8* GetArray(uint32 offset, uint32 count, size_t itemSize)
    {
        if (offset < GetDataStart() || offset > m_size || count > (m_size - offset) / itemSize)
            return NULL;
        return m_pBase + offset;
    }

    // so many values, then the surface's type
    bool CheckVolumes(uint32 offset, uint32 count, size_t itemSize, size_t numValues)
    {
        if (count == 0)
            return true;
        const uint8* p = GetArray(offset, count, itemSize);
        if (!p)
            return false;
        for (uint32 i = 0; i < count; i++, p += itemSize)
            if (!AreWithin(p, numValues, COLLISION_MAX_REACH) || p[numValues * 4] >= NUM_SURFACE_TYPES)
                return false;
        return true;
    }

    // the vertices have no count, only the triangles tell how many there are
    bool CheckTriangles(uint32 offset, uint32 count, uint32 vertexOffset, uint32 minVertices)
    {
        if (count == 0)
            return true;
        const uint8* p = GetArray(offset, count, COLLISION_TRIANGLE_SIZE);
        if (!p)
            return false;
        uint32 last = 0;
        for (uint32 i = 0; i < count; i++, p += COLLISION_TRIANGLE_SIZE)
        {
            for (int j = 0; j < 3; j++)
                if (Load<uint16>(p + j * 2) > last)
                    last = Load<uint16>(p + j * 2);
            if (p[6] >= NUM_SURFACE_TYPES)
                return false;
        }
        return last + 1 >= minVertices && GetArray(vertexOffset, last + 1, COLLISION_VERTEX_SIZE) != NULL;
    }

    // their count is right before the triangles, and they're before it, last to first
    bool CheckSections(uint32 offset, int32 numTriangles)
    {
        if (numTriangles == 0 || offset < GetDataStart() + 4)
            return false;
        const uint8* p = m_pBase + offset - 4;
        uint32 count = Load<uint32>(p);
        if (count > (offset - 4 - GetDataStart()) / COLLISION_SECTION_SIZE)
            return false;
        for (uint32 i = 0; i < count; i++)
        {
            p -= COLLISION_SECTION_SIZE;
            int32 first = Load<int16>(p + 24), last = Load<int16>(p + 26);
            if (!AreFinite(p, 6) || first < 0 || last < first || last >= numTriangles)
                return false;
        }
        return true;
    }

    const uint8* const m_pBase;
    const size_t m_size;
};

// ---- dff ----

#define MAX_FRAMES 255
#define MAX_NODE_NAME 23
#define MAX_MATERIALS 152  // CVisibilityPlugins::RenderAtomicWithAlpha's array
#define MAX_VERTICES 65535 // the indices have 16 bits
#define MAX_TRIANGLES 100000
#define MAX_TEXCOORD_SETS 8
#define TEXTURE_NAME_SIZE 32
#define MAX_LIGHTS 255
#define MAX_2DEFFECTS 255 // CBaseModelInfo's count has 8 bits
#define MAX_BREAK_GROUPS 1024
#define MAX_BONES 64
#define MAX_PED_BONES 32 // the peds' animations are made for the standard skeleton, and have no more nodes
#define MAX_BONE_VALUE 1000.0f
#define MIN_BONE_DETERMINANT 0.001f
#define MAX_BONE_DEPTH 31 // SkinGetBonePositionsToTable's stack
#define HANIM_VERSION 0x100
#define HANIM_KEY_SIZE 36
#define MAX_UV_NODES 8
#define MIN_UV_DURATION 0.001f
#define MAX_UV_FRAMES 4096 // each material that has it may go through them all in a frame
#define MAX_SHADOW_SIZE 100.0f
#define MAX_LENS_FLARE 2 // CCoronas::Render's switch
#define MAX_DOOR_VALUE 1000.0f
#define MAX_EXTRA_COLOUR 16 // two weathers of 8 hours in the time cycle

// Geometry's flags
#define GEOMETRY_TEXTURED 0x4
#define GEOMETRY_PRELIT 0x8
#define GEOMETRY_NORMALS 0x10
#define GEOMETRY_TEXTURED2 0x80
#define GEOMETRY_NATIVE 0x1000000

// HAnimHierarchy's, and its nodes'
#define HANIM_SUBHIERARCHY 1
#define HANIM_NOMATRICES 2
#define HANIM_NODE_POP 1
#define HANIM_NODE_PUSH 2

// the two interpolators librw has for uv animations
#define UVANIM_LINEAR 0x1C0
#define UVANIM_PARAM 0x1C1

// CEscalator's
#define ESCALATOR_STEP_LENGTH 0.4f
#define ESCALATOR_BIG_STEP_LENGTH 3.2f
#define MAX_ESCALATOR_STEPS 42

// the bones the peds' code takes without a look if they're there: from the root to the head, the arms, the legs, the
// belly and the breasts
static const int32 s_aNeededBones[] = {0, 1, 2, 3, 4, 5, 21, 22, 23, 24, 25, 26, 31, 32, 33, 34, 35, 36, 41, 42, 43, 51, 52, 53, 201, 301, 302};

// the textures in particle.txd: a light's are only looked for there, and CShadows doesn't look if its shadow's was found
static const char* const s_apParticleTextures[] = {"wincrack_32",         "white",        "waterwake",  "waterclear256", "txgrassbig1", "txgrassbig0",   "target256",
                                                   "shad_rcbaron",        "shad_ped",     "shad_heli",  "shad_exp",      "shad_car",    "shad_bike",     "seabd32",
                                                   "roadsignfont",        "particleskid", "lunar",      "lockonFire",    "lockon",      "lamp_shad_64",  "headlight1",
                                                   "headlight",           "handman",      "finishFlag", "coronastar",    "coronaringb", "coronareflect", "coronamoon",
                                                   "coronaheadlightline", "cloudmasked",  "cloudhigh",  "cloud1",        "carfx1",      "bloodpool_64"};

class CDffCheck : public CFileWalk
{
public:
    CDffCheck(const uint8* pData, size_t size, bool bSkin, std::string& error) : CFileWalk(pData, size, error), m_bSkin(bSkin) {}

    bool Check()
    {
        FileChunk chunk;
        if (!ReadHeader(chunk, m_size))
            return false;
        // the streaming reads a file's uv animations when they're first in it, then starts over
        if (chunk.type == CHUNK_UVANIMDICT && !CheckUVAnimDict(chunk))
            return false;
        m_pos = 0;
        return FindChunk(CHUNK_CLUMP, chunk, m_size) && CheckClump(chunk);
    }

private:
    enum eOwner
    {
        OWNER_FRAME,
        OWNER_GEOMETRY,
        OWNER_MATERIAL,
        OWNER_TEXTURE,
        OWNER_ATOMIC,
        OWNER_LIGHT,
        OWNER_CLUMP,
    };

    struct Bone
    {
        int32 id;
        uint32 flags;
    };

    // PluginList::streamRead: a chunk goes to its plugin, which has to read just as much as it's long. The plugins are
    // those RwPlugins.cpp attaches and librw has by itself
    bool CheckExtension(eOwner owner, size_t end)
    {
        FileChunk extension, chunk;
        if (!FindChunk(CHUNK_EXTENSION, extension, end))
            return false;

        std::vector<uint32> read;
        while (m_pos < extension.end)
        {
            if (!ReadHeader(chunk, extension.end))
                return false;
            if (!IsPlugin(owner, chunk.type))
            {
                m_pos = chunk.end;
                continue;
            }
            // a second one would replace the first's data without freeing it
            for (uint32 type : read)
                if (type == chunk.type)
                    return Fail("a plugin's data is there twice");
            read.push_back(chunk.type);
            if (!CheckPlugin(owner, chunk) || !EndChunk(chunk))
                return false;
        }
        return true;
    }

    // the others are skipped, a vehicle's collision too (0x253F2FA) in a server's models
    static bool IsPlugin(eOwner owner, uint32 type)
    {
        switch (owner)
        {
            case OWNER_FRAME:
                return type == CHUNK_NODENAME || type == CHUNK_HANIM;
            case OWNER_GEOMETRY:
                return type == CHUNK_MESH || type == CHUNK_NATIVEDATA || type == CHUNK_SKIN || type == CHUNK_NIGHTCOLOURS || type == CHUNK_BREAKABLE || type == CHUNK_2DEFFECT;
            case OWNER_MATERIAL:
                return type == CHUNK_RIGHTS || type == CHUNK_MATFX || type == CHUNK_UVANIM || type == CHUNK_ENVMAP || type == CHUNK_SPECMAP;
            case OWNER_TEXTURE:
                return type == CHUNK_SKYMIPMAP || type == CHUNK_ANISOTROPY;
            case OWNER_ATOMIC:
                return type == CHUNK_RIGHTS || type == CHUNK_SKIN || type == CHUNK_MATFX || type == CHUNK_PIPELINE;
            case OWNER_CLUMP:
                return type == CHUNK_COLLISION;
            default:
                return false;
        }
    }

    bool CheckPlugin(eOwner owner, const FileChunk& chunk)
    {
        switch (chunk.type)
        {
            case CHUNK_NODENAME:
                return CheckNodeName(chunk);
            case CHUNK_HANIM:
                return CheckHAnim(chunk);
            case CHUNK_MESH:
                return CheckMeshes(chunk);
            case CHUNK_NATIVEDATA:
                return Fail("a geometry made for one platform");
            case CHUNK_SKIN:
                return owner == OWNER_GEOMETRY ? CheckSkin(chunk) : Fail("an old skin");
            case CHUNK_NIGHTCOLOURS:
                return CheckNightColours(chunk);
            case CHUNK_BREAKABLE:
                return CheckBreakable(chunk);
            case CHUNK_2DEFFECT:
                return Check2dEffects(chunk);
            case CHUNK_RIGHTS:
                return CheckRights(owner, chunk);
            case CHUNK_MATFX:
                // an atomic's only says that its materials have some
                return owner == OWNER_MATERIAL ? CheckMaterialEffects(chunk) : Take(sizeof(uint32), chunk.end) != NULL;
            case CHUNK_UVANIM:
                return CheckMaterialUVAnims(chunk);
            case CHUNK_ENVMAP:
                return CheckEnvMap(chunk);
            case CHUNK_SPECMAP:
                return CheckSpecMap(chunk);
            case CHUNK_SKYMIPMAP:
            case CHUNK_ANISOTROPY:
            case CHUNK_PIPELINE:
                return Take(sizeof(uint32), chunk.end) != NULL;
            case CHUNK_COLLISION:
                return CheckCollision(chunk);
        }
        return true;
    }

    // UVAnimDictionary::streamRead
    bool CheckUVAnimDict(const FileChunk& dictionary)
    {
        FileChunk chunk;
        int32 count;
        if (!FindStruct(chunk, dictionary.end) || !Read(count, chunk.end) || !EndChunk(chunk))
            return false;
        for (int32 i = 0; i < count; i++)
            if (!FindChunk(CHUNK_ANIMATION, chunk, dictionary.end) || !CheckUVAnim(chunk) || !EndChunk(chunk))
                return false;
        return true;
    }

    bool CheckUVAnim(const FileChunk& chunk)
    {
        const uint32 frameSize = 32;
        // the version, type, number of frames, flags and length, a value nothing reads, the name and the nodes' channels
        const uint8* p = Take(6 * 4 + TEXTURE_NAME_SIZE + MAX_UV_NODES * 4, chunk.end);
        if (!p)
            return false;
        uint32 type = Load<uint32>(p + 4), numFrames = Load<uint32>(p + 8);
        float duration = Load<float>(p + 16);
        // another type's has no name, or nothing to read it with
        if (Load<uint32>(p) != 0x100 || (type != UVANIM_LINEAR && type != UVANIM_PARAM))
            return Fail("an unknown uv animation");
        // AnimInterpolator::addTime takes it off the time until that's in it
        if (!isfinite(duration) || duration < 0.0f || (duration > 0.0f && duration < MIN_UV_DURATION))
            return Fail("a uv animation's length");
        if (!IsTerminated(p + 24, TEXTURE_NAME_SIZE))
            return Fail("a uv animation's name");
        if (numFrames > MAX_UV_FRAMES)
            return Fail("a uv animation's frames");
        if (numFrames > GetLeft(chunk.end) / frameSize)
            return Fail("a uv animation is cut off");

        // the first frame that comes after frame 0 tells how many nodes there are, and each has at least two
        const uint8* pFrames = Take((size_t)numFrames * frameSize, chunk.end);
        uint32 numNodes = 0;
        while (numNodes < numFrames && Load<uint32>(pFrames + (size_t)numNodes * frameSize + 28) != 0)
            numNodes++;
        if (numNodes < 1 || numNodes > MAX_UV_NODES || numNodes * 2 > numFrames)
            return Fail("a uv animation's frames");
        for (uint32 i = 0; i < numFrames; i++)
        {
            const uint8* pFrame = pFrames + (size_t)i * frameSize;
            if (!AreFinite(pFrame, 7) || (i >= numNodes && Load<uint32>(pFrame + 28) >= numFrames))
                return Fail("a uv animation's frames");
        }
        return true;
    }

    // Clump::streamRead
    bool CheckClump(const FileChunk& clump)
    {
        FileChunk chunk;
        if (!FindStruct(chunk, clump.end))
            return false;
        const uint8* pCounts = Take(3 * sizeof(uint32), chunk.end);
        if (!pCounts)
            return false;
        // what's more is skipped here
        m_pos = chunk.end;
        uint32 numLights = Load<uint32>(pCounts + 4);
        if (Load<uint32>(pCounts) != 1)
            return Fail("not one atomic");
        if (numLights > MAX_LIGHTS)
            return Fail("too many lights");
        if (Load<uint32>(pCounts + 8) != 0)
            return Fail("a camera");

        if (!FindChunk(CHUNK_FRAMELIST, chunk, clump.end) || !CheckFrameList(chunk))
            return false;
        if (!FindChunk(CHUNK_GEOMETRYLIST, chunk, clump.end) || !CheckGeometryList(chunk))
            return false;
        if (!FindChunk(CHUNK_ATOMIC, chunk, clump.end) || !CheckAtomic(chunk))
            return false;
        for (uint32 i = 0; i < numLights; i++)
            if (!CheckLight(clump.end))
                return false;
        if (m_bSkin && !CheckSkeleton())
            return false;
        return CheckExtension(OWNER_CLUMP, clump.end);
    }

    // FrameList_::streamRead. Only the first is a root, another one's frames wouldn't be the clump's
    bool CheckFrameList(const FileChunk& list)
    {
        const size_t frameSize = 56;
        FileChunk chunk;
        uint32 count;
        if (!FindStruct(chunk, list.end) || !Read(count, chunk.end))
            return false;
        if (count < 1 || count > MAX_FRAMES)
            return Fail("too many frames, or none");
        for (uint32 i = 0; i < count; i++)
        {
            const uint8* pFrame = Take(frameSize, chunk.end);
            if (!pFrame)
                return false;
            if (!AreFinite(pFrame, 12))
                return Fail("a frame's matrix");
            int32 parent = Load<int32>(pFrame + 48);
            if (i == 0 ? parent >= 0 : parent < 0 || (uint32)parent >= i)
                return Fail("a frame's parent");
        }
        if (!EndChunk(chunk))
            return false;

        m_nodeNames.resize(count);
        for (m_frame = 0; m_frame < count; m_frame++)
            if (!CheckExtension(OWNER_FRAME, list.end))
                return false;
        return true;
    }

    // NodeNameStreamRead
    bool CheckNodeName(const FileChunk& chunk)
    {
        size_t length = GetLeft(chunk.end);
        if (length > MAX_NODE_NAME)
            return Fail("a frame's name is too long");
        // up to a terminator, if it has one
        m_nodeNames[m_frame] = std::string((const char*)Take(length, chunk.end), length).c_str();
        return true;
    }

    // readHAnim
    bool CheckHAnim(const FileChunk& chunk)
    {
        const uint8* p = Take(3 * sizeof(uint32), chunk.end);
        if (!p)
            return false;
        if (Load<uint32>(p) != HANIM_VERSION)
            return Fail("a skeleton's version");
        // a bone alone, or the skeleton too: its flags, the size of a key and the bones
        uint32 numBones = Load<uint32>(p + 8);
        if (numBones == 0)
            return true;
        p = Take(2 * sizeof(uint32), chunk.end);
        if (!p)
            return false;
        if (numBones > MAX_BONES || Load<uint32>(p + 4) != HANIM_KEY_SIZE)
            return Fail("a skeleton's size");

        m_numSkeletons++;
        m_skeletonFlags = Load<uint32>(p);
        m_bones.resize(numBones);
        for (Bone& bone : m_bones)
        {
            p = Take(3 * sizeof(uint32), chunk.end);
            if (!p)
                return false;
            bone.id = Load<int32>(p);
            bone.flags = Load<uint32>(p + 8);
        }
        return true;
    }

    // what PedModelInfo, the animations and the peds take for granted: a skin and one skeleton, with a bone for each of
    // the skin's. A clone only gets a whole skeleton
    bool CheckSkeleton()
    {
        if (m_numSkinBones == 0)
            return Fail("not a skin");
        if (m_numSkinBones > MAX_PED_BONES)
            return Fail("more bones than the animations are for");
        if (m_numSkeletons != 1 || m_skeletonFlags & (HANIM_SUBHIERARCHY | HANIM_NOMATRICES) || m_bones.size() != m_numSkinBones)
            return Fail("the skeleton isn't the skin's");

        // the parents' stack: HAnimHierarchy::updateMatrices starts it at the root, SkinGetBonePositionsToTable after
        // it. Only the last bone may take one more off than there are
        int32 depth = 0, depthAfterRoot = 0;
        for (size_t i = 0; i < m_bones.size(); i++)
        {
            if (m_bones[i].flags & HANIM_NODE_PUSH)
            {
                depth++;
                depthAfterRoot += i > 0;
            }
            if (depth > MAX_BONE_DEPTH)
                return Fail("the skeleton's tree");
            if (m_bones[i].flags & HANIM_NODE_POP)
            {
                depth--;
                depthAfterRoot -= i > 0;
            }
            if (i + 1 < m_bones.size() && (depth < 0 || depthAfterRoot < 0))
                return Fail("the skeleton's tree");
        }

        for (int32 id : s_aNeededBones)
        {
            bool bFound = false;
            for (const Bone& bone : m_bones)
                bFound |= bone.id == id;
            if (!bFound)
                return Fail("the skeleton misses a bone");
        }
        return true;
    }

    bool CheckGeometryList(const FileChunk& list)
    {
        FileChunk chunk;
        uint32 count;
        if (!FindStruct(chunk, list.end) || !Read(count, chunk.end) || !EndChunk(chunk))
            return false;
        // sa-mp takes no other number
        if (count != 1)
            return Fail("not one geometry");
        return FindChunk(CHUNK_GEOMETRY, chunk, list.end) && CheckGeometry(chunk);
    }

    // Geometry::streamRead
    bool CheckGeometry(const FileChunk& geometry)
    {
        FileChunk chunk;
        if (!FindStruct(chunk, geometry.end))
            return false;
        const uint8* pHeader = Take(4 * sizeof(uint32), chunk.end);
        if (!pHeader)
            return false;
        uint32 flags = Load<uint32>(pHeader);
        uint32 numTriangles = Load<uint32>(pHeader + 4);
        m_numVertices = Load<uint32>(pHeader + 8);
        if (flags & GEOMETRY_NATIVE)
            return Fail("a geometry made for one platform");
        if (m_numVertices < 1 || m_numVertices > MAX_VERTICES)
            return Fail("too many vertices, or none");
        if (numTriangles > MAX_TRIANGLES)
            return Fail("too many triangles");
        if (Load<uint32>(pHeader + 12) != 1)
            return Fail("a morphing geometry");
        uint32 numSets = flags >> 16 & 0xFF;
        if (numSets == 0)
            numSets = flags & GEOMETRY_TEXTURED ? 1 : flags & GEOMETRY_TEXTURED2 ? 2 : 0;
        if (numSets > MAX_TEXCOORD_SETS)
            return Fail("too many texture coordinates");

        if (flags & GEOMETRY_PRELIT && !Take(m_numVertices * 4, chunk.end))
            return false;
        if (!Take(m_numVertices * 8 * numSets, chunk.end))
            return false;
        const uint8* pTriangles = Take(numTriangles * 8, chunk.end);
        // the bounding sphere, and if vertices and normals follow. There's room for normals by the flag alone
        const uint8* pMorph = Take(6 * sizeof(uint32), chunk.end);
        if (!pTriangles || !pMorph)
            return false;
        if (!Load<uint32>(pMorph + 16) || !Load<uint32>(pMorph + 20) != !(flags & GEOMETRY_NORMALS))
            return Fail("the vertices or normals are missing");
        const uint8* pVertices = Take(m_numVertices * 12, chunk.end);
        if (!pVertices || (flags & GEOMETRY_NORMALS && !Take(m_numVertices * 12, chunk.end)))
            return false;
        if (!AreFinite(pMorph, 4) || !AreFinite(pVertices, m_numVertices * 3))
            return Fail("a vertex's position");
        if (!EndChunk(chunk))
            return false;

        if (!FindChunk(CHUNK_MATLIST, chunk, geometry.end) || !CheckMaterialList(chunk))
            return false;
        // two vertices, the material and the third
        for (uint32 i = 0; i < numTriangles; i++)
        {
            const uint8* p = pTriangles + i * 8;
            if (Load<uint16>(p) >= m_numVertices || Load<uint16>(p + 2) >= m_numVertices || Load<uint16>(p + 6) >= m_numVertices)
                return Fail("a triangle's vertex");
            if (Load<uint16>(p + 4) >= m_numMaterials)
                return Fail("a triangle's material");
        }

        // only the meshes are drawn, and nothing makes them from the triangles
        return CheckExtension(OWNER_GEOMETRY, geometry.end) && (m_bMeshes || Fail("the meshes are missing"));
    }

    // MaterialList::streamRead: an index is for one of the materials before it
    bool CheckMaterialList(const FileChunk& list)
    {
        FileChunk chunk;
        if (!FindStruct(chunk, list.end) || !Read(m_numMaterials, chunk.end))
            return false;
        if (m_numMaterials < 1 || m_numMaterials > MAX_MATERIALS)
            return Fail("too many materials, or none");
        const uint8* pIndices = Take(m_numMaterials * sizeof(int32), chunk.end);
        if (!pIndices || !EndChunk(chunk))
            return false;
        for (int32 i = 0; i < (int32)m_numMaterials; i++)
        {
            int32 index = Load<int32>(pIndices + i * sizeof(int32));
            if (index >= i)
                return Fail("a material's index");
            if (index < 0 && (!FindChunk(CHUNK_MATERIAL, chunk, list.end) || !CheckMaterial(chunk)))
                return false;
        }
        return true;
    }

    // Material::streamRead
    bool CheckMaterial(const FileChunk& material)
    {
        FileChunk chunk;
        if (!FindStruct(chunk, material.end))
            return false;
        const uint8* p = Take(7 * sizeof(uint32), chunk.end);
        if (!p || !EndChunk(chunk))
            return false;
        bool bTextured = Load<uint32>(p + 12) != 0;
        return (!bTextured || CheckTexture(material.end)) && CheckExtension(OWNER_MATERIAL, material.end);
    }

    // Texture::streamRead, of a material or of its effects
    bool CheckTexture(size_t end)
    {
        FileChunk texture, chunk;
        uint32 filter;
        if (!FindChunk(CHUNK_TEXTURE, texture, end) || !FindStruct(chunk, texture.end) || !Read(filter, chunk.end) || !EndChunk(chunk))
            return false;
        if (!IsFilter(filter))
            return Fail("a texture's filter");
        // its name and its mask's
        for (int i = 0; i < 2; i++)
        {
            if (!FindChunk(CHUNK_STRING, chunk, texture.end))
                return false;
            if (GetLeft(chunk.end) > TEXTURE_NAME_SIZE)
                return Fail("a texture's name is too long");
            m_pos = chunk.end;
        }
        return CheckExtension(OWNER_TEXTURE, texture.end);
    }

    // readAtomicRights and readMaterialRights: an atomic gets the pipeline of the plugin that's named
    bool CheckRights(eOwner owner, const FileChunk& chunk)
    {
        const uint8* p = Take(2 * sizeof(uint32), chunk.end);
        if (!p)
            return false;
        if (owner == OWNER_ATOMIC && Load<uint32>(p) == CHUNK_SKIN && m_numSkinBones == 0)
            return Fail("a skin's pipeline without a skin");
        return true;
    }

    // readMaterialMatFX: the data of an effect the type doesn't have finds no place
    bool CheckMaterialEffects(const FileChunk& chunk)
    {
        enum eEffect
        {
            FX_NONE,
            FX_BUMP,
            FX_ENV,
            FX_BUMP_ENV,
            FX_DUAL,
            FX_UV,
            FX_DUAL_UV,
        };
        static const uint32 aEffects[][2] = {{FX_NONE, FX_NONE}, {FX_BUMP, FX_NONE}, {FX_ENV, FX_NONE}, {FX_BUMP, FX_ENV}, {FX_DUAL, FX_NONE}, {FX_UV, FX_NONE}, {FX_UV, FX_DUAL}};
        uint32 type;
        if (!Read(type, chunk.end))
            return false;
        if (type > FX_DUAL_UV)
            return Fail("an unknown material effect");
        for (uint32 expected : aEffects[type])
        {
            uint32 effect;
            if (!Read(effect, chunk.end))
                return false;
            if (effect != expected)
                return Fail("a material effect's type");
            // a value and two textures, or two values and one
            bool bOk = true;
            if (effect == FX_BUMP)
                bOk = Take(sizeof(uint32), chunk.end) && CheckOptionalTexture(chunk.end) && CheckOptionalTexture(chunk.end);
            else if (effect == FX_ENV || effect == FX_DUAL)
                bOk = Take(2 * sizeof(uint32), chunk.end) && CheckOptionalTexture(chunk.end);
            if (!bOk)
                return false;
        }
        return true;
    }

    bool CheckOptionalTexture(size_t end)
    {
        uint32 bTexture;
        return Read(bTexture, end) && (!bTexture || CheckTexture(end));
    }

    // readUVAnim: a name for each of the mask's bits
    bool CheckMaterialUVAnims(const FileChunk& chunk)
    {
        FileChunk names;
        uint32 mask;
        if (!FindChunk(CHUNK_STRUCT, names, chunk.end) || !Read(mask, names.end))
            return false;
        for (int i = 0; i < MAX_UV_NODES; i++)
        {
            if (!(mask & 1u << i))
                continue;
            const uint8* pName = Take(TEXTURE_NAME_SIZE, names.end);
            if (!pName)
                return false;
            if (!IsTerminated(pName, TEXTURE_NAME_SIZE))
                return Fail("a uv animation's name");
        }
        return true;
    }

    // pluginEnvMatStreamReadCB
    bool CheckEnvMap(const FileChunk& chunk)
    {
        const uint8* p = Take(6 * sizeof(uint32), chunk.end);
        if (!p)
            return false;
        // the last value is where the texture was in the exporter's memory, and is taken for a pointer
        return (AreFinite(p, 5) && Load<uint32>(p + 20) == 0) || Fail("a material's reflection");
    }

    // pluginSpecMatStreamReadCB
    bool CheckSpecMap(const FileChunk& chunk)
    {
        const size_t nameSize = 24;
        const uint8* p = Take(4 + nameSize, chunk.end);
        if (!p)
            return false;
        return (AreFinite(p, 1) && IsTerminated(p + 4, nameSize)) || Fail("a material's specular map");
    }

    // readMesh
    bool CheckMeshes(const FileChunk& chunk)
    {
        const uint8* pHeader = Take(3 * sizeof(uint32), chunk.end);
        if (!pHeader)
            return false;
        // triangles or strips of them. A mesh is a draw, and there's one for each material
        uint32 bStrips = Load<uint32>(pHeader), numMeshes = Load<uint32>(pHeader + 4);
        size_t numLeft = Load<uint32>(pHeader + 8);
        if (bStrips > 1 || numMeshes < 1 || numMeshes > MAX_MATERIALS || numLeft < 3 || numLeft > MAX_TRIANGLES * 3)
            return Fail("the meshes");
        for (uint32 i = 0; i < numMeshes; i++)
        {
            const uint8* p = Take(2 * sizeof(uint32), chunk.end);
            if (!p)
                return false;
            size_t numIndices = Load<uint32>(p);
            if (Load<uint32>(p + 4) >= m_numMaterials)
                return Fail("a mesh's material");
            // all the meshes' indices are in one array. A material nothing uses has an empty mesh
            if (numIndices > numLeft)
                return Fail("a mesh's number of indices");
            numLeft -= numIndices;
            p = Take(numIndices * sizeof(uint32), chunk.end);
            if (!p)
                return false;
            for (size_t j = 0; j < numIndices; j++)
                if (Load<uint32>(p + j * sizeof(uint32)) >= m_numVertices)
                    return Fail("a mesh's vertex");
        }
        m_bMeshes = true;
        return numLeft == 0 || Fail("the meshes' number of indices");
    }

    // readSkin
    bool CheckSkin(const FileChunk& chunk)
    {
        const uint8* pHeader = Take(4, chunk.end);
        if (!pHeader)
            return false;
        uint32 numBones = pHeader[0], numUsed = pHeader[1];
        // no used ones is the older format
        if (numBones < 1 || numBones > MAX_BONES || numUsed < 1 || numUsed > numBones || pHeader[2] > 4)
            return Fail("the skin's number of bones");
        const uint8* pUsed = Take(numUsed, chunk.end);
        const uint8* pBones = Take(m_numVertices * 4, chunk.end);
        const uint8* pWeights = Take(m_numVertices * 16, chunk.end);
        const uint8* pMatrices = Take(numBones * 64, chunk.end);
        const uint8* pSplit = Take(3 * sizeof(uint32), chunk.end);
        if (!pUsed || !pBones || !pWeights || !pMatrices || !pSplit)
            return false;
        for (uint32 i = 0; i < numUsed; i++)
            if (pUsed[i] >= numBones)
                return Fail("the skin's used bones");
        for (uint32 i = 0; i < m_numVertices * 4; i++)
        {
            // a bone without weight can be any, but the shader looks it up all the same
            float weight = Load<float>(pWeights + i * 4);
            if (!isfinite(weight) || pBones[i] >= (weight != 0.0f ? numBones : MAX_BONES))
                return Fail("a vertex's bones");
        }
        for (uint32 i = 0; i < numBones; i++)
            if (!CheckBoneMatrix(pMatrices + i * 64))
                return Fail("a bone's matrix");
        // split into parts of fewer bones, sa-mp takes none
        for (int i = 0; i < 3; i++)
            if (Load<uint32>(pSplit + i * 4) != 0)
                return Fail("a split skin");
        m_numSkinBones = numBones;
        return true;
    }

    // SkinGetBonePositionsToTable inverts it: the bones' positions come from that, and nan would get everywhere
    static bool CheckBoneMatrix(const uint8* p)
    {
        // a row is three values and one that's anything
        float m[3][3];
        for (int i = 0; i < 4; i++)
        {
            if (!AreWithin(p + i * 16, 3, MAX_BONE_VALUE))
                return false;
            if (i < 3)
                memcpy(m[i], p + i * 16, sizeof(m[i]));
        }
        float determinant =
            m[0][0] * (m[1][1] * m[2][2] - m[1][2] * m[2][1]) + m[0][1] * (m[1][2] * m[2][0] - m[1][0] * m[2][2]) + m[0][2] * (m[1][0] * m[2][1] - m[1][1] * m[2][0]);
        return fabsf(determinant) >= MIN_BONE_DETERMINANT;
    }

    // pluginExtraVertColourStreamReadCB
    bool CheckNightColours(const FileChunk& chunk)
    {
        uint32 bColours;
        return Read(bColours, chunk.end) && (!bColours || Take(m_numVertices * 4, chunk.end));
    }

    // BreakableStreamRead, and SetBreakInfo when the object breaks
    bool CheckBreakable(const FileChunk& chunk)
    {
        uint32 bBreakable;
        if (!Read(bBreakable, chunk.end))
            return false;
        if (!bBreakable)
            return true;
        const uint8* pHeader = Take(13 * sizeof(uint32), chunk.end);
        if (!pHeader)
            return false;
        uint32 numVertices = Load<uint16>(pHeader + 4);
        uint32 numTriangles = Load<uint16>(pHeader + 20);
        uint32 numGroups = Load<uint16>(pHeader + 32);
        // each group goes through all the triangles
        if (numGroups > MAX_BREAK_GROUPS)
            return Fail("too many breakable parts");
        const uint8* pVertices = Take(numVertices * 12, chunk.end);
        // their texture coordinates and colours
        const uint8* pLooks = Take(numVertices * 12, chunk.end);
        const uint8* pIndices = Take(numTriangles * 6, chunk.end);
        const uint8* pGroups = Take(numTriangles * 2, chunk.end);
        // the groups' textures, then the masks
        const uint8* pNames = Take(numGroups * 2 * TEXTURE_NAME_SIZE, chunk.end);
        const uint8* pColours = Take(numGroups * 12, chunk.end);
        if (!pVertices || !pLooks || !pIndices || !pGroups || !pNames || !pColours)
            return false;
        if (!AreFinite(pVertices, numVertices * 3) || !AreFinite(pColours, numGroups * 3))
            return Fail("the breakable parts");
        for (uint32 i = 0; i < numTriangles * 3; i++)
            if (Load<uint16>(pIndices + i * 2) >= numVertices)
                return Fail("a breakable part's vertex");
        for (uint32 i = 0; i < numTriangles; i++)
            if (Load<uint16>(pGroups + i * 2) >= numGroups)
                return Fail("a breakable part's number");
        for (uint32 i = 0; i < numGroups * 2; i++)
            if (!IsTerminated(pNames + i * TEXTURE_NAME_SIZE, TEXTURE_NAME_SIZE))
                return Fail("a breakable part's texture");
        return true;
    }

    // RpGeometry2dEffectStreamRead
    bool Check2dEffects(const FileChunk& chunk)
    {
        uint32 count;
        if (!Read(count, chunk.end))
            return false;
        if (count > MAX_2DEFFECTS)
            return Fail("too many effects");
        for (uint32 i = 0; i < count; i++)
        {
            // the position, the type and the size of what follows
            const uint8* pHeader = Take(5 * sizeof(uint32), chunk.end);
            if (!pHeader)
                return false;
            uint32 size = Load<uint32>(pHeader + 16);
            const uint8* pEffect = Take(size, chunk.end);
            if (!pEffect)
                return false;
            if (!AreFinite(pHeader, 3) || !Check2dEffect(Load<uint32>(pHeader + 12), size, pEffect, pHeader))
                return Fail("an effect");
        }
        return true;
    }

    // one of another size than its type's is skipped, but one of an unknown type isn't
    static bool Check2dEffect(uint32 type, uint32 size, const uint8* p, const uint8* pPosition)
    {
        enum eEffect
        {
            EFFECT_LIGHT = 0,
            EFFECT_PARTICLE = 1,
            EFFECT_PEDQUEUE = 3,
            EFFECT_SUNGLARE = 4,
            EFFECT_ENTRYEXIT = 6,
            EFFECT_ROADSIGN = 7,
            EFFECT_TRIGGERPOINT = 8,
            EFFECT_COVERPOINT = 9,
            EFFECT_ESCALATOR = 10,
        };
        const size_t nameSize = 24, shortNameSize = 8;
        switch (type)
        {
            case EFFECT_LIGHT:
                // the older one has no direction
                return (size != 80 && size != 76) || CheckLightEffect(p);
            case EFFECT_PARTICLE:
                return size != nameSize || IsTerminated(p, nameSize);
            case EFFECT_PEDQUEUE:
                // one of ten types, and a script's name
                return size != 56 || (Load<uint32>(p) < 10 && AreFinite(p + 4, 9) && IsTerminated(p + 40, shortNameSize));
            case EFFECT_SUNGLARE:
                // has no data, and what's there isn't skipped
                return size == 0;
            case EFFECT_ENTRYEXIT:
                // the player gets the last angle, and turns that are too many are taken off one at a time
                return (size != 44 && size != 40) || (AreWithin(p, 7, MAX_DOOR_VALUE) && p[31] <= MAX_EXTRA_COLOUR && IsTerminated(p + 32, shortNameSize));
            case EFFECT_ROADSIGN:
                return size != 88 || AreFinite(p, 5);
            case EFFECT_TRIGGERPOINT:
                return true;
            case EFFECT_COVERPOINT:
                return size != 12 || AreFinite(p, 2);
            case EFFECT_ESCALATOR:
                return size != 40 || (AreFinite(p, 9) && p[36] <= 1 && CheckEscalator(pPosition, p));
            default:
                return false;
        }
    }

    // CEntity::ProcessLightsForEntity: the colour, the distance it's seen from, the light's size, the corona's and the
    // shadow's, the lens flare and the two textures
    static bool CheckLightEffect(const uint8* p)
    {
        const size_t nameSize = 24;
        const char* pShadow = (const char*)p + 49;
        if (!AreFinite(p + 4, 4) || p[22] > MAX_LENS_FLARE || !IsTerminated(p + 25, nameSize) || !IsTerminated(p + 49, nameSize))
            return false;
        // a shadow goes through the sectors it reaches
        float shadowSize = Load<float>(p + 16);
        if (shadowSize == 0.0f)
            return true;
        bool bFound = false;
        for (const char* pName : s_apParticleTextures)
            bFound |= IsSameName(pName, pShadow);
        return bFound && fabsf(shadowSize) <= MAX_SHADOW_SIZE;
    }

    // the textures' names are the same in any case
    static bool IsSameName(const char* p, const char* q)
    {
        auto lower = [](char c) { return c >= 'A' && c <= 'Z' ? (char)(c + 'a' - 'A') : c; };
        while (*p && lower(*p) == lower(*q))
            p++, q++;
        return !*p && !*q;
    }

    // CEscalator::AddThisOne works its steps out from the three parts' lengths, and has room for so many
    static bool CheckEscalator(const uint8* pStart, const uint8* pPoints)
    {
        const float aStepLengths[] = {ESCALATOR_BIG_STEP_LENGTH, ESCALATOR_STEP_LENGTH, ESCALATOR_BIG_STEP_LENGTH};
        const uint8* pFrom = pStart;
        float steps = 0.0f;
        for (int i = 0; i < 3; i++)
        {
            const uint8* pTo = pPoints + i * 12;
            float sum = 0.0f;
            for (int j = 0; j < 3; j++)
            {
                float side = Load<float>(pTo + j * 4) - Load<float>(pFrom + j * 4);
                sum += side * side;
            }
            // a little longer, the object's matrix rounds
            steps += 1.0f + floorf((sqrtf(sum) + 0.01f) / aStepLengths[i]);
            pFrom = pTo;
        }
        return steps <= MAX_ESCALATOR_STEPS;
    }

    // Atomic::streamReadClump
    bool CheckAtomic(const FileChunk& atomic)
    {
        FileChunk chunk;
        if (!FindStruct(chunk, atomic.end))
            return false;
        // the frame, the geometry, the flags and nothing
        const uint8* p = Take(4 * sizeof(uint32), chunk.end);
        if (!p || !EndChunk(chunk))
            return false;
        uint32 frame = Load<uint32>(p);
        if (frame >= m_nodeNames.size() || Load<uint32>(p + 4) != 0)
            return Fail("the atomic's frame or geometry");
        // SetRelatedModelInfoCB would make it the damaged version of a model that can't have one
        const std::string& name = m_nodeNames[frame];
        if (!m_bSkin && name.size() >= 4 && name.compare(name.size() - 4, 4, "_dam") == 0)
            return Fail("a damaged version");
        return CheckExtension(OWNER_ATOMIC, atomic.end);
    }

    // Light::streamRead, its frame before it
    bool CheckLight(size_t end)
    {
        FileChunk light, chunk;
        uint32 frame;
        if (!FindStruct(chunk, end) || !Read(frame, chunk.end) || !EndChunk(chunk))
            return false;
        if (frame >= m_nodeNames.size())
            return Fail("a light's frame");
        if (!FindChunk(CHUNK_LIGHT, light, end) || !FindStruct(chunk, light.end))
            return false;
        // the radius, the colour and the angle, then the type and flags
        const uint8* p = Take(6 * sizeof(uint32), chunk.end);
        if (!p || !EndChunk(chunk))
            return false;
        return (AreFinite(p, 5) || Fail("a light")) && CheckExtension(OWNER_LIGHT, light.end);
    }

    // ServerCollisionStreamRead
    bool CheckCollision(const FileChunk& chunk)
    {
        size_t length = GetLeft(chunk.end);
        if (length < COLLISION_HEADER_SIZE + COLLISION_MODEL_SIZE || length > COLLISION_MAX_SIZE)
            return Fail("the collision's size");
        const uint8* pRecord = Take(length, chunk.end);
        // the tag and the size field aren't in the size
        size_t size = (size_t)Load<uint32>(pRecord + 4) + 8;
        if (Load<uint32>(pRecord) != COLLISION_TAG || size < COLLISION_HEADER_SIZE + COLLISION_MODEL_SIZE || size > length)
            return Fail("the collision isn't a col3 record");
        const char* pReason = CCollisionCheck(pRecord, size).Check();
        return !pReason || Fail(pReason);
    }

    const bool m_bSkin;
    std::vector<std::string> m_nodeNames;
    size_t m_frame = 0; // whose extension is read
    std::vector<Bone> m_bones;
    uint32 m_numSkeletons = 0;
    uint32 m_skeletonFlags = 0;
    uint32 m_numSkinBones = 0;
    uint32 m_numVertices = 0;
    uint32 m_numMaterials = 0;
    bool m_bMeshes = false;
};

// ---- txd ----

#define MAX_TEXTURES 1024
#define MAX_TEXTURE_SIDE 2048
#define PLATFORM_D3D8 8
#define PLATFORM_D3D9 9

// Raster's type and formats
#define RASTER_TEXTURE 4
#define RASTER_1555 0x100
#define RASTER_565 0x200
#define RASTER_4444 0x300
#define RASTER_LUM8 0x400
#define RASTER_8888 0x500
#define RASTER_888 0x600
#define RASTER_555 0xA00
#define RASTER_PIXELS 0xF00
#define RASTER_AUTOMIPMAP 0x1000
#define RASTER_PAL8 0x2000
#define RASTER_PAL4 0x4000
#define RASTER_MIPMAP 0x8000

// a d3d9 texture's flags
#define TEXTURE_CUBE 2
#define TEXTURE_COMPRESSED 8

class CTxdCheck : public CFileWalk
{
public:
    CTxdCheck(const uint8* pData, size_t size, std::string& error) : CFileWalk(pData, size, error) {}

    // CTxdStore::LoadTxd, RwTexDictionaryGtaStreamRead
    bool Check()
    {
        FileChunk dictionary, chunk;
        if (!FindChunk(CHUNK_TEXDICTIONARY, dictionary, m_size) || !FindChunk(CHUNK_STRUCT, chunk, dictionary.end))
            return false;
        // the device's id is after the count, and what's more is skipped
        const uint8* p = Take(2 * sizeof(uint16), chunk.end);
        if (!p)
            return false;
        m_pos = chunk.end;
        uint32 count = Load<uint16>(p);
        if (count > MAX_TEXTURES)
            return Fail("too many textures");
        for (uint32 i = 0; i < count; i++)
            if (!FindChunk(CHUNK_TEXTURENATIVE, chunk, dictionary.end) || !CheckTexture(chunk.end))
                return false;
        return true;
    }

private:
    // d3d8's and d3d9's readNativeTexture. The next texture is looked for right after the last level
    bool CheckTexture(size_t end)
    {
        const size_t nameSize = 32;
        FileChunk chunk;
        if (!FindChunk(CHUNK_STRUCT, chunk, end))
            return false;
        const uint8* p = Take(88, chunk.end);
        if (!p)
            return false;
        uint32 platform = Load<uint32>(p);
        if (platform != PLATFORM_D3D8 && platform != PLATFORM_D3D9)
            return Fail("a texture for another platform");
        if (!IsFilter(Load<uint32>(p + 4)))
            return Fail("a texture's filter");
        // its name and its mask's
        if (!IsTerminated(p + 8, nameSize) || !IsTerminated(p + 8 + nameSize, nameSize))
            return Fail("a texture's name is too long");

        // the raster's type and flags are added to the format's low byte
        uint32 format = Load<uint32>(p + 72);
        if (p[86] != RASTER_TEXTURE || format & ~(RASTER_PIXELS | RASTER_AUTOMIPMAP | RASTER_PAL8 | RASTER_PAL4 | RASTER_MIPMAP))
            return Fail("a texture's format");
        uint32 width = Load<uint16>(p + 80), height = Load<uint16>(p + 82);
        if (width < 1 || width > MAX_TEXTURE_SIDE || height < 1 || height > MAX_TEXTURE_SIDE)
            return Fail("a texture's size");
        uint32 depth = p[84], numLevels = p[85], maxLevels = 1;
        while (width >> maxLevels || height >> maxLevels)
            maxLevels++;
        if (numLevels < 1 || numLevels > maxLevels)
            return Fail("a texture's number of mipmaps");
        uint32 dxt = 0;
        if (!GetCompression(platform, p, dxt))
            return false;

        uint32 pixelSize = 0;
        switch (format & RASTER_PIXELS)
        {
            case RASTER_LUM8:
                pixelSize = 1;
                break;
            case RASTER_1555:
            case RASTER_565:
            case RASTER_4444:
            case RASTER_555:
                pixelSize = 2;
                break;
            case RASTER_8888:
            case RASTER_888:
                pixelSize = 4;
                break;
            default:
                return Fail("a texture's format");
        }
        uint32 palette = format & (RASTER_PAL4 | RASTER_PAL8);
        if (palette)
        {
            // its colours have four bytes, and a compressed texture has no room for one
            if (palette == (RASTER_PAL4 | RASTER_PAL8) || pixelSize != 4 || dxt)
                return Fail("a texture's palette");
            pixelSize = 1;
            if (!Take((palette == RASTER_PAL4 ? 32 : 256) * 4, chunk.end))
                return false;
        }

        // the raster has only the first level without mipmaps, or if they're made from it. The others are skipped then
        bool bMipmaps = format & RASTER_MIPMAP && (dxt || !(format & RASTER_AUTOMIPMAP));
        // what a file leaves out stays as the memory was. In the small palette that can be a colour it doesn't have
        bool bAll = palette == RASTER_PAL4;
        if (bAll && bMipmaps && numLevels != maxLevels)
            return Fail("a texture's number of mipmaps");
        for (uint32 i = 0; i < numLevels; i++)
        {
            uint32 size;
            if (!Read(size, chunk.end))
                return false;
            const uint8* pLevel = Take(size, chunk.end);
            if (!pLevel)
                return false;
            if (i > 0 && !bMipmaps)
                continue;

            uint32 w = width >> i ? width >> i : 1, h = height >> i ? height >> i : 1;
            uint32 room = dxt ? (w + 3) / 4 * ((h + 3) / 4) * (dxt == 1 ? 8 : 16) : w * h * pixelSize;
            // many files leave the smallest levels empty. But the first has to be whole, or a small file could ask for a
            // lot of memory. One with three bytes a pixel looks wrong and does no harm
            bool bWhole = size == room || (depth == 24 && pixelSize == 4 && !dxt && size == w * h * 3);
            if (size > room || ((i == 0 || bAll) && !bWhole))
                return Fail("the size of a texture's data");
            // without the graphics card's help whole blocks are unpacked
            if (dxt && ((w > 4 && w % 4) || (h > 4 && h % 4)))
                return Fail("a compressed texture's size");
            for (uint32 j = 0; bAll && j < size; j++)
                if (pLevel[j] > 15)
                    return Fail("a texture's palette");
        }
        return EndChunk(chunk);
    }

    // dxt: 0 for none. Nothing unpacks 2 and 4
    bool GetCompression(uint32 platform, const uint8* p, uint32& dxt)
    {
        uint32 flags = p[87];
        if (platform == PLATFORM_D3D8)
            dxt = flags;
        else if (flags & TEXTURE_CUBE)
            return Fail("a cube map");
        else if (flags & TEXTURE_COMPRESSED)
            dxt = memcmp(p + 76, "DXT", 3) == 0 && p[79] > '0' ? p[79] - '0' : 2;
        return dxt == 0 || dxt == 1 || dxt == 3 || dxt == 5 || Fail("a texture's compression");
    }
};

bool CheckCustomDff(const uint8* pData, size_t size, bool bSkin, std::string& error)
{
    if (size > MAX_FILE_SIZE)
    {
        error = "too big";
        return false;
    }
    return CDffCheck(pData, size, bSkin, error).Check();
}

bool CheckCustomTxd(const uint8* pData, size_t size, std::string& error)
{
    if (size > MAX_FILE_SIZE)
    {
        error = "too big";
        return false;
    }
    return CTxdCheck(pData, size, error).Check();
}
