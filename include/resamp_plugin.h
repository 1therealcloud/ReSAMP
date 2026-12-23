// ReSAMP's plugin api: a plugin is a .dll2 (.so2 on linux and macos) in the game's folder or its plugins folder with a class derived from IPlugin
// and RESAMP_PLUGIN(its name) in one of its files
#pragma once

#include <stdint.h>

// what crosses between the game and a plugin:
// - no stl types and no exceptions, strings are const char* and last until the call returns
// - what the game made is given back with its Release, never deleted
// - everything's called on the game's thread, and only there, but IConsole::Print and IFiles::ResolvePath
// - paths are in the system's charset, sa-mp's texts in the server's, the console's and the clipboard in utf-8
// - no overloaded virtuals, compilers lay them out differently; new ones go last in their class

// 0 while the api's in the making: a plugin has to be built with the game's own header. From 1 on older plugins load too
#define RESAMP_API_VERSION 0

#ifdef _WIN32
#define RESAMP_CALL __cdecl
#define RESAMP_EXPORT __declspec(dllexport)
#else
#define RESAMP_CALL
#define RESAMP_EXPORT __attribute__((visibility("default")))
#endif

enum eReSAMPArg : int32_t
{
    RESAMP_ARG_INT,
    RESAMP_ARG_FLOAT,
    RESAMP_ARG_LABEL,     // a short name, up to 15 characters
    RESAMP_ARG_STRING,    // over 255 characters it goes as an address in the scripts' memory
    RESAMP_ARG_GLOBAL,    // a global variable by its offset in bytes, 4 for each
    RESAMP_ARG_END,       // ends the list of a command that takes any number of arguments
    RESAMP_ARG_OUT,       // the command's result, 4 bytes
    RESAMP_ARG_OUT_LABEL, // a short name, up to 8 characters
};

struct ReSAMPArg
{
    eReSAMPArg type;
    uint32_t size; // the string's length or the out label's buffer
    union
    {
        int32_t i;
        float f;
        const char* s;
        void* out;
    };

    static ReSAMPArg Int(int32_t value)
    {
        ReSAMPArg arg = {RESAMP_ARG_INT, 0, {0}};
        arg.i = value;
        return arg;
    }
    static ReSAMPArg Float(float value)
    {
        ReSAMPArg arg = {RESAMP_ARG_FLOAT, 0, {0}};
        arg.f = value;
        return arg;
    }
    static ReSAMPArg Label(const char* text)
    {
        ReSAMPArg arg = {RESAMP_ARG_LABEL, Length(text), {0}};
        arg.s = text;
        return arg;
    }
    static ReSAMPArg String(const char* text)
    {
        ReSAMPArg arg = {RESAMP_ARG_STRING, Length(text), {0}};
        arg.s = text;
        return arg;
    }
    static ReSAMPArg Global(int32_t index)
    {
        ReSAMPArg arg = {RESAMP_ARG_GLOBAL, 0, {0}};
        arg.i = index * 4;
        return arg;
    }
    static ReSAMPArg End()
    {
        return {RESAMP_ARG_END, 0, {0}};
    }
    static ReSAMPArg Out(int32_t* value)
    {
        ReSAMPArg arg = {RESAMP_ARG_OUT, 4, {0}};
        arg.out = value;
        return arg;
    }
    static ReSAMPArg Out(float* value)
    {
        ReSAMPArg arg = {RESAMP_ARG_OUT, 4, {0}};
        arg.out = value;
        return arg;
    }
    static ReSAMPArg OutLabel(char* buffer, uint32_t size)
    {
        ReSAMPArg arg = {RESAMP_ARG_OUT_LABEL, size, {0}};
        arg.out = buffer;
        return arg;
    }

private:
    static uint32_t Length(const char* text)
    {
        uint32_t length = 0;
        while (text && text[length])
            length++;
        return length;
    }
};

enum eReSAMPCall : int32_t
{
    RESAMP_CALL_FAILED = -1, // bad arguments, a crash inside the command or too early
    RESAMP_CALL_FALSE,       // it ran, the condition's false (or it has none)
    RESAMP_CALL_TRUE,
};

// a script of the plugin's own that runs the game's, cleo's and sampfuncs' commands one at a time
class IScriptThread
{
public:
    // from the first OnFrame on. A command's event may call the same thread again
    virtual eReSAMPCall Call(uint16_t opcode, const ReSAMPArg* args, uint32_t count) = 0;
    virtual void Release() = 0;

protected:
    ~IScriptThread() {}
};

// a running script as its commands see it, the start of the game's own
struct ReSAMPScript
{
    ReSAMPScript* next;
    ReSAMPScript* previous;
    char name[8]; // no terminator if it's all taken
    uint8_t* base;
    uint8_t* pc; // the next argument or command
    uint8_t* stack[8];
    uint16_t stackDepth;
    int32_t locals[34]; // the last two are the timers
    bool active;
    bool condition;
    bool mission;
    bool miniGame;
    uint32_t wakeTime;
    uint16_t andOr; // what's left of an if's conditions: 1-8 and, 21-28 or
    bool negated;   // the command's condition is
    bool deathArrestCheck;
    bool deathArrestDone;
    int32_t cutsceneSkip;
    bool missionLocals; // its locals are the mission's, see GetLocals
    bool custom;        // CreateScript made it
};

// a command's handler: it reads all of its arguments and stores all of its results. 0 goes on with the script's next
// command, 1 waits for the next frame
typedef int8_t(RESAMP_CALL* ReSAMPScriptProc)(ReSAMPScript* script);

enum eReSAMPArgType : uint8_t
{
    RESAMP_TYPE_END,
    RESAMP_TYPE_INT32,
    RESAMP_TYPE_GLOBAL,
    RESAMP_TYPE_LOCAL,
    RESAMP_TYPE_INT8,
    RESAMP_TYPE_INT16,
    RESAMP_TYPE_FLOAT,
    RESAMP_TYPE_GLOBAL_ARRAY,
    RESAMP_TYPE_LOCAL_ARRAY,
    RESAMP_TYPE_LABEL, // 8 characters
    RESAMP_TYPE_GLOBAL_LABEL,
    RESAMP_TYPE_LOCAL_LABEL,
    RESAMP_TYPE_GLOBAL_LABEL_ARRAY,
    RESAMP_TYPE_LOCAL_LABEL_ARRAY,
    RESAMP_TYPE_STRING,  // a length byte and its characters
    RESAMP_TYPE_LABEL16, // 16 characters
    RESAMP_TYPE_GLOBAL_LABEL16,
    RESAMP_TYPE_LOCAL_LABEL16,
    RESAMP_TYPE_GLOBAL_LABEL16_ARRAY,
    RESAMP_TYPE_LOCAL_LABEL16_ARRAY,
};

class IScripts
{
public:
    // null before the first OnFrame
    virtual IScriptThread* CreateThread(const char* name) = 0;
    // null past the last one
    virtual int32_t* GetGlobal(uint32_t index) = 0;

    // opcodes 0A8C to 7FFF, from OnLoad on. The last one to take an opcode has it. anyNumber: its arguments go on up to
    // a RESAMP_TYPE_END
    virtual bool RegisterCommand(uint16_t opcode, ReSAMPScriptProc proc, bool anyNumber) = 0;
    // the opcode of the command that runs
    virtual uint16_t GetCommand() = 0;

    // the running command's arguments. What CollectParams read and StoreParams writes, 32 of them
    virtual int32_t* GetParams() = 0;
    virtual void CollectParams(ReSAMPScript* script, int32_t count) = 0;
    virtual void StoreParams(ReSAMPScript* script, int32_t count) = 0;
    // a text argument, 255 bytes are always enough
    virtual void ReadText(ReSAMPScript* script, char* buffer, uint8_t size) = 0;
    // a variable's storage and the bytes from it to its array's end. The argument has to be a variable
    virtual void* GetVariable(ReSAMPScript* script, uint32_t* size) = 0;
    // the arguments left, up to the RESAMP_TYPE_END, into another script's locals
    virtual void PassParams(ReSAMPScript* script, ReSAMPScript* to) = 0;
    // the command's condition, put together with the if's others
    virtual void SetCondition(ReSAMPScript* script, bool condition) = 0;
    // to a label: under 0 it's the script's own, 0 ends the script
    virtual void Jump(ReSAMPScript* script, int32_t label) = 0;
    // tells the console, once for each opcode
    virtual void NotSupported(ReSAMPScript* script, uint16_t opcode) = 0;

    // the script's locals, or the mission's
    virtual int32_t* GetLocals(ReSAMPScript* script) = 0;
    // the active ones, by next
    virtual ReSAMPScript* GetFirst() = 0;
    // the code is copied and runs from start. The name's cut to 7 characters. Null for a second mission
    virtual ReSAMPScript* CreateScript(const char* name, const void* code, uint32_t size, uint32_t start, bool mission) = 0;
    // one CreateScript made. It's freed after the frame's scripts ran, its own command has to return 1
    virtual void EndScript(ReSAMPScript* script) = 0;

protected:
    ~IScripts() {}
};

// the memory scripts see: 32-bit addresses, as cleo and moonloader hand them out. A new game empties it, what was
// allocated before OnNewGame is gone
class IScriptMemory
{
public:
    // zeroed, 0 if there's no room
    virtual uint32_t Allocate(uint32_t size) = 0;
    virtual bool Free(uint32_t address) = 0;
    // the memory behind an address, null unless size bytes are there
    virtual void* GetPointer(uint32_t address, uint32_t size, bool write) = 0;
    // the bytes from an address to its block's end, 0 if nothing's there
    virtual uint32_t GetSize(uint32_t address) = 0;
    // past the scripts' addresses: a pointer of the process itself (ffi's)
    virtual bool IsHostPointer(uint64_t address) = 0;
    // 0 if the pointer isn't in the scripts' memory
    virtual uint32_t GetAddress(const void* pointer) = 0;
    // up to 4 bytes, 0 where there's nothing
    virtual uint32_t Read(uint32_t address, uint32_t size) = 0;
    virtual void Write(uint32_t address, uint32_t size, uint32_t value) = 0;

    // memory of the plugin's own under an address, 0 if there's no room. Unmap it before it's gone
    virtual uint32_t Map(void* pointer, uint32_t size, bool writable) = 0;
    virtual void Unmap(uint32_t address) = 0;
    // a script's struct, laid out as gta's. From then on its locals are mapped too
    virtual uint32_t GetScriptAddress(ReSAMPScript* script) = 0;
    virtual ReSAMPScript* GetScript(uint32_t address) = 0;

protected:
    ~IScriptMemory() {}
};

// a command's handler, params is what follows its name
typedef void(RESAMP_CALL* ReSAMPCommandProc)(void* user, const char* name, const char* params);

class IConsole
{
public:
    // utf-8, to the console and its log, from any thread. "* " starts information and "! " an error
    virtual void Print(const char* text) = 0;
    // false if the name's taken
    virtual bool AddCommand(const char* name, const char* description, ReSAMPCommandProc proc, void* user) = 0;
    // only those AddCommand added
    virtual bool RemoveCommand(const char* name) = 0;

protected:
    ~IConsole() {}
};

enum eReSAMPPath : int32_t
{
    RESAMP_PATH_NONE,
    RESAMP_PATH_FILE,
    RESAMP_PATH_DIRECTORY,
};

enum eReSAMPFolder : int32_t
{
    RESAMP_FOLDER_HOME,
    RESAMP_FOLDER_DESKTOP,
    RESAMP_FOLDER_DOCUMENTS,
    RESAMP_FOLDER_MUSIC,
    RESAMP_FOLDER_PICTURES,
    RESAMP_FOLDER_VIDEOS,
};

// the game's paths: windows' separators and any case work on linux too
class IFiles
{
public:
    // the path to give fopen, false if it doesn't fit
    virtual bool ResolvePath(const char* path, char* buffer, uint32_t size) = 0;
    virtual eReSAMPPath GetPathType(const char* path) = 0;
    // one level, true if it's there afterwards
    virtual bool MakeDirectory(const char* path) = 0;
    // null if it can't be read
    virtual void* OpenDirectory(const char* path) = 0;
    // false when there are no more
    virtual bool ReadDirectory(void* directory, char* name, uint32_t size, bool* isDirectory) = 0;
    virtual void CloseDirectory(void* directory) = 0;
    // the user's, utf-8, null if there's none. Until the next call
    virtual const char* GetUserFolder(eReSAMPFolder folder) = 0;
    // the game's own in the documents
    virtual const char* GetUserDirectory() = 0;

protected:
    ~IFiles() {}
};

class IText
{
public:
    // between the server's charset and utf-8, the length written. n characters take up to n * 4 + 1 bytes in utf-8
    virtual uint32_t ToUtf8(const char* text, char* buffer, uint32_t size) = 0;
    virtual uint32_t FromUtf8(const char* text, char* buffer, uint32_t size) = 0;
    // the game's texts by their key of up to 7 characters
    virtual const char* GetGameText(const char* key) = 0;
    virtual void SetGameText(const char* key, const char* text) = 0;
    // one SetGameText set
    virtual void RemoveGameText(const char* key) = 0;

    // the game's messages, copied up to 255 characters. Times are in milliseconds
    virtual void ShowHelp(const char* text) = 0;
    // styles 0 to 6
    virtual void ShowBigMessage(const char* text, int32_t time, int32_t style) = 0;
    // a subtitle, now or after those that wait
    virtual void ShowMessage(const char* text, int32_t time, bool now) = 0;

protected:
    ~IText() {}
};

enum eReSAMPEntity : int32_t
{
    RESAMP_ENTITY_NONE,
    RESAMP_ENTITY_BUILDING,
    RESAMP_ENTITY_VEHICLE,
    RESAMP_ENTITY_PED,
    RESAMP_ENTITY_OBJECT,
    RESAMP_ENTITY_DUMMY,
    RESAMP_ENTITY_OTHER,
};

enum eReSAMPEntityFlags : uint32_t
{
    RESAMP_ENTITY_IN_WORLD = 1 << 0,
    RESAMP_ENTITY_FADING_OUT = 1 << 1,
    RESAMP_ENTITY_DEAD = 1 << 2, // a dead ped, a wrecked or drowning vehicle
    RESAMP_ENTITY_ENGINE_ON = 1 << 3,
    RESAMP_ENTITY_SIREN_ON = 1 << 4,
    RESAMP_ENTITY_PLAYER = 1 << 5,  // a player's ped
    RESAMP_ENTITY_WRECKED = 1 << 6, // a wrecked vehicle
    RESAMP_ENTITY_MISSION = 1 << 7, // a ped or a vehicle that isn't the traffic's
};

// peds, vehicles and objects by the handles the script commands use
class IEntities
{
public:
    // -1 if there's none
    virtual int32_t GetPlayerPed() = 0;
    // the pool's slots, and what's in one: -1 if it's free
    virtual int32_t GetNumSlots(eReSAMPEntity type) = 0;
    virtual int32_t GetHandle(eReSAMPEntity type, int32_t slot) = 0;
    // eReSAMPEntityFlags, 0 for a bad handle
    virtual uint32_t GetFlags(eReSAMPEntity type, int32_t handle) = 0;
    // false for a bad handle. A position is x, y, z and a quaternion x, y, z, w
    virtual bool GetPosition(eReSAMPEntity type, int32_t handle, float* position) = 0;
    virtual bool GetQuaternion(eReSAMPEntity type, int32_t handle, float* quaternion) = 0;
    virtual bool SetQuaternion(eReSAMPEntity type, int32_t handle, const float* quaternion) = 0;
    // the closest ped or vehicle a ped knows of, -1 if none
    virtual int32_t GetClosest(int32_t ped, eReSAMPEntity type) = 0;
    virtual int32_t GetGear(int32_t vehicle) = 0;
    virtual int32_t GetNumGears(int32_t vehicle) = 0;
    virtual void SetEngineOn(int32_t vehicle, bool on) = 0;
    // the peds or vehicles a ped knows of, the closest first: slots 0 to 15, -1 for an empty one
    virtual int32_t GetNearby(int32_t ped, eReSAMPEntity type, int32_t slot) = 0;
    // the ped a player aims at, -1 if there's none
    virtual int32_t GetTargetedPed(int32_t player) = 0;
    // a vehicle model's key in the game's texts, null for another model
    virtual const char* GetVehicleName(int32_t model) = 0;
    // the address scripts get for an entity's struct. There's no memory behind it, it only leads back to the entity
    virtual uint32_t GetAddress(eReSAMPEntity type, int32_t handle) = 0;
    virtual int32_t GetHandleAt(eReSAMPEntity type, uint32_t address) = 0;

protected:
    ~IEntities() {}
};

enum eReSAMPSight : uint32_t
{
    RESAMP_SIGHT_BUILDINGS = 1 << 0,
    RESAMP_SIGHT_VEHICLES = 1 << 1,
    RESAMP_SIGHT_PEDS = 1 << 2,
    RESAMP_SIGHT_OBJECTS = 1 << 3,
    RESAMP_SIGHT_DUMMIES = 1 << 4,
    RESAMP_SIGHT_SEE_THROUGH = 1 << 5,
    RESAMP_SIGHT_IGNORE_SOME_OBJECTS = 1 << 6, // those the camera ignores
    RESAMP_SIGHT_SHOOT_THROUGH = 1 << 7,
};

struct ReSAMPHit
{
    float position[3];
    float normal[3];
    float depth;
    int32_t surface;
    int32_t piece;
    eReSAMPEntity entityType;
    uint32_t entityAddress; // in the scripts' memory as cleo has it, 0 for a building
};

class IWorld
{
public:
    // flags are eReSAMPSight's, false if nothing's in between
    virtual bool FindHit(const float* start, const float* end, uint32_t flags, ReSAMPHit* hit) = 0;
    virtual float GetGroundZ(float x, float y) = 0;
    // the map's waypoint, false if it isn't set
    virtual bool GetWaypoint(float* position) = 0;
    virtual bool MoveWaypoint(const float* position) = 0;
    virtual bool SetWaypoint(const float* position) = 0;
    virtual bool RemoveWaypoint() = 0;
    virtual bool MoveBlip(int32_t blip, const float* position) = 0;

protected:
    ~IWorld() {}
};

// cleo's audio streams, by their handles. A bad one does nothing
class IAudio
{
public:
    // a file or a url, 0 if it can't be played
    virtual int32_t Load(const char* path, bool is3d) = 0;
    // the data's copied
    virtual int32_t LoadMemory(const void* data, uint32_t size, bool is3d) = 0;
    virtual void Release(int32_t stream) = 0;
    virtual bool Exists(int32_t stream) = 0;
    // 0 stops, 1 plays from the start, 2 pauses, 3 goes on
    virtual void SetAction(int32_t stream, int32_t action) = 0;
    // -1 stopped, 1 playing, 2 paused
    virtual int32_t GetState(int32_t stream) = 0;
    // in seconds, -1 for no stream
    virtual int32_t GetLength(int32_t stream) = 0;
    virtual float GetVolume(int32_t stream) = 0;
    virtual void SetVolume(int32_t stream, float volume) = 0;
    virtual void SetLooped(int32_t stream, bool looped) = 0;
    // a 3d one's place, or the entity it moves with
    virtual void SetPosition(int32_t stream, const float* position) = 0;
    virtual void SetEntity(int32_t stream, eReSAMPEntity type, int32_t handle) = 0;

protected:
    ~IAudio() {}
};

enum eReSAMPCursor : int32_t
{
    RESAMP_CURSOR_HIDDEN = 0,
    RESAMP_CURSOR_LOCKS_CONTROLS = 2,
    RESAMP_CURSOR_LOCKS_CAMERA = 3,
};

enum eReSAMPModifiers : uint32_t
{
    RESAMP_MODIFIER_CTRL = 1 << 0,
    RESAMP_MODIFIER_SHIFT = 1 << 1,
    RESAMP_MODIFIER_ALT = 1 << 2,
};

// keys are windows' virtual ones, on linux too
class IInput
{
public:
    // a key or a mouse button as if it was pressed or let go
    virtual void SendKey(int32_t key, bool down) = 0;
    // the key that types an ascii character, 0 if none does
    virtual int32_t GetCharKey(int32_t character) = 0;
    virtual uint32_t GetModifiers() = 0;
    // the first pad's fields in their order: 0 the left stick's x to 23 the radio's track skip
    virtual void SetPadField(int32_t field, int32_t value) = 0;
    // the player's controls, call it each frame while they're locked: the game may let them go
    virtual void LockControls(bool lock) = 0;
    // sa-mp's cursor
    virtual void SetCursor(eReSAMPCursor mode) = 0;
    virtual bool IsCursorShown() = 0;
    // in the window's pixels
    virtual void GetCursorPos(int32_t* x, int32_t* y) = 0;
    virtual void SetCursorPos(int32_t x, int32_t y) = 0;
    // the system's cursor in dear imgui's shapes over sa-mp's, for this frame. False if there's no cursor
    virtual bool ClaimCursor() = 0;
    virtual void SetCursorShape(int32_t shape) = 0;
    // until the next call, null if it has no text
    virtual const char* GetClipboard() = 0;
    virtual bool SetClipboard(const char* text) = 0;
    // while the menu has the keyboard no key is down
    virtual bool IsKeyDown(int32_t key) = 0;
    // a letter's or digit's key as the game's pads have it, gone down this frame
    virtual bool IsCharPressed(int32_t character) = 0;

protected:
    ~IInput() {}
};

struct ReSAMPScreenPoint
{
    float x, y, z;
    float width, height; // of a unit there
};

struct ReSAMPVertex
{
    float x, y, u, v;
    uint32_t argb;
};

class IRender
{
public:
    virtual void GetScreenSize(int32_t* width, int32_t* height) = 0;
    // the window has the keyboard
    virtual bool IsFocused() = 0;
    virtual float GetDisplayScale() = 0;
    // false if it's past the near or far plane and that one's checked
    virtual bool WorldToScreen(const float* world, bool checkNear, bool checkFar, ReSAMPScreenPoint* point) = 0;
    virtual void ScreenToWorld(float x, float y, float depth, float* world) = 0;

    // textures of 0xAARRGGBB pixels or a png, bmp or jpeg file's data, null if it failed
    virtual void* CreateTexture(int32_t width, int32_t height, const uint32_t* pixels) = 0;
    virtual void* LoadTexture(const void* data, uint32_t size) = 0;
    virtual void ReleaseTexture(void* texture) = 0;

    // 2d drawing goes between the two, from OnPresent. End puts back the state Begin found
    virtual void Begin() = 0;
    virtual void End() = 0;
    // Begin's state again, should something have changed it
    virtual void ResetState() = 0;
    // three indices each, or three vertices if indices is null. Without a texture it's the colours alone
    virtual void DrawTriangles(void* texture, const ReSAMPVertex* vertices, uint32_t numVertices, const uint16_t* indices, uint32_t numIndices) = 0;

    // a txd file under a name of its own, -1 if it failed. Its sprites have to go first
    virtual int32_t LoadDictionary(const char* name, const char* path) = 0;
    virtual void ReleaseDictionary(int32_t dictionary) = 0;
    // a texture of it as a sprite for the script commands, 0 if there's no room
    virtual int32_t LoadSprite(int32_t dictionary, const char* texture) = 0;
    virtual void ReleaseSprite(int32_t sprite) = 0;

protected:
    ~IRender() {}
};

enum eReSAMPNet : int32_t
{
    RESAMP_NET_SEND_RPC,
    RESAMP_NET_SEND_PACKET,
    RESAMP_NET_RECEIVE_RPC,
    RESAMP_NET_RECEIVE_PACKET,
};

struct ReSAMPNetMessage
{
    eReSAMPNet type;
    int32_t id;
    uint32_t bitStream; // sampfuncs' handle, while the event lasts
    // the sent ones'
    int32_t priority;
    int32_t reliability;
    int32_t orderingChannel;
    bool shiftTimestamp;
};

class ISamp
{
public:
    // a chat command, its name lowercase without the slash. False if it's taken. Each owner has its own, proc gets it
    virtual bool AddChatCommand(const char* name, void* owner, ReSAMPCommandProc proc) = 0;
    virtual bool RemoveChatCommand(const char* name, void* owner) = 0;
    virtual void RemoveChatCommands(void* owner) = 0;

    // sampfuncs' bit streams by their handles, false for a bad one
    virtual bool ReadBitStream(uint32_t bitStream, void* data, uint32_t size) = 0;
    virtual bool WriteBitStream(uint32_t bitStream, const void* data, uint32_t size) = 0;
    virtual bool ResetBitStream(uint32_t bitStream) = 0;
    virtual void* GetBitStreamData(uint32_t bitStream) = 0;

protected:
    ~ISamp() {}
};

class IReSAMP
{
public:
    // the game's RESAMP_API_VERSION
    virtual uint32_t GetApiVersion() = 0;
    // the game's folder, without a trailing separator
    virtual const char* GetGameDirectory() = 0;
    // the menu's open or the game's stopped
    virtual bool IsPaused() = 0;
    virtual bool IsMenuOpen() = 0;
    // the frame's length, 1 at 50 fps
    virtual float GetTimeStep() = 0;

    virtual IConsole* GetConsole() = 0;
    virtual IScripts* GetScripts() = 0;
    virtual IScriptMemory* GetScriptMemory() = 0;
    virtual IFiles* GetFiles() = 0;
    virtual IText* GetText() = 0;
    virtual IEntities* GetEntities() = 0;
    virtual IWorld* GetWorld() = 0;
    virtual IAudio* GetAudio() = 0;
    virtual IInput* GetInput() = 0;
    virtual IRender* GetRender() = 0;
    virtual ISamp* GetSamp() = 0;

protected:
    ~IReSAMP() {}
};

class IPlugin
{
public:
    virtual const char* GetName() = 0;
    // once, before the game's loaded. False refuses to work, nothing else is called then
    virtual bool OnLoad(IReSAMP* resamp) = 0;
    // a game is about to load, the first one too
    virtual void OnNewGame() {}
    // each frame, the pads are read and the world isn't processed yet. In the menu too
    virtual void OnFrame() {}
    // the frame's drawn, before it's shown
    virtual void OnPresent() {}
    // a window message in windows' numbers, on linux too. True keeps it from the game
    virtual bool OnMessage(uint32_t message, uintptr_t wparam, intptr_t lparam)
    {
        (void)message;
        (void)wparam;
        (void)lparam;
        return false;
    }
    // an rpc or a packet, its bit stream may be read and changed. False drops it
    virtual bool OnNetMessage(const ReSAMPNetMessage& message)
    {
        (void)message;
        return true;
    }
    // the game quits
    virtual void OnShutdown() {}
    // a new game's scripts and their memory are ready: the time to create some
    virtual void OnScriptsStart() {}
    // the scripts ended and their memory goes: before a new game, and when the game quits, after OnShutdown
    virtual void OnScriptsStop() {}
    // the frame's scripts ran
    virtual void OnScriptsProcessed() {}
    // a script ended, its struct is still there
    virtual void OnScriptEnded(ReSAMPScript* script)
    {
        (void)script;
    }

protected:
    ~IPlugin() {}
};

// clang-format off
// the two functions the game looks for
#define RESAMP_PLUGIN(Class) \
    extern "C" RESAMP_EXPORT uint32_t RESAMP_CALL ReSAMPPluginGetApiVersion() \
    { \
        return RESAMP_API_VERSION; \
    } \
    extern "C" RESAMP_EXPORT IPlugin* RESAMP_CALL ReSAMPPluginCreate() \
    { \
        static Class s_plugin; \
        return &s_plugin; \
    }
// clang-format on

typedef uint32_t(RESAMP_CALL* ReSAMPPluginGetApiVersionProc)();
typedef IPlugin*(RESAMP_CALL* ReSAMPPluginCreateProc)();
