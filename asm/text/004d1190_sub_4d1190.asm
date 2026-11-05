.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
public sub_4d1190
public loc_4d11e1
public loc_4d11f2
public loc_4d11f4
public loc_4d125c
public loc_4d128c
public loc_4d128d
.text segment byte public use32 'CODE'
sub_4d1190:
mov dx, word ptr [ecx + 6]
sub esp, 020h
cmp dx, 2
jl near ptr loc_4d128d
mov al, byte ptr [ecx + 4]
shr al, 1
test al, 1
mov eax, dword ptr [ecx + 8]
push esi
mov esi, dword ptr [eax]
mov dword ptr [esp + 4], esi
mov esi, dword ptr [eax + 4]
mov dword ptr [esp + 8], esi
mov esi, dword ptr [eax + 8]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [esp + 0Ch], esi
mov esi, 1
cmp dx, si
mov dword ptr [esp + 010h], eax
jle near ptr loc_4d128c
push ebx
push edi
mov ebx, 014h
mov edi, 020h
loc_4d11e1:
mov dl, byte ptr [ecx + 4]
shr dl, 1
test dl, 1
mov edx, dword ptr [ecx + 8]
je short loc_4d11f2
add edx, edi
jmp short loc_4d11f4
loc_4d11f2:
add edx, ebx
loc_4d11f4:
fld dword ptr [edx]
mov eax, dword ptr [esp + 018h]
fld dword ptr [edx + 4]
mov dword ptr [esp + 028h], eax
fld dword ptr [edx + 8]
fld dword ptr [edx + 0Ch]
fld dword ptr [esp + 010h]
fld dword ptr [esp + 014h]
fld dword ptr [esp + 028h]
fmul st(0), st(3)
fxch st(1)
fmul st(0), st(4)
faddp st(1), st(0)
fxch st(1)
fmul st(0), st(4)
faddp st(1), st(0)
fxch st(4)
fmul dword ptr [esp + 0Ch]
faddp st(4), st(0)
fxch st(3)
fcomp dword ptr ds:[fZero]
fstp st(2)
fnstsw ax
fstp st(1)
test ah, 5
fstp st(0)
jp short loc_4d125c
fld dword ptr [edx]
fchs
fstp dword ptr [edx]
fld dword ptr [edx + 4]
fchs
fstp dword ptr [edx + 4]
fld dword ptr [edx + 8]
fchs
fstp dword ptr [edx + 8]
fld dword ptr [edx + 0Ch]
fchs
fstp dword ptr [edx + 0Ch]
loc_4d125c:
mov eax, dword ptr [edx]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [edx + 8]
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [esp + 014h], eax
movsx eax, word ptr [ecx + 6]
inc esi
add edi, 020h
add ebx, 014h
cmp esi, eax
mov dword ptr [esp + 018h], edx
jl near ptr loc_4d11e1
pop edi
pop ebx
loc_4d128c:
pop esi
loc_4d128d:
add esp, 020h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
