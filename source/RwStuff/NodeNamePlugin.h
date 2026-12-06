// NodeNamePlugin.cpp's frame node name plugin
#pragma once


rw::bool32 NodeNamePluginAttach();
void SetFrameNodeName(rw::Frame* pFrame, const char* pName);
const char* GetFrameNodeName(rw::Frame* pFrame);
