// RwCam.cpp's camera helpers. Android declares these where it calls them; this is their home.
#pragma once


void CameraSize(rw::Camera* camera, rw::Rect* rect, float viewWindow, float aspectRatio);
void CameraDestroy(rw::Camera* camera);
