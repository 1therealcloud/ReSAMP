.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXVec2TransformNormal@@YGPAUD3DXVECTOR2@@PAU1@PBU1@PBUD3DXMATRIX@@@Z
.text segment byte public use32 'CODE'
?c_D3DXVec2TransformNormal@@YGPAUD3DXVECTOR2@@PAU1@PBU1@PBUD3DXMATRIX@@@Z:
push ebp
mov ebp, esp
push ecx
push ecx
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 0Ch]
fld dword ptr [ecx + 010h]
fmul dword ptr [eax + 4]
fld dword ptr [eax]
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [ebp - 8]
fld dword ptr [ecx + 4]
fmul dword ptr [eax]
fld dword ptr [ecx + 014h]
mov ecx, dword ptr [ebp - 8]
fmul dword ptr [eax + 4]
mov eax, dword ptr [ebp + 8]
mov dword ptr [eax], ecx
faddp st(1), st(0)
fstp dword ptr [ebp - 4]
mov ecx, dword ptr [ebp - 4]
mov dword ptr [eax + 4], ecx
leave
ret 0Ch
.text ends
end
