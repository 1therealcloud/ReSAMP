.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?D3DXVec3Cross@@YGPAUD3DXVECTOR3@@PAU1@PBU1@1@Z
.text segment byte public use32 'CODE'
?D3DXVec3Cross@@YGPAUD3DXVECTOR3@@PAU1@PBU1@1@Z:
push ebp
mov ebp, esp
sub esp, 0Ch
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 0Ch]
fld dword ptr [ecx + 8]
fmul dword ptr [eax + 4]
push esi
fld dword ptr [eax + 8]
push edi
fmul dword ptr [ecx + 4]
lea esi, [ebp - 0Ch]
fsubp st(1), st(0)
fstp dword ptr [ebp - 0Ch]
fld dword ptr [eax + 8]
fmul dword ptr [ecx]
fld dword ptr [ecx + 8]
fmul dword ptr [eax]
fsubp st(1), st(0)
fstp dword ptr [ebp - 8]
fld dword ptr [eax]
fmul dword ptr [ecx + 4]
fld dword ptr [ecx]
fmul dword ptr [eax + 4]
mov eax, dword ptr [ebp + 8]
mov edi, eax
fsubp st(1), st(0)
fstp dword ptr [ebp - 4]
movsd
movsd
movsd
pop edi
pop esi
leave
ret 0Ch
.text ends
end
