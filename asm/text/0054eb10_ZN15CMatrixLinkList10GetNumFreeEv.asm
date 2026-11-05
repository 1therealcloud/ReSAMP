.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CMatrixLinkList10GetNumFreeEv
public loc_54eb22
public loc_54eb2a
.text segment byte public use32 'CODE'
_ZN15CMatrixLinkList10GetNumFreeEv:
mov edx, dword ptr [ecx + 01A0h]
add ecx, 01A4h
xor eax, eax
cmp edx, ecx
je short loc_54eb2a
loc_54eb22:
mov edx, dword ptr [edx + 050h]
inc eax
cmp edx, ecx
jne short loc_54eb22
loc_54eb2a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
