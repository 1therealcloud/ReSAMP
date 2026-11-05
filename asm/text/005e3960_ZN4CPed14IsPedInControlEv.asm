.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN4CPed14IsPedInControlEv
public loc_5e3983
.text segment byte public use32 'CODE'
_ZN4CPed14IsPedInControlEv:
mov eax, dword ptr [ecx + 046Ch]
test ah, 6
jne short loc_5e3983
mov eax, dword ptr [ecx + 0530h]
cmp eax, 036h
je short loc_5e3983
cmp eax, 037h
je short loc_5e3983
cmp eax, 03Fh
je short loc_5e3983
mov al, 1
ret
loc_5e3983:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
