.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXVec3Transform@@YGPAUD3DXVECTOR4@@PAU1@PBUD3DXVECTOR3@@PBUD3DXMATRIX@@@Z
.text segment byte public use32 'CODE'
?c_D3DXVec3Transform@@YGPAUD3DXVECTOR4@@PAU1@PBUD3DXVECTOR3@@PBUD3DXMATRIX@@@Z:
push ebp
mov ebp, esp
sub esp, 010h
mov eax, dword ptr [ebp + 010h]
mov ecx, dword ptr [ebp + 0Ch]
fld dword ptr [eax + 020h]
fmul dword ptr [ecx + 8]
push esi
fld dword ptr [eax + 010h]
push edi
fmul dword ptr [ecx + 4]
lea esi, [ebp - 010h]
faddp st(1), st(0)
fld dword ptr [ecx]
fmul dword ptr [eax]
faddp st(1), st(0)
fadd dword ptr [eax + 030h]
fstp dword ptr [ebp - 010h]
fld dword ptr [eax + 024h]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 014h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [eax + 4]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [eax + 034h]
fstp dword ptr [ebp - 0Ch]
fld dword ptr [eax + 028h]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 018h]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [eax + 8]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [eax + 038h]
fstp dword ptr [ebp - 8]
fld dword ptr [eax + 02Ch]
fmul dword ptr [ecx + 8]
fld dword ptr [eax + 01Ch]
fmul dword ptr [ecx + 4]
faddp st(1), st(0)
fld dword ptr [eax + 0Ch]
fmul dword ptr [ecx]
faddp st(1), st(0)
fadd dword ptr [eax + 03Ch]
mov eax, dword ptr [ebp + 8]
mov edi, eax
fstp dword ptr [ebp - 4]
movsd
movsd
movsd
movsd
pop edi
pop esi
leave
ret 0Ch
.text ends
end
