.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_4C8B00
public loc_4c8b1e
.text segment byte public use32 'CODE'
_sub_4C8B00:
mov edx, dword ptr [ecx]
cmp edx, dword ptr [eax]
jne short loc_4c8b1e
mov edx, dword ptr [ecx + 4]
cmp edx, dword ptr [eax + 4]
jne short loc_4c8b1e
mov edx, dword ptr [ecx + 8]
cmp edx, dword ptr [eax + 8]
jne short loc_4c8b1e
fld dword ptr [ecx + 010h]
fcomp dword ptr [eax + 010h]
fnstsw ax
loc_4c8b1e:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
