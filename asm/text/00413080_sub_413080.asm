.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_413080
public loc_4130d2
public loc_4130dc
public loc_4130f7
.text segment byte public use32 'CODE'
_sub_413080:
mov ecx, dword ptr [esp + 4]
fld dword ptr [ecx]
mov edx, dword ptr [esp + 8]
fcomp dword ptr [edx]
fnstsw ax
test ah, 041h
jne short loc_4130f7
fld dword ptr [ecx + 4]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 041h
jne short loc_4130f7
fld dword ptr [ecx]
fcomp dword ptr [edx + 0Ch]
fnstsw ax
test ah, 5
jp short loc_4130f7
fld dword ptr [ecx + 4]
fcomp dword ptr [edx + 010h]
fnstsw ax
test ah, 5
jp short loc_4130f7
fld dword ptr [ecx + 8]
fcomp dword ptr [ecx + 018h]
fnstsw ax
test ah, 5
jp short loc_4130d2
mov eax, dword ptr [ecx + 018h]
fld dword ptr [ecx + 8]
mov dword ptr [esp + 4], eax
jmp short loc_4130dc
loc_4130d2:
fld dword ptr [ecx + 018h]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 4], ecx
loc_4130dc:
fcomp dword ptr [edx + 014h]
fnstsw ax
test ah, 041h
je short loc_4130f7
fld dword ptr [esp + 4]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 5
jnp short loc_4130f7
mov al, 1
ret
loc_4130f7:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
