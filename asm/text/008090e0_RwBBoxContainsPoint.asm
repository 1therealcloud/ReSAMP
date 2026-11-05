.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RwBBoxContainsPoint
public loc_8090f9
public loc_80910b
public loc_80911d
public loc_80912b
public loc_80913b
public loc_80914b
.text segment byte public use32 'CODE'
_RwBBoxContainsPoint:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
fld dword ptr [ecx + 0Ch]
fcomp dword ptr [edx]
fnstsw ax
and eax, 04100h
jne short loc_8090f9
xor eax, eax
ret
loc_8090f9:
fld dword ptr [ecx + 010h]
fcomp dword ptr [edx + 4]
fnstsw ax
and eax, 04100h
jne short loc_80910b
xor eax, eax
ret
loc_80910b:
fld dword ptr [ecx + 014h]
fcomp dword ptr [edx + 8]
fnstsw ax
and eax, 04100h
jne short loc_80911d
xor eax, eax
ret
loc_80911d:
fld dword ptr [ecx]
fcomp dword ptr [edx]
fnstsw ax
test ah, 5
jp short loc_80912b
xor eax, eax
ret
loc_80912b:
fld dword ptr [ecx + 4]
fcomp dword ptr [edx + 4]
fnstsw ax
test ah, 5
jp short loc_80913b
xor eax, eax
ret
loc_80913b:
fld dword ptr [ecx + 8]
fcomp dword ptr [edx + 8]
fnstsw ax
test ah, 5
jp short loc_80914b
xor eax, eax
ret
loc_80914b:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
