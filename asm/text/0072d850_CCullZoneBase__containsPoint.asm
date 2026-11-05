.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public CCullZoneBase__containsPoint
public loc_72d956
public loc_72d958
.text segment byte public use32 'CODE'
CCullZoneBase__containsPoint:
sub esp, 0Ch
movsx eax, word ptr [ecx + 0Ch]
db 089h,044h,024h,00h ; mov dword ptr [esp], eax
push esi
fild dword ptr [esp + 4]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 5
jp near ptr loc_72d958
movsx edx, word ptr [ecx + 0Eh]
mov dword ptr [esp + 4], edx
fild dword ptr [esp + 4]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_72d958
movsx eax, word ptr [ecx]
movsx edx, word ptr [ecx + 2]
movsx esi, word ptr [ecx + 4]
mov dword ptr [esp + 4], eax
mov dword ptr [esp + 8], edx
movsx edx, word ptr [ecx + 6]
fild dword ptr [esp + 4]
mov dword ptr [esp + 0Ch], edx
fsubr dword ptr [esp + 014h]
fstp dword ptr [esp + 4]
fild dword ptr [esp + 8]
mov dword ptr [esp + 8], esi
fsubr dword ptr [esp + 018h]
fstp dword ptr [esp + 014h]
fild dword ptr [esp + 8]
fmul dword ptr [esp + 4]
fild dword ptr [esp + 0Ch]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_72d956
mov eax, esi
imul eax, esi
mov esi, edx
imul esi, edx
add eax, esi
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jp short loc_72d958
movsx edx, word ptr [ecx + 0Ah]
movsx ecx, word ptr [ecx + 8]
mov dword ptr [esp + 0Ch], ecx
mov dword ptr [esp + 8], edx
fild dword ptr [esp + 0Ch]
fmul dword ptr [esp + 4]
fild dword ptr [esp + 8]
fmul dword ptr [esp + 014h]
faddp st(1), st(0)
fcom dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne short loc_72d956
mov eax, ecx
imul eax, ecx
mov ecx, edx
imul ecx, edx
add eax, ecx
mov dword ptr [esp + 014h], eax
fild dword ptr [esp + 014h]
fxch st(1)
fcompp
fnstsw ax
test ah, 041h
jp short loc_72d958
mov al, 1
pop esi
add esp, 0Ch
ret 0Ch
loc_72d956:
fstp st(0)
loc_72d958:
xor al, al
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
