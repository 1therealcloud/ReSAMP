.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXQuaternionMultiply@@YGPAUD3DXQUATERNION@@PAU1@PBU1@1@Z
.text segment byte public use32 'CODE'
?c_D3DXQuaternionMultiply@@YGPAUD3DXQUATERNION@@PAU1@PBU1@1@Z:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
fld dword ptr [eax + 0Ch]
fmul dword ptr [edx]
fld dword ptr [eax + 0Ch]
fmul dword ptr [edx + 8]
fld dword ptr [eax + 0Ch]
fmul dword ptr [edx + 4]
fld dword ptr [eax + 0Ch]
fmul dword ptr [edx + 0Ch]
fxch st(3)
fld dword ptr [eax]
fmul dword ptr [edx + 0Ch]
fld dword ptr [eax]
fmul dword ptr [edx + 4]
fld dword ptr [eax]
fmul dword ptr [edx + 8]
fld dword ptr [eax]
fmul dword ptr [edx]
fxch st(3)
faddp st(4), st(0)
fsubp st(4), st(0)
faddp st(4), st(0)
fsubp st(4), st(0)
fld dword ptr [eax + 4]
fmul dword ptr [edx + 8]
fld dword ptr [eax + 4]
fmul dword ptr [edx]
fld dword ptr [eax + 4]
fmul dword ptr [edx + 0Ch]
fld dword ptr [eax + 4]
fmul dword ptr [edx + 4]
fxch st(3)
faddp st(4), st(0)
faddp st(4), st(0)
fsubp st(4), st(0)
fsubp st(4), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [edx + 4]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 0Ch]
fld dword ptr [eax + 8]
fmul dword ptr [edx]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 8]
fxch st(3)
fsubp st(4), st(0)
faddp st(4), st(0)
faddp st(4), st(0)
fsubp st(4), st(0)
fstp dword ptr [ecx]
fstp dword ptr [ecx + 4]
fstp dword ptr [ecx + 8]
fstp dword ptr [ecx + 0Ch]
mov eax, dword ptr [esp + 4]
ret 0Ch
.text ends
end
