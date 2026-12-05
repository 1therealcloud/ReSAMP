#pragma once

// wire format conversions shared by the net code

#include <windows.h>
#include "synchronization.h"

class CMatrix;

// matrix <-> quaternion with sa-mp's conventions (w, x, y, z)
void NetQuatFromMatrix(const CMatrix &mat, NetQuaternion *q);
void NetMatrixFromQuat(const NetQuaternion *q, CMatrix *mat);
void NetQuatNormalise(NetQuaternion *q);
// t = 0 gives a, t = 1 gives b
void NetQuatSlerp(NetQuaternion *out, const NetQuaternion *a, const NetQuaternion *b, float t);

// colours: sa-mp sends rgba
inline DWORD NetRGBAtoARGB(DWORD rgba)
{
    return (rgba >> 8) | (rgba << 24);
}

DWORD NetGetTickCount();
