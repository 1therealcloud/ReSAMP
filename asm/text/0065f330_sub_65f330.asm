.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86fc78:byte
public sub_65f330
public loc_65f370
public loc_65f397
.text segment byte public use32 'CODE'
sub_65f330:
fld dword ptr ds:[unk_86fc78]
fld dword ptr [ecx + 0Ch]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 044h
jp short loc_65f370
fld dword ptr [ecx + 010h]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 044h
jp short loc_65f370
fld dword ptr [ecx + 014h]
fcomp dword ptr [esp + 0Ch]
fnstsw ax
test ah, 044h
jp short loc_65f370
fld dword ptr [ecx + 018h]
fcomp dword ptr ds:[unk_86fc78]
fnstsw ax
test ah, 044h
jnp short loc_65f397
loc_65f370:
mov eax, dword ptr [esp + 4]
fstp dword ptr [ecx + 018h]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 0Ch], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 010h], edx
mov dl, byte ptr [ecx + 01Ch]
and dl, 0F0h
or dl, 020h
mov dword ptr [ecx + 014h], eax
mov byte ptr [ecx + 01Ch], dl
ret 0Ch
loc_65f397:
fstp st(0)
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
