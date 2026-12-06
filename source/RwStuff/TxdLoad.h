// TxdLoad.cpp's texture dictionary readers. Android declares these where it calls them; this is their home.
#pragma once


rw::TexDictionary* RwTexDictionaryGtaStreamRead(rw::Stream* pStream);
rw::TexDictionary* RwTexDictionaryGtaStreamRead1(rw::Stream* pStream);
rw::TexDictionary* RwTexDictionaryGtaStreamRead2(rw::Stream* pStream, rw::TexDictionary* texDict);
