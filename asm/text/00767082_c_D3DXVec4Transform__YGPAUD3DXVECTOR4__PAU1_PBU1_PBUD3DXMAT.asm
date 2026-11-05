.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXVec4Transform@@YGPAUD3DXVECTOR4@@PAU1@PBU1@PBUD3DXMATRIX@@@Z
.text segment byte public use32 'CODE'
?c_D3DXVec4Transform@@YGPAUD3DXVECTOR4@@PAU1@PBU1@PBUD3DXMATRIX@@@Z:
push ebp
mov ebp, esp
sub esp, 010h
mov ecx, dword ptr [ebp + 010h]
mov eax, dword ptr [ebp + 0Ch]
fld dword ptr [ecx + 030h]
fmul dword ptr [eax + 0Ch]
push esi
fld dword ptr [ecx + 010h]
push edi
fmul dword ptr [eax + 4]
lea esi, [ebp - 010h]
faddp st(1), st(0)
fld dword ptr [ecx + 020h]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fld dword ptr [eax]
fmul dword ptr [ecx]
faddp st(1), st(0)
fstp dword ptr [ebp - 010h]
fld dword ptr [ecx + 034h]
fmul dword ptr [eax + 0Ch]
fld dword ptr [ecx + 014h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [ecx + 4]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [ecx + 024h]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fstp dword ptr [ebp - 0Ch]
fld dword ptr [ecx + 038h]
fmul dword ptr [eax + 0Ch]
fld dword ptr [ecx + 018h]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [ecx + 8]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [ecx + 028h]
fmul dword ptr [eax + 8]
faddp st(1), st(0)
fstp dword ptr [ebp - 8]
fld dword ptr [ecx + 03Ch]
fmul dword ptr [eax + 0Ch]
fld dword ptr [ecx + 01Ch]
fmul dword ptr [eax + 4]
faddp st(1), st(0)
fld dword ptr [ecx + 0Ch]
fmul dword ptr [eax]
faddp st(1), st(0)
fld dword ptr [ecx + 02Ch]
fmul dword ptr [eax + 8]
mov eax, dword ptr [ebp + 8]
mov edi, eax
faddp st(1), st(0)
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
