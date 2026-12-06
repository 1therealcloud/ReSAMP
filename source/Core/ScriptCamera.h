#pragma once

#include <windows.h>

class CVector;

// scripted camera: interpolation and AttachCameraToObject
void ScriptCameraStop();
void ScriptCameraRestore();
void ScriptCameraRestoreFull();
void ScriptCameraMoveVector(const CVector& vecFrom, const CVector& vecTo, int iTime, int iMode);
void ScriptCameraTrackVector(const CVector& vecFrom, const CVector& vecTo, int iTime, int iMode);
void ScriptCameraAttachToObject(uint16 wObjectID);
void ProcessScriptCamera();
