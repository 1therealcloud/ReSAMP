// loadTextureDictionary and loadSprite: a txd slot of the script's own, its sprites in the scripts' sprites from the top
#include "../../RwStuff/TxdStore.h"
#include "../../Renderer/Sprite2d.h"
#include "../../platform/platform.h"
#include "../script.h"
#include "LuaNatives.h"
#include "LuaScript.h"
#include "MoonLoader.h"

#include <string>
#include <unordered_map>
#include <vector>

struct SScriptTextures
{
    int32 txdSlot = -1;
    std::vector<int32> sprites; // ScriptSprites' indices
};

static std::unordered_map<CLuaScript*, SScriptTextures> ms_textures;

static bool IsSpriteUsed(int32 index)
{
    if (CTheScripts::ScriptSprites[index].mpTexture)
        return true;
    for (auto& it : ms_textures)
        for (int32 sprite : it.second.sprites)
            if (sprite == index)
                return true;
    return false;
}

static void FreeTextures(SScriptTextures& textures)
{
    for (int32 sprite : textures.sprites)
        CTheScripts::ScriptSprites[sprite].Delete();
    textures.sprites.clear();
    if (textures.txdSlot != -1)
    {
        CTxdStore::RemoveTxdSlot(textures.txdSlot);
        textures.txdSlot = -1;
    }
}

// moonloader's resource\txd, then the game's models\txd and models
static bool FindTxd(const char* name, std::string& path)
{
    std::string candidates[] = {
        std::string(CMoonLoader::GetDirectory()) + "/resource/txd/" + name + ".txd",
        std::string("models/txd/") + name + ".txd",
        std::string("models/") + name + ".txd",
    };
    for (const std::string& candidate : candidates)
    {
        char resolved[MAX_RESOLVED_PATH];
        if (GetPathType(ResolveGamePath(candidate.c_str(), resolved, sizeof(resolved))) == PATH_FILE)
        {
            path = resolved;
            return true;
        }
    }
    return false;
}

static int loadTextureDictionary(lua_State* L)
{
    const char* name = luaL_checkstring(L, 1);
    CLuaScript* pScript = CLuaScript::FromState(L);
    std::string path;
    if (!pScript || !FindTxd(name, path))
    {
        lua_pushboolean(L, false);
        return 1;
    }
    SScriptTextures& textures = ms_textures[pScript];
    if (textures.txdSlot != -1)
        CTxdStore::RemoveTxdSlot(textures.txdSlot);
    std::string slotName = "moon" + std::to_string(pScript->m_id);
    textures.txdSlot = CTxdStore::AddTxdSlot(slotName.c_str());
    bool bLoaded = textures.txdSlot != -1 && CTxdStore::LoadTxd(textures.txdSlot, path.c_str());
    if (bLoaded)
        CTxdStore::AddRef(textures.txdSlot);
    lua_pushboolean(L, bLoaded);
    return 1;
}

// the sprite's id for drawSprite, 0 if there's no dictionary or no free sprite
static int loadSprite(lua_State* L)
{
    const char* name = luaL_checkstring(L, 1);
    CLuaScript* pScript = CLuaScript::FromState(L);
    auto it = pScript ? ms_textures.find(pScript) : ms_textures.end();
    if (it == ms_textures.end() || it->second.txdSlot == -1)
    {
        lua_pushinteger(L, 0);
        return 1;
    }
    int32 index = NUM_SCRIPT_SPRITES - 1;
    while (index >= 0 && IsSpriteUsed(index))
        index--;
    if (index < 0)
    {
        lua_pushinteger(L, 0);
        return 1;
    }
    std::string lower = name;
    for (char& c : lower)
        c = (char)SDL_tolower((unsigned char)c);
    CTxdStore::PushCurrentTxd();
    CTxdStore::SetCurrentTxd(it->second.txdSlot);
    CTheScripts::ScriptSprites[index].SetTexture(lower.c_str());
    CTxdStore::PopCurrentTxd();
    it->second.sprites.push_back(index);
    lua_pushinteger(L, index + 1);
    return 1;
}

static int freeTextures(lua_State* L)
{
    auto it = ms_textures.find(CLuaScript::FromState(L));
    if (it != ms_textures.end())
    {
        FreeTextures(it->second);
        ms_textures.erase(it);
    }
    return 0;
}

// a text's width through sampfuncs' (renderGetFontDrawTextLength)
static int32 TextWidth(lua_State* L, int fontIndex, const char* text, size_t length)
{
    lua_getglobal(L, "renderGetFontDrawTextLength");
    lua_pushvalue(L, fontIndex);
    lua_pushlstring(L, text, length);
    lua_call(L, 2, 1);
    int32 width = (int32)lua_tointeger(L, -1);
    lua_pop(L, 1);
    return width;
}

static int renderGetFontCharWidth(lua_State* L)
{
    char c;
    if (lua_type(L, 2) == LUA_TSTRING)
        c = luaL_checkstring(L, 2)[0];
    else
        c = (char)luaL_checkinteger(L, 2);
    lua_pushnumber(L, TextWidth(L, 1, &c, 1));
    return 1;
}

// the index of the char at the x, the text's length past its end
static int renderGetFontCharIndexAt(lua_State* L)
{
    size_t length = 0;
    const char* text = luaL_checklstring(L, 2, &length);
    float x = (float)luaL_checknumber(L, 3);
    size_t index = 0;
    while (index < length && TextWidth(L, 1, text, index + 1) <= x)
        index++;
    lua_pushinteger(L, (lua_Integer)index);
    return 1;
}

void RegisterSpriteNatives(lua_State* L)
{
    lua_register(L, "renderGetFontCharWidth", renderGetFontCharWidth);
    lua_register(L, "renderGetFontCharIndexAt", renderGetFontCharIndexAt);
    lua_register(L, "loadTextureDictionary", loadTextureDictionary);
    lua_register(L, "loadSprite", loadSprite);
    lua_register(L, "freeTextures", freeTextures);
}

void ReleaseSpriteNatives(CLuaScript* pScript)
{
    auto it = ms_textures.find(pScript);
    if (it != ms_textures.end())
    {
        FreeTextures(it->second);
        ms_textures.erase(it);
    }
}
