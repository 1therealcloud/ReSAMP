#pragma once

class CVector;

// sa-mp's CAudio::Play: ambience tracks, one-off sounds and the mission audio slot by sound id
void NetPlaySound(int iSound, const CVector& vecPos);
// starts the mission audio slot once it has loaded
void NetProcessSound();
