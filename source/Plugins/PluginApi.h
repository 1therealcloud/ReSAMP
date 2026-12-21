// the game's side of include/resamp_plugin.h
#pragma once

#include <resamp_plugin.h>

class CEntity;

IReSAMP* GetPluginApi();
// before any plugin's loaded
void PluginApiInitialise();

// around the plugins' frame: from the first one on their commands run, the texts and rectangles they made are taken
void PluginApiBeginFrame();
void PluginApiEndFrame();
// and given back once the scripts cleared theirs
void PluginApiSubmitDraws();

// false drops the message. NULL stops it
typedef bool (*PluginNetProc)(const ReSAMPNetMessage& message);
void PluginApiSetNetHandler(PluginNetProc proc);

// NULL for a bad handle
CEntity* PluginApiGetEntity(eReSAMPEntity type, int32_t handle);
IEntities* PluginApiGetEntities();
IWorld* PluginApiGetWorld();
IInput* PluginApiGetInput();
IRender* PluginApiGetRender();
