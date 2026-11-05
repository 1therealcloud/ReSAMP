.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3DXVec3Normalize@8:near
public ?c_D3DXPlaneFromPoints@@YGPAUD3DXPLANE@@PAU1@PBUD3DXVECTOR3@@11@Z
.text segment byte public use32 'CODE'
?c_D3DXPlaneFromPoints@@YGPAUD3DXPLANE@@PAU1@PBUD3DXVECTOR3@@11@Z:
push ebp
mov ebp, esp
sub esp, 018h
mov eax, dword ptr [ebp + 010h]
push ebx
mov ebx, dword ptr [ebp + 0Ch]
fld dword ptr [ebx]
push esi
fsub dword ptr [eax]
push edi
fld dword ptr [ebx + 4]
mov edi, dword ptr [ebp + 8]
fsub dword ptr [eax + 4]
push dword ptr [ebp + 8]
fld dword ptr [ebx + 8]
lea esi, [ebp - 018h]
fsub dword ptr [eax + 8]
mov eax, dword ptr [ebp + 014h]
fld dword ptr [ebx]
push dword ptr [ebp + 8]
fsub dword ptr [eax]
fstp dword ptr [ebp - 0Ch]
fld dword ptr [ebx + 4]
fsub dword ptr [eax + 4]
fstp dword ptr [ebp - 8]
fld dword ptr [ebx + 8]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(3)
fld dword ptr [ebp - 8]
fmul st(0), st(3)
fsubp st(1), st(0)
fstp dword ptr [ebp - 018h]
fld st(1)
fmul dword ptr [ebp - 0Ch]
fld st(1)
fmul st(0), st(5)
fsubp st(1), st(0)
fstp dword ptr [ebp - 014h]
fstp st(0)
fstp st(0)
fld dword ptr [ebp - 8]
fmul st(0), st(2)
fld dword ptr [ebp - 0Ch]
fmul st(0), st(2)
fsubp st(1), st(0)
fstp dword ptr [ebp - 010h]
movsd
movsd
fstp st(0)
fstp st(0)
movsd
call near ptr _D3DXVec3Normalize@8
mov eax, dword ptr [ebp + 8]
pop edi
fld dword ptr [eax + 8]
pop esi
fmul dword ptr [ebx + 8]
fld dword ptr [eax + 4]
fmul dword ptr [ebx + 4]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [ebx]
pop ebx
faddp st(1), st(0)
fchs
fstp dword ptr [eax + 0Ch]
leave
ret 010h
.text ends
end
