.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public sub_65c3c0
public loc_65c3f8
public loc_65c41e
.text segment byte public use32 'CODE'
sub_65c3c0:
fld dword ptr [ecx + 018h]
mov edx, dword ptr [esp + 4]
fcomp dword ptr [edx]
fnstsw ax
test ah, 044h
jp short loc_65c3f8
fld dword ptr [ecx + 01Ch]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 044h
jp short loc_65c3f8
fld dword ptr [ecx + 020h]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 044h
jp short loc_65c3f8
fld dword ptr [ecx + 02Ch]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 044h
jnp short loc_65c41e
loc_65c3f8:
mov eax, dword ptr [edx]
mov dword ptr [ecx + 018h], eax
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 01Ch], eax
mov edx, dword ptr [edx + 8]
mov eax, dword ptr [esp + 8]
mov dword ptr [ecx + 020h], edx
mov dl, byte ptr [esp + 0Ch]
mov dword ptr [ecx + 02Ch], eax
mov byte ptr [ecx + 041h], 1
mov byte ptr [ecx + 024h], dl
ret 0Ch
loc_65c41e:
mov al, byte ptr [esp + 0Ch]
mov byte ptr [ecx + 024h], al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
