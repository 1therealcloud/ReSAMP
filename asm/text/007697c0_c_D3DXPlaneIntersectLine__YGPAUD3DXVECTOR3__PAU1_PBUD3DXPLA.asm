.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __finite:near
extern fZero:byte
public ?c_D3DXPlaneIntersectLine@@YGPAUD3DXVECTOR3@@PAU1@PBUD3DXPLANE@@PBU1@2@Z
public loc_76980b
public loc_76982c
public loc_769830
public loc_76985c
.text segment byte public use32 'CODE'
?c_D3DXPlaneIntersectLine@@YGPAUD3DXVECTOR3@@PAU1@PBUD3DXPLANE@@PBU1@2@Z:
push ebp
mov ebp, esp
mov ecx, dword ptr [ebp + 0Ch]
fld dword ptr [ecx]
push esi
mov esi, dword ptr [ebp + 010h]
fmul dword ptr [esi]
push edi
fld dword ptr [ecx + 4]
mov edi, dword ptr [ebp + 014h]
fmul dword ptr [esi + 4]
faddp st(1), st(0)
fld dword ptr [esi + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [ecx]
fmul dword ptr [edi]
fld dword ptr [edi + 8]
fmul dword ptr [ecx + 8]
faddp st(1), st(0)
fld dword ptr [ecx + 4]
fmul dword ptr [edi + 4]
faddp st(1), st(0)
fsubr st(0), st(1)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_76980b
fstp st(0)
fstp st(0)
jmp short loc_76982c
loc_76980b:
fld st(1)
push ecx
fadd dword ptr [ecx + 0Ch]
push ecx
fdiv st(0), st(1)
fstp dword ptr [ebp + 0Ch]
fstp st(0)
fstp st(0)
fld dword ptr [ebp + 0Ch]
fstp qword ptr [esp]
call near ptr __finite
test eax, eax
pop ecx
pop ecx
jne short loc_769830
loc_76982c:
xor eax, eax
jmp short loc_76985c
loc_769830:
fld dword ptr [edi]
mov eax, dword ptr [ebp + 8]
fsub dword ptr [esi]
fmul dword ptr [ebp + 0Ch]
fadd dword ptr [esi]
fstp dword ptr [eax]
fld dword ptr [edi + 4]
fsub dword ptr [esi + 4]
fmul dword ptr [ebp + 0Ch]
fadd dword ptr [esi + 4]
fstp dword ptr [eax + 4]
fld dword ptr [edi + 8]
fsub dword ptr [esi + 8]
fmul dword ptr [ebp + 0Ch]
fadd dword ptr [esi + 8]
fstp dword ptr [eax + 8]
loc_76985c:
pop edi
pop esi
pop ebp
ret 010h
.text ends
end
