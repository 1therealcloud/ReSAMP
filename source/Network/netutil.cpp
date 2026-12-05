#include "netutil.h"
#include "../Maths/matrix.h"

#include <math.h>

static float QuatTerm(float fTerm, float fSign)
{
    float f = sqrtf(fTerm < 0.0f ? 0.0f : fTerm) * 0.5f;
    return fSign < 0.0f ? -f : f;
}

// sa-mp's GameMatrixComponentsToQuaternion: the wire quaternion is the conjugate of the standard one (w >= 0),
// normalised as sa-mp does after every conversion
void NetQuatFromMatrix(const CMatrix &mat, NetQuaternion *q)
{
    const CVector &r = mat.GetRight();
    const CVector &u = mat.GetForward();
    const CVector &a = mat.GetUp();
    q->w = QuatTerm(r.x + u.y + a.z + 1.0f, 1.0f);
    q->x = QuatTerm(r.x + 1.0f - u.y - a.z, a.y - u.z);
    q->y = QuatTerm(1.0f - r.x + u.y - a.z, r.z - a.x);
    q->z = QuatTerm(1.0f - r.x - u.y + a.z, u.x - r.y);
    NetQuatNormalise(q);
}

// sa-mp's GameQuaternionComponentsToMatrix
void NetMatrixFromQuat(const NetQuaternion *q, CMatrix *mat)
{
    float w = q->w, x = q->x, y = q->y, z = q->z;
    float ww = w * w, xx = x * x, yy = y * y, zz = z * z;
    mat->GetRight() = CVector(xx - yy - zz + ww, 2.0f * (x * y - w * z), 2.0f * (w * y + x * z));
    mat->GetForward() = CVector(2.0f * (w * z + x * y), yy - xx - zz + ww, 2.0f * (y * z - w * x));
    mat->GetUp() = CVector(2.0f * (x * z - w * y), 2.0f * (w * x + y * z), zz - (xx + yy) + ww);
}

DWORD NetGetTickCount()
{
    return GetTickCount();
}

void NetQuatNormalise(NetQuaternion *q)
{
    float fLen = sqrtf(q->w * q->w + q->x * q->x + q->y * q->y + q->z * q->z);
    if (fLen < 0.000001f)
    {
        q->w = 1.0f;
        q->x = q->y = q->z = 0.0f;
        return;
    }
    q->w /= fLen;
    q->x /= fLen;
    q->y /= fLen;
    q->z /= fLen;
}

void NetQuatSlerp(NetQuaternion *out, const NetQuaternion *a, const NetQuaternion *b, float t)
{
    NetQuaternion bb = *b;
    float fCos = a->w * bb.w + a->x * bb.x + a->y * bb.y + a->z * bb.z;
    // shortest path
    if (fCos < 0.0f)
    {
        fCos = -fCos;
        bb.w = -bb.w;
        bb.x = -bb.x;
        bb.y = -bb.y;
        bb.z = -bb.z;
    }
    float fA, fB;
    if (fCos > 0.9999f)
    {
        fA = 1.0f - t;
        fB = t;
    }
    else
    {
        float fTheta = acosf(fCos);
        float fInvSin = 1.0f / sinf(fTheta);
        fA = sinf((1.0f - t) * fTheta) * fInvSin;
        fB = sinf(t * fTheta) * fInvSin;
    }
    out->w = a->w * fA + bb.w * fB;
    out->x = a->x * fA + bb.x * fB;
    out->y = a->y * fA + bb.y * fB;
    out->z = a->z * fA + bb.z * fB;
}
