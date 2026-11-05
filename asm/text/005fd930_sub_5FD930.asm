.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __CIacos:near
extern fMinusOne:byte
extern fOne:byte
extern fZero:byte
public _sub_5FD930
public loc_5fd97f
public loc_5fd998
public loc_5fd9be
public loc_5fd9c0
public loc_5fda03
public loc_5fda1c
public loc_5fda49
.text segment byte public use32 'CODE'
_sub_5FD930:
sub esp, 0Ch
push esi
push edi
mov edi, dword ptr [esp + 018h]
lea esi, [edi + 010h]
mov eax, esi
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], eax
fld dword ptr [esp + 010h]
mov dword ptr [esp + 8], ecx
fadd dword ptr [esp + 8]
mov dword ptr [esp + 0Ch], edx
fmul dword ptr ds:[fZero]
fadd dword ptr [esp + 0Ch]
fst dword ptr [esp + 018h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jp short loc_5fd97f
mov dword ptr [esp + 018h], 0BF800000h
jmp short loc_5fd998
loc_5fd97f:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_5fd998
mov dword ptr [esp + 018h], 03F800000h
loc_5fd998:
fld dword ptr [esp + 018h]
call near ptr __CIacos
fld st(0)
mov ecx, dword ptr [esp + 01Ch]
fstp dword ptr [ecx]
fld dword ptr [esi]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_5fd9be
fchs
fstp dword ptr [ecx]
jmp short loc_5fd9c0
loc_5fd9be:
fstp st(0)
loc_5fd9c0:
mov ecx, edi
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 0Ch], eax
fld dword ptr [esp + 0Ch]
mov dword ptr [esp + 8], edx
fadd dword ptr [esp + 8]
mov dword ptr [esp + 010h], ecx
fmul dword ptr ds:[fZero]
fadd dword ptr [esp + 010h]
fst dword ptr [esp + 018h]
fcomp dword ptr ds:[fMinusOne]
fnstsw ax
test ah, 5
jp short loc_5fda03
mov dword ptr [esp + 018h], 0BF800000h
jmp short loc_5fda1c
loc_5fda03:
fld dword ptr [esp + 018h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 041h
jne short loc_5fda1c
mov dword ptr [esp + 018h], 03F800000h
loc_5fda1c:
fld dword ptr [esp + 018h]
call near ptr __CIacos
fld st(0)
mov ecx, dword ptr [esp + 020h]
fstp dword ptr [ecx]
fld dword ptr [edi + 018h]
pop edi
fcomp dword ptr ds:[fZero]
pop esi
fnstsw ax
test ah, 041h
jne short loc_5fda49
fchs
fstp dword ptr [ecx]
add esp, 0Ch
ret 0Ch
loc_5fda49:
fstp st(0)
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
