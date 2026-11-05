.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXVec4Cross@@YGPAUD3DXVECTOR4@@PAU1@PBU1@11@Z
.text segment byte public use32 'CODE'
?c_D3DXVec4Cross@@YGPAUD3DXVECTOR4@@PAU1@PBU1@11@Z:
push ebp
mov ebp, esp
sub esp, 01Ch
mov ecx, dword ptr [ebp + 014h]
mov eax, dword ptr [ebp + 010h]
fld dword ptr [ecx + 0Ch]
fmul dword ptr [eax + 8]
mov edx, dword ptr [ebp + 0Ch]
fld dword ptr [eax + 0Ch]
push esi
fmul dword ptr [ecx + 8]
push edi
fld dword ptr [ecx + 0Ch]
fmul dword ptr [eax + 4]
fld dword ptr [eax + 0Ch]
fmul dword ptr [ecx + 4]
fsubp st(1), st(0)
fstp dword ptr [ebp + 010h]
fld dword ptr [eax + 4]
fmul dword ptr [ecx + 8]
fstp dword ptr [ebp - 8]
fld dword ptr [eax + 8]
fmul dword ptr [ecx + 4]
fstp dword ptr [ebp - 4]
fld st(1)
fsub st(0), st(1)
fmul dword ptr [edx + 4]
fld dword ptr [ebp + 010h]
fmul dword ptr [edx + 8]
fsubp st(1), st(0)
fld dword ptr [ebp - 8]
fsub dword ptr [ebp - 4]
fmul dword ptr [edx + 0Ch]
faddp st(1), st(0)
fstp dword ptr [ebp - 01Ch]
fld dword ptr [eax + 0Ch]
fmul dword ptr [ecx]
fstp dword ptr [ebp + 0Ch]
fld dword ptr [ecx + 0Ch]
fmul dword ptr [eax]
fstp dword ptr [ebp + 014h]
fld dword ptr [ecx]
fmul dword ptr [eax + 8]
fld dword ptr [eax]
fmul dword ptr [ecx + 8]
fsubp st(1), st(0)
fstp dword ptr [ebp - 0Ch]
fsub st(0), st(1)
fmul dword ptr [edx]
fld dword ptr [ebp + 0Ch]
fsub dword ptr [ebp + 014h]
fmul dword ptr [edx + 8]
fsubp st(1), st(0)
fld dword ptr [ebp - 0Ch]
fmul dword ptr [edx + 0Ch]
faddp st(1), st(0)
fstp dword ptr [ebp - 018h]
fstp st(0)
fld dword ptr [eax]
fmul dword ptr [ecx + 4]
fld dword ptr [ecx]
fmul dword ptr [eax + 4]
fld dword ptr [ebp + 010h]
fmul dword ptr [edx]
fld dword ptr [ebp + 014h]
fsub dword ptr [ebp + 0Ch]
fmul dword ptr [edx + 4]
fsubp st(1), st(0)
fld st(2)
fsub st(0), st(2)
fmul dword ptr [edx + 0Ch]
faddp st(1), st(0)
fstp dword ptr [ebp - 014h]
fld dword ptr [ebp - 4]
fsub dword ptr [ebp - 8]
fmul dword ptr [edx]
fld dword ptr [ebp - 0Ch]
fmul dword ptr [edx + 4]
mov eax, dword ptr [ebp + 8]
lea esi, [ebp - 01Ch]
mov edi, eax
fsubp st(1), st(0)
fld st(1)
fsub st(0), st(3)
fmul dword ptr [edx + 8]
faddp st(1), st(0)
fstp dword ptr [ebp - 010h]
movsd
movsd
fstp st(0)
fstp st(0)
movsd
movsd
pop edi
pop esi
leave
ret 010h
.text ends
end
