// TxdLoad.cpp's texture dictionary readers
#pragma once

// before the engine starts, with the other plugins
bool SharedRasterPluginAttach();

rw::TexDictionary* RwTexDictionaryGtaStreamRead(rw::Stream* pStream);
