.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?c_D3DXVec4BaryCentric@@YGPAUD3DXVECTOR4@@PAU1@PBU1@11MM@Z
.text segment byte public use32 'CODE'
?c_D3DXVec4BaryCentric@@YGPAUD3DXVECTOR4@@PAU1@PBU1@11MM@Z:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 0Ch]
mov edx, dword ptr [ebp + 010h]
fld dword ptr [edx]
mov eax, dword ptr [ebp + 8]
fsub dword ptr [ecx]
push esi
mov esi, dword ptr [ebp + 014h]
fmul dword ptr [ebp + 018h]
fld dword ptr [esi]
fsub dword ptr [ecx]
fmul dword ptr [ebp + 01Ch]
faddp st(1), st(0)
fadd dword ptr [ecx]
fstp dword ptr [eax]
fld dword ptr [edx + 4]
fsub dword ptr [ecx + 4]
fmul dword ptr [ebp + 018h]
fld dword ptr [esi + 4]
fsub dword ptr [ecx + 4]
fmul dword ptr [ebp + 01Ch]
faddp st(1), st(0)
fadd dword ptr [ecx + 4]
fstp dword ptr [eax + 4]
fld dword ptr [edx + 8]
fsub dword ptr [ecx + 8]
fmul dword ptr [ebp + 018h]
fld dword ptr [esi + 8]
fsub dword ptr [ecx + 8]
fmul dword ptr [ebp + 01Ch]
faddp st(1), st(0)
fadd dword ptr [ecx + 8]
fstp dword ptr [eax + 8]
fld dword ptr [edx + 0Ch]
fsub dword ptr [ecx + 0Ch]
fmul dword ptr [ebp + 018h]
fld dword ptr [esi + 0Ch]
pop esi
fsub dword ptr [ecx + 0Ch]
fmul dword ptr [ebp + 01Ch]
faddp st(1), st(0)
fadd dword ptr [ecx + 0Ch]
fstp dword ptr [eax + 0Ch]
pop ebp
ret 018h
.text ends
end
