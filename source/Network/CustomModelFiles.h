// the checks a model file from a server passes before the engine's loaders see it: they trust what they read. For any
// thread
#pragma once

#include "../Core/_types.h"

#include <stddef.h>
#include <string>

// true: the loaders can read all of it. bSkin: a ped's model, or else an object's. error: why not, in a few words
bool CheckCustomDff(const uint8* pData, size_t size, bool bSkin, std::string& error);
bool CheckCustomTxd(const uint8* pData, size_t size, std::string& error);
