.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?WithinEpsilon@@YGHMM@Z:near
public ?c_D3DXVec3TransformCoord@@YGPAUD3DXVECTOR3@@PAU1@PBU1@PBUD3DXMATRIX@@@Z
public loc_76a328
.text segment byte public use32 'CODE'
?c_D3DXVec3TransformCoord@@YGPAUD3DXVECTOR3@@PAU1@PBU1@PBUD3DXMATRIX@@@Z:
push ebp
mov ebp, esp
push ecx
mov eax, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 8]
fld dword ptr [eax]
fmul dword ptr [edx]
fld dword ptr [eax]
fmul dword ptr [edx + 8]
fld dword ptr [eax]
fmul dword ptr [edx + 4]
fld dword ptr [eax]
fmul dword ptr [edx + 0Ch]
fxch st(3)
fld dword ptr [eax + 4]
fmul dword ptr [edx + 010h]
fld dword ptr [eax + 4]
fmul dword ptr [edx + 018h]
fld dword ptr [eax + 4]
fmul dword ptr [edx + 014h]
fld dword ptr [eax + 4]
fmul dword ptr [edx + 01Ch]
fxch st(3)
faddp st(4), st(0)
faddp st(4), st(0)
faddp st(4), st(0)
faddp st(4), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [edx + 020h]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 028h]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 024h]
fld dword ptr [eax + 8]
fmul dword ptr [edx + 02Ch]
fxch st(3)
faddp st(4), st(0)
faddp st(4), st(0)
faddp st(4), st(0)
faddp st(4), st(0)
fld dword ptr [edx + 030h]
faddp st(1), st(0)
fld dword ptr [edx + 034h]
faddp st(2), st(0)
fld dword ptr [edx + 038h]
faddp st(3), st(0)
fld dword ptr [edx + 03Ch]
faddp st(4), st(0)
fstp dword ptr [ecx]
fstp dword ptr [ecx + 4]
fstp dword ptr [ecx + 8]
fstp dword ptr [ebp - 4]
fld1
push ecx
push ecx
fstp dword ptr [esp + 4]
fld dword ptr [ebp - 4]
fstp dword ptr [esp]
call near ptr ?WithinEpsilon@@YGHMM@Z
test eax, eax
mov eax, dword ptr [ebp + 8]
jne short loc_76a328
fld1
fdiv dword ptr [ebp - 4]
fld st(0)
fmul dword ptr [eax]
fstp dword ptr [eax]
fld st(0)
fmul dword ptr [eax + 4]
fstp dword ptr [eax + 4]
fmul dword ptr [eax + 8]
fstp dword ptr [eax + 8]
loc_76a328:
leave
ret 0Ch
.text ends
end
