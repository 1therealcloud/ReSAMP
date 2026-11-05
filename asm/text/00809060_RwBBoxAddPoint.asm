.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RwBBoxAddPoint
public loc_80907b
public loc_809090
public loc_8090a5
public loc_8090b4
public loc_8090c7
public loc_8090dc
.text segment byte public use32 'CODE'
_RwBBoxAddPoint:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
fld dword ptr [ecx + 0Ch]
fcomp dword ptr [edx]
fnstsw ax
and eax, 04100h
jne short loc_80907b
mov eax, dword ptr [edx]
mov dword ptr [ecx + 0Ch], eax
loc_80907b:
fld dword ptr [ecx + 010h]
fcomp dword ptr [edx + 4]
fnstsw ax
and eax, 04100h
jne short loc_809090
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 010h], eax
loc_809090:
fld dword ptr [ecx + 014h]
fcomp dword ptr [edx + 8]
fnstsw ax
and eax, 04100h
jne short loc_8090a5
mov eax, dword ptr [edx + 8]
mov dword ptr [ecx + 014h], eax
loc_8090a5:
fld dword ptr [ecx]
fcomp dword ptr [edx]
fnstsw ax
test ah, 5
jp short loc_8090b4
mov eax, dword ptr [edx]
mov dword ptr [ecx], eax
loc_8090b4:
fld dword ptr [ecx + 4]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 5
jp short loc_8090c7
mov eax, dword ptr [edx + 4]
mov dword ptr [ecx + 4], eax
loc_8090c7:
fld dword ptr [ecx + 8]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 5
mov eax, ecx
jp short loc_8090dc
mov edx, dword ptr [edx + 8]
mov dword ptr [ecx + 8], edx
loc_8090dc:
ret
db 090h,090h,090h
.text ends
end
