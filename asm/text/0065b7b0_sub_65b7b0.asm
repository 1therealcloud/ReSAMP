.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_65b7b0
public loc_65b7e8
public loc_65b80e
.text segment byte public use32 'CODE'
sub_65b7b0:
fld dword ptr [ecx + 0Ch]
mov edx, dword ptr [esp + 4]
fcomp dword ptr [edx]
fnstsw ax
test ah, 044h
jp short loc_65b7e8
fld dword ptr [ecx + 010h]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 044h
jp short loc_65b7e8
fld dword ptr [ecx + 014h]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 044h
jp short loc_65b7e8
fld dword ptr [ecx + 034h]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 044h
jnp short loc_65b80e
loc_65b7e8:
mov eax, dword ptr [edx]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 010h], eax
mov edx, dword ptr [edx + 8]
mov eax, dword ptr [esp + 8]
mov dword ptr [ecx + 014h], edx
mov dl, byte ptr [esp + 0Ch]
mov dword ptr [ecx + 034h], eax
mov byte ptr [ecx + 039h], 1
mov byte ptr [ecx + 038h], dl
ret 0Ch
loc_65b80e:
mov al, byte ptr [esp + 0Ch]
mov byte ptr [ecx + 038h], al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
