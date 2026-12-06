#pragma once


typedef rw::Atomic* (*LoadAtomicCallback)(rw::Atomic*);

bool RpClumpStreamReadAtomics(rw::Stream* pStream, LoadAtomicCallback atomCB);
rw::Clump* RpClumpGtaStreamRead(rw::Stream* pStream);
bool RpClumpGtaStreamRead1(rw::Stream* pStream);
rw::Clump* RpClumpGtaStreamRead2(rw::Stream* pStream);
void RpClumpGtaCancelStream();
