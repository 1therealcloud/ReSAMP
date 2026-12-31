#pragma once

bool SharedRasterPluginAttach();            // before the engine starts, with the other plugins

rw::TexDictionary* RwTexDictionaryGtaStreamRead(rw::Stream* pStream);

// a raster that's loaded already for whoever has the same pixels: false if the key has none
bool ShareRaster(rw::Texture* pTexture, uint64 key);
void AddSharedRaster(rw::Raster* pRaster, uint64 key);
bool IsDxtAlphaSolid(int32 dxt, const uint8* pBlocks, int32 numBlocks);            // no texel has alpha under half, as librw's dxtSolidAlpha
