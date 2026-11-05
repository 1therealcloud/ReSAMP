.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_5fda60
public loc_5fda8d
public loc_5fdaa1
public loc_5fdab1
public loc_5fdab3
public loc_5fdac2
public loc_5fdad1
public loc_5fdad5
public loc_5fdaf1
public loc_5fdb07
public loc_5fdb18
public loc_5fdb20
public loc_5fdb39
public loc_5fdb52
.text segment byte public use32 'CODE'
sub_5fda60:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx]
mov edx, dword ptr [esp + 010h]
fsub dword ptr [esp + 8]
push esi
mov esi, 1
fabs
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 5
jp short loc_5fda8d
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx], eax
mov esi, 2
jmp short loc_5fdab3
loc_5fda8d:
fld dword ptr [ecx]
fcomp dword ptr [esp + 0Ch]
fld dword ptr [ecx]
fnstsw ax
test ah, 5
jp short loc_5fdaa1
fadd dword ptr [edx + 8]
jmp short loc_5fdab1
loc_5fdaa1:
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_5fdab3
fld dword ptr [ecx]
fsub dword ptr [edx + 8]
loc_5fdab1:
fstp dword ptr [ecx]
loc_5fdab3:
fld dword ptr [ecx]
fcomp dword ptr [edx]
fnstsw ax
test ah, 041h
jne short loc_5fdac2
mov eax, dword ptr [edx]
jmp short loc_5fdad1
loc_5fdac2:
fld dword ptr [ecx]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 5
jp short loc_5fdad5
mov eax, dword ptr [edx + 4]
loc_5fdad1:
mov dword ptr [ecx], eax
xor esi, esi
loc_5fdad5:
fld dword ptr [ecx + 4]
fsub dword ptr [esp + 010h]
fabs
fcomp dword ptr [edx + 014h]
fnstsw ax
test ah, 5
jp short loc_5fdaf1
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], eax
jmp short loc_5fdb20
loc_5fdaf1:
fld dword ptr [ecx + 4]
fcomp dword ptr [esp + 010h]
fld dword ptr [ecx + 4]
fnstsw ax
test ah, 5
jp short loc_5fdb07
fadd dword ptr [edx + 014h]
jmp short loc_5fdb18
loc_5fdb07:
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 041h
jne short loc_5fdb20
fld dword ptr [ecx + 4]
fsub dword ptr [edx + 014h]
loc_5fdb18:
fstp dword ptr [ecx + 4]
mov esi, 1
loc_5fdb20:
fld dword ptr [ecx + 4]
fcomp dword ptr [edx + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_5fdb39
mov edx, dword ptr [edx + 0Ch]
mov dword ptr [ecx + 4], edx
xor eax, eax
pop esi
ret 010h
loc_5fdb39:
fld dword ptr [ecx + 4]
fcomp dword ptr [edx + 010h]
fnstsw ax
test ah, 5
jp short loc_5fdb52
mov eax, dword ptr [edx + 010h]
mov dword ptr [ecx + 4], eax
xor eax, eax
pop esi
ret 010h
loc_5fdb52:
mov eax, esi
pop esi
ret 010h
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
